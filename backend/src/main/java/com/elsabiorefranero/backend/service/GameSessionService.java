package com.elsabiorefranero.backend.service;

import org.springframework.stereotype.Service;

@Service
public class GameSessionService {

    // Evaluar la regla de una casilla especial en el tablero tipo Oca
    public String evaluateSpecialSquare(int position) {
        switch (position) {
             case 5:
                 case 10:
                 case 15:
                return "¡De refrán en refrán y tiro porque me toca! Avanza casillas extra.";
             case 12:
                return "¡Pozo! Pierdes un turno intentando recordar el refrán oculto.";
             case 18:
                return "¡Laberinto! Retrocedes 3 casillas por confundir el significado.";
             case 25:
                return "¡La Muerte! Vuelves a la casilla de salida.";
            default:
                return "Casilla normal. Continúa jugando.";
        }
    }
}