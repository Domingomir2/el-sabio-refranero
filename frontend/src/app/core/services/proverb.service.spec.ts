import { firstValueFrom } from 'rxjs';
import { afterEach, describe, expect, it, vi } from 'vitest';
import { ProverbService } from './proverb.service';

describe('ProverbService', () => {
  const service = new ProverbService();

  afterEach(() => {
    vi.restoreAllMocks();
  });

  it('loads the complete 180-proverb seed', async () => {
    const proverbs = await firstValueFrom(service.getAllProverbs());

    expect(proverbs).toHaveLength(180);
    expect(new Set(proverbs.map((proverb) => proverb.id)).size).toBe(180);
  });

  it('returns a unique random subset and respects the series filter', async () => {
    vi.spyOn(Math, 'random').mockReturnValue(0);
    const proverbs = await firstValueFrom(service.getRandomProverbs(9, 'SERIE_2'));

    expect(proverbs).toHaveLength(9);
    expect(new Set(proverbs.map((proverb) => proverb.id)).size).toBe(9);
    expect(proverbs.every((proverb) => proverb.seriesType === 'SERIE_2')).toBe(true);
  });

  it('preserves the source spelling and option text for proverb 41', async () => {
    vi.spyOn(Math, 'random').mockReturnValue(40.2 / 180);
    const proverbs = await firstValueFrom(service.getAllProverbs());
    const proverb = proverbs.find((candidate) => candidate.id === 41);
    const challenge = service.getRandomChallenge();

    expect(proverb).toEqual({
      id: 41,
      proverbText: '¿A dónde vas Vicente?',
      correctAnswer: 'A donde va the gente.',
      seriesType: 'SERIE_1'
    });
    expect(challenge.proverbText).toBe('¿A dónde vas Vicente?');
    expect(challenge.correctAnswer).toBe('A donde va the gente.');
    expect(new Set(challenge.options)).toEqual(new Set([
      'A donde va la gente.',
      'A buscar la fuente.',
      'A comprar caliente.'
    ]));
  });

  it('validates answers without modifying their source text', async () => {
    const correct = await firstValueFrom(service.validateAnswer(41, '  A DONDE VA THE GENTE.  '));
    const incorrect = await firstValueFrom(service.validateAnswer(41, 'A donde va la gente.'));

    expect(correct.correct).toBe(true);
    expect(incorrect.correct).toBe(false);
    expect(incorrect.message).toContain('A donde va the gente.');
  });

  it('accepts the missing final word as well as the complete ending', async () => {
    const word = await firstValueFrom(service.validateAnswer(2, 'BIENES'));
    const wordWithPunctuation = await firstValueFrom(service.validateAnswer(2, 'bienes.'));
    const completeEnding = await firstValueFrom(service.validateAnswer(2, 'Año de bienes.'));
    const incorrect = await firstValueFrom(service.validateAnswer(2, 'nieves'));

    expect(word.correct).toBe(true);
    expect(wordWithPunctuation.correct).toBe(true);
    expect(completeEnding.correct).toBe(true);
    expect(incorrect.correct).toBe(false);
  });
});
