package com.elsabiorefranero.backend.model.entity;

import jakarta.persistence.*;
//import jakarta.validation.constraints.NotNull;
//import java.time.LocalDateTime;

@Entity
@Table(name = "bingo_board")
public class BingoBoard {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    //@NotNull(message = "El número de tablero no puede ser nulo")
    //@Column(name = "board_number", nullable = false)
    //private Integer boardNumber;

    //@Column(name = "created_at", updatable = false)
    //private final LocalDateTime createdAt = LocalDateTime.now();

    public BingoBoard() {}

    //public BingoBoard(Integer boardNumber) {
    //    this.boardNumber = boardNumber;
    //}

    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }
}