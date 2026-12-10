ALTER TABLE accounts
    DROP CONSTRAINT accounts_balance_paise_check,
    ADD CONSTRAINT accounts_balance_paise_check CHECK (balance_paise >= 0);