package com.elsabiorefranero.backend.service;

import com.elsabiorefranero.backend.dto.ProverbChallengeDto;
import com.elsabiorefranero.backend.model.entity.Proverb;
import com.elsabiorefranero.backend.model.ProverbOption;
import com.elsabiorefranero.backend.repository.ProverbRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.Collections;
import java.util.List;
import java.util.Random;
import java.util.stream.Collectors;

@Service
public class ProverbService {

    @Autowired
    private ProverbRepository proverbRepository;

    public ProverbChallengeDto getRandomChallenge() {
        List<Proverb> allProverbs = proverbRepository.findAll();
        if (allProverbs.isEmpty()) {
            return new ProverbChallengeDto("Más vale pájaro en mano...", List.of("que ciento volando"), "que ciento volando");
        }

        Proverb randomProverb = allProverbs.get(new Random().nextInt(allProverbs.size()));

        // Extraer los textos de las opciones asociadas en la tabla proverb_option
        List<String> options = randomProverb.getOptions().stream()
                .map(ProverbOption::getOptionText)
                .collect(Collectors.toList());

        // Mezclar las opciones para que el orden sea aleatorio en cada reto
        Collections.shuffle(options);

        return new ProverbChallengeDto(
                randomProverb.getText(),
                options,
                randomProverb.getCorrectAnswer()
        );
    }
    public List<ProverbChallengeDto> getRandomProverbs(int limit) {
        List<Proverb> allProverbs = proverbRepository.findAll();
        Collections.shuffle(allProverbs);

        return allProverbs.stream()
                .limit(limit)
                .map(proverb -> {
                    List<String> options = proverb.getOptions().stream()
                            .map(ProverbOption::getOptionText)
                            .collect(Collectors.toList());
                    return new ProverbChallengeDto(proverb.getText(), options, proverb.getCorrectAnswer());
                })
                .collect(Collectors.toList());
    }
}