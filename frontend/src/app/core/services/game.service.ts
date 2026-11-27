import { Injectable } from '@angular/core';
import { Observable, of } from 'rxjs';
import { DiceRollResult } from '../models/game-session.model';
import { GameSession } from '../models/game-session.model';
import { ProverbService } from './proverb.service';

export interface ProverbChallenge {
  proverbText: string;
  options: string[];
  correctAnswer: string;
}

@Injectable({
  providedIn: 'root'
})
export class GameService {
  constructor(private proverbService: ProverbService) {}

  rollDice(currentPosition: number): Observable<DiceRollResult> {
    const diceRoll = Math.floor(Math.random() * 6) + 1;
    return of({
      diceRoll,
      previousPosition: currentPosition,
      newPosition: currentPosition + diceRoll,
      message: `Has sacado un ${diceRoll}.`
    });
  }

  getRandomChallenge(): Observable<ProverbChallenge> {
    return of(this.proverbService.getRandomChallenge());
  }

  updatePlayerTurn(gameSession: GameSession): GameSession {
    gameSession.currentPlayer = (gameSession.currentPlayer + 1) % gameSession.numberOfPlayers;
    return gameSession;
  }

  updatePlayerPositions(gameSession: GameSession, newPosition: number): GameSession {
    gameSession.playerPositions[gameSession.currentPlayer] = newPosition;
    return gameSession;
  }
}
