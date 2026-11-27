import { Component, OnInit, signal, WritableSignal, effect, ChangeDetectorRef } from '@angular/core';
import { CommonModule } from '@angular/common';
import { GameService, ProverbChallenge } from '../../core/services/game.service';
import { DiceRollResult, GameSession } from '../../core/models/game-session.model';

import { CardModalComponent } from './card-modal/card-modal.component';
import {PlayerService} from '../../core/services/player.service';

export interface PlayerState {
  id: number;
  name: string;
  currentPosition: number;
  prevPosition: number;
  turnCount: number;
}

@Component({
  selector: 'app-sabio-game',
  standalone: true,
  imports: [CommonModule, CardModalComponent],
  templateUrl: './sabio-game.component.html',
  styleUrls: ['./sabio-game.component.scss']
})
export class SabioGameComponent implements OnInit {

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

  // Gestión de Multijugador
  players: PlayerState[] = [];
  currentPlayerId: number = 1;

  // Casillas especiales
  specialSquaresList: number[] = [1,3,6,8,9,12,14,16,17,20,21,24,27,29,31,33,34,36,38,39,41,44];
  private iconMap = new Map<number, string>([
    [1, '🌟'],
    [3, '🔍'],
    [6, '🧠'],
    [8, '📜'],
    [9, '🍀'],
    [12, '🥇'],
    [14, '👑'],
    [16, '👴'],
    [17, '🎯'],
    [20, '💎'],
    [21, '✍️'],
    [24, '🦁'],
    [27, '🚀'],
    [29, '🎺'],
    [31, '🎭'],
    [33, '💰'],
    [34, '🦄'],
    [36, '⛵'],
    [38, '🗝️'],
    [39, '🦉'],
    [41, '🐝'],
    [47, '🏆']
  ]);

  constructor(
    private gameService: GameService,
    public playerService: PlayerService,
    private cdr: ChangeDetectorRef // <-- Inyectamos el detector de cambios
  ) {
    // EFFECT: Cada vez que cambie el número de jugadores en la señal,
    // reiniciamos automáticamente la partida y las fichas en el tablero.
    effect(() => {
      const count = this.playerService.playerCount();
      this.initPlayers(count);
    });
  }

  ngOnInit(): void {
    // Genera de 0 (Salida) a 47 (Meta)
    this.boardSquares = Array.from({ length: this.totalSquares + 1 }, (_, i) => i);
  }

  initPlayers(count: number): void {
    this.players = [];
    for (let i = 1; i <= count; i++) {
      this.players.push({
        id: i,
        name: `Jugador ${i}`,
        currentPosition: 0,
        prevPosition: 0,
        turnCount: 0
      });
    }
    this.currentPlayerId = 1;
    this.eventMessage = `¡Partida lista para ${count} ${count === 1 ? 'jugador' : 'jugadores'}! Tira el dado.`;
    this.isWin.set(false);
    this.lastDiceRoll = null;

    // Forzamos a Angular a repintar la vista al instante al cambiar el número de jugadores
    this.cdr.detectChanges();
  }

  isPlayerOnSquare(squareNum: number): boolean {
    return this.players.some(p => p.currentPosition === squareNum);
  }

  getActivePlayer(): PlayerState {
    return this.players.find(p => p.id === this.currentPlayerId) || this.players[0];
  }

  reset(): void {
    this.initPlayers(this.playerService.playerCount());
    this.currentCorrectAnswer = '';
    this.isModalOpen.set(false);
  }

  getSquareType(square: number): string {
    if (square === 0) return 'Salida'; // Casilla de salida
    if (square === 47) return 'Meta';
    if (this.iconMap.get(square) || this.specialSquaresList.includes(square)) return 'special';
    return 'normal';
  }

  getSquareIcon(square: number): string {
    if (square === 0) return '🏁'; // Bandera de salida
    if (square === 47) return '🏆';
    return this.iconMap.get(square) || '💡';
  }

  // Devuelve cuántos jugadores están exactamente en una casilla
  getPlayersCountOnSquare(squareNum: number): number {
    return this.players.filter(p => p.currentPosition === squareNum).length;
  }

  rollDice(): void {
    if (this.isRolling()) return;
    const activePlayer = this.getActivePlayer();

    this.isRolling.set(true);

    this.gameService.rollDice(activePlayer.currentPosition).subscribe({
      next: (result: DiceRollResult) => {
        this.lastDiceRoll = result?.diceRoll ?? 1;
        activePlayer.prevPosition = activePlayer.currentPosition;

        if (result?.newPosition <= 47) {
          activePlayer.currentPosition = result?.newPosition ?? (activePlayer.currentPosition + 1);
          activePlayer.turnCount++;

          if (result?.newPosition === 47) {
            this.eventMessage = `¡${activePlayer.name} ha ganado la partida! 🏆`;
            this.isWin.set(true);
          } else {
            this.eventMessage = `¡Turno de ${activePlayer.name}! ` + (result?.message ?? '¡Movimiento realizado!');
          }
        } else {
          this.eventMessage = `¡${activePlayer.name} se ha pasado de la meta! Te quedas donde estabas.`;
        }

        this.isRolling.set(false);

        // Si cae en casilla especial y no ha ganado, lanzamos el reto
        if (!this.isWin() && this.specialSquaresList.includes(activePlayer.currentPosition)) {
          this.loadRandomChallengeFromDB();
        } else if (!this.isWin()) {
          this.nextTurn();
        }
      },
      error: (err) => {
        console.error('HTTP Error:', err);
        this.eventMessage = 'Error al procesar la jugada.';
        this.isRolling.set(false);
      }
    });
  }

  nextTurn(): void {
    const currentIndex = this.players.findIndex(p => p.id === this.currentPlayerId);
    const nextIndex = (currentIndex + 1) % this.players.length;
    this.currentPlayerId = this.players[nextIndex].id;
  }

  loadRandomChallengeFromDB(): void {
    this.gameService.getRandomChallenge().subscribe({
      next: (challenge: ProverbChallenge) => {
        this.currentProverbText = challenge.proverbText;
        this.currentOptions = challenge.options;
        this.currentCorrectAnswer = challenge.correctAnswer;
        this.isModalOpen.set(true);
      },
      error: (err) => {
        console.error('Error al cargar refrán de la BD:', err);
        this.currentProverbText = 'Más vale pájaro en mano...';
        this.currentOptions = ['que ciento volando', 'que mal acompañada'];
        this.currentCorrectAnswer = 'que ciento volando';
        this.isModalOpen.set(true);
      }
    });
  }

  handleModalClose(success: boolean): void {
    this.isModalOpen.set(false);
    const activePlayer = this.getActivePlayer();

    if (success) {
      this.eventMessage = `¡${activePlayer.name} superó el reto! Avanza con sabiduría.`;
    } else {
      this.eventMessage = `¡${activePlayer.name} falló el reto! Retrocede a la casilla anterior.`;
      activePlayer.currentPosition = activePlayer.prevPosition;
    }

    // Pasamos el turno al siguiente jugador tras resolver el reto
    if (!this.isWin()) {
      this.nextTurn();
    }
  }
}
