CREATE TABLE accounts (
    id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    handle text NOT NULL UNIQUE,
    display_name text NOT NULL,
    balance_paise bigint NOT NULL DEFAULT 0 CHECK (balance_paise > 0),
    created_at timestamptz NOT NULL DEFAULT now()
);