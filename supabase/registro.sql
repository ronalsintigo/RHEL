-- Registro de estudiantes del Laboratorio RHEL.
-- Ejecutar una vez en Supabase: SQL Editor -> New query -> pegar -> Run.
-- La página solo puede guardar a través de la función lab_rhel_guardar;
-- nadie puede leer la tabla con la clave pública. Se consulta desde el panel de Supabase.

create table if not exists public.lab_rhel_registro (
  id          uuid primary key,
  nombre      text        not null check (char_length(nombre) between 2 and 60),
  progreso    smallint    not null default 0 check (progreso between 0 and 100),
  pasos       smallint    not null default 0 check (pasos between 0 and 100),
  labs        jsonb       not null default '[]'::jsonb,
  ultimo_lab  text,
  creado      timestamptz not null default now(),
  actualizado timestamptz not null default now()
);

alter table public.lab_rhel_registro enable row level security;
revoke all on table public.lab_rhel_registro from anon, authenticated;

create or replace function public.lab_rhel_guardar(
  p_id uuid, p_nombre text, p_progreso int, p_pasos int, p_labs jsonb, p_lab text
) returns void
language plpgsql
security definer
set search_path = ''
as $$
begin
  if p_id is null or p_nombre is null or char_length(btrim(p_nombre)) not between 2 and 60 then
    raise exception 'nombre inválido';
  end if;
  if jsonb_typeof(p_labs) <> 'array' or jsonb_array_length(p_labs) > 20 then
    raise exception 'labs inválido';
  end if;
  insert into public.lab_rhel_registro (id, nombre, progreso, pasos, labs, ultimo_lab)
  values (p_id, btrim(p_nombre), least(greatest(p_progreso, 0), 100),
          least(greatest(p_pasos, 0), 100), p_labs, left(p_lab, 60))
  on conflict (id) do update
    set nombre = excluded.nombre, progreso = excluded.progreso, pasos = excluded.pasos,
        labs = excluded.labs, ultimo_lab = excluded.ultimo_lab, actualizado = now();
end;
$$;

revoke execute on function public.lab_rhel_guardar(uuid, text, int, int, jsonb, text) from public;
grant execute on function public.lab_rhel_guardar(uuid, text, int, int, jsonb, text) to anon, authenticated;

-- Para ver quién usa el laboratorio (en el SQL Editor):
-- select nombre, progreso || '%' as avance, pasos, ultimo_lab, creado, actualizado
-- from public.lab_rhel_registro order by actualizado desc;
