export interface Proverb {
  id?: number;
  proverbText: string;
  correctAnswer: string;
  seriesType: string;
  hint?: string;
  createdAt?: string;
}

export interface ValidationResponse {
  correct: boolean;
  message: string;
}
