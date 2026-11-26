-- 조인
select emp_name,department_id from employees;

select * from departments;

-- 
select * from board2;

select * from stuscore;
-- 학년,학반,전화번호,주소,보호자,담당교사,학교이름,성명,키,몸무게,특기
-- 학기,국어,영어,수학,합계,평균,등수

-- 조인의 필요성
-- 1. 중복된 데이터를 방지
-- 2. null값을 피하기 위해

-- 107*27
-- cross join : 테이블 연결
select * from employees,departments;

-- equi join : 공통적으로 존재하는 컬럼을 일치시켜서 연결
select department_id from employees;
select department_id from departments;

select * from employees,departments
where employees.department_id = departments.department_id;
-- equi join : 동일한 컬럼
select emp_name,employees.department_id,departments.department_name
, salary
from employees,departments
where employees.department_id = departments.department_id;

select * from departments;
select emp_name,department_id,salary from employees;
select count(*) from employees;
select count(*) from departments;


select emp_name,a.department_id,department_name
from employees a, departments b
where a.department_id = b.department_id
;

select job_id from employees;

select * from jobs;

-- equi join / employees, jobs
-- emp_name,salary,job_id,job_title,min_salary,max_salary,department_id
-- hire_date

select emp_name,salary,job_id,department_id,hire_date
from employees;

select job_id,job_title,min_salary,max_salary
from jobs;


select emp_name,salary,a.job_id
,job_title,min_salary,max_salary,department_id,hire_date
from employees a,jobs b
where a.job_id = b.job_id;

select * from member;

select * from stuscore;


drop table board;
drop table member;
drop table students;
drop table stuscore;
drop table stuscore2;

create table board (
bno number(4) primary key,
id varchar2(100),
btitle varchar2(1000),
bcontent clob,
bgroup number(4),
bstep number(4) default 0,
bindent number(4) default 0,
bhit number(4) default 0,
bdate date default sysdate,
bfile varchar2(100)
);

create table member (
id varchar2(100) primary key,
pw varchar2(100),
name varchar2(100),
nickname varchar2(100),
tel char(13),
gender varchar2(100),
hobby varchar2(200),
mdate date default sysdate
);

drop table member;
drop table students;

create table students(
no number(4),
name varchar2(100) primary key,
major varchar2(100),
grade number(2),
age number(3),
gender varchar2(100),
hobby varchar2(200),
sdate date default sysdate
);

create table stuscore(
no number(4),
name varchar2(100),
school varchar2(100),
grade varchar2(2),
height number(4),
kor number(3),
eng number(3),
math number(3),
sw varchar2(100)
);

-- 외래키 등록
-- member primary key, board foreign key
alter table board add constraint board_member_fk_id foreign key(id)
references member(id) on delete set null;

select * from member;
select * from board;

select * from students;
select * from stuscore;
alter table stuscore add constraint stuscore_students_fk_name 
foreign key(name) 
references students(name) on delete cascade;

-- equi join name
select * from students;
select * from stuscore;

-- 성적을 출력하는데, 성별,나이를 같이 출력하고 싶음
select a.no,a.name,gender,age,kor,eng,math from stuscore a,students b
where a.name = b.name;

--- 
select * from board;
select * from member;

select bno,a.id,nickname,btitle,bcontent
from board a, member b
where a.id = b.id;
-- 테이블 board를 a, member를 b 라고 칭하고 각 id


select * from students;
update students set grade=3 where name='Romonda';
commit;
select * from stuscore;

alter table stuscore drop column grade;
select * from stuscore;

select grade,kor,eng,math
from students a, stuscore b
where a.name=b.name;

update students set grade=4 where name='Romonda';
commit;

select a.name,grade,kor,eng,math
from students a, stuscore b
where a.name=b.name and kor>=90 and eng>=80 and lower(a.name) like '%a%';
-- 테이블을 조인할 때 name을 어느 테이블의 열을 가져올지 애매하다고 함. 지정 필요(a.name)

-----------------------------------------
-- employees 에서 사원명, 부서번호, 부서명, 입사일을 가져오고 싶음
-- 그런데 부서명은 departments 에 있음
-- 조인하여 가져오는 데 부서번호가 50번 이상만 출력하시오

select * from employees;
select * from departments;

select emp_name, a.department_id, department_name, hire_date
from employees a, departments b
where a.employees_id = b.departments_id
and b.department_id>=50
order by b.department_id;  --??


-----------------------------------------------
--잡 아이디가 매니저인 사원의 job_id,title, salary, min salary, hire_date 출력
select job_id from employees;
select * from employees;
select * from jobs;

select a.job_id, job_title, salary, min_salary, hire_date
from employees a, jobs b
where a.job_id = b.job_id
and a.job_id like '%MAN%';

--------------------------------------------

-- job_id가 man 인 사원의 입사일이 02-03월 사원을 출력하시오.

select * from employees;
select * from jobs;

select a.job_id, emp_name, hire_date
from employees a, jobs b
where a.job_id = b.job_id
and a.job_id like '%MAN%'
and substr(hire_date,4,2) in ('02','03')
and to_char(hire_date, 'mm') in ('02','03');

-- 3개의 테이블을 가지고 equi-join
select a.department_id,department_name,a.job_id,job_title
from employees a, departments b, jobs c
where a.department_id = b.department_id and
a.job_id = c.job_id;


-- 지금까지 equi.join함 
-- 두개 이상 테이블 간, 같은 컬럼을 가지고 검색.
-----------------------------------------

-- non-equi.join : 두개 이상 테이블 간, 같은 컬럼이 없이 검색


create table sturank(
srank varchar2(10),
low_score number(3),
high_score number(3)
);

-- VVIP,VIP,GOLD, SILVER, BRONZE
insert into sturank values('VVIP',91,100);
insert into sturank values('VIP',81,90);
insert into sturank values('GOLD',71,80);
insert into sturank values('SILVER',61,70);
insert into sturank values('BRONZE',0,60);
COMMIT;

select * from sturank;
select * from stuscore;

-- not-equi : 같은 컬럼이 없지만 2개의 테이블을 가지고 검색
select no,name,school,kor,srank
from stuscore, sturank
where kor between low_score and high_score
order by no;

select no,name,school,round((kor+eng+math)/3,2),srank
from stuscore, sturank
where round((kor+eng+math)/3,2) between low_score and high_score
order by no;

-----

select salary from employees
order by salary desc;
--0~3999 E등급
--4000~6999 D
--7000~9999 C
--10000~11999 B
--12000~30000 A
drop table rank;
create table emprank(
erank varchar2(10),
low_salary number(6),
high_salary number(6)
);

insert into emprank values('E',0,3999);
insert into emprank values('D',4000,6999);
insert into emprank values('C',7000,9999);
insert into emprank values('B',10000,11999);
insert into emprank values('A',12000,30000);
commit;
select * from emprank;
-- 1. not-equi를 사용하여
select * from employees;
select salary,erank
from employees, emprank
where salary between low_salary and high_salary;

--2. case when-then을 사용하여
select salary,
case
when salary between 0 and 3999 then'E등급'
when salary between 4000 and 6999 then 'D등급'
when salary between 7000 and 9999 then 'C등급'
when salary between 10000 and 11999 then 'B등급'
when salary between 12000 and 30000 then 'A등급'
end as emprank
from employees;

select salary,
case
when salary between 0 and 3999 then'E등급'
when salary between 4000 and 6999 then 'D등급'
when salary between 7000 and 9999 then 'C등급'
when salary between 10000 and 11999 then 'B등급'
else 'A등급'
end as emprank
from employees;

---------------

select * from stuscore;
-- 컬럼 추가
alter table stuscore add rank varchar2(20);
select * from stuscore;

update stuscore a set rank =(
select srank
from sturank b
where a.kor between b.low_score and b.high_score);
select * from stuscore;

------------
alter table stuscore add avg number(5,2);
update stuscore set avg = (kor+eng+math)/3;
select * from stuscore;

update stuscore a set rank =(
select srank
from sturank 
where a.avg between b.low_score and b.high_score);

select * from stuscore;

------------------------------------------

create table filegroup(
bno number(4),
bfile varchar2(100),
constraint board_filegroup_fk_bno foreign key(bno)
references board (bno) on delete cascade
);

select * from board;

alter table board drop column bfile;
select * from board;

insert into filegroup values(1,'1111.jpg');
insert into filegroup values(2,'2222.jpg');
insert into filegroup values(3,'333.jpg');
insert into filegroup values(9,'1.jpg');
commit;
select * from filegroup;

select a.bno,btitle,bfile from board a , filegroup b
where a.bno=b.bno;

-- borad에는 1개, filegroup 가 여러개 있을 때, for 사용
select * from board where bno=1;
select * from filegroup where bno =1;

----------------------------

create table event(
eno number(4) primary key,
etitle varchar2(1000),
econtent clob,
efile varchar2(100));

insert into event values(
event_seq.nextval,'이벤트1','이벤트1','1.jpg'
);
commit;

-------------------------------

-- 파일 여러개 저장

-- equi-join : 같은 컬럼을 가지고 2개 이상의 테이블에서 검색
-- not equi-join : 같은 컬럼이 없지만 2개 이상의 테이블에서 검색
-- self join : 자신의 테이블 2번 호출해서 검색
-- 위 3개의 join을 inner join이라고도 한다.

select *  from employees;
select employee_id, emp_name, job_id, manager_id from employees;

-- self join
-- manager_id에 해당되는 이름도 같이 출력이 되었으면 함
select a.employee_id, a.emp_name, a.job_id, a.manager_id,b.emp_name
from employees a, employees b
where a.manager_id = b.employee_id;


------------------------------

--out-join
select count(*), count(manager_id) from employees; -- 그룹함수는 null값을 제외 [107,106]

select emp_name, manager_id from employees
where manager_id is null; -- steven king 가 null

select a.employee_id, a.emp_name, a.manager_id, b.emp_name
from employees a, employees b
where a.manager_id= b.employee_id(+); -- steven king 까지 출력됨


-- departments, employees 테이블에서
-- employees 테이블에서 없는 부서번호, 부서명도 출력하시오.
-- equi-join department_id, department_name 를 출력해보면 도움될것.

select * from departments;
select * from employees;

select emp_name,a.department_id, department_name
from employees a, departments b
where a.department_id=b.department_id;
-- 107 명인데 106명만 출력됨

select emp_name,a.department_id, department_name
from employees a, departments b
where a.department_id=b.department_id(+);
-- 부서와 사원번호가 없는 사람도 포함되어서 출력 : 107명

select emp_name,a.department_id, department_name
from employees a, departments b
where a.department_id=b.department_id
and emp_name is null; --??????????????????

------------------------

select emp_name, a.department_id
from employees a, departments b
where a.department_id = b.department_id;

-- ansi join
select emp_name, department_id
from employees inner join departments
using (department_id);
-- 둘이 같은말..


-- equi join : outer join
select emp_name, a.manager_id, department_name
from employees a , departments b
where a.department_id = b.department_id(+);
-- ansi left join
select emp_name,a.manager_id, b.department_name
from employees a left outer join departments b
on a.department_id = b.department_id;
-- 둘이 같음 : manager_id가 null인 사람도 포함하여 출력


-- equi join : outer join
select emp_name, a.manager_id, department_name
from employees a , departments b
where a.department_id(+) = b.department_id;
-- ansi right join
select emp_name,a.manager_id, b.department_name
from employees a right outer join departments b
on a.department_id = b.department_id;
-- 둘이 같음 - employees 테이블에 없는 부서명까지 출력됨.


--ansi full join
select emp_name,a.manager_id, b.department_name
from employees a full outer join departments b
on a.department_id = b.department_id;

--------------------------

create or replace view view_employees
as
select employee_id, emp_name, phone_number from employees;
-- 뷰 에 가상 테이블이 만들어짐 : 민감한 정보들은 못보도록.
select * from view_employees;


select * from stuscore;
select * from students;

select a.name, school, grade, kor, eng, math,avg
from stuscore a, students b
where a.name = b.name;

create or replace view v_stu
(
name, school, grade,kor,eng,math,total, avg
)
as
select a.name, school, grade, kor, eng, math, kor+eng+math total, avg
from stuscore a, students b
where a.name = b.name;

select * from v_stu;


