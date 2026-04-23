create database CompanyDB;
use CompanyDB;
create table Department (
    dept_id INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100)
);


create table Employee (
    emp_id INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    emp_name VARCHAR(100) NOT NULL,
    gender INT DEFAULT 1,
    birth_date DATE,
    salary DECIMAL,
    dept_id INT,
    foreign key (dept_id) references Department(dept_id) on update cascade
);

create table Project (
    project_id INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    project_name VARCHAR(100) NOT NULL,
    emp_id INT,
    start_date DATE DEFAULT (CURRENT_DATE),
    end_date DATE,
    foreign key (emp_id) references Employee(emp_id)
);

alter table Employee 
add email varchar(100) unique;

alter table Project 
MODIFY project_name varchar(100);

alter table Project 
add constraint chk_date check (end_date >= start_date);

insert into Department (dept_id, dept_name, location) value
(1, 'IT', 'Ha Noi'),
(2, 'HR', 'HCM'),
(3, 'Marketing', 'Da Nang');

insert into Employee (emp_id, emp_name, gender, birth_date, salary, dept_id, email) value
(1, 'Nguyen Van A', 1, '1990-01-15', 1500, 1, 'a@gmail.com'),
(2, 'Tran Thi B', 0, '1995-05-20', 1200, 1, 'b@gmail.com'),
(3, 'Le Minh C', 1, '1988-10-10', 2000, 2, 'c@gmail.com'),
(4, 'Pham Thi D', 0, '1992-12-05', 1800, 3, 'd@gmail.com');

insert into Project (project_id, project_name, emp_id, start_date, end_date) value
(101, 'Website Redesign', 1, '2024-01-01', '2024-06-01'),
(102, 'Recruitment System', 3, '2024-02-01', '2024-08-01'),
(103, 'Marketing Campaign', 4, '2024-03-01', null);

update Employee 
set salary = salary + 200 
where dept_id = 1;

update Project 
set end_date = '2024-12-31' 
where end_date is null;

delete from Project 
where start_date < '2024-02-01';

select
    emp_name, 
    email, 
    case
        when gender = 1 then 'Nam' 
        else 'Nữ' 
    end as gender_name
from Employee;

select
    Employee.emp_name, 
    Employee.salary, 
    Department.dept_name 
from Employee
inner join Department on Employee.dept_id = Department.dept_id;
