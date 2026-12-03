-- AKARRA influencer coupon attribution
-- Run once in Supabase SQL Editor.
ALTER TABLE public.coupons
  ADD COLUMN IF NOT EXISTS influencer_name TEXT;

ALTER TABLE public.orders
  ADD COLUMN IF NOT EXISTS coupon_code TEXT,
  ADD COLUMN IF NOT EXISTS coupon_influencer TEXT;

CREATE INDEX IF NOT EXISTS orders_coupon_code_created_at_idx
  ON public.orders (coupon_code, created_at DESC);

-- Separate public and influencer coupon attribution and discount amounts.
ALTER TABLE public.orders
  ADD COLUMN IF NOT EXISTS public_coupon_code TEXT,
  ADD COLUMN IF NOT EXISTS influencer_coupon_code TEXT,
  ADD COLUMN IF NOT EXISTS public_coupon_discount NUMERIC(10,2) NOT NULL DEFAULT 0,
  ADD COLUMN IF NOT EXISTS influencer_coupon_discount NUMERIC(10,2) NOT NULL DEFAULT 0;

CREATE INDEX IF NOT EXISTS orders_influencer_coupon_created_at_idx
  ON public.orders (influencer_coupon_code, created_at DESC);
