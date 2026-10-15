package com.elsabiorefranero.backend.repository;

import com.elsabiorefranero.backend.model.entity.Card;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface CardRepository extends JpaRepository<Card, Long> {

    // Buscar tarjetas filtrando por tipo (ej: 'SABIO_REFRANERO', 'BINGO')
    List<Card> findByCardType(String cardType);

    // Buscar tarjetas filtrando por categoría
    List<Card> findByCategory(String category);
}