import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { ProverbService } from '../../core/services/proverb.service';
import { Proverb, ValidationResponse } from '../../core/models/proverb.model';

@Component({
  selector: 'app-riddles',
  standalone: true,
  imports: [CommonModule, FormsModule],
  templateUrl: './riddles.component.html',
  styleUrls: ['./riddles.component.scss']
})
export class RiddlesComponent implements OnInit {

  proverbs: Proverb[] = [];
  currentIndex: number = 0;
  userAnswer: string = '';
  validationResult: ValidationResponse | null = null;
  isLoading: boolean = false;
  score: number = 0;

  constructor(private proverbService: ProverbService) {}

  ngOnInit(): void {
    this.loadProverbs();
  }

  loadProverbs(): void {
    this.isLoading = true;
    this.proverbService.getRandomProverbs(5).subscribe({
      next: (data) => {
        this.proverbs = data;
        this.currentIndex = 0;
        this.validationResult = null;
        this.userAnswer = '';
        this.isLoading = false;
      },
      error: (err) => {
        console.error('Error al cargar refranes:', err);
        this.isLoading = false;
      }
    });
  }

  get currentProverb(): Proverb | null {
    return this.proverbs.length > 0 ? this.proverbs[this.currentIndex] : null;
  }

  submitAnswer(): void {
    if (!this.currentProverb?.id || !this.userAnswer.trim()) return;

    this.proverbService.validateAnswer(this.currentProverb.id, this.userAnswer.trim()).subscribe({
      next: (res: ValidationResponse) => {
        this.validationResult = res;
        if (res.correct) {
          this.score += 10;
        }
      },
      error: (err) => {
        console.error('Error al validar la respuesta:', err);
      }
    });
  }

  nextProverb(): void {
    this.userAnswer = '';
    this.validationResult = null;
    if (this.currentIndex < this.proverbs.length - 1) {
      this.currentIndex++;
    } else {
      this.loadProverbs(); // Cargar nueva tanda al terminar
    }
  }
}
