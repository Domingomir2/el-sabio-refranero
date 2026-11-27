import { firstValueFrom } from 'rxjs';
import { afterEach, describe, expect, it, vi } from 'vitest';
import { GameService } from './game.service';
import { ProverbService } from './proverb.service';

describe('GameService', () => {
  const service = new GameService(new ProverbService());

  afterEach(() => {
    vi.restoreAllMocks();
  });

  it('rolls a local die and calculates the resulting position', async () => {
    vi.spyOn(Math, 'random').mockReturnValue(0.5);

    const result = await firstValueFrom(service.rollDice(12));

    expect(result).toEqual({
      diceRoll: 4,
      previousPosition: 12,
      newPosition: 16,
      message: 'Has sacado un 4.'
    });
  });

  it('builds a challenge locally from the seed options', async () => {
    vi.spyOn(Math, 'random').mockReturnValue(0);
    const challenge = await firstValueFrom(service.getRandomChallenge());

    expect(challenge.proverbText).toBeTruthy();
    expect(challenge.options).toHaveLength(3);
    expect(challenge.options).toContain(challenge.correctAnswer);
  });
});
