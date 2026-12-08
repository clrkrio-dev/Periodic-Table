# Periodic Table Database

A command-line application built with Bash and PostgreSQL that allows users to search for chemical elements using their atomic number, chemical symbol, or element name.

The project uses a relational database to organize information about chemical elements, their physical properties, and their classifications. It demonstrates fundamental database management concepts, SQL queries, relational table structures, and Bash scripting.

## Project Overview

The Periodic Table Database provides an interactive way to retrieve information about chemical elements through the terminal.

Users can search for an element by providing one of the following:

- Atomic Number
- Chemical Symbol
- Element Name

Once an element is found, the application retrieves and displays its corresponding information, including its classification, atomic mass, melting point, and boiling point.

## Features

- **Element Search:** Search for chemical elements using their atomic number, symbol, or name.
- **Element Information:** Retrieve detailed information about each element.
- **Element Classification:** Identify whether an element belongs to the metal, nonmetal, or metalloid category.
- **Relational Database:** Organize element information using interconnected PostgreSQL tables.
- **Command-Line Interface:** Interact with the database through a Bash script.
- **Input Validation:** Display appropriate messages when no search argument is provided or an element cannot be found.

## Technologies Used

- **Bash:** Handles command-line interaction and database queries.
- **PostgreSQL:** Stores and manages chemical element information.
- **SQL:** Performs data retrieval, table relationships, and database operations.

## Database Structure

The database consists of three main tables:

### 1. elements

Stores the basic information about each chemical element.

| Column | Description |
|---|---|
| atomic_number | Unique atomic number of the element |
| symbol | Chemical symbol |
| name | Element name |

### 2. properties

Stores the physical properties associated with each element.

| Column | Description |
|---|---|
| atomic_number | References the corresponding element |
| atomic_mass | Atomic mass in atomic mass units |
| melting_point_celsius | Melting point in Celsius |
| boiling_point_celsius | Boiling point in Celsius |
| type_id | References the element classification |

### 3. types

Stores the classification of chemical elements.

| Column | Description |
|---|---|
| type_id | Unique classification identifier |
| type | Element classification |

The database uses primary keys, foreign keys, and unique constraints to maintain relationships and data integrity.

## Project Structure

```text
Periodic-Table/
│
├── element.sh
├── periodic_table.sql
└── README.md
```

| File | Description |
|---|---|
| element.sh | Bash script that searches and displays element information |
| periodic_table.sql | PostgreSQL database dump containing the tables, constraints, and sample records |
| README.md | Project documentation |

## Installation and Setup

### Prerequisites

Make sure the following tools are installed:

- PostgreSQL
- Bash
- PostgreSQL command-line utility (`psql`)

### 1. Clone the Repository

```bash
git clone https://github.com/clrkrio-dev/Periodic-Table.git
```

Navigate to the project directory:

```bash
cd Periodic-Table
```

### 2. Set Up the Database

Import the SQL file using PostgreSQL:

```bash
psql -U postgres -f periodic_table.sql
```

The SQL dump creates the `periodic_table` database and its corresponding tables.

Note: The SQL dump includes a `DROP DATABASE` statement. Back up any existing database with the same name before importing.

### 3. Run the Application

Make the Bash script executable:

```bash
chmod +x element.sh
```

Execute the application:

```bash
./element.sh 1
```

The script uses the PostgreSQL username `freecodecamp` and database `periodic_table`. Configure your PostgreSQL authentication accordingly.

## Usage Examples

Search using an atomic number:

```bash
./element.sh 1
```

Search using a chemical symbol:

```bash
./element.sh H
```

Search using an element name:

```bash
./element.sh Hydrogen
```

The application returns the element's atomic number, name, symbol, classification, atomic mass, melting point, and boiling point.

## Learning Objectives

This project demonstrates practical experience with:

- Relational database design
- PostgreSQL database administration
- SQL SELECT statements
- INNER JOIN operations
- Primary keys and foreign keys
- Database normalization concepts
- Bash scripting
- Command-line application development
- Retrieving and formatting database records

## Author

**John Clarke Ballega**

Information Technology Student | Aspiring Machine Learning Engineer & Full-Stack Developer

GitHub: [@clrkrio-dev](https://github.com/clrkrio-dev)

## Credits

These projects were completed as part of the **[freeCodeCamp](https://www.freecodecamp.org/)** curriculum.

Special thanks to freeCodeCamp for providing the learning resources, project requirements, and hands-on exercises that helped develop my skills in Bash scripting, PostgreSQL, database management, and SQL.

Visit [freeCodeCamp](https://www.freecodecamp.org/) to explore their free programming courses and certifications.

This project was developed as part of my hands-on learning experience in database management, PostgreSQL, and Bash scripting.
