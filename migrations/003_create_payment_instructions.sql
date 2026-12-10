CREATE TABLE payment_instructions (
    payment_id uuid PRIMARY KEY,
    sender_account_id uuid NOT NULL REFERENCES accounts (id),
    recipient_account_id uuid NOT NULL REFERENCES accounts (id),
    amount_paise bigint NOT NULL CHECK (amount_paise > 0),
    status text NOT NULL DEFAULT 'RECEIVED'
        CHECK (status IN ('RECEIVED', 'SETTLED', 'REJECTED')),
    received_at timestamptz NOT NULL DEFAULT now(),
    CHECK (sender_account_id <> recipient_account_id)
);