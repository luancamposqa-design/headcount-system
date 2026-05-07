-- EXECUTE ESTE ARQUIVO NO SUPABASE SQL EDITOR
create extension if not exists "pgcrypto";

create table if not exists usuarios (
    id uuid primary key default gen_random_uuid(),
    nome text not null,
    email text unique not null,
    senha text,
    perfil text not null default 'USER',
    status boolean default true,
    criado_em timestamp default now()
);

create table if not exists importacoes (
    id uuid primary key default gen_random_uuid(),
    competencia text not null,
    tipo_arquivo text not null,
    nome_arquivo text,
    importado_por text,
    data_importacao timestamp default now()
);

create table if not exists headcount (
    id uuid primary key default gen_random_uuid(),
    competencia text not null,
    matricula text not null,
    nome text,
    sexo text,
    data_admissao text,
    projeto text,
    departamento text,
    centro_custo text,
    cargo text,
    funcao text,
    mao_obra text,
    turno text,
    status_funcionario text,
    origem text,
    criado_em timestamp default now()
);

create table if not exists movimentacoes (
    id uuid primary key default gen_random_uuid(),
    competencia_anterior text,
    competencia_atual text,
    matricula text,
    nome text,
    tipo_movimento text,
    projeto_anterior text,
    projeto_atual text,
    departamento_anterior text,
    departamento_atual text,
    criado_em timestamp default now()
);

create table if not exists logs_sistema (
    id uuid primary key default gen_random_uuid(),
    usuario text,
    acao text,
    detalhes text,
    criado_em timestamp default now()
);

create table if not exists projetos (
    id uuid primary key default gen_random_uuid(),
    nome text not null unique
);

create table if not exists departamentos (
    id uuid primary key default gen_random_uuid(),
    nome text not null unique
);

grant usage on schema public to anon, authenticated;
grant select, insert, update, delete on table usuarios to anon, authenticated;
grant select, insert, update, delete on table importacoes to anon, authenticated;
grant select, insert, update, delete on table headcount to anon, authenticated;
grant select, insert, update, delete on table movimentacoes to anon, authenticated;
grant select, insert, update, delete on table logs_sistema to anon, authenticated;
grant select, insert, update, delete on table projetos to anon, authenticated;
grant select, insert, update, delete on table departamentos to anon, authenticated;

alter table usuarios enable row level security;
alter table importacoes enable row level security;
alter table headcount enable row level security;
alter table movimentacoes enable row level security;
alter table logs_sistema enable row level security;
alter table projetos enable row level security;
alter table departamentos enable row level security;

drop policy if exists "dev usuarios" on usuarios;
drop policy if exists "dev importacoes" on importacoes;
drop policy if exists "dev headcount" on headcount;
drop policy if exists "dev movimentacoes" on movimentacoes;
drop policy if exists "dev logs" on logs_sistema;
drop policy if exists "dev projetos" on projetos;
drop policy if exists "dev departamentos" on departamentos;

create policy "dev usuarios" on usuarios for all to anon, authenticated using (true) with check (true);
create policy "dev importacoes" on importacoes for all to anon, authenticated using (true) with check (true);
create policy "dev headcount" on headcount for all to anon, authenticated using (true) with check (true);
create policy "dev movimentacoes" on movimentacoes for all to anon, authenticated using (true) with check (true);
create policy "dev logs" on logs_sistema for all to anon, authenticated using (true) with check (true);
create policy "dev projetos" on projetos for all to anon, authenticated using (true) with check (true);
create policy "dev departamentos" on departamentos for all to anon, authenticated using (true) with check (true);
