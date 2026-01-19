---  Intern Connection  ----


--- Select (Read By Intern) -----
Select * from access_control_schema.Student_details;

-- Inserting into a table by Intern ---
Insert into access_control_schema.Student_details (Registration_no ,student_name,date_of_birth,gender,email_address,phone_number)
values (12,'Rohith','2006-05-09','M','rohithpavan@gmail.com','9704537476');

--  Updating a table by Intern --- 
update  access_control_schema.Student_details set student_name='Bhanu' where registration_no = 11 ;

--- Delete a row by Intern ----
Delete from access_control_schema.student_details where registration_no = 11;

--- Drop a Table by Intern ----
Drop table access_control_schema.student_details;





