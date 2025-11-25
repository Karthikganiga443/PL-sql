set serveroutput on;
clear screen;


--composite variable-> bulk collect
declare
type nt_salary_type is table of number(10);
type nt_name_type is table of employee.name%type;
nt_salary nt_salary_type:= nt_salary_type();
nt_name nt_name_type:=nt_name_type();
begin 
select name, salary bulk collect into nt_name, nt_salary from employee;
for i in nt_salary.first .. nt_salary.last
loop
dbms_output.put_line(nt_name(i)||' ->'||nt_salary(i));
end loop;
exception
when no_data_found then
dbms_output.put_line('no data found');
when too_many_rows then 
dbms_output.put_line('too many rows');
end;
/

set serveroutput on;
clear screen;

DROP TABLE people;

CREATE TABLE people (
    ID number(2),
    name VARCHAR2(50),
    PH_NO varchar(20),
    Country VARCHAR2(50)
);

INSERT All
into people values (1, 'adarsh', 7896541230, 'India')
into people values(2, 'arun', 7845632130, 'USA')
into people values(3, 'akhin', 7897896330, 'India')
into people values(4, 'raj', 7896547410, 'USA')
SELECT * FROM dual;

SELECT * FROM people;

-- implicit cursor

declare
begin
update people set PH_NO ='+91-'||PH_NO where id=&id;
if sql%notfound then 
dbms_output.put_line('no rows are updated');
else
dbms_output.put_line(sql%rowcount||' - rows updated');
end if;
end;
/

--explicit cursor

declare 
v_name people.name%type;
v_country people.country%type;
cursor c1 is select name, country from people;
begin
open c1;
loop 
fetch c1 into v_name, v_country;
exit when c1%notfound;
dbms_output.put_line(v_name||' -> '||v_country);
end loop;
close c1;
end;
/


declare 
v_id employee.id%type;
v_name employee.name%type;
v_salary employee.salary%type;
cursor c2 is select id, name, salary from employee order by salary desc;
begin
open c2;
loop
fetch c2 into v_id, v_name, v_salary;
exit when (c2%rowcount>5) or c2%notfound;
dbms_output.put_line(v_id||' - '||v_name||' - '||v_salary);
end loop;
close c2;
end;
/


--cursor for loop

declare 
cursor c3 is select name, salary from employee;
begin
for rec in c3
loop
dbms_output.put_line(rec.name||' -> '||rec.salary);
end loop;
end;
/

create table students(id number(5), name varchar2(50), department varchar2(10));
insert all
into students values (1,'arun','ECE')
into students values (2,'akhin','CSE')
into students values (3,'raj','ECE')
into students values (4,'ravi','CSE')
into students values (5,'ram','ECE')
select * from dual;
select * from students;

--cursor with parameter

declare 
v_dept varchar2(20):='&dept';
cursor c4(dept VARCHAR2) is select id , name from students where department=dept;
begin
for rec in c4(v_dept)
loop
dbms_output.put_line(rec.id||' -> '||rec.name);
end loop;
end;
/


--ref weak type - without return type

declare
type ref_cursor is ref cursor;
v_name_list ref_cursor;
v_name varchar2(50);
begin
dbms_output.put_line('employee name');
open v_name_list for select name from employee;
loop
fetch v_name_list into v_name;
exit when v_name_list%notfound;
dbms_output.put_line(v_name);
end loop;
close v_name_list;

dbms_output.put_line('student');
open v_name_list for select name from students;
loop
fetch v_name_list into v_name;
exit when v_name_list%notfound;
dbms_output.put_line(v_name);
end loop;
close v_name_list;
end;
/


select * from employee;

-- ref cursor - strong type- which contains return type
Set serveroutput on;
clear screen;
declare 
type c_table is ref cursor return employee%rowtype;
r_table c_table;
r_table_row employee%rowtype;
begin
open r_table for select * from employee;
loop
fetch r_table into r_table_row;
exit when r_table%notfound;
dbms_output.put_line('name-> '||r_table_row.name);
dbms_output.put_line('designation-> '||r_table_row.designation);
dbms_output.put_line('salary-> '||r_table_row.salary);
end loop;
close r_table;
end;
/

--procedure

create or replace procedure greetings
as
begin
dbms_output.put_line('welcome to procedure block');
end;

exec greetings;

create or replace procedure greeting(name IN varchar2)
as 
begin
dbms_output.put_line('hello '||name);
end;

execute greeting('karthik');

create or replace procedure total(n1 in number, n2 in number, total out number)
as
begin
total:=n1+n2;
end;

declare
x number;
begin
total(12,2,x);
dbms_output.put_line('total-> '||x);
end;
/

create or replace procedure total(n1 in number, n2 in number)
as
total number;
begin
total:=n1+n2;
dbms_output.put_line('total-> '||total);
end;

execute total(5,10);

create or replace procedure squared(x in out number)
as 
begin
x:=x*x;
end;

declare 
x number;
begin
x:=20;
squared(x);
dbms_output.put_line('square-> '||x);
end;
/

alter table employee add commission number(3);

select * from employee;

create or replace procedure calsal
is 
cursor c7 is select * from employee;
begin
for rec in c7
loop
dbms_output.put_line(rec.name||'->'||rec.designation||'->'||rec.salary||'->'||to_char(rec.salary+(rec.salary * nvl(rec.commission,5 ))));
end loop;
end;
/

execute calsal;


--function overloading

set serveroutput on
select substr('karthik',5) from dual;

select substr('karthik', 4,7) from dual;


create or replace function add_num( a number, b number) return number 
is
c number;
begin 
c:=a+b;
return c;
end;
/


create or replace function add_num( a number, b number, c number) return number 
is
d number;
begin 
d:=a+b+c;
return d;
end;
/

select add_num(1,2,3) from  dual;
--this will not work because both should be included inside the package
select add_num(1,2) from dual;

--package;

--creation

create or replace package addition as
function add_(a number, b number) return number;
function add_(a varchar2, b varchar2) return varchar2;
end addition;
/


--package body

create or replace package body addition as
function add_(a number, b number) return number 
is
begin
return a+b;
end add_;

function add_(a varchar2, b varchar2) return varchar2
is
begin
return a||b;
end add_;

end addition;
/

select addition.add_(1,2) from dual;
select addition.add_('k','l') from dual;


--triggers

create table customer(id number(10), name varchar2(50), phone_number number(10));

create table customer_backup(id number(10), name varchar2(50), phone_number number(10), sysmdate date, username varchar2(50));


create or replace trigger when_delete
before delete on customer
for each row
begin 
insert into customer_backup values(:old.id,:old.name,:old.phone_number,sysdate,user);
end;




SHOW USER;
SHOW CON_NAME;
SHOW PDBS;

ALTER SESSION SET CONTAINER = ORCLPDB;

SHOW CON_NAME;

CREATE USER kc IDENTIFIED BY kc;
GRANT CONNECT, RESOURCE TO kc;

--collection

--varray : When to use: small fixed maximum size, preserves order, no gaps allowed.

set serveroutput on
DECLARE
  TYPE t_var IS VARRAY(3) OF NUMBER;
  v t_var := t_var(10,20);
BEGIN
  v.EXTEND;          -- valid until max (3)
  v(3) := 30;
  DBMS_OUTPUT.PUT_LINE(v(1));  -- 10
  -- v.EXTEND; -- would raise error (exceeds max)
END;
/


--associative array : When to use: simple map-like structure, dynamic, index can be integer or string.

DECLARE
  TYPE t_numbers IS TABLE OF NUMBER INDEX BY PLS_INTEGER;
  nums t_numbers;
  v_idx number;
BEGIN
  nums(1) := 10;
  nums(3) := 30;         -- gaps allowed
  nums(2) := 20;

  DBMS_OUTPUT.PUT_LINE(nums(2));     -- 20

  -- iterate safely using FIRST and NEXT
  v_idx := nums.FIRST;
  WHILE v_idx IS NOT NULL LOOP
    DBMS_OUTPUT.PUT_LINE('idx='||v_idx||' val='||nums(v_idx));
    v_idx := nums.NEXT(v_idx);
  END LOOP;
END;
/

--nested tables : dynamic list, can be stored in DB columns (as collection type), gaps allowed but can be denseified.

DECLARE
  TYPE t_nt IS TABLE OF VARCHAR2(20);
  names t_nt := t_nt('Alice','Bob');  -- constructor
BEGIN
  names.EXTEND;         -- add one element
  names(3) := 'Cara';

  DBMS_OUTPUT.PUT_LINE(names(2));  -- Bob

  FOR i IN 1..names.COUNT LOOP
    DBMS_OUTPUT.PUT_LINE(names(i));
  END LOOP;

  names.DELETE(2);      -- remove 'Bob' -> creates gap
  DBMS_OUTPUT.PUT_LINE('count='||names.COUNT); -- 2 (positions 1 & 3)
END;
/
--Note: after .DELETE, positions may have gaps. Use TRIM or select INTO TABLE to remove gaps when needed.


--Collections of records (useful for complex rows)

DECLARE
  TYPE t_emp_rec IS RECORD (empno NUMBER, ename VARCHAR2(20));
  TYPE t_emp_tab IS TABLE OF t_emp_rec INDEX BY PLS_INTEGER;
  emps t_emp_tab;
BEGIN
  emps(1) := t_emp_rec(101,'Karthik');
  DBMS_OUTPUT.PUT_LINE(emps(1).ename);
END;
/


-- Bulk operations : BULK COLLECT to fetch many rows into a collection. FORALL to do mass DML from a collection.

DECLARE
  TYPE t_num IS TABLE OF employees.empno%TYPE;
  empnos t_num;
BEGIN
  SELECT empno BULK COLLECT INTO empnos FROM employees WHERE deptno=10;
  FOR i IN 1..empnos.COUNT LOOP
    DBMS_OUTPUT.PUT_LINE(empnos(i));
  END LOOP;
END;
/



