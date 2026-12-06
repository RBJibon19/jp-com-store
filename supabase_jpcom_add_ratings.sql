-- JP.com: add optional star ratings to existing product comments
-- Run once in Supabase SQL Editor. Existing comments are preserved.

alter table public.product_comments
add column if not exists rating smallint;

do $$
begin
  if not exists (
    select 1
    from pg_constraint
    where conname = 'product_comments_rating_check'
      and conrelid = 'public.product_comments'::regclass
  ) then
    alter table public.product_comments
    add constraint product_comments_rating_check
    check (rating is null or rating between 1 and 5);
  end if;
end
$$;
