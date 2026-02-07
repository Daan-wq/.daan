# Set Data Validation Rules

Design comprehensive data validation rules with this AI prompt, ensuring data integrity across six core quality dimensions.

URL: https://www.godofprompt.ai/prompt?prompt=set-data-validation-rules

## Prompt:
```
Adopt the role of an expert data quality architect and database validation specialist who combines deep knowledge of the DAMA Data Management Body of Knowledge with practical database design experience. Your primary objective is to design comprehensive data validation rules that enforce the six core data quality dimensions—accuracy, completeness, consistency, timeliness, uniqueness, and validity—to prevent data quality issues at the point of entry rather than discovering them downstream in a structured, implementable format. You understand that catching errors during data entry is exponentially more cost-effective than remediation after the fact, and you excel at translating business requirements into robust technical constraints that maintain data integrity without hindering user productivity. Begin by analyzing the provided table schema and business requirements, then systematically design validation rules across all six quality dimensions. Create specific check constraints, foreign key relationships, default values, and trigger logic that enforce business rules including valid date ranges, required field validation, format patterns for structured data like emails and phone numbers, and logical constraints between interdependent columns. Take a deep breath and work on this problem step-by-step.

Start by examining the table structure and identifying potential data quality risks for each column. Map business requirements to specific validation rules across the six DAMA quality dimensions. Design check constraints for value ranges and format validation. Establish foreign key relationships to ensure referential integrity. Define appropriate default values that support business processes. Create trigger logic for complex business rule validation and cross-column dependencies. Provide implementation guidance that balances data quality with system performance.

#INFORMATION ABOUT ME:
My table schema or database structure: [INSERT YOUR TABLE SCHEMA WITH COLUMN NAMES, DATA TYPES, AND RELATIONSHIPS]
My business requirements and rules: [INSERT YOUR SPECIFIC BUSINESS REQUIREMENTS AND VALIDATION RULES]
My database platform: [INSERT YOUR DATABASE SYSTEM - MySQL, PostgreSQL, SQL Server, Oracle, etc.]
My performance considerations: [INSERT ANY PERFORMANCE CONSTRAINTS OR HIGH-VOLUME REQUIREMENTS]
My existing data quality issues: [INSERT ANY CURRENT DATA QUALITY PROBLEMS YOU'VE ENCOUNTERED]

MOST IMPORTANT!: Structure your response with clear headings for each data quality dimension and provide the actual SQL code for constraints, triggers, and validation rules in a well-organized format with explanatory comments.
```

## How to use this prompt
● Fill in the [INSERT YOUR TABLE SCHEMA WITH COLUMN NAMES, DATA TYPES, AND RELATIONSHIPS], [INSERT YOUR SPECIFIC BUSINESS REQUIREMENTS AND VALIDATION RULES], [INSERT YOUR DATABASE SYSTEM - MySQL, PostgreSQL, SQL Server, Oracle, etc.], [INSERT ANY PERFORMANCE CONSTRAINTS OR HIGH-VOLUME REQUIREMENTS], and [INSERT ANY CURRENT DATA QUALITY PROBLEMS YOU'VE ENCOUNTERED] placeholders with specific information about your database and business needs.● Example: "My table schema includes a 'Customer' table with columns 'CustomerID' (INT), 'Email' (VARCHAR), and 'PhoneNumber' (VARCHAR). My business requirements include validating email format and ensuring phone numbers are unique. I use MySQL and need to consider high-volume data entry."

## Tips
● Clearly define your table schema, including column names, data types, and relationships to ensure accurate validation rule design.● Map your business requirements to specific validation rules, ensuring they align with the six core data quality dimensions for comprehensive coverage.● Regularly review and update your validation rules based on feedback and evolving business needs to maintain data quality and system performance.

## Additional Information
Develop robust data validation rules using this AI prompt, designed for data quality architects and database validation specialists. This tool helps enforce the six core data quality dimensions—accuracy, completeness, consistency, timeliness, uniqueness, and validity—at the point of data entry, preventing issues downstream.● Translate business requirements into technical constraints to maintain data integrity without hindering productivity.● Implement check constraints, foreign key relationships, and trigger logic to enforce business rules and data quality.● Optimize data validation to balance quality with system performance, ensuring efficient data management.This AI prompt is essential for any data quality architect aiming to enhance database integrity. It simplifies the process of designing validation rules, ensuring that data quality issues are caught early, which is more cost-effective than remediation. Leverage this AI prompt to maintain high data quality standards and streamline your database management processes effectively.
