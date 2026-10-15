package com.elsabiorefranero.backend.service;

import com.elsabiorefranero.backend.model.entity.BingoBoard;
import com.elsabiorefranero.backend.repository.BingoBoardRepository;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class BingoBoardService {

    private final BingoBoardRepository bingoBoardRepository;

    public BingoBoardService(BingoBoardRepository bingoBoardRepository) {
        this.bingoBoardRepository = bingoBoardRepository;
    }

    public List<BingoBoard> getAllBoards() {
        return bingoBoardRepository.findAll();
    }

    public Optional<BingoBoard> getBoardById(Long id) {
        return bingoBoardRepository.findById(id);
    }

    public BingoBoard saveBoard(BingoBoard board) {
        return bingoBoardRepository.save(board);
    }
}