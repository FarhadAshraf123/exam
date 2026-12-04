create database model;
use model;
create table departments(dept_id int primary key,dept_name varchar(50),location varchar(50));
create table employees(emp_id int primary key,emp_name varchar(50),job_title varchar(50),dept_id int,manager_id int,hire_date date,salary int,city varchar(50),foreign key (dept_id) references departments(dept_id),foreign key (manager_id) references employees(emp_id));

create table projects(project_id int primary key,project_name varchar(50),dept_id int,start_date date,end_date date,budget int,foreign key (dept_id) references departments(dept_id));
 create table assignment(assign int primary key,emp_id int,project_id int,hours_worked int,foreign key (emp_id) references employees(emp_id),foreign key (project_id) references projects(project_id));

INSERT INTO departments VALUES
(1,'Engineering','Kochi'),
(2,'Sales','Bengaluru'),
(3,'HR','Kochi'),
(4,'Finance','Chennai'),
(5,'Marketing','Bengaluru'),
(6,'Support','Chennai');
 
INSERT INTO employees VALUES
(1,'Ramesh Iyer','Director',1,NULL,'2015-04-01',185000,'Kochi'),
(2,'Lakshmi Nair','Engineering Manager',1,1,'2018-06-15',120000,'Kochi'),
(3,'Aditya Menon','Software Engineer',1,2,'2022-07-11',75000,'Kochi'),
(4,'Nisha Thomas','Software Engineer',1,2,'2023-01-09',72000,'Kochi'),
(5,'Farhan Ali','Data Analyst',1,2,'2024-08-05',60000,'Kochi'),
(6,'Pooja Sharma','Sales Manager',2,1,'2017-03-20',110000,'Bengaluru'),
(7,'Karthik Rao','Sales Executive',2,6,'2021-09-01',52000,'Bengaluru'),
(8,'Ananya Reddy','Sales Executive',2,6,'2023-05-22',50000,'Bengaluru'),
(9,'Mohan Das','Sales Executive',2,6,'2024-02-12',50000,'Bengaluru'),
(10,'Sreeja Pillai','HR Manager',3,1,'2019-11-04',90000,'Kochi'),
(11,'Binu Joseph','HR Executive',3,10,'2024-10-01',45000,'Kochi'),
(12,'Varun Kapoor','Finance Manager',4,1,'2016-08-08',105000,'Chennai'),
(13,'Deepa Raman','Accountant',4,12,'2022-03-14',58000,'Chennai'),
(14,'Imran Sheikh','Support Lead',6,1,'2020-01-27',68000,'Chennai'),
(15,'Gayathri Nambiar','Support Executive',6,14,'2025-01-06',38000,'Chennai'),
(16,'Tessa George','Trainee',1,2,'2025-06-02',NULL,'Kochi');
 
INSERT INTO projects VALUES
(1,'Customer Portal',1,'2025-01-15','2025-06-30',1200000),
(2,'Sales Dashboard',2,'2025-02-01','2025-04-30',400000),
(3,'Payroll Automation',3,'2025-03-01',NULL,600000),
(4,'Cost Audit',4,'2025-04-01','2025-05-31',250000),
(5,'Brand Campaign',5,'2025-05-01',NULL,500000);
 
INSERT INTO assignment VALUES
(1,2,1,120),(2,3,1,310),(3,4,1,290),(4,5,1,150),(5,16,1,80),
(6,5,2,90),(7,6,2,60),(8,7,2,140),(9,8,2,130),
(10,10,3,100),(11,11,3,160),(12,5,3,40),
(13,12,4,75),(14,13,4,180);

-- q1
select emp_name,salary,job_title from employees where city="kochi"  order by salary desc;
-- q2
select  city,count(*) as empolyeesineachcity from employees group by city order by empolyeesineachcity ;
-- q3 
select emp_name,hire_date from employees where hire_date>="2023-01-01" order by hire_date asc;
-- q4
select * from  employees where salary is null;
-- q5
SELECT e.emp_name, e.job_title, d.dept_name FROM employees e JOIN departments d ON e.dept_id = d.dept_id WHERE d.dept_name IN ('Sales', 'HR') ORDER BY d.dept_name, e.emp_name;

-- q6
SELECT d.dept_name, COUNT(e.emp_id) AS headcount, AVG(e.salary) AS avg_salary, MAX(e.salary) AS max_salary FROM departments d LEFT JOIN employees e ON d.dept_id = e.dept_id GROUP BY d.dept_id, d.dept_name ORDER BY headcount DESC;
 -- q7
 SELECT d.dept_name, AVG(e.salary) AS average_salary FROM departments d JOIN employees e ON d.dept_id = e.dept_id GROUP BY d.dept_id, d.dept_name HAVING AVG(e.salary) >(SELECT AVG(salary) FROM employees);
       
-- q8   
       
    SELECT e.emp_id,e.emp_name,COALESCE(m.emp_name, 'No manager') AS manager_name FROM employees e LEFT JOIN employees m ON e.manager_id = m.emp_id ORDER BY e.emp_id;   
       
       
-- q14 
-- increase salary of employee based on their workforce 
-- increase the staff based on workforce
 


