import { Component, OnInit, signal, WritableSignal, ViewChild } from '@angular/core';
import { CommonModule } from '@angular/common';
import { GameService, ProverbChallenge } from '../../core/services/game.service';
import { DiceRollResult } from '../../core/models/game-session.model';
import { CardModalComponent } from './card-modal/card-modal.component';

@Component({
  selector: 'app-sabio-game',
  standalone: true,
  imports: [CommonModule, CardModalComponent],
  templateUrl: './sabio-game.component.html',
  styleUrls: ['./sabio-game.component.scss']
})
export class SabioGameComponent implements OnInit {

  currentPosition: number = 0;
  prevPosition: number=0;
  totalSquares: number = 47;
  boardSquares: number[] = [];
  lastDiceRoll: number | null = null;
  eventMessage: string = '¡Tira el dado para comenzar a avanzar por el tablero del Sabio!';

  isRolling: WritableSignal<boolean> = signal(false);
  isWin: WritableSignal<boolean> = signal(false);

  // Estado para el Modal de Pruebas dinámico
  isModalOpen: WritableSignal<boolean> = signal(false);
  currentProverbText: string = '';
  currentOptions: string[] = [];
  currentCorrectAnswer: string = '';

  // Casillas que se consideran especiales (por ejemplo, múltiplos de 5)
  specialSquaresList: number[] = [1,3,6,8,9,12,14,16,17,20,21,24,27,29,31,33,34,36,38,39,41,44];

  constructor(private gameService: GameService) {}

  ngOnInit(): void {
    this.boardSquares = Array.from({ length: this.totalSquares }, (_, i) => i + 1);
  }

  getSquareColorClass(square: number): string {
    const type = this.getSquareType(square);

    switch (type) {
      case 'special':
        return 'mago-morado'; // Color para eventos o retos
      case 'goal':
        return 'mago-verde';   // Color para la meta final
      case 'normal':
        return 'mago-azul';    // Color base del jugador
      default:
        return 'mago-gris';    // Por si existe algún estado intermedio
    }
  }

  reset(): void {
    this.prevPosition=0;
    this.currentPosition=0;
    this.currentCorrectAnswer = '';
    this.lastDiceRoll=null;
    this.eventMessage= '¡Tira el dado para comenzar a avanzar por el tablero del Sabio!';
    this.isRolling.set(false);
    this.isWin.set(false);
    this.isModalOpen.set(false);
    this.currentProverbText = '';
    this.currentOptions = [];
    this.currentCorrectAnswer= '';
  }

  getSquareType(square: number): string {
    if (square === 47) return 'goal';
    if (this.specialSquaresList.includes(square)) return 'special';
    return 'normal';
  }

  getSquareIcon(square: number): string {
    if (square === 47) return '🏆';
    if (this.specialSquaresList.includes(square)) return '💡';
    return '';
  }

  rollDice(): void {
    if (this.isRolling()) return;

    this.isRolling.set(true);

    this.gameService.rollDice(this.currentPosition).subscribe({
      next: (result: DiceRollResult) => {
        console.log('Backend response:', result);
        this.lastDiceRoll = result?.diceRoll ?? 1;
        this.prevPosition =this.currentPosition;
        if (result?.newPosition<=47) {
          this.currentPosition = result?.newPosition ?? (this.currentPosition + 1);
          if (result?.newPosition===47) {
            this.eventMessage = result?.message ?? '¡Has ganado!';
            this.isWin.set(true);
          }
          else
          {
            this.eventMessage = result?.message ?? '¡Movimiento realizado!';
          }
        }
        else{
          this.eventMessage = '¡Casi ganas, te has pasado!';
        }
        this.isRolling.set(false);

        // Si cae en casilla especial, pedimos un refrán aleatorio a la Base de Datos
        if (this.specialSquaresList.includes(this.currentPosition)) {
          this.loadRandomChallengeFromDB();
        }
      },
      error: (err) => {
        console.error('HTTP Error:', err);
        this.eventMessage = 'Error al procesar la jugada.';
        this.isRolling.set(false);
      }
    });
  }

  loadRandomChallengeFromDB(): void {
    this.gameService.getRandomChallenge().subscribe({
      next: (challenge: ProverbChallenge) => {
        this.currentProverbText = challenge.proverbText;
        this.currentOptions = challenge.options;
        this.currentCorrectAnswer = challenge.correctAnswer;

        // Abrir el modal con el refrán obtenido de la BD
        this.isModalOpen.set(true);
      },
      error: (err) => {
        console.error('Error al cargar refrán de la BD:', err);
        // Fallback por si la BD no responde en el momento
        this.currentProverbText = 'Más vale pájaro en mano...';
        this.currentOptions = ['que ciento volando', 'que mal acompañada'];
        this.currentCorrectAnswer = 'que ciento volando';
        this.isModalOpen.set(true);
      }
    });
  }

  handleModalClose(success: boolean): void {
    this.isModalOpen.set(false);
    if (success) {
      this.eventMessage = '¡Reto superado! Has obtenido sabiduría y una palabra para tu Bingo.';

      // Extraemos la primera palabra significativa de la respuesta correcta para marcarla en el Bingo
      const words = this.currentCorrectAnswer.split(' ');
      const targetWord = words.find(w => w.length > 3) || words[0];

      // Limpiamos signos de puntuación si los hubiera
      const cleanWord = targetWord.replace(/[.,¡!¿?]/g, '');

    } else {
      this.eventMessage = 'Fallaste el reto. ¡Sigue probando en tu siguiente tirada!';
      this.currentPosition = this.prevPosition;
    }
  }
}
