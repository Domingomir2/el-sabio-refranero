package com.elsabiorefranero.backend.repository;

import com.elsabiorefranero.backend.model.entity.Proverb;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface ProverbRepository extends JpaRepository<Proverb, Long> {

    // Filtrar refranes por tipo de serie (ej: 'SERIE_1', 'SERIE_2', 'GENERAL')
    List<Proverb> findBySeriesType(String seriesType);

    // Consulta nativa optimizada para PostgreSQL para obtener refranes aleatorios por serie
    @Query(value = "SELECT * FROM proverb WHERE series_type = :seriesType ORDER BY RANDOM() LIMIT :limit", nativeQuery = true)
    List<Proverb> findRandomProverbsBySeries(@Param("seriesType") String seriesType, @Param("limit") int limit);

    // Consulta nativa general para obtener refranes aleatorios de todo el catálogo
    @Query(value = "SELECT * FROM proverb ORDER BY RANDOM() LIMIT :limit", nativeQuery = true)
    List<Proverb> findRandomProverbs(@Param("limit") int limit);
}