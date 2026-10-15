package com.elsabiorefranero.backend.service;

import com.elsabiorefranero.backend.model.entity.Proverb;
import com.elsabiorefranero.backend.repository.ProverbRepository;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.MockitoAnnotations;

import java.util.Arrays;
import java.util.List;
import java.util.Optional;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.Mockito.*;

class ProverbServiceTest {

    @Mock
    private ProverbRepository proverbRepository;

    @InjectMocks
    private ProverbService proverbService;

    @BeforeEach
    void setUp() {
        MockitoAnnotations.openMocks(this);
    }

    @Test
    void testGetAllProverbs() {
        Proverb p1 = new Proverb();
        p1.setId(1L);
        p1.setFullText("A quien madruga, Dios ayuda");

        when(proverbRepository.findAll()).thenReturn(Arrays.asList(p1));

        List<Proverb> proverbs = proverbService.getAllProverbs();

        assertNotNull(proverbs);
        assertEquals(1, proverbs.size());
        assertEquals("A quien madruga, Dios ayuda", proverbs.get(0).getFullText());
        verify(proverbRepository, times(1)).findAll();
    }

    @Test
    void testGetProverbById() {
        Proverb p1 = new Proverb();
        p1.setId(1L);
        p1.setFullText("Más vale pájaro en mano que ciento volando");

        when(proverbRepository.findById(1L)).thenReturn(Optional.of(p1));

        Optional<Proverb> result = proverbService.getProverbById(1L);

        assertTrue(result.isPresent());
        assertEquals("Más vale pájaro en mano que ciento volando", result.get().getFullText());
        verify(proverbRepository, times(1)).findById(1L);
    }
}