-- 로그인용 사용자 테이블
create table if not exists public.users (
  id text primary key,
  password text not null
);

-- 테스트 계정
insert into public.users (id, password)
values ('testuser', 'test1234')
on conflict (id) do nothing;
