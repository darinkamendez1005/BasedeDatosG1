## Compañia

```sql
CREATE DATABASE compañia;

USE compañia;

CREATE TABLE employee (
ssn VARCHAR(11) PRIMARY KEY,
name VARCHAR(30) NOT NULL,
last_name VARCHAR(50) NOT NULL,
address VARCHAR(200) NOT NULL,
salary DECIMAL(10,2) CHECK (salary > 0.0) NOT NULL,
sex CHAR(1) NOT NULL,
birthday DATETIME2 NOT NULL,
number_departament INT NOT NULL,
boss VARCHAR(11) NOT NULL,
FOREIGN KEY (boss) REFERENCES employee(ssn)
);

CREATE TABLE departament (
number_departament INT PRIMARY KEY,
name_departament VARCHAR(100) UNIQUE NOT NULL,
manager_ssn VARCHAR(11) NOT NULL,
start_date DATETIME2 NOT NULL,
FOREIGN KEY (manager_ssn) REFERENCES employee(ssn)
);

CREATE TABLE location (
number_departament INT NOT NULL,
name_location VARCHAR(100) NOT NULL,
PRIMARY KEY (number_departament, name_location),
FOREIGN KEY (number_departament) REFERENCES departament(number_departament)
);

CREATE TABLE projec (
number_projec INT NOT NULL,
name_projec VARCHAR(100) NOT NULL,
location VARCHAR(100) NOT NULL,
number_departament INT NOT NULL,
PRIMARY KEY (number_projec, name_projec),
FOREIGN KEY (number_departament) REFERENCES departament(number_departament)
);

CREATE TABLE work_on (
ssn VARCHAR(11) NOT NULL,
number_projec INT NOT NULL,
name_projec VARCHAR(100) NOT NULL,
hours DECIMAL(5,2) CHECK (hours > 0) NOT NULL,
PRIMARY KEY (ssn, number_projec, name_projec),
FOREIGN KEY (ssn) REFERENCES employee(ssn),
FOREIGN KEY (number_projec, name_projec) REFERENCES projec(number_projec, name_projec)
);

CREATE TABLE dependet (
ssn VARCHAR(11) NOT NULL,
name VARCHAR(100) NOT NULL,
sex CHAR(1) NOT NULL,
birthday DATETIME2 NOT NULL,
relationship VARCHAR(50) NOT NULL,
PRIMARY KEY (ssn, name),
FOREIGN KEY (ssn) REFERENCES employee(ssn)
);
```

![Compañia](../../Img/SQL/compañia%20-%20dbo.png)