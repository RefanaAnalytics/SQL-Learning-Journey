--WHERE OPERATOR
SELECT * FROM employee WHERE Location='Chennai';

--AND & OR OPERATOR Also It's Multiple Use 
SELECT * FROM employee WHERE Location='Chennai' AND Age>='40';
SELECT * FROM employee WHERE Location='Chennai' OR Location='Madurai';
SELECT * FROM employee WHERE Location='Chennai' AND Jobrole='Web Developer' AND Age>='30';
SELECT * FROM employee WHERE (Location='Chennai' OR Location='Madurai') AND Age>='30';

--LIKE 
--PERCENTAGE - Zero or More characters
SELECT Location FROM employee WHERE Location LIKE 'C%';
SELECT Location FROM employee WHERE Location LIKE '%i';
SELECT Location FROM employee WHERE Location LIKE '%nn%';
SELECT Location FROM employee WHERE Location LIKE '%lo%';
SELECT Location FROM employee WHERE Location LIKE 'B%e';
SELECT Location FROM employee WHERE Location LIKE 'Che%';

--UNDERSCORE(__) - Exactly Only ONE charecter
SELECT Location FROM employee WHERE Location LIKE 'Che____';
SELECT Location FROM employee WHERE Location LIKE 'C_i%';

--ILIKE Incase Sensitive (Accept Capital And Small Letters)
SELECT Location FROM employee WHERE Location ILIKE 'c%';

--SIMILAR TO
SELECT Location FROM employee WHERE Location SIMILAR TO '[M%i]%';
SELECT Location FROM employee WHERE Location SIMILAR TO '(Ch|Co|Ma)%';