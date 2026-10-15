import { Injectable } from '@angular/core';
import { HttpClient } from '@angular/common/http';
import { Observable } from 'rxjs';
import { DiceRollResult } from '../models/game-session.model';
import { GameSession} from '../models/game-session.model';

export interface ProverbChallenge {
  proverbText: string;
  options: string[];
  correctAnswer: string;
}

@Injectable({
  providedIn: 'root'
})
export class GameService {
  private apiUrl = 'http://localhost:8080/api';

  constructor(private http: HttpClient) {}

  rollDice(currentPosition: number): Observable<DiceRollResult> {
    return this.http.post<DiceRollResult>(`${this.apiUrl}/game/roll-dice`, { currentPosition });
  }

  // Nuevo metodo para obtener un reto de refrán aleatorio de la BD
  getRandomChallenge(): Observable<ProverbChallenge> {
    return this.http.get<ProverbChallenge>(`${this.apiUrl}/proverbs/random-challenge`);
  }

  // Metodo para actualizar el turno del jugador activo
  updatePlayerTurn(gameSession: GameSession): GameSession {
    gameSession.currentPlayer = (gameSession.currentPlayer + 1) % gameSession.numberOfPlayers;
    return gameSession;
  }

  // Metodo para actualizar la ubicación de las fichas de los jugadores
  updatePlayerPositions(gameSession: GameSession, newPosition: number): GameSession {
    gameSession.playerPositions[gameSession.currentPlayer] = newPosition;
    return gameSession;
  }
}
