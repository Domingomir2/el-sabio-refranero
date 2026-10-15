import {Component, OnInit, signal, WritableSignal} from '@angular/core';
import { CommonModule } from '@angular/common';
import { ProverbService } from '../../core/services/proverb.service';
import { Proverb } from '../../core/models/proverb.model';

interface BingoCell {
  proverb: Proverb;
  marked: boolean;
}

@Component({
  selector: 'app-bingo-board',
  standalone: true,
  imports: [CommonModule],
  templateUrl: './bingo-board.component.html',
  styleUrls: ['./bingo-board.component.scss']
})
export class BingoBoardComponent implements OnInit {

  board: BingoCell[][] = [];
  calledProverbs: Proverb[] = [];
  currentCalledProverb: WritableSignal<Proverb | null> = signal(null);
  isLoading: WritableSignal<boolean> = signal(false);
  hasLine: boolean = false;
  hasBingo: boolean = false;
  hasShown: boolean = false;
  statusMessage: WritableSignal<string> = signal('¡Prepara tu cartón y extrae el primer refrán!');

  constructor(private proverbService: ProverbService) {}

  ngOnInit(): void {
    this.generateBoard();
  }

  generateBoard(): void {
    this.isLoading.set(true) ;
    this.hasLine = false;
    this.hasBingo = false;
    this.hasShown = false;
    this.calledProverbs = [];
    this.currentCalledProverb.set(null);
    this.statusMessage.set("");

    // Cargar 9 refranes aleatorios para llenar una cuadrícula de 3x3
    this.proverbService.getRandomProverbs(9).subscribe({
      next: (proverbs) => {
        this.board = [];
        for (let i = 0; i < 3; i++) {
          const row: BingoCell[] = [];
          for (let j = 0; j < 3; j++) {
            const index = i * 3 + j;
            if (proverbs[index]) {
              row.push({ proverb: proverbs[index], marked: false });
              console.log(proverbs[index]);
            }
          }
          this.board.push(row);
        }
        this.isLoading.set(false) ;
      },
      error: (err) => {
        console.error('Error al generar el cartón de Bingo:', err);
        this.isLoading.set(false) ;
      }
    });
  }

  drawProverb(): void {
    if (this.hasBingo) return;

    // 1. Hacemos la llamada asíncrona directamente (sin bucles while)
    this.proverbService.getRandomProverbs(1).subscribe({
      next: (proverbs) => {
        if (proverbs && proverbs.length > 0) {
          const nuevoProverbio = proverbs[0];

          // 2. COMPROBACIÓN: Verificamos si el texto del refrán ya existe en la lista de llamados
          const yaExiste = this.calledProverbs.some(
            p => p.proverbText === nuevoProverbio.proverbText
          );

          if (yaExiste) {
            // Si ya salió, llamamos recursivamente a la función para sacar otra bola del bombo
            console.warn(`El refrán "${nuevoProverbio.proverbText}" ya había salido. Extrayendo otro...`);
            this.drawProverb();
            return;
          }

          // 3. SI ES NUEVO: Actualizamos el Signal actual
          this.currentCalledProverb.set(nuevoProverbio);

          // 4. Lo añadimos al principio del histórico de llamadas
          this.calledProverbs.unshift(nuevoProverbio);

          // 5. Actualizamos el mensaje de estado con el refrán inmediatamente anterior (índice 1)
          if (this.calledProverbs.length > 1) {
            const anterior = this.calledProverbs[1];
            this.statusMessage.set(
              `Refrán anterior: "${anterior.proverbText} ${anterior.correctAnswer}"`
            );
          } else {
            this.statusMessage.set('¡Primer refrán extraído!');
          }
        }
      },
      error: (err) => {
        console.error('Error al extraer refrán:', err);
      }
    });
  }

  testActual(cell: BingoCell): boolean {
    // 1. Obtenemos el valor actual del Signal
    const currentProverb = this.currentCalledProverb();

    // 2. Si no hay refrán extraído o la celda no tiene proverbio, retornamos false
    if (!currentProverb || !cell.proverb) {
      return false;
    }

    // 3. Comparamos estrictamente usando ===
    return cell.proverb.proverbText === currentProverb.proverbText;
  }


  toggleCell(cell: BingoCell): void {
    cell.marked = !cell.marked;
    this.checkWinningConditions();
  }

  checkWinningConditions(): void {
    // Comprobar Bingo (todas las casillas marcadas)
    const allMarked = this.board.every(row => row.every(cell => cell.marked));
    if (allMarked && !this.hasBingo) {
      this.hasBingo = true;
      this.statusMessage.set('🎉 ¡BINGO! ¡Has completado todo el cartón!');
      return;
    }

    // Comprobar Línea (cualquier fila o columna completa)
    if (!this.hasLine && !this.hasShown) {
      const rowComplete = this.board.some(row => row.every(cell => cell.marked));
      const colComplete = [0, 1, 2].some(colIdx => this.board.every(row => row[colIdx]?.marked));

      if (rowComplete || colComplete) {
        this.hasLine = true;
        this.hasShown = true;
        this.statusMessage.set('🌟 ¡LÍNEA! Has completado una línea.');
      }
    }
  }
}
