-- AKARRA influencer coupon attribution
-- Run once in Supabase SQL Editor.
ALTER TABLE public.coupons
  ADD COLUMN IF NOT EXISTS influencer_name TEXT;

ALTER TABLE public.orders
  ADD COLUMN IF NOT EXISTS coupon_code TEXT,
  ADD COLUMN IF NOT EXISTS coupon_influencer TEXT;

CREATE INDEX IF NOT EXISTS orders_coupon_code_created_at_idx
  ON public.orders (coupon_code, created_at DESC);

