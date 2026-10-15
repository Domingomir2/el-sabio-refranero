package com.elsabiorefranero.backend.dto;

import java.util.List;

public class ProverbChallengeDto {
    private String proverbText;
    private List<String> options;
    private String correctAnswer;

    public ProverbChallengeDto(String proverbText, List<String> options, String correctAnswer) {
        this.proverbText = proverbText;
        this.options = options;
        this.correctAnswer = correctAnswer;
    }

    // Getters y Setters
    public String getProverbText() {
        return proverbText;
    }

    public void setProverbText(String proverbText) {
        this.proverbText = proverbText;
    }

    public List<String> getOptions() {
        return options;
    }

    public void setOptions(List<String> options) {
        this.options = options;
    }

    public String getCorrectAnswer() {
        return correctAnswer;
    }

    public void setCorrectAnswer(String correctAnswer) {
        this.correctAnswer = correctAnswer;
    }
}