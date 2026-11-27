import { Injectable, signal } from '@angular/core';

@Injectable({
  providedIn: 'root'
})
export class PlayerService {
  private _playerCount = signal<number>(1);
  readonly playerCount = this._playerCount.asReadonly();

  setPlayerCount(count: number): void {
    if (count >= 1 && count <= 4) {
      this._playerCount.set(count);
    }
  }
}
