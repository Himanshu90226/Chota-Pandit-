-- AKARRA festival popup display modes
-- Run this migration once in the Supabase SQL Editor before using the new Admin controls.
alter table public.offers
  add column if not exists popup_mode text not null default 'details',
  add column if not exists popup_show_heading boolean not null default true,
  add column if not exists popup_show_subheading boolean not null default true,
  add column if not exists popup_show_discount boolean not null default true,
  add column if not exists popup_show_countdown boolean not null default true,
  add column if not exists popup_show_cta boolean not null default true;

alter table public.offers
  drop constraint if exists offers_popup_mode_check;

alter table public.offers
  add constraint offers_popup_mode_check
  check (popup_mode in ('image_only', 'details'));
