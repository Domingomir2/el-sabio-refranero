# Data Model

## Existing entities
- `proverb`: `id`, `text`, `correct_answer`, `series_type`.
- `proverb_option`: `id`, `proverb_id`, `option_text`; 3 options per seeded proverb where practical.
- `card`: `card_number`, `card_type`, `category`.
- `card_proverb`: ordered `proverb_position` relation to a card.
- `bingo_board`: `board_number`, `series_type`.
- `bingo_board_proverb`: relation to `proverb` plus `ball_number` 1–90.

## Relationships
- `proverb` one-to-many `proverb_option`.
- `card` many-to-many `proverb` through `card_proverb`.
- `bingo_board` many-to-many `proverb` through `bingo_board_proverb`.

## Seed evidence
- Flyway migration V2 seeds 180 unique numbered proverbs (IDs 1–180), with 90 `SERIE_1` and 90 `SERIE_2` rows.
- V2 seeds 540 option rows; exactly three options are related to every seeded proverb.
- Source mismatch at proverb ID 41: main text has `A donde va the gente.` and the option row uses `A donde va la gente.`.
- Option rows use complete answer text and distractors.
- V7 creates `proverb` and `proverb_option` with `BIGSERIAL`, but root `schema.sql` represents the broader card/bingo model.
