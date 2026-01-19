--  Connecting users to Database (Grant connect access to the Database) ---

select rolname from pg_roles;
-- grannting Db to dba_admin ---
Grant connect on database access_control_db to dba_admin;

-- granting Db to Analyst_user ---
grant connect on database access_control_db to analyst_user;

-- granting Db to Inter_user ---
grant connect on database access_control_db to intern_user;

------------------------------------------------------------------------------------------------
-- creating custom schema to work upon  this project ---
create schema access_control_schema;


-------- Grant  permissions on custom schema(access_control_schema) -----------

-- DBA admin can use and create  objects(tables,views,etc) in schema---
Grant usage ,create on schema access_control_schema to dba_admin;

-- Grant limited schema access to analyst (cannot create objects)
Grant usage on schema access_control_schema to analyst_user;

-- Grant limited schema access to intern (cannot create objects)
Grant usage on schema access_control_schema to intern_user;

----  Create a Table inside access_control_schema ------

create table access_control_schema.Student_details(
	Registration_No serial primary key,
	Student_Name varchar(50) Not Null,
	Date_of_Birth Date Not Null,
	Gender char(1) check(Gender In ('M','F','O')),
	Email_Address varchar(100) Unique,
	Phone_Number varchar(15)	
);

-- Inserting Values ---

Insert into access_control_schema.Student_details(Student_Name,Date_of_Birth,Gender,Email_Address,Phone_Number)
values 
('Arjun ', '2005-04-12', 'M', 'arjun.mehta@example.com', '9876543210'),
('Priya ', '2006-01-25', 'F', 'priya.s@example.com', '9812345678'),
('Rohan ', '2004-11-30', 'M', 'rohan.das@testmail.org', '9900112233'),
('Ananya ', '2005-07-15', 'F', 'ananya.iyer@example.com', '9123450987'),
('Siddharth ', '2005-09-02', 'M', 'sid.rao@university.edu', '9887766554'),
('Ishani ', '2006-03-10', 'F', 'ishani.v@example.net', '9776655443'),
('Karan ', '2004-12-12', 'M', 'karan.m@service.com', '9665544332'),
('Sana ', '2005-05-20', 'F', 'sana.khan@example.com', '9554433221'),
('Alex ', '2006-02-28', 'O', 'alex.j@diversity.org', '9443322110'),
('Aditi ', '2005-08-05', 'F', 'aditi.nair@example.com', '9332211009');

-- verfication ---
select * from access_control_schema.Student_details;

--- Table Level access ---

-- Owner no need permission --Owners do not need explicit GRANTs
-- so DBA_ADMIN can have all permissions(select,write,insert,update,delete)
-- Analyst  will have only view on data 

-- But what happend here is owner is  not dba_admin (owner is postgres) so to get all permissions 
-- to dba .two ways 1) explicity give all permissions or 2) change the owner simply 

-- Granting (select) to analyst
Grant select on access_control_schema.Student_details to analyst_user;

-- Granting all permissions to dba_admin (This works, but real DBAs prefer ownership, not self-GRANTs.)
Grant ALl on access_control_schema.Student_details to dba_admin;
 --- or ----
-- changing ownership from postgre to dba_admin (This makes dba_admin the true owner at every level.)
alter database access_control_db owner to dba_admin;
alter schema access_control_schema owner to dba_admin;
alter table access_control_schema.Student_details owner to dba_admin;

-- verification table level permissions ---
-- Step 6.3: Verify table permissions 
--- This  step will only show explicit priviliges only ,not superuser power

SELECT
  grantee,
  privilege_type
FROM information_schema.table_privileges
WHERE table_schema = 'access_control_schema'
AND table_name = 'student_details';

--postgres still exists
--postgres is still a superuser
--So even if postgres:
--Does not appear in privileges
--Has no explicit GRANTs
--It can still:
--Fix broken permissions
--Recover databases
--Act as emergency admin
--“postgres is retained as a superuser for emergency administration, but all application ownership and permissions are handled by dedicated roles.”



-- Permission redesign:
-- Intern: SELECT only
-- Analyst: SELECT + INSERT
-- DBA: Full control via ownership

----  Removing(Reset Table Permissions) ----
Revoke All On access_control_schema.Student_details  from analyst_user ,intern_user ;

--- Applying new permissions 
Grant select ,insert on access_control_schema.Student_details to analyst_user;  -- To Analyst
Grant select on access_control_schema.Student_details to intern_user;           -- To Intern

-- Verification --
SELECT
  grantee,
  privilege_type
FROM information_schema.table_privileges
WHERE table_schema = 'access_control_schema'
AND table_name = 'student_details';


