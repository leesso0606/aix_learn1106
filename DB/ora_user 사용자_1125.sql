
-- oracle 에서 if절처럼 조건에 따라 실행할수 있는 형태
-- decode : 정확히 일치할때
-- case: 크거나, 작거나, 정확히 일치할 때 실행

-- 테이블 employees 에 컬럼 emp_name,department_id 출력 -> department_id가 10,20,30이면 
--did 컬럼을 추가하여 10번입니다,20번입니다,30번입니다 를 출력
select emp_name,department_id,
decode(department_id,10,'10번입니다.',
20,'20번입니다.',
30,'30번입니다.') as did from employees;


-- 10-월급1.2
-- 20-월급1.0
-- 30-월급2.0
-- 40-월급2.5
-- 50-월급1.8

select department_id, salary, 
decode (department_id,10,salary*1.2,
20,salary*1.0,
30,salary*2.0,
40,salary*2.5,
50,salary*1.8) as new_salary
from employees;

--case 를 사용할때

select department_id,salary,
case 
when department_id<=50 then '근무장소이동:A동'
when department_id>50 then '근무장소이동:B동'
end as move_department
from employees;

-----------------------------------------
-- kor+eng+math/3
-- 90점 이상a, 80점이상b, 70점이상c, 60점이상은d, 그 이하는 f
-- score_rank라는 이름 사용

select kor,eng,math,round((kor+eng+math)/3,2),
case 
when round((kor+eng+math)/3,2)>=90 then 'a'
when round((kor+eng+math)/3,2)>=80 then 'b'
when round((kor+eng+math)/3,2)>=70 then 'c'
when round((kor+eng+math)/3,2)>=60 then 'd'
when round((kor+eng+math)/3,2)>=0 then 'f'
end as score_rank
from stuscore;


-- (kor+eng+math)/3

select * from stuscore;
update stuscore set total = kor+eng+kor;
update stuscore set avg = total/3;
alter table stuscore add srank varchar2(1);

update stuscore set srank=(
case 
when round((kor+eng+math)/3,2)>=90 then 'a'
when round((kor+eng+math)/3,2)>=80 then 'b'
when round((kor+eng+math)/3,2)>=70 then 'c'
when round((kor+eng+math)/3,2)>=60 then 'd'
else 'f'
end
);



-------------------------------------------------------


create table stuscore2 as select * from stuscore;

delete stuscore2;

commit;

select * from stuscore2;

insert into stuscore2 values(
1,'홍길동','신림고',178,100,100,99,100+100+99,(100+100+99)/3,'C',''
);

-------------------------------------------
--employees 에서 월급이 5000이하는 20%증가
-- 8000 이하는 10% 증가, 그 외는 8000 초과는 5% 인상

select salary from employees;

select salary,
case
when salary>8000 then salary*1
when salary<= 5000 then salary *2
when salary<= 8000 then salary *1.5
end new_salary
from employees;

--------------------------------------------

--no 1~17:1반
-- 18~50:2반
--51~77:3반
-- 그외 4반
--grade
select no from stuscore;

select no,
case
when no<=17 then '1반'
when no<=50 then '2반'
when no between 51 and 77 then '3반'
else '4반'
end as grade
from stuscore;

--------------------------------------------------

-- 그룹함수
--count, sum, avg, min, max, studev: 표준편차, varience :분산

select count(*) from employees;

-- employees 에서 월급의 총합과 평균
select * from employees;

-- 합: 691416, 평균:6461.831775700934579439252336448598130841
select sum(salary),avg(salary) from employees;

-- 평균보다 낮은 사원을 출력하시오
select * from employees
where salary<(select avg(salary) from employees);

-- commission_pct 를 커미션 받는 사원수를 출력하시오
-- 그룹 함수는 null 값은 포함하지 않음.
select * from employees;
select count(commission_pct) from employees
where commission_pct is not null;           --35
select count(commission_pct) from employees;--35

-- department_id 가 없는 커미션 받는 사원수를 출력하시오
select count(commission_pct) from employees
where department_id is null;                --1

-- 그룹함수
-- 부서별 월급 합계를 출력하시오
-- group by로 그룹을 묶으면 단일 함수도 함께 사용가능
select department_id,sum(salary) from employees
group by department_id
order by department_id;

-- 그룹함수컬럼과 일반컬럼은 동시에 사용이 불가
-- 하지만 group by 에 일반컬럼을 넣으면 출력이 가능
--
select emp_name,count (commission_pct) from employees
where department_id is null
group by emp_name;

-- 지역별 금액 함계를 출력하시오
select * from kor_loan_status;

select region,sum(loan_jan_amt) from kor_loan_status
group by region;

--연도별 금액합계
select to_char(to_date(period,'yyyymm'),'yyyy'),sum(loan_jan_amt) from kor_loan_status
group by to_char(to_date(period,'yyyymm'),'yyyy');

select substr(period,1,4) yesr,sum(loan_jan_amt) from kor_loan_status
group by substr(period,1,4);

-- 월별 금액합계
select substr(period,5,2) month,sum(loan_jan_amt) from kor_loan_status
group by substr(period,5,2);


-- having 절

-- 일반 컬럼의 제약조건문 where
-- 그룹 함수 컬럼의 제약조건문 having
select department_id,sum(salary) from employees
where department_id>=50
group by department_id
having sum(salary)>50000;


-- 부서별 평균 급여를 출력하시오
select department_id, avg(salary) from employees
group by department_id;

-- 부서별 평균 월급이 5000 이하인 곳을 출력하시오
select department_id, avg(salary) from employees
group by department_id
having avg(salary)<=5000;


-- kor_loan_status테이블에서
--2012년 이상의 년도별 총합 금액을 출력하시오
-- 총합 현재 단위가 십만원, 원단위로 출력하고 천단위 표시를 하시오.

select * from kor_loan_status;


-- 2012년 이상의 년도별 총합 금액을 출력하시오
select to_number(substr(period,1,4)) year, sum(loan_jan_amt) from kor_loan_status
where to_number(substr(period,1,4))>=2012
group by to_number(substr(period,1,4));

-- 총합에 *100000 , 천단위 표시
select substr(period,1,4) year, 
to_char(sum(loan_jan_amt)*100000,'L999,999,999,999') from kor_loan_status
where substr(period,1,4)>=2012
group by substr(period,1,4);


--------
-- 지역별 그룹핑을 한 후 주택담보대출이 최대인 지역을 출력하시오
select * from kor_loan_status;

-- 이 방법이 더 빠름
-- fetch first 1 row only : 조회된 결과 에서 지정한 개수만큼 행을 가져와라
select region,sum(loan_jan_amt) as amt from kor_loan_status
where gubun='주택담보대출'
group by region
order by sum(loan_jan_amt) desc
fetch first 1 row only
;

-- 이중 쿼리
SELECT region, SUM(loan_jan_amt)
FROM kor_loan_status
WHERE gubun = '주택담보대출'
GROUP BY region
HAVING SUM(loan_jan_amt) = (
    SELECT MAX(SUM(loan_jan_amt))
    FROM kor_loan_status
    WHERE gubun = '주택담보대출'
    GROUP BY region
);

-------------------------------------------------

-- 이중쿼리 : 총합이 150점 초과면서 신림고인 학생들은 역순정렬
select * from(
select * from stuscore
where total>150)
where school='신림고'
order by total desc;

select * from stuscore
where total>150 and school='신림고';

------------------------------------------------------------
--drop table students;

create table students (
no number(4) primary key,
name varchar2(50),
school varchar2(20),
grade number(2),
height number(5,2),
kor number(3),
eng number(3),
math number(3),
sw varchar2(20)
);

select * from students;

-- 학년별 합계 최고 성적을 출력하시오
select grade,max(kor+eng+math) from students
group by grade;

-- 학교별, 학년별 최고 성적을 출력하시오.
select school,grade,max(kor+eng+math) from students
group by school,grade
order by school;


--# kor+eng+math/3 평균 80 점 이상인 사람을 출력하시오
select * from stuscore;
select * from stuscore
where avg>=80;

-----------------------------------------------------
--a 가 들어가 있는 학생을 모두 출력하시오
select * from stuscore
where lower(name) like '%a%';

-- 검색한 이름의 국어, 영어, 수학 : 역순정렬로 정렬하시오

select * from stuscore
order by kor desc, eng desc, math desc;


---------------------------------------------------
desc stuscore2;
select * from stuscore2;
insert into stuscore2 values(
2,'홍길동','디지털고',190,90,90,90,270,90,'python',''
);

update stuscore2 set height=190, specialty='c'
where no!=1;

rollback;

--------------------------------------------------------

--kor_loan_status 테이블에서 지역별로 그룹핑 후 주택담보 대출을 출력하시오

select * from kor_loan_status;

select region, sum(loan_jan_amt) from kor_loan_status
where gubun = '주택담보대출'
group by region;