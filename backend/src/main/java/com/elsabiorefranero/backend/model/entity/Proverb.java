package com.elsabiorefranero.backend.model.entity;

import com.elsabiorefranero.backend.model.ProverbOption;
import jakarta.persistence.*;
import java.util.List;

@Entity
@Table(name = "proverb")
public class Proverb {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false)
    private String text;

    @Column(name="series_type" ,nullable = false)
    private String seriesType;

    @Column(name = "correct_answer", nullable = false)
    private String correctAnswer;

    @OneToMany(mappedBy = "proverb", cascade = CascadeType.ALL, fetch = FetchType.EAGER)
    private List<ProverbOption> options;

    // Constructores, Getters y Setters
    public Proverb() {}

    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }
    public String getText() { return text; }
    public void setText(String text) { this.text = text; }
    public String getCorrectAnswer() { return correctAnswer; }
    public void setCorrectAnswer(String correctAnswer) { this.correctAnswer = correctAnswer; }
    public List<ProverbOption> getOptions() { return options; }
    public void setOptions(List<ProverbOption> options) { this.options = options; }
    public String getSeriesType() {
        return seriesType;
    }

    public void setSeriesType(String seriesType) {
        this.seriesType = seriesType;
    }
}
