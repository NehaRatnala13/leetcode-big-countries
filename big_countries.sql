-- Solution for LeetCode 595: Big Countries
SELECT name, population, area 
FROM World 
WHERE population >= 25000000 OR area >= 3000000;
