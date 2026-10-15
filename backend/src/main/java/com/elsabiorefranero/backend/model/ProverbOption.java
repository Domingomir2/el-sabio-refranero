package com.elsabiorefranero.backend.model;

import com.elsabiorefranero.backend.model.entity.Proverb;
import com.fasterxml.jackson.annotation.JsonIgnore;
import jakarta.persistence.*;

@Entity
@Table(name = "proverb_option")
public class ProverbOption {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "option_text", nullable = false)
    private String optionText;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "proverb_id", nullable = false)
    @JsonIgnore
    private Proverb proverb;

    // Constructores, Getters y Setters
    public ProverbOption() {}

    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }
    public String getOptionText() { return optionText; }
    public void setOptionText(String optionText) { this.optionText = optionText; }
    public Proverb getProverb() { return proverb; }
    public void setProverb(Proverb proverb) { this.proverb = proverb; }
}