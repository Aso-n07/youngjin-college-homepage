-- Supabase 프로젝트: uukxuogbnjtqhgpfrzvp (Aso-n07's Project)
-- 테스트 계정 비밀번호는 저장소에 두지 않습니다. 실행 시 <TEST_PASSWORD> 를 직접 입력하세요.

-- 1) 비밀번호 해시용 확장
create extension if not exists pgcrypto;

-- 2) 사용자 테이블 (비밀번호는 bcrypt 해시로 저장)
create table if not exists public.users (
  id uuid primary key default gen_random_uuid(),
  login_id text not null unique,
  password_hash text not null,
  name text not null,
  email text unique,
  created_at timestamptz not null default now()
);

-- 3) Supabase Auth 계정 (auth.users) 에 테스트 사용자 등록
insert into auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at,
  raw_app_meta_data, raw_user_meta_data, created_at, updated_at,
  confirmation_token, recovery_token, email_change, email_change_token_new)
select '00000000-0000-0000-0000-000000000000', gen_random_uuid(), 'authenticated', 'authenticated',
  'test@youngjin.ac.kr', crypt('<TEST_PASSWORD>', gen_salt('bf')), now(),
  '{"provider":"email","providers":["email"]}', '{"name":"테스트"}', now(), now(), '', '', '', ''
where not exists (select 1 from auth.users where email = 'test@youngjin.ac.kr');

-- 4) 테스트 계정 (users 테이블)
insert into public.users (login_id, password_hash, name, email)
values ('youngjin_test', crypt('<TEST_PASSWORD>', gen_salt('bf')), '테스트', 'test@youngjin.ac.kr')
on conflict (login_id) do nothing;
