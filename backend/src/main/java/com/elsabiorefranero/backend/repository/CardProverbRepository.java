package com.elsabiorefranero.backend.repository;

import com.elsabiorefranero.backend.model.entity.CardProverb;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface CardProverbRepository extends JpaRepository<CardProverb, Long> {
    List<CardProverb> findByCardId(Long cardId);
}