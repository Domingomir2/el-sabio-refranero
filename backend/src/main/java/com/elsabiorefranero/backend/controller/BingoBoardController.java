package com.elsabiorefranero.backend.controller;

import com.elsabiorefranero.backend.model.entity.BingoBoard;
import com.elsabiorefranero.backend.service.BingoBoardService;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/bingo-boards")
@CrossOrigin(origins = "http://localhost:4200", allowCredentials = "true")
public class BingoBoardController {

    private final BingoBoardService bingoBoardService;

    public BingoBoardController(BingoBoardService bingoBoardService) {
        this.bingoBoardService = bingoBoardService;
    }

    @GetMapping
    public ResponseEntity<List<BingoBoard>> getAllBoards() {
        return ResponseEntity.ok(bingoBoardService.getAllBoards());
    }

    @GetMapping("/{id}")
    public ResponseEntity<BingoBoard> getBoardById(@PathVariable Long id) {
        return bingoBoardService.getBoardById(id)
                .map(ResponseEntity::ok)
                .orElse(ResponseEntity.notFound().build());
    }
}