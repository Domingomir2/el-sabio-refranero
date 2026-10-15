package com.elsabiorefranero.backend.service;

import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.*;

class GameSessionServiceTest {

    private GameSessionService gameSessionService;

    @BeforeEach
    void setUp() {
        gameSessionService = new GameSessionService();
    }

    @Test
    void testEvaluateSpecialSquareOca() {
        String message = gameSessionService.evaluateSpecialSquare(5);
        assertTrue(message.contains("Avanza casillas extra"));
    }

    @Test
    void testEvaluateSpecialSquareWell() {
        String message = gameSessionService.evaluateSpecialSquare(12);
        assertTrue(message.contains("Pozo"));
    }

    @Test
    void testEvaluateSpecialSquareNormal() {
        String message = gameSessionService.evaluateSpecialSquare(7);
        assertTrue(message.contains("Casilla normal"));
    }
}