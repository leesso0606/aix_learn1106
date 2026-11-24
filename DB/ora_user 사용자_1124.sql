--drop table board2;
--drop table board3;

create table board2 as select * from board;

select * from mem;
-- 자식 레코드가 있어서 삭제가 안됨
delete mem where id='bbb';
insert into mem values(
'aabbcc','1111','홍홍홍','여자',sysdate,null,20
);
commit;
delete mem where id='aabbcc'; -- 삭제 가능.

-- fk가 삭제 후 pk 삭제 가능
alter table board drop constraint board_fk_id;
alter table mem drop constraint mem_pk_id primary key (id);

-- fk 가 삭제가 되면, 아이디를 삭제해도, board에 bbb라는 아이디가 존재.
-- on delete cascade : 부모 데이터 삭제시, 자식 데이터 모두 삭제
-- on delete set null : 부모 데이터 삭제 시, 자식 데이터는 null
-- mem aaa 아이디를 삭제하면 board에 있는 aaa 컬럼을 모두 삭제함
alter table mem add constraint mem_pk_id primary key(id);

alter table board add constraint boardmem_fk_id foreign key (id)
references mem (id) on delete cascade;
-- mem 에서 id aaa 삭제하니 board에서 aaa 게시글이 없어짐
delete mem where id='aaa';
select id from board;

--------------------------------------------------------

-- 컬럼의 속성, 제약조건 수정
alter table board modify id varchar2(50) null;

alter table board drop constraint boardmem_fk_id;

alter table board add constraint boardmem_fk_id foreign key (id)
references mem (id) on delete set null;

-- mem에서 ccc를 삭제하니 board에서 ccc 게시글의 id는 null값이 됨.
delete mem where id='ccc';
select * from mem;
select * from board;

insert into mem values(
'aabbcc','1111','홍홍홍','여자',sysdate,null,20
);
commit;


---------------------------------------------

drop table board;

create table board as select * from board2;

alter table board modify id varchar2(50) null;

drop table mem;

create table mem as select * from member;

alter table mem modify pw null;
alter table mem modify name null;

select * from mem;
select * from board;

update mem set id='aaa' where id='Channa';
update mem set id='bbb' where id='Tremain';
update mem set id='ccc' where id='Lulu';
update mem set id='ddd' where id='Sawyer';
update mem set id='eee' where id='Dasya';
commit;

-- 제약 조건 : pk, fk, not null, check, unique
-- mem 에 pk - 추가 add
alter table mem add constraint mem_pk_id primary key (id);
-- mem 에 check 제약조건 변경 : 남자 또는 여자라고 입력해야 저장가능
alter table mem modify gender check (gender in ('남자','여자'));

select * from mem;
-- check 제약조건은 해당 체크 내용으로만 입력이 가능 (여성 불가능)
insert into mem values(
'fff','1111','홍길순','길순수','010-111-1111','여자','게임',sysdate
);
commit;

-- fk등록 :add
-- 부모키를 삭제하려면, 자식의 모든 아이디를 삭제해야 부모키를 삭제할 수 있음
-- on delete restricted : 기본값
-- on delete cascade : 부모 데이터 삭제시, 자식 데이터 모두 삭제
-- on delete set null : 부모 데이터 삭제 시, 자식 데이터는 null
alter table board add constraint boardmem_fk_id foreign key (id)
references mem (id);


-- 부모 aaa를 삭제하려면, 자식의 aaa와 연관된 모든 것을 삭제해야 함.
delete mem where id='aaa'; -- 안됨.

delete board where id='aaa';
delete mem where id='aaa'; -- 가능.
delete mem where id='bbb'; -- 불가능
commit;

-- on delete cascade : 부모데이터 삭제시, 자식데이터 모두 삭제
-- board 테이블의 포리즌 키 삭제.
alter table board drop constraint boardmem_fk_id;
-- board 테이블 포리즌 키 재설정
alter table board add constraint boardmem_fk_id foreign key (id)
references mem (id) on delete cascade;

select * from mem;
delete mem where id='bbb';
select * from mem; -- bbb 삭제됨
select * from board; -- id 가 bbb인 게시글 삭제됨



-- on delete set null : 부모데이터 삭제시, 자식데이터는 null
-- board 테이블의 포리즌 키 삭제.
alter table board drop constraint boardmem_fk_id;
-- board 테이블 포리즌 키 재설정
alter table board add constraint boardmem_fk_id foreign key (id)
references mem (id) on delete set null;

select * from mem;
delete mem where id='ccc';
select * from mem; -- ccc 삭제됨
select * from board; -- id 가 ccc인 게시글 id가 null됨


----------------------------------------------------
-----------------------------------------------------
-- board,mem 테이블 생성
-- mem - id:pk, gender : check

-- board - id:fk, on delete
-- on delete restricted : 기본값
-- on delete cascade : 부모 삭제시, 자식 모두 삭제
-- on delete set null : 부모 삭제시, 자식 모두 null로 대체

--1.
create table board as select * from board2;
create table mem as select * from member;

--2.
select * from mem;
select * from board;
update mem set id='aaa' where id='Channa';
update mem set id='bbb' where id='Tremain';
update mem set id='ccc' where id='Lulu';
update mem set id='ddd' where id='Sawyer';
update mem set id='eee' where id='Dasya';
commit;

--3. 제약조건 걸기
alter table mem add constraint mem_pk_id primary key (id);
alter table mem modify gender check (gender in ('남자','여자'));

select * from mem;
-- check 제약조건은 해당 체크 내용으로만 입력이 가능 (여성 불가능)
insert into mem values(
'fff','1111','홍길순','길순수','010-111-1111','여자','게임',sysdate
);
commit;

--4. 기본값 on delete restricted : 보모키를 삭제하려면 , 자식의 모든 id를 삭제해야함.
-- id='aaa'를 삭제하려면 board에 aaa의 모든걸 삭제해야함
alter table board add constraint boardmem_fk_id foreign key (id)
references mem (id);

delete board where id='aaa';
delete mem where id='aaa';
commit;

--5. on delete cascade : 부모데이터 삭제시, 자식데이터 모두 삭제
-- 이전 제약 삭제
alter table board drop constraint boardmem_fk_id;

-- board 제약 재설정
alter table board add constraint boardmem_fk_id foreign key (id)
references mem (id) on delete cascade;

delete mem where id='bbb';
select * from board;

--6. on delete set null : 부모데이터 삭제시, 자식데이터는 null
-- 이전 제약 삭제
alter table board drop constraint boardmem_fk_id;

-- board 제약 재설정
alter table board add constraint boardmem_fk_id foreign key (id)
references mem (id) on delete set null;

delete mem where id='ccc';
select * from board;


