import { Component, Input, Output, EventEmitter, signal, WritableSignal } from '@angular/core';
import { CommonModule } from '@angular/common';

@Component({
  selector: 'app-card-modal',
  standalone: true,
  imports: [CommonModule],
  templateUrl: './card-modal.component.html',
  styleUrls: ['./card-modal.component.scss']
})
export class CardModalComponent {
  @Input() isOpen: boolean = false;
  @Input() proverbText: string = 'Más vale pájaro en mano...';
  @Input() options: string[] = ['que ciento volando', 'que mal acompañada', 'no por mucho madrugar'];
  @Input() correctAnswer: string = 'que ciento volando';

  @Output() close = new EventEmitter<boolean>(); // Emite true si acertó, false si falló

  selectedOption: WritableSignal<string | null> = signal(null);
  isAnswered: WritableSignal<boolean> = signal(false);
  isCorrect: WritableSignal<boolean> = signal(false);

  selectOption(option: string): void {
    if (this.isAnswered()) return;
    this.selectedOption.set(option);
  }

  submitAnswer(): void {
    const selected = this.selectedOption();
    if (!selected) return;

    const correct = selected === this.correctAnswer;
    this.isAnswered.set(true);
    this.isCorrect.set(correct);
  }

  onCloseModal(): void {
    const correctState = this.isCorrect();
    // Reiniciar estado interno
    this.selectedOption.set(null);
    this.isAnswered.set(false);
    this.isCorrect.set(false);
    this.close.emit(correctState);
  }
}
