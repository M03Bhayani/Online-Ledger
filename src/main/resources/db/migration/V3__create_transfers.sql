CREATE TABLE transfers(
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    idempotency_key varchar(100) NOT NULL UNIQUE,
    from_account UUID NOT NULL REFERENCES accounts(id),
    to_account UUID NOT NULL REFERENCES accounts(id),
    amount DECIMAL(19, 4) NOT NULL CHECK (amount > 0),
    status varchar(20) NOT NULL CHECK (status IN ('PENDING','COMPLETED','FAILED')),
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT chk_self_transfer CHECK (from_account <> to_account)
);