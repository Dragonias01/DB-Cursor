Set serveroutput on;

-- kopie von emp
CREATE TABLE empneu
       (EMPNO NUMBER(4) CONSTRAINT PK_EMPNEU PRIMARY KEY,
	ENAME VARCHAR2(10),
	JOB VARCHAR2(9),
	MGR NUMBER(4),
	HIREDATE DATE,
	SAL NUMBER(7,2),
	COMM NUMBER(7,2),
	DEPTNO NUMBER(2) CONSTRAINT FK_DEPTNeu REFERENCES DEPT);
INSERT INTO empneu VALUES
(7369,'SMITH','CLERK',7902,to_date('17-12-1980','dd-mm-yyyy'),800,NULL,20);
INSERT INTO empneu VALUES
(7499,'ALLEN','SALESMAN',7698,to_date('20-2-1981','dd-mm-yyyy'),1600,300,30);
INSERT INTO empneu VALUES
(7521,'WARD','SALESMAN',7698,to_date('22-2-1981','dd-mm-yyyy'),1250,500,30);
INSERT INTO empneu VALUES
(7566,'JONES','MANAGER',7839,to_date('2-4-1981','dd-mm-yyyy'),2975,NULL,20);
INSERT INTO empneu VALUES
(7654,'MARTIN','SALESMAN',7698,to_date('28-9-1981','dd-mm-yyyy'),1250,1400,30);
INSERT INTO empneu VALUES
(7698,'BLAKE','MANAGER',7839,to_date('1-5-1981','dd-mm-yyyy'),2850,NULL,30);
INSERT INTO empneu VALUES
(7782,'CLARK','MANAGER',7839,to_date('9-6-1981','dd-mm-yyyy'),2450,NULL,10);
INSERT INTO empneu VALUES
(7788,'SCOTT','ANALYST',7566,to_date('13-JUL-87')-85,3000,NULL,20);
INSERT INTO empneu VALUES
(7839,'KING','PRESIDENT',NULL,to_date('17-11-1981','dd-mm-yyyy'),5000,NULL,10);
INSERT INTO empneu VALUES
(7844,'TURNER','SALESMAN',7698,to_date('8-9-1981','dd-mm-yyyy'),1500,0,30);
INSERT INTO empneu VALUES
(7876,'ADAMS','CLERK',7788,to_date('13-JUL-87')-51,1100,NULL,20);
INSERT INTO empneu VALUES
(7900,'JAMES','CLERK',7698,to_date('3-12-1981','dd-mm-yyyy'),950,NULL,30);
INSERT INTO empneu VALUES
(7902,'FORD','ANALYST',7566,to_date('3-12-1981','dd-mm-yyyy'),3000,NULL,20);
INSERT INTO empneu VALUES
(7934,'MILLER','CLERK',7782,to_date('23-1-1982','dd-mm-yyyy'),1300,NULL,10);

select * from empneu;

-- Aufgabe 1

create table emp_tochter as select * from emp;
truncate table emp_tochter;
select * from emp_tochter order by job;

Declare
	cursor emp_cursor is select empno, ename, job, mgr, hiredate,sal,comm,deptno from empneu order by job;
	row_count number(5);
	
	v_empno empneu.empno%type;
	v_ename empneu.ename%type;
	v_job empneu.job%type;
	v_mgr empneu.mgr%type;
	v_hiredate empneu.hiredate%type;
	v_sal empneu.sal%type;
	v_comm empneu.comm%type;
	v_deptno empneu.deptno%type;
	
	Begin
	DBMS_OUTPUT.PUT_line('Aufgabe 1');
	select count(*) into row_count from empneu;
	
	open emp_cursor;
	for i in 1..row_count loop
	
	FETCH emp_cursor into v_empno, v_ename, v_job, v_mgr, v_hiredate, v_sal, v_comm, v_deptno;
	If mod(i,2)= 0 then
		if v_ename != 'King' then
			insert into emp_tochter values (v_empno, v_ename, v_job, v_mgr, v_hiredate, v_sal, v_comm, v_deptno);
			delete from empneu where empno = v_empno;
		end if;
	end if;
	
	End loop;
	
	close emp_cursor;
END;
/
select * from emp_tochter;
select * from empneu;
-- Aufgabe 2

Declare
	cursor emp_cursor is select empno, ename, job, mgr, hiredate,sal,comm,deptno from emp_tochter order by job;
	row_count number(5);
	
	v_empno empneu.empno%type;
	v_ename empneu.ename%type;
	v_job empneu.job%type;
	v_mgr empneu.mgr%type;
	v_hiredate empneu.hiredate%type;
	v_sal empneu.sal%type;
	v_comm empneu.comm%type;
	v_deptno empneu.deptno%type;
	
	Begin
	DBMS_OUTPUT.PUT_line('Aufgabe 2');
	select count(*) into row_count from empneu;
	
	open emp_cursor;
	for i in 1..row_count loop
		FETCH emp_cursor into v_empno, v_ename, v_job, v_mgr, v_hiredate, v_sal, v_comm, v_deptno;
		insert into empneu values (v_empno, v_ename, v_job, v_mgr, v_hiredate, v_sal, v_comm, v_deptno);
		delete from emp_tochter where empno = v_empno;
	
	End loop;
	
END;
/
	select * from empneu;
	select * from emp_tochter;
	

-- Aufgabe 3


create table emp_vertrieb as select * from emp;
truncate table emp_vertrieb;
select * from emp_vertrieb order by job;

Declare
	cursor emp_cursor is select empno, ename, job, mgr, hiredate,sal,comm,deptno from empneu order by job;
	row_count number(5);
	
	v_empno empneu.empno%type;
	v_ename empneu.ename%type;
	v_job empneu.job%type;
	v_mgr empneu.mgr%type;
	v_hiredate empneu.hiredate%type;
	v_sal empneu.sal%type;
	v_comm empneu.comm%type;
	v_deptno empneu.deptno%type;
	
	Begin
	DBMS_OUTPUT.PUT_line('Aufgabe 3');
	select count(*) into row_count from empneu;
	
	open emp_cursor;
	for i in 1..row_count loop
	
	FETCH emp_cursor into v_empno, v_ename, v_job, v_mgr, v_hiredate, v_sal, v_comm, v_deptno;
	If v_job = 'SALESMAN' then
		if v_ename != 'King' then
			insert into emp_vertrieb values (v_empno, v_ename, v_job, v_mgr, v_hiredate, v_sal, v_comm, v_deptno);
			delete from empneu where empno = v_empno;
		end if;
	end if;
	
	End loop;
	
	close emp_cursor;
END;
/
select * from emp_vertrieb;
select * from empneu;


-- Aufgabe 4



Declare
	cursor emp_cursor1 is select empno, ename, job, mgr, hiredate,sal,comm,deptno from empneu order by mgr;
	cursor emp_cursor2 is select empno, ename, job, mgr, hiredate,sal,comm,deptno from empneu where job = 'CLERK' order by job ;

	row_count number(5);

	v_empno empneu.empno%type;
	v_ename empneu.ename%type;
	v_job empneu.job%type;
	v_mgr empneu.mgr%type;
	v_hiredate empneu.hiredate%type;
	v_sal empneu.sal%type;
	v_comm empneu.comm%type;
	v_deptno empneu.deptno%type;
	
	Begin
	DBMS_OUTPUT.PUT_line('Aufgabe 4');
	select count(*) into row_count from empneu;


	open emp_cursor1;
		for i in 1..row_count loop
			FETCH emp_cursor1 into v_empno, v_ename, v_job, v_mgr, v_hiredate, v_sal, v_comm, v_deptno;
			if i = 1 then
				insert into emp_vertrieb values (v_empno, v_ename, v_job, v_mgr, v_hiredate, v_sal, v_comm, v_deptno);
				delete from empneu where empno = v_empno;
			end if;
		end Loop;
	close emp_cursor1;

	open emp_cursor2;
		for i in 1..row_count loop	
			FETCH emp_cursor2 into v_empno, v_ename, v_job, v_mgr, v_hiredate, v_sal, v_comm, v_deptno;
				if v_job = 'CLERK' then
					if i = 1 then
						insert into emp_vertrieb values (v_empno, v_ename, v_job, v_mgr, v_hiredate, v_sal, v_comm, v_deptno);
						delete from empneu where empno = v_empno;
					end if;
				end if;
		end Loop;
	close emp_cursor2;

END;
/
select * from emp_vertrieb;
select * from empneu;

drop table emp_vertrieb;


-- bereinigen.
drop table emp_tochter;
drop table empneu;