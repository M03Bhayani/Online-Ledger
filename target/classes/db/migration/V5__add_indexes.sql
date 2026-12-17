CREATE INDEX ledger_entries_account_id_timestamp_idx ON ledger_entries(account_id, created_at);
CREATE INDEX accounts_user_id_idx ON accounts(user_id);
CREATE INDEX transfers_from_account_idx ON transfers(from_account);
CREATE INDEX transfers_to_account_idx ON transfers(to_account);