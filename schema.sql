-- =========================================================================
-- 1. TABLA DE REFRANES (`proverb`)
-- =========================================================================
CREATE TABLE proverb (
    id SERIAL PRIMARY KEY,
    full_text VARCHAR(500) NOT NULL,          -- Texto completo del refrán (ej: "A caballo regalado no le mires el diente")
    hidden_word VARCHAR(100) NOT NULL,        -- Palabra clave que falta y hay que completar (ej: "DIENTE")
    series_type VARCHAR(50) NOT NULL,         -- 'SERIE_1', 'SERIE_2', 'GENERAL', 'MAYORES'
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =========================================================================
-- 2. TABLA DE OPCIONES DE RESPUESTA (`proverb_option`)
-- Opciones múltiples para completar el refrán (ayuda visual)
-- =========================================================================
CREATE TABLE proverb_option (
    id SERIAL PRIMARY KEY,
    proverb_id INT NOT NULL,
    option_text VARCHAR(100) NOT NULL,        -- Texto de la opción (ej: "DIENTE", "PATAS", "OJOS")
    is_correct BOOLEAN NOT NULL DEFAULT FALSE, -- Indica si es la respuesta correcta
    CONSTRAINT fk_proverb_option FOREIGN KEY (proverb_id) REFERENCES proverb(id) ON DELETE CASCADE
);

-- =========================================================================
-- 3. TABLA DE TARJETAS (`card`)
-- Tarjetas del Sabio Refranero o de los Bingos con palabras
-- =========================================================================
CREATE TABLE card (
    id SERIAL PRIMARY KEY,
    card_number INT NOT NULL,                 -- Número de tarjeta (ej: Tarjeta 1-S, Tarjeta 1 - BINGO 1)
    card_type VARCHAR(50) NOT NULL,           -- 'SABIO_REFRANERO', 'BINGO_PALABRAS'
    category VARCHAR(50) NOT NULL,            -- 'MAYORES', 'GENERAL', 'BINGO_1', 'BINGO_2', 'BINGO_3'
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =========================================================================
-- 4. TABLA INTERMEDIA: Relación Tarjeta <-> Refranes (`card_proverb`)
-- Cada tarjeta contiene típicamente 5 refranes ordenados
-- =========================================================================
CREATE TABLE card_proverb (
    id SERIAL PRIMARY KEY,
    card_id INT NOT NULL,
    proverb_id INT NOT NULL,
    proverb_position INT NOT NULL,            -- Posición del refrán en la tarjeta (1 al 5)
    CONSTRAINT fk_card FOREIGN KEY (card_id) REFERENCES card(id) ON DELETE CASCADE,
    CONSTRAINT fk_proverb FOREIGN KEY (proverb_id) REFERENCES proverb(id) ON DELETE CASCADE
);

-- =========================================================================
-- 5. TABLA DE CARTONES DE BINGO GENERAL (`bingo_board`)
-- Cartones de 6 refranes mapeados a las 90 bolas del bingo
-- =========================================================================
CREATE TABLE bingo_board (
    id SERIAL PRIMARY KEY,
    board_number INT NOT NULL,                -- Número de cartón (ej: Cartón 1 - Serie 1)
    series_type VARCHAR(50) NOT NULL,         -- 'SERIE_1', 'SERIE_2'
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =========================================================================
-- 6. TABLA INTERMEDIA: Cartón <-> Refranes del Bingo (`bingo_board_proverb`)
-- Relaciona el cartón con los 6 refranes y su número de bola asignado (1 al 90)
-- =========================================================================
CREATE TABLE bingo_board_proverb (
    id SERIAL PRIMARY KEY,
    bingo_board_id INT NOT NULL,
    proverb_id INT NOT NULL,
    ball_number INT NOT NULL CHECK (ball_number BETWEEN 1 AND 90), -- Número de la bola de bingo asociado
    CONSTRAINT fk_bingo_board FOREIGN KEY (bingo_board_id) REFERENCES bingo_board(id) ON DELETE CASCADE,
    CONSTRAINT fk_bingo_proverb FOREIGN KEY (proverb_id) REFERENCES proverb(id) ON DELETE CASCADE
);