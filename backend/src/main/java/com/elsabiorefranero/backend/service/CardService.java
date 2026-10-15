package com.elsabiorefranero.backend.service;

import com.elsabiorefranero.backend.model.entity.Card;
import com.elsabiorefranero.backend.repository.CardRepository;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class CardService {

    private final CardRepository cardRepository;

    public CardService(CardRepository cardRepository) {
        this.cardRepository = cardRepository;
    }

    public List<Card> getAllCards() {
        return cardRepository.findAll();
    }

    public Optional<Card> getCardById(Long id) {
        return cardRepository.findById(id);
    }

    public List<Card> getCardsByType(String cardType) {
        return cardRepository.findByCardType(cardType);
    }

    public Card saveCard(Card card) {
        return cardRepository.save(card);
    }
}