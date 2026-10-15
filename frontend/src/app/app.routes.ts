import { Routes } from '@angular/router';
import { HomeComponent } from './features/home/home.component';
import {SabioGameComponent} from './features/game/sabio-game.component';
import {RiddlesComponent} from './features/riddles/riddles.component';
import {BingoBoardComponent} from './features/bingo/bingo-board.component';
import {LayoutComponent} from './layout/layout.component';

export const routes: Routes = [
  {
    path: '',
    component: LayoutComponent,
    children: [
      { path: '', redirectTo: 'home', pathMatch: 'full' },
      { path: 'home', component: HomeComponent },
      { path: 'sabio', component: SabioGameComponent },
      { path: 'riddles', component: RiddlesComponent },
      { path: 'bingo', component: BingoBoardComponent }
    ]
  },
  { path: '**', redirectTo: '' }
];
