import { Injectable } from '@angular/core';
import { Observable, of } from 'rxjs';
import { Proverb, ValidationResponse } from '../models/proverb.model';
import seed from '../data/proverbs.seed.json';

interface SeedProverb {
  id: number;
  text: string;
  correct_answer: string;
  series_type: string;
}

interface SeedOption {
  id: number;
  proverb_id: number;
  option_text: string;
}

const seedProverbs = seed.proverbs as SeedProverb[];
const seedOptions = seed.options as SeedOption[];

@Injectable({
  providedIn: 'root'
})
export class ProverbService {
  private readonly proverbs: Proverb[] = seedProverbs.map((proverb) => ({
    id: proverb.id,
    proverbText: proverb.text,
    correctAnswer: proverb.correct_answer,
    seriesType: proverb.series_type
  }));

  getAllProverbs(): Observable<Proverb[]> {
    return of(this.proverbs.map((proverb) => ({ ...proverb })));
  }

  getRandomProverbs(limit: number = 5, series?: string): Observable<Proverb[]> {
    const matches = series
      ? this.proverbs.filter((proverb) => proverb.seriesType === series)
      : this.proverbs;
    const count = Number.isFinite(limit) ? Math.max(0, Math.floor(limit)) : 0;
    return of(this.shuffle(matches).slice(0, count).map((proverb) => ({ ...proverb })));
  }

  validateAnswer(proverbId: number, hiddenWord: string): Observable<ValidationResponse> {
    const proverb = this.proverbs.find((candidate) => candidate.id === proverbId);
    const normalizeAnswer = (value: string) =>
      value.trim().replace(/\s+/g, ' ').toLocaleLowerCase('es').replace(/[.,;:!?¿¡…]+$/u, '');
    const normalizedInput = normalizeAnswer(hiddenWord);
    const normalizedCorrectAnswer = proverb ? normalizeAnswer(proverb.correctAnswer) : '';
    const finalWord = normalizedCorrectAnswer.split(' ').pop();
    const correct = !!proverb && (
      normalizedInput === normalizedCorrectAnswer || normalizedInput === finalWord
    );

    return of({
      correct,
      message: correct
        ? '¡Respuesta correcta!'
        : proverb
          ? `La respuesta correcta es: ${proverb.correctAnswer}`
          : 'No se encontró el refrán.'
    });
  }

  getRandomChallenge(): { proverbText: string; options: string[]; correctAnswer: string } {
    const index = Math.floor(Math.random() * seedProverbs.length);
    const proverb = seedProverbs[index];
    const options = seedOptions
      .filter((option) => option.proverb_id === proverb.id)
      .map((option) => option.option_text);

    return {
      proverbText: proverb.text,
      options: this.shuffle(options),
      correctAnswer: proverb.correct_answer
    };
  }

  private shuffle<T>(values: readonly T[]): T[] {
    const shuffled = [...values];
    for (let index = shuffled.length - 1; index > 0; index--) {
      const swapIndex = Math.floor(Math.random() * (index + 1));
      [shuffled[index], shuffled[swapIndex]] = [shuffled[swapIndex], shuffled[index]];
    }
    return shuffled;
  }
}
