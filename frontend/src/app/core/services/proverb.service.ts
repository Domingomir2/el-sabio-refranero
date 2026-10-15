import { Injectable } from '@angular/core';
import { HttpParams } from '@angular/common/http';
import { Observable } from 'rxjs';
import { ApiService } from './api.service';
import { Proverb, ValidationResponse } from '../models/proverb.model';

@Injectable({
  providedIn: 'root'
})
export class ProverbService {

  constructor(private apiService: ApiService) {}

  getAllProverbs(): Observable<Proverb[]> {
    return this.apiService.get<Proverb[]>('proverbs');
  }

  getRandomProverbs(limit: number = 5, series?: string): Observable<Proverb[]> {
    let params = new HttpParams().set('limit', limit.toString());
    if (series) {
      params = params.set('series', series);
    }
    return this.apiService.get<Proverb[]>('proverbs/random', params);
  }

  validateAnswer(proverbId: number, hiddenWord: string): Observable<ValidationResponse> {
    return this.apiService.post<ValidationResponse>(`proverbs/${proverbId}/validate`, {
      hiddenWord: hiddenWord
    });
  }
}
