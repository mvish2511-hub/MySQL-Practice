/* Question
Write an SQL query to find all salespeople and customers located in the city of London.

Description
Write a single SQL query using UNION to find all salespeople and customers located in the city of London as a table with columns ID, name and type ('Salesman' or 'Customer').

Table_1:

salesman_id | name | city | commission
-------------+------------+----------+------------
5001 | James Hoog | New York | 0.15
5002 | Nail Knite | Paris | 0.13
5005 | Pit Alex | London | 0.11
5006 | Mc Lyon | Paris | 0.14
5007 | Paul Adam | Rome | 0.13
5003 | Lauson Hen | San Jose | 0.12

Table_2:

customer_id | cust_name | city | grade | salesman_id
-------------+----------------+------------+-------+-------------
3002 | Nick Rimando | New York | 100 | 5001
3007 | Brad Davis | New York | 200 | 5001
3005 | Graham Zusi | California | 200 | 5002
3008 | Julian Green | London | 300 | 5002
3004 | Fabian Johnson | Paris | 300 | 5006
3009 | Geoff Cameron | Berlin | 100 | 5003
3003 | Jozy Altidor | Moscow | 200 | 5007
*/

SELECT salesman_id AS ID,
       name,
       'Salesman' AS type
FROM salesman
WHERE city = 'London'

UNION

SELECT customer_id AS ID,
       cust_name AS name,
       'Customer' AS type
FROM customer
WHERE city = 'London';
