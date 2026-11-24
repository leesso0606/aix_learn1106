
select * from member;
-- 현재 가입날짜가 10개월 이상된 사람들을 출력하시오.
select sysdate from dual;
select mdate from member;

select mdate, add_months(sysdate,-10) from member;

select * from member
where mdate>= add_months(sysdate,-10);

-------------------------------------------------

-- mdate 컬럼을 확인
select mdate from member;

-- mdate 그달의 첫째일, 마지막일을 출력하시오.
-- 26/01/01, 26/01/31

select trunc(mdate,'month'),
last_day(mdate) from member;

----------------------------------------
-- 현재날짜 - 가입날짜 사이 달수->의 소수점 2째자리에서 반올림.
select round(months_between(sysdate, mdate),2) from member;

-- 가입한지 8개월째 되는 회원을 출력하시오.
--8.1,8.2....
select * from member
where trunc(months_between(sysdate, mdate))=8;


-- 선생님과 함께
select mdate, add_months(sysdate,-8) from member;
select name, mdate, trunc(months_between(sysdate,mdate)) from member
where trunc(months_between(sysdate,mdate))=8;

-----------------------------------------------------
-- next_day

-- 다다음수 목요일 출력하시오
select next_day(next_day(sysdate,'목'),'목') from dual;

-- 현재날짜를 연도-월-일 시:분:초 로 출력하시오
select to_char(sysdate,'yyyy-mm-dd hh24:mi:ss')from dual;
select to_char(mdate,'yyyy-mm-dd hh24:mi:ss day')from member;

------------------------------------------------------

select * from employees;
--190-199(190번대) 까지 salary(월급), 연본, 원화연봉을 출력하는데
-- 천단위 표시, 원화년봉을 원화표시를 출력하시오

select employee_id,to_char(salary,'9,999'), 
to_char(salary*12,'999,999'), 
to_char(salary*12*1340,'L999,999,999,999') from employees
where trunc(employee_id,-1)=190;
-- where employee_id between 190 and 199; 로 명령어를 넣는것이 조금 더 빠름

-----------------------------------------------------------------

select * from gallerylist;

-- galModifiedtime 을 날짜 포맷으로 변경하시오

-- 1. 날짜 모양답게 변경
select to_date(galModifiedtime,'YYYYMMDDHH24MISS') from gallerylist;
commit;

-- 2. date 타입 새로운 컬럼 만들기
alter table gallerylist
add(galModifiedtime2 date);

--3. 새로 만들 컬럼에 데이터 복사
update gallerylist set galModifiedtime2 = to_date(galModifiedtime,'YYYYMMDDHH24MISS');
commit;

-- 4. 이전 컬럼 삭제
-- alter : 이미 만들어진 데이터베이스 객체(테이블 등)의 구조를 변경하는 명령어
-- add: 컬럼추가, rename cloumn : 컬럼이름 변경, drop cloumn: 컬럼 삭제 등
alter table gallerylist
drop column galModifiedtime;

--5. 컬럼이름 변경
alter table gallerylist
rename column galModifiedtime2 to galModifiedtime;

select * from gallerylist;
desc gallerylist;

-- 6. 컬럼 위치 변경
alter table gallerylist modify GALPHOTOGRAPHYMONTH invisible;
alter table gallerylist modify GALPHOTOGRAPHYLOCATION invisible;
alter table gallerylist modify GALPHOTOGRAPHER invisible;
alter table gallerylist modify GALSEARCHKEYWORD invisible;

alter table gallerylist modify GALPHOTOGRAPHYMONTH visible;
alter table gallerylist modify GALPHOTOGRAPHYLOCATION visible;
alter table gallerylist modify GALPHOTOGRAPHER visible;
alter table gallerylist modify GALSEARCHKEYWORD visible;

select * from gallerylist;

-------------------------------------------
-- 문자열 20,000 /  문자열 11,900 = 8,100 으로 출력하시오
-- 숫자로 변경 후 빼기를 결과값을 출력하시오

select to_number('20,000','999,999'),
to_number('11,900','999,999'),
to_number('20,000','999,999')-to_number('11,900','999,999'),
to_char(to_number('20,000','999,999')-to_number('11,900','999,999'),'999,999')
from dual;

------------------------------------------------------

-- is null, nvl(commission_pct,0)
select emp_name,commission_pct from employees;
select emp_name,commission_pct from employees
where commission_pct is null;

--nvl(commission_pct,0): null을 0으로 표시
select salary*commission_pct, salary, nvl(commission_pct,0) from employees;

-- 숫자에 문자타입으로 변경하고 싶을 때, to_char로 문자타입으로 변경 후 표시
select manager_id, nvl(to_char(manager_id),'ceo') from employees;

-----------------------------------------------------

-- 그룹함수 - count, avg, max, min, sum..

--commission_pct null 사람이 몇명인지 출력하시오
select count(*) from employees
where commission_pct is null;


-- 평균을 구하시오
select * from stuscore;

select avg(kor) from stuscore;
select avg(eng) from stuscore;
select avg(math) from stuscore;

-- 최댓값을 구하시오
select max(kor) from stuscore;

select max(salary),min(salary) from employees;

-- 그룹함수와 단일함수는 함께 사용할 수 없다.
select emp_name, max(salary) from employees;


-- 연봉이 가장 높은 사람의 이름을 출력하시오
select * from employees
where salary=(select max(salary) from employees);

-- 평균 월급보다 적게 받는 사원을 출력하시오
select avg(salary) from employees;
-- 사원들 정보 출력
select * from employees
where salary<(select avg(salary) from employees);
-- 총 몇명인지 출력 56
select count(*) from employees
where salary<(select avg(salary) from employees);


-- count 에서  null 값을 세지 않음.
select count(employee_id), count(manager_id) from employees;

-- stuscore 의 kor 의 최댓값, 최솟값, 평균, 합계를 출력하시오
select max(kor), min(kor), avg(kor), sum(kor) from stuscore;
-- 국어점수를 가장 낮게 받은 학생을 출력하시오
select * from stuscore
where kor=(select min(kor) from stuscore);

--stuscore 에서 m이 들어간 학생을 모두 출력하시오
select * from stuscore
where name like '%m%'; -- 소문자 m이 들어간 이름들만 출력

select * from stuscore
where lower(name) like '%m%'; -- 대,소문자 m 이 들어간 이름들 출력

-- 3번째 m이 들어간 학생을 출력하시오
select * from stuscore
where name like '__m%';

-- lower(): 소문자로 변경, upper(): 대문자로 변경, initcap() : 첫글자대문자로
--DOCONNEL , doconnel, Doconnel
select email, lower(email),initcap(email) from employees;


-- lpad, rpad
select kor, lpad(kor,5,'0') from stuscore; -- 89,00089 (문자열), 앞을 채워서 자리수를 맞춤.
select kor, rpad(kor,5,'*') from stuscore; -- 89,89*** (문자열), 뒤를 * 로 채워서 자리수를 맞춤.


-- 35907** 처럼 표시하여 출력하시오. 앞 5자리만 출력, 뒤 2자리는 *로.
-- 자리수 (length:길이 가 정해져 있음)
select galcontentid from gallerylist;

select rpad(substr(galcontentid,1,5),7,'*') from gallerylist;


-- email 뒤에 2자리를 *로 출력하시오
-- 길이, 자리수가 정해져 있지 않음.
select email from employees;
select length(email)-2 from employees; -- email의 자리수에서 -2 한 숫자가 나옴.
select rpad(substr(email,1,length(email)-2), length(email),'*') from employees;


--substr

-- tel을 210-***-0690 으로 출력하시오 
-- || 문자열 더하기
select * from member;
select substr(tel, 1,4) from member;
select substr(tel, 1,4)||'***'||substr(tel, 8,5) from member;

---------------------------------------------------------------

-- ltrim, rtrim : trim
-- 공백제거, 특정문자제거
select '    aaa111',ltrim('   aaa111') from dual;

select '20261101', ltrim('20261101','2026') from dual; -- 2026을 제거하고 1101만 출력
select '0001101', ltrim('00110100','0') from dual; -- 왼쪽 0 을 제거 : 110100
select '0001101', rtrim('00110100','0') from dual; -- 오른쪽 0을 제거 : 001101

-- replace : 문자대체
select replace('000110100','0','') from dual; -- 0을 공백처리하여 111로 출력

-------------------------------------------------------

--length() : 문자열의 길이 출력, 숫자형이여서 사칙연산 가능.
select emp_name, length(emp_name) from employees; -- 빈공백 포함하여 길이수 출력

----------------------------------------------------

--데이터 형 
--varchar2(4000) 까지 가능, 그 이상은 clob(대용량 텍스트)

--member
create table member2 as select * from member; -- 모든 데이터, 컬럼 유형까지 복사하여 테이블 생성
select * from member2;

create table member3 as select * from member where 1=2; -- 컬럼 유형만 복사하여 테이블 생성
select * from member3;

-- 구조가 member테이블과 같을 때. insert 명령어를 통해 입력가능.
insert into member3 select * from member;
commit;

desc member;

-- member 테이블과 컬럼명이 다름
create table member4(
mid varchar2(50) not null,
mname varchar2(30) not null,
mgender char(6)
);

-- 컬럼명이 달라도 매칭하여 데이터를 넣을 수 있음. 그 컬럼의 모든 데이터를 다 넣음.
insert into member4 (mid, mname, mgender) select id, name, gender from member;

-- 테이블 구조 복사, 테이블 내용 복사
-- 테이블 구조 복사
-- 테이블 생성 후 , 데이터 복사
-- 컬럼명이 다르지만, 타입이 같은 테이블에 일부 컬럼을 복사.(다만 특정 데이터만 뽑아서 복사 불가능)


create table member5 as select id,pw,name from member;
select * from member5;

-------------------------------------
--drop table member2;
--drop table member3;
--drop table member4;
--drop table member5;

------------------------------------------

-- 도서 상품 테이블 구성
-- 어느 컬럼이 필요할지 생각하여 구성하시오
-- 도서 제목, 작가이름, 가격, 출판사, 발행일, isbn, 카테고리, 쪽수, 무게, 크기 
--create table bookproduct(
--bno number(10) primary key,         -- 책 고유번호 
--title varchar2(500),                -- 책 제목
--name varchar2(100),                 -- 작가이름
--price number(10),                   -- 책 가격
--BDISCOUNT NUMBER(5,2) DEFAULT 0,    -- 할인율
--BSTOCK NUMBER(5) DEFAULT 0,         -- 재고수량
--pub_name varchar2(100),             -- 출판사이름
--bookdate date,                      -- 발행일
--bisbn char(20),                     -- 책 isnb
--category varchar(150),              -- 책 카테고리
--page_count number(5),               -- 책 페이지수
--weight number(10),                  -- 책무게
--dimensions varchar2(50),            -- 책크기(높이*길이*두께mm)
--BREGDATE DATE DEFAULT SYSDATE,      -- 상품등록일
--updateDATE DATE DEFAULT SYSDATE,    -- 상품수정일
--thimage varchar2(500),              -- 썸네일이미지
--mainimage varchar2(500),            -- 메인이미지
--fileimage varchar2(500),            -- 파일첨부이미지
--search varchar2(1000)               -- 검색어
--);

-- 선생님이 하신것
CREATE TABLE BOOK (
    BNO NUMBER PRIMARY KEY,  -- 도서번호
    BTITLE VARCHAR2(200) NOT NULL, --도서명
    BAUTHOR VARCHAR2(100), --저자
    BPUBLISHER VARCHAR2(100), -- 출판사
    BPRICE NUMBER(10) NOT NULL, --판매가격
    BDISCOUNT NUMBER(5,2) DEFAULT 0, --할인율
    BSTOCK NUMBER(5) DEFAULT 0,  --재고수량
    BCATEGORY VARCHAR2(50), -- 도서분류
    BDATE DATE, --출판일
    BREGDATE DATE DEFAULT SYSDATE, -- 상품등록일
    updateDATE DATE DEFAULT SYSDATE, -- 상품수정일
    thimage varchar2(500),   -- 썸네일이미지
    mainimage varchar2(500), -- 메인이미지
    fileimage varchar2(500), -- 파일첨부이미지
    search varchar2(1000)  -- 검색어
);

-- 모카루로 더미 데이터 만들어보기 / 테이블 만드는것도 많이 해보기!

-- 현재 월과 같은 월에 등록된 회원을 출력하시오
select * from member;
select to_char(sysdate,'mm') from dual;
select mdate from member
where to_char(sysdate,'mm')=to_char(mdate,'mm');

-----------------------------------------------------

-- 컬럼추가, 수정, 삭제, 타입변경
select * from stuscore;

-- 컬럼추가
alter table stuscore add sturank number(3);
desc stuscore;

-- 컬럼수정
alter table stuscore modify (total varchar2(30));
alter table stuscore modify total number(4,1);
-- 컬럼안에 데이터가 변경이 가능한 형태여야 가능
--alter table stuscore modify (SPECIALTY number(5)); -- 변경안됨.
--alter table stuscore modify(HEIGHT varchar2(50)); -- 변경안됨.

desc board3;
select * from board3;
alter table board3 modify bstep varchar2(4);
update board3 set bstep = null;
commit;
-- 후에 변경가능.

-- 컬럼 삭제
alter table stuscore drop column rank;

-- 컬럼 추가
alter table stuscore add rank number(4);

-- 컬럼이름 변경
alter table stuscore rename column rank to sturank;

-- 컬럼 삭제
alter table stuscore drop column sturank;

-------------------------------------------------------------

create table mem(
id varchar2(50) primary key,    -- 반드시 들어가야함
pw varchar2(100) not null,      -- 빈공백이 허용되지 않음
name varchar(20) unique,        -- 이름 중복을 허용하지 않음
gender varchar2(6) check(gender in('남자','여자')), -- 남자, 여자만 허용됨
mdate date default sysdate,
mfile varchar2(10)
);

alter table mem add age number(5,2) check(age between 0 and 200);   -- 0에서 200까지, 소수점은 둘째자리까지

desc mem;

insert into mem values(
'aaa','1111','홍길동','남자',sysdate,'',100);
insert into mem values(
'bbb','1111','홍길자','남자',sysdate,'',100);
insert into mem values(
'ccc','1111','홍길순','남자',sysdate,'',100);
insert into mem values(
'ddd','1111','','여자',sysdate,'',100);
insert into mem values(
'eee','1111','','여자',sysdate,'',200);
select * from mem;
commit;

------------------------------------------------------

--screen 의 sno를 primary key로 변경하시오 ??????
select * from screen;

alter table screen add primary key(sno);
alter table screen drop constraint SYS_C008397;

alter table screen add constraint screen_pk_sno primary key (sno);


-- foreign key 등록하려면,
-- 우선 다른 테이블에서 primary key 등록이 되어 있어야 가능.

select bno from board
order by bno;
-- 1~20 : id-aaa
-- 21~40: bbb, 41~60: ccc 61~80:ddd, 81~100: eee
-- 변경하시오

update board set id='aaa'
where bno between 1 and 20;
update board set id='bbb'
where bno between 21 and 40;
update board set id='ccc'
where bno between 41 and 60;
update board set id='ddd'
where bno between 61 and 80;
update board set id='eee'
where bno between 81 and 100;
commit;
select * from board order by bno;

-- foreign key 변경설정
alter table board add constraint board_fk_id foreign key(id)
references mem(id);

select * from board;

-- mem.id 와 board.id의 값이 일치하지 않으면 작성하지 못함.
insert into board values(
101,'abc','게시글 제목','게시글내용',101,0,0,0,sysdate,''
);


select * from board2;

create table member2 as select * from member;


drop table member2;

-- 외래키가 있어 삭제 못함.
drop table mem;











