CREATE TABLE IF NOT EXISTS proverb (
                                       id BIGSERIAL PRIMARY KEY,
                                       text VARCHAR(255) NOT NULL,
    correct_answer VARCHAR(255) NOT NULL,
    series_type VARCHAR(50) NOT NULL
    );

CREATE TABLE IF NOT EXISTS proverb_option (
                                              id BIGSERIAL PRIMARY KEY,
                                              proverb_id BIGINT NOT NULL,
                                              option_text VARCHAR(255) NOT NULL,
    CONSTRAINT fk_proverb FOREIGN KEY (proverb_id) REFERENCES proverb(id) ON DELETE CASCADE
    );