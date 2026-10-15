package com.elsabiorefranero.backend.controller;

import com.elsabiorefranero.backend.dto.ProverbChallengeDto;
import com.elsabiorefranero.backend.service.ProverbService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/proverbs")
@CrossOrigin(origins = "http://localhost:4200", allowCredentials = "true")
public class ProverbController {

    @Autowired
    private ProverbService proverbService;

    @GetMapping("/random-challenge")
    public ResponseEntity<ProverbChallengeDto> getRandomChallenge() {
        ProverbChallengeDto challenge = proverbService.getRandomChallenge();
        return ResponseEntity.ok(challenge);
    }

    // Nuevo endpoint para generar las palabras/refranes aleatorios del cartón de bingo
    @GetMapping("/random")
    public ResponseEntity<List<ProverbChallengeDto>> getRandomProverbs(@RequestParam(defaultValue = "9") int limit) {
        List<ProverbChallengeDto> proverbs = proverbService.getRandomProverbs(limit);
        return ResponseEntity.ok(proverbs);
    }
}