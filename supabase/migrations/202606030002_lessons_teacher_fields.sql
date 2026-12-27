-- Keep lesson editor fields aligned across the teacher and student applications.
alter table public.lessons
  add column if not exists duration_minutes integer not null default 30,
  add column if not exists is_preview boolean not null default false,
  add column if not exists is_published boolean not null default true;

-- Video is optional because the lesson editor supports text-only lessons.
alter table public.lessons alter column video_url drop not null;

do $$
begin
  if not exists (
    select 1 from pg_constraint
    where conname = 'lessons_duration_minutes_positive'
      and conrelid = 'public.lessons'::regclass
  ) then
    alter table public.lessons
      add constraint lessons_duration_minutes_positive
      check (duration_minutes > 0) not valid;
  end if;
end
$$;

alter table public.lessons validate constraint lessons_duration_minutes_positive;
