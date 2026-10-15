package com.elsabiorefranero.backend.model.entity;

import jakarta.persistence.*;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;
import java.time.LocalDateTime;

@Entity
@Table(name = "card")
public class Card {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @NotNull(message = "El número de tarjeta no puede ser nulo")
    @Column(name = "card_number", nullable = false)
    private Integer cardNumber;

    @NotBlank(message = "El tipo de tarjeta no puede estar vacío")
    @Size(max = 50, message = "El tipo de tarjeta no puede superar los 50 caracteres")
    @Column(name = "card_type", nullable = false, length = 50)
    private String cardType;

    @NotBlank(message = "La categoría no puede estar vacía")
    @Size(max = 50, message = "La categoría no puede superar los 50 caracteres")
    @Column(name = "category", nullable = false, length = 50)
    private String category;

    @Column(name = "created_at", updatable = false)
    private LocalDateTime createdAt = LocalDateTime.now();

    // Constructor vacío requerido por JPA
    public Card() {}

    // Constructor con parámetros
    public Card(Integer cardNumber, String cardType, String category) {
        this.cardNumber = cardNumber;
        this.cardType = cardType;
        this.category = category;
    }

    // Getters y Setters
    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public Integer getCardNumber() {
        return cardNumber;
    }

    public void setCardNumber(Integer cardNumber) {
        this.cardNumber = cardNumber;
    }

    public String getCardType() {
        return cardType;
    }

    public void setCardType(String cardType) {
        this.cardType = cardType;
    }

    public String getCategory() {
        return category;
    }

    public void setCategory(String category) {
        this.category = category;
    }

    public LocalDateTime getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(LocalDateTime createdAt) {
        this.createdAt = createdAt;
    }
}