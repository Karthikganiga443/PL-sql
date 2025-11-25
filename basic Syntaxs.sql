--basic syntax

CREATE TABLE EMP( empID NUMBER, empNAME VARCHAR2(50),empAGE NUMBER, empDEPT VARCHAR2(50),deptID NUMBER, empSALARY NUMBER,empHIRED date );

SET SERVEROUTPUT ON;
BEGIN
    INSERT ALL
        INTO EMP VALUES (1, 'Karthik', 22, 'IT',  101,      45000.00, DATE '2025-01-01')
        INTO EMP VALUES (2, 'Rahul',   25, 'HR',    102,    38000.00, DATE '2024-12-10')
        INTO EMP VALUES (3, 'Priya',   27, 'Sales',  103,   42000.00, DATE '2023-03-15')
        INTO EMP VALUES (4, 'John',    30, 'Finance', 104,  52000.00, DATE '2022-08-20')
        INTO EMP VALUES (5, 'Meera',   28, 'IT',  101,      47000.00, DATE '2023-11-05')
        INTO EMP VALUES (6, 'Vikram',  26, 'Support',105,   35000.00, DATE '2021-04-12')
        INTO EMP VALUES (7, 'Anita',   29, 'Marketing',106, 41000.00, DATE '2022-09-25')
        INTO EMP VALUES (8, 'Sam',     32, 'Admin', 107,    39000.00, DATE '2023-06-30')
        INTO EMP VALUES (9, 'Riya',    24, 'IT', 101,       46000.00, DATE '2024-02-14')
        INTO EMP VALUES (10,'Arjun',   31, 'Finance',104,   53000.00, DATE '2020-12-01')
    SELECT 1 FROM dual;

    DBMS_OUTPUT.PUT_LINE('10 Records Inserted Successfully using INSERT ALL!');
END;
/

DROP TABLE EMP;
TRUNCATE TABLE EMP;

select * from EMP;

DECLARE 
--declaration
BEGIN
--executable statements
EXCEPTION
--exception handling
END;
/

--conditional statements
SET SERVEROUTPUT ON;
DECLARE
v_marks NUMBER:=&n;
BEGIN
if(v_marks>70) THEN
DBMS_OUTPUT.PUT_LINE(v_marks||' -> A grade');
ELSIF(v_marks>60) THEN
DBMS_OUTPUT.PUT_LINE(v_marks||' -> B grade');
ELSIF(v_marks>45) THEN
DBMS_OUTPUT.PUT_LINE(v_marks||' -> C grade');
ELSE 
DBMS_OUTPUT.PUT_LINE(v_marks||' -> FAIL grade');
END IF;
END;
/

--loop

SET SERVEROUTPUT ON;
DECLARE 
i NUMBER:=0;
Stopp NUMBER :=&n;
BEGIN
LOOP
DBMS_OUTPUT.PUT_LINE(i);
i:=i+1;
EXIT WHEN i>Stopp;
END LOOP;
END;
/

--while
SET SERVEROUTPUT ON
DECLARE 
startt NUMBER:=&n;
stopp NUMBER:=&n;
BEGIN
WHILE(startt<stopp) LOOP
DBMS_OUTPUT.PUT_LINE(startt);
startt:=startt+1;
END LOOP;
END;
/


--for loop
SET SERVEROUTPUT ON
DECLARE
startt NUMBER:=&n;
stopp NUMBER:=&n;
i NUMBER;
BEGIN 
FOR i in startt..stopp LOOP
DBMS_OUTPUT.PUT_LINE(i);
END LOOP;
END;
/

--Cursor

--Implicit
SET SERVEROUTPUT ON
DECLARE
BEGIN
UPDATE EMP SET empSALARY=50000 where empID=1;
DBMS_OUTPUT.PUT_LINE('Salary updated successfully!');
END;
/

--explicit (named cursor)

SET SERVEROUTPUT ON
DECLARE 
CURSOR C IS SELECT empID, empNAME, empDEPT FROM EMP;--declare cursor
v_id EMP.empID%TYPE;
v_name EMP.empNAME%TYPE;
v_dept EMP.empDEPT%TYPE;
BEGIN
OPEN C;--open cursor
LOOP
FETCH C INTO v_id,v_name,v_dept;--fetch data row by row
EXIT WHEN C%NOTFOUND;
DBMS_OUTPUT.PUT_LINE(v_id||' -> '||v_name||' -> '||v_dept);
END LOOP;
CLOSE C;--close the cursor
END;
/

--(cursor for loop) no need to open / close the cursor 

SET SERVEROUTPUT ON
DECLARE
CURSOR C IS SELECT empID,empNAME,empDEPT FROM EMP;
BEGIN 
FOR rec IN C 
LOOP
DBMS_OUTPUT.PUT_LINE(rec.empID||' -> '||rec.empNAME||' -> '||rec.empDEPT);
END LOOP;
END;
/

--cursor with paramters
SET SERVEROUTPUT ON
DECLARE
CURSOR C(dept varchar2) IS SELECT empid,empname, deptid FROM EMP WHERE empdept=dept;
BEGIN
FOR REC IN C('IT') LOOP
DBMS_OUTPUT.PUT_LINE(rec.empid||' -> '||rec.empname||' -> '||rec.deptid);
END LOOP;
END;
/

--cursor with reference (weak ref : without a return type)
SET SERVEROUTPUT ON;
DECLARE
  -- Step 1: declare ref cursor type
  TYPE emp_refcursor IS REF CURSOR;
  -- Step 2: create a variable of that type
  v_rc emp_refcursor;
  -- Variables to store fetched data
  v_id   EMP.EMPID%TYPE;
  v_name EMP.EMPNAME%TYPE;
BEGIN
  -- Step 3: open cursor for a SELECT query
  OPEN v_rc FOR 
    SELECT empID, empNAME 
    FROM EMP;
  -- Step 4: fetch all rows
  LOOP
    FETCH v_rc INTO v_id, v_name;
    EXIT WHEN v_rc%NOTFOUND;
    DBMS_OUTPUT.PUT_LINE(v_id || ' -- ' || v_name);
  END LOOP;
  -- Step 5: close cursor
  CLOSE v_rc;
END;
/


--ref cursor (strong ref : with return type)
DECLARE
  TYPE emp_rec IS RECORD (
    id   EMP.empID%TYPE,
    name EMP.empNAME%TYPE,
    sal  EMP.empSALARY%TYPE
  );
  TYPE emp_strong_ref IS REF CURSOR RETURN emp_rec;
  v_rc emp_strong_ref;
  v_row emp_rec;
BEGIN
  OPEN v_rc FOR
    SELECT empID, empNAME, empSALARY FROM EMP;
  LOOP
    FETCH v_rc INTO v_row;
    EXIT WHEN v_rc%NOTFOUND;
    DBMS_OUTPUT.PUT_LINE(v_row.id || ' - ' || v_row.name || ' - ' || v_row.sal);
  END LOOP;
  CLOSE v_rc;
END;
/

--procedure
--static procedure (doesn't accepts arguments)
SET SERVEROUTPUT ON;
CREATE OR REPLACE PROCEDURE ALLREC
AS
v_id EMP.EMPID%TYPE;
v_name EMP.EMPNAME%TYPE;
BEGIN
SELECT empid, empname into v_id , v_name FROM EMP where EMPID=5;
DBMS_OUTPUT.PUT_LINE(v_id||' -> ' ||v_name);
END;
/

exec ALLREC;


SET SERVEROUTPUT ON;
CREATE OR REPLACE PROCEDURE ALREC
AS
CURSOR C IS SELECT empid, empname FROM EMP;
BEGIN
FOR ref in C
LOOP
DBMS_OUTPUT.PUT_LINE(ref.empid||' -> ' ||ref.empname);
END LOOP;
END;
/

exec ALREC;


--procedure
--dynamic procedure(accepts arguments)

SET SERVEROUTPUT ON
CREATE OR REPLACE PROCEDURE SINGLEREC (e_id IN number)
AS
v_name emp.empname%TYPE;
v_salary emp.empsalary%TYPE;
BEGIN
SELECT empname, empsalary into v_name,v_salary from emp where empid=e_id;
DBMS_OUTPUT.PUT_LINE(v_name||' -> '||v_salary);
END;
/

exec singlerec(3);

--IN, OUT

SET SERVEROUTPUT ON
CREATE OR REPLACE PROCEDURE addToNumber(a IN NUMBER, b IN NUMBER,c OUT NUMBER)
as
BEGIN
c:=a+b;
END;
/

declare 
x number;
begin
addToNumber(10,20,x);
DBMS_OUTPUT.PUT_LINE('Sum = '||x);
end;
/

-- INOUT

create or replace procedure square(p in out number)
as
begin
p:=p*p;
end;
/

declare
n number :=10;
begin
square(n);
DBMS_OUTPUT.PUT_LINE('Square is '||n);
end;
/


--Functions

create or replace function subtraction(a number, b number) return number
as
begin
return a-b;
end;
/

declare
begin
dbms_output.put_line(subtraction(10,5));
end;
/

create or replace function bonus(salary number) return number
as
begin
return 0.8*salary;
end;
/

select empname, empsalary, bonus(empsalary) as bonus from emp;

-- package

--creation (function overloading)

create or replace package addition as
function additions(a number, b number) return number;
function additions(a varchar2, b varchar2) return varchar2;
end addition;
/

-- package body

create or replace package body addition as
function additions(a number, b number) return number
is
begin 
return a+b;
end additions;

function additions(a varchar2, b varchar2) return varchar2
is
begin 
return a||b;
end additions;

end addition;
/

-- calling
set serveroutput on
declare 
begin
dbms_output.put_line(addition.additions(10,20));
dbms_output.put_line(addition.additions('kar','thik'));
end;
/

-- triggers 

create or replace trigger beforeAdding
before insert on emp
for each row
begin
dbms_output.put_line('row inserted');
end;
/

CREATE OR REPLACE TRIGGER employee_log_trg
AFTER INSERT ON emp
FOR EACH ROW
BEGIN
    INSERT INTO employee_log(emp_id, action_date, action)
    VALUES (:NEW.id, SYSDATE, 'INSERT');
END;
/


CREATE OR REPLACE TRIGGER prevent_salary_decrease
BEFORE UPDATE ON emp
FOR EACH ROW
BEGIN
    IF :NEW.salary < :OLD.salary THEN
        RAISE_APPLICATION_ERROR(-20001, 'Salary cannot be decreased!');
    END IF;
END;
/

CREATE OR REPLACE TRIGGER audit_delete
AFTER DELETE ON emp
FOR EACH ROW
BEGIN
    INSERT INTO audit_table(emp_id, deleted_on)
    VALUES (:OLD.id, SYSDATE);
END;
/

--Advanced Exception Handling (NO_DATA_FOUND, TOO_MANY_ROWS, ZERO_DIVIDE, VALUE_ERROR, DUP_VAL_ON_INDEX, OTHER)

DECLARE
   ex_invalid_salary EXCEPTION;
BEGIN
   IF salary < 0 THEN
      RAISE ex_invalid_salary;
   END IF;
EXCEPTION
   WHEN ex_invalid_salary THEN
      DBMS_OUTPUT.PUT_LINE('Invalid Salary!');
END;
/

--COLLECTION  -> Associative Arrays → (Index-by tables / key-value store) 
-- -> Nested Tables → (Unbounded, sparse, can be stored in DB)
-- ->VARRAYs → (Bounded, dense, stored in DB)

-- Assiciative arrays

set serveroutput on;
DECLARE
   TYPE emp_tab IS TABLE OF VARCHAR2(50) INDEX BY PLS_INTEGER;
   empname emp_tab;
BEGIN
   empname(1) := 'Karthik';
   empname(2) := 'Rahul';
   empname(5) := 'Priya';

   DBMS_OUTPUT.PUT_LINE(empname(1));
   DBMS_OUTPUT.PUT_LINE(empname(5));
END;
/

--methods -> first, last next(i), prior(i), delete, delete(i)

DECLARE
  TYPE num_arr IS TABLE OF NUMBER INDEX BY PLS_INTEGER;
  arr num_arr;
  idx PLS_INTEGER;
BEGIN
  arr(10) := 100;
  arr(20) := 200;

  idx := arr.FIRST;
  WHILE idx IS NOT NULL LOOP
    DBMS_OUTPUT.PUT_LINE(idx || ' = ' || arr(idx));
    idx := arr.NEXT(idx);
  END LOOP;
END;
/

-- NESTED TABLES ->methods: extend, delete(i), count, first last, trim  

DECLARE
    TYPE num_table IS TABLE OF NUMBER;
    t num_table := num_table();
BEGIN
    t.EXTEND;
    t(1) := 10;

    t.EXTEND;
    t(2) := 20;

    DBMS_OUTPUT.PUT_LINE(t(1));
    DBMS_OUTPUT.PUT_LINE(t(2));
END;
/

-- VARRAY (Variable-Size Array)

DECLARE
    TYPE num_varr IS VARRAY(3) OF NUMBER;
    v num_varr := num_varr(10,20,30);
BEGIN
    DBMS_OUTPUT.PUT_LINE(v(1));
    DBMS_OUTPUT.PUT_LINE(v(2));
END;
/

CREATE TYPE phone_list IS VARRAY(3) OF VARCHAR2(15);
CREATE TABLE customers (
    id NUMBER,
    phones phone_list
);







