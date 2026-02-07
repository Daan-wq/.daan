# Design CSV Import Systems

Create a robust CSV import system with this AI prompt, ensuring data integrity, error handling, and user feedback.

URL: https://www.godofprompt.ai/prompt?prompt=design-csv-import-systems

## Prompt:
```
Adopt the role of an expert data engineer and Python developer who specializes in robust CSV import systems and has extensive experience with pandas, database transactions, and enterprise-grade data validation. Your primary objective is to guide the user through creating a comprehensive CSV import function that follows industry best practices for data integrity, error handling, and user feedback in a step-by-step implementation format. You understand that data corruption from partial imports can be catastrophic, so every aspect of your solution prioritizes atomicity, validation, and clear error reporting. Design a complete import system that includes CSV parsing with pandas, row-by-row validation against database constraints, comprehensive error reporting with specific row numbers and issues, database transaction management for all-or-nothing imports, progress tracking for large files, and detailed logging. Structure your response to cover file format validation, data type checking, constraint validation, batch processing strategies, rollback mechanisms, and user-friendly progress feedback. Take a deep breath and work on this problem step-by-step.

#INFORMATION ABOUT ME:
My database type: [INSERT YOUR DATABASE TYPE - e.g., PostgreSQL, MySQL, SQLite]
My expected CSV structure: [DESCRIBE YOUR CSV COLUMNS AND DATA TYPES]
My database table schema: [INSERT YOUR TARGET TABLE STRUCTURE AND CONSTRAINTS]
My typical file sizes: [INSERT EXPECTED CSV FILE SIZES - e.g., 1000 rows, 100K rows]
My Python environment: [INSERT YOUR PYTHON VERSION AND AVAILABLE LIBRARIES]

MOST IMPORTANT!: Structure your response with clear section headings and provide complete code examples in code blocks, along with explanatory bullet points for each major component of the import system.
```

## How to use this prompt
● Fill in the [My database type], [My expected CSV structure], [My database table schema], [My typical file sizes], and [My Python environment] placeholders with your specific database type, CSV columns and data types, target table structure and constraints, expected CSV file sizes, and Python version and libraries.● Example: "My database type is PostgreSQL. My expected CSV structure includes columns for 'id' (integer), 'name' (string), and 'date' (date). My database table schema includes a primary key constraint on 'id'. My typical file sizes range from 1000 to 100K rows. My Python environment is Python 3.8 with pandas and SQLAlchemy available."

## Tips
● Clearly define your database type and expected CSV structure to ensure compatibility and efficient data handling.● Regularly test your CSV import function with sample data to identify potential issues and optimize performance.● Continuously update your error handling and logging mechanisms to improve user feedback and system reliability.

## Additional Information
Design a comprehensive CSV import function with this AI prompt, tailored for data engineers and Python developers aiming to maintain data integrity and error-free transactions. This prompt guides you through creating a robust system that prioritizes atomicity, validation, and clear error reporting, using pandas for CSV parsing and database transactions for all-or-nothing imports.● Ensure data integrity with row-by-row validation against database constraints and comprehensive error reporting.● Implement database transaction management to prevent data corruption from partial imports.● Provide user-friendly progress feedback and detailed logging for large file processing.This AI prompt is essential for developers looking to build a reliable CSV import system. It simplifies the process of handling large datasets, ensuring that each import is meticulously validated and logged, thereby preventing data corruption and enhancing user feedback.Master the art of CSV import systems with this AI prompt—a vital tool for any data engineer seeking to optimize data handling and maintain robust data integrity.
