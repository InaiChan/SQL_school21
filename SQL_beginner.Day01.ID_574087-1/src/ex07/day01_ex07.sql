SELECT order_date , CONCAT(person.name, ' (age:', person.age, ')') AS person_information FROM person_order 
 join person on person.id = person_order.person_id
order by order_date ASC, person_information ASC;
    