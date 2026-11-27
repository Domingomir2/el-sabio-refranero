import { Component } from '@angular/core';
import { CommonModule } from '@angular/common';
import { Router, RouterModule } from '@angular/router';
import {PlayerService} from '../core/services/player.service';

@Component({
  selector: 'app-layout',
  standalone: true,
  imports: [CommonModule, RouterModule],
  templateUrl: './layout.component.html',
  styleUrls: ['./layout.component.scss']
})
export class LayoutComponent {

  constructor(public playerService: PlayerService, private router: Router) {}

  onPlayerCountChange(event: Event): void {
    const selectElement = event.target as HTMLSelectElement;
    const count = parseInt(selectElement.value, 10);
    if (count < 1) {
      this.playerService.setPlayerCount(1);
    }
    else{
      this.playerService.setPlayerCount(count);
    }

  }

  isActive(route: string): boolean {
    return this.router.url === route;
  }
}
