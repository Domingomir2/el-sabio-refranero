export interface GameSession {
  currentPosition: number;
  score?: number;
  status?: string;
  numberOfPlayers: number; // Número de jugadores
  currentPlayer: number; // Jugador activo
  playerPositions: { [playerId: number]: number }; // Ubicación de las fichas de los jugadores
}

export interface DiceRollResult {
  diceRoll: number;
  previousPosition: number;
  newPosition: number;
  message: string;
}

