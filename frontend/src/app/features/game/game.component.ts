import { Component, OnInit } from '@angular/core';
import { GameService } from '../../core/services/game.service';
import { GameSession, DiceRollResult } from '../../core/models/game-session.model';

@Component({
  selector: 'app-game',
  templateUrl: './game.component.html',
  styleUrls: ['./game.component.scss']
})
export class GameComponent implements OnInit {
  gameSession: GameSession = {
    currentPosition: 0,
    score: 0,
    status: 'Playing',
    numberOfPlayers: 2, // Número de jugadores
    currentPlayer: 0, // Jugador activo
    playerPositions: {} // Ubicación de las fichas de los jugadores
  };

  constructor(private gameService: GameService) {}

  ngOnInit(): void {
    this.initializeGame();
  }

  initializeGame(): void {
    // Inicializar las posiciones de las fichas de los jugadores
    for (let i = 0; i < this.gameSession.numberOfPlayers; i++) {
      this.gameSession.playerPositions[i] = 0;
    }
  }

  rollDice(): void {
    this.gameService.rollDice(this.gameSession.currentPosition).subscribe((result: DiceRollResult) => {
      this.gameSession = this.gameService.updatePlayerPositions(this.gameSession, result.newPosition);
      this.gameSession = this.gameService.updatePlayerTurn(this.gameSession);
      this.gameSession.status = result.message;
    });
  }
}
