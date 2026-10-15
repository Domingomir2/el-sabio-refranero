ALTER TABLE card_proverb ALTER COLUMN card_id TYPE BIGINT;

-- Por si acaso la columna proverb_id de esta misma tabla también está como int4, puedes incluirla de una vez:
ALTER TABLE card_proverb ALTER COLUMN proverb_id TYPE BIGINT;