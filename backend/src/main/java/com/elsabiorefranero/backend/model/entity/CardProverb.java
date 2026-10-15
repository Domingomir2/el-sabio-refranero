package com.elsabiorefranero.backend.model.entity;

import jakarta.persistence.*;

@Entity
@Table(name = "card_proverb")
public class CardProverb {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "card_id", nullable = false)
    private Card card;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "proverb_id", nullable = false)
    private Proverb proverb;

    public CardProverb() {}

    public CardProverb(Card card, Proverb proverb) {
        this.card = card;
        this.proverb = proverb;
    }

    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public Card getCard() { return card; }
    public void setCard(Card card) { this.card = card; }

    public Proverb getProverb() { return proverb; }
    public void setProverb(Proverb proverb) { this.proverb = proverb; }
}