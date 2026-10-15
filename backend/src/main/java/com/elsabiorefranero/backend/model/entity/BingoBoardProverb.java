package com.elsabiorefranero.backend.model.entity;

import jakarta.persistence.*;

@Entity
@Table(name = "bingo_board_proverb")
public class BingoBoardProverb {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "bingo_board_id", referencedColumnName = "id", columnDefinition = "bigint")
    private BingoBoard bingoBoard;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "proverb_id", referencedColumnName = "id")
    private Proverb proverb;

    public BingoBoardProverb() {}

    public BingoBoardProverb(BingoBoard bingoBoard, Proverb proverb) {
        this.bingoBoard = bingoBoard;
        this.proverb = proverb;
    }

    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public BingoBoard getBingoBoard() { return bingoBoard; }
    public void setBingoBoard(BingoBoard bingoBoard) { this.bingoBoard = bingoBoard; }

    public Proverb getProverb() { return proverb; }
    public void setProverb(Proverb proverb) { this.proverb = proverb; }
}