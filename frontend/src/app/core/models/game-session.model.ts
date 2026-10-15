export interface GameSession {
  currentPosition: number;
  score?: number;
  status?: string;
}

export interface DiceRollResult {
  diceRoll: number;
  previousPosition: number;
  newPosition: number;
  message: string;
}
