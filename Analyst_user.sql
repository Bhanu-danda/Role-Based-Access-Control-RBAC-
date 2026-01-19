-- select (Reading from the Table ) by Analyst_user ---
select * from access_control_schema.Student_details;

-- Insert into  table by Analyst_user -----
Insert into access_control_schema.Student_details (Registration_No,Student_Name,Date_of_Birth,Gender,Email_Address,Phone_Number)
values 
(11,'Bhanu prasad ','2005-11-15','M','dandabhanu116@gmail.com','8688020121');

----- verifying  ----
select * from access_control_schema.Student_details;

---------- Updating the Table by Analyst -------------
Update access_control_schema.Student_details set Student_name = 'Bhanu' where Registration_no = 11;

-------   Deleting the Table by Analyst -------------
Delete from access_control_schema.Student_details where Registration_no = 11;


-----  Drop Table By Analyst ------------------------
Drop table access_control_schema.Student_details;







