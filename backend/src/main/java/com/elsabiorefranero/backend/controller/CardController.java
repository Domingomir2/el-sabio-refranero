package com.elsabiorefranero.backend.controller;

import com.elsabiorefranero.backend.model.entity.Card;
import com.elsabiorefranero.backend.service.CardService;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/cards")
@CrossOrigin(origins = "http://localhost:4200", allowCredentials = "true")
public class CardController {

    private final CardService cardService;

    public CardController(CardService cardService) {
        this.cardService = cardService;
    }

    @GetMapping
    public ResponseEntity<List<Card>> getAllCards() {
        return ResponseEntity.ok(cardService.getAllCards());
    }

    @GetMapping("/type/{cardType}")
    public ResponseEntity<List<Card>> getCardsByType(@PathVariable String cardType) {
        return ResponseEntity.ok(cardService.getCardsByType(cardType));
    }
}