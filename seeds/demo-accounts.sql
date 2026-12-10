INSERT INTO accounts (handle, display_name, balance_paise)
VALUES
    ('alice@mesh', 'Alice', 10000),
    ('bob@mesh', 'Bob', 0)
ON CONFLICT (handle) DO NOTHING;