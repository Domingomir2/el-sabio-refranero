package com.elsabiorefranero.backend.repository;

import com.elsabiorefranero.backend.model.entity.BingoBoardProverb;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface BingoBoardProverbRepository extends JpaRepository<BingoBoardProverb, Long> {
    List<BingoBoardProverb> findByBingoBoardId(Long boardId);
}