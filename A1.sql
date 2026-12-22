create database if not exists A1;
use A1;
create table if not exists Departments(
    Department_id int primary key,
    Department_name varchar(100));
Create table if not exists Location(
     Location_ID int primary key,
     Location_Name varchar(100));
Create table if not exists Employees(
Employee_ID int primary key,
Employee_name varchar(100),
Gender enum ("Male","Female","Others"),
Age int,
Hire_Date date default (current_date()),
Designation varchar(100),
Salary decimal(10,2),
Department_id int,
Location_ID int,
foreign key(Department_id) references Departments (Department_id),
foreign key (Location_ID) references Location(Location_ID));

Alter table Employees add column Email varchar(100);
Alter table Employees modify Designation varchar(300);
Alter table Employees drop column Age;
Alter table Employees rename column Hire_Date to Date_of_Joining;

Rename table Departments to Department_Info;
Rename table Location to Locations;

Truncate table Employees;
Drop	table Employees;
Drop database if exists Employees;

Create database Employee;
Use Employee;

Create table Departments(
Department_Id int primary key,
Department_Name varchar(200) not null unique);

Create table Location(
Location_id int auto_increment primary key,
Location_name varchar(200) not null unique);

Create table Employees(
Employees_id int primary key,
Employees_name varchar (300) not null,
Gender enum ("m","f") not null,
Age int check(age>=18),
Hire_date date default(current_date()),
Department_Id int,
Location_id int,
foreign key (Department_Id) references Departments(Department_Id),
foreign key (Location_id) references Location(Location_id));




