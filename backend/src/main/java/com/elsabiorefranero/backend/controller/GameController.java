package com.elsabiorefranero.backend.controller;

import com.elsabiorefranero.backend.service.GameSessionService;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.Map;
import java.util.Random;

@RestController
@RequestMapping("/api/game")
@CrossOrigin(origins = "http://localhost:4200", allowCredentials = "true")
public class GameController {

    private final GameSessionService gameSessionService;
    private final Random random = new Random();

    public GameController(GameSessionService gameSessionService) {
        this.gameSessionService = gameSessionService;
    }

    // Endpoint para simular la tirada de dados y calcular el movimiento
    @PostMapping("/roll-dice")
    public ResponseEntity<Map<String, Object>> rollDice(@RequestBody Map<String, Integer> request) {
        int currentPosition = request.getOrDefault("currentPosition", 0);

        // Simular tirada de un dado (1 al 6)
        int diceRoll = random.nextInt(6) + 1;
        int newPosition = currentPosition + diceRoll;

        // Evaluar si cae en una casilla especial
        String specialEvent = gameSessionService.evaluateSpecialSquare(newPosition);

        return ResponseEntity.ok(Map.of(
                "diceRoll", diceRoll,
                "previousPosition", currentPosition,
                "newPosition", newPosition,
                "message", specialEvent
        ));
    }
}