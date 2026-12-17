CREATE TABLE accounts (
  id          UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id     UUID NOT NULL REFERENCES users(id),
  currency   char(3) NOT NULL CHECK (currency ~ '^[A-Z]{3}$'),
  status    varchar(20) NOT NULL CHECK (status IN ('ACTIVE','FROZEN','CLOSED')),
  balance   DECIMAL(19, 4) NOT NULL DEFAULT 0.00 CHECK (balance >=0),
  version   BIGINT NOT NULL DEFAULT 0,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);