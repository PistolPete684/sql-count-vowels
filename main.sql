-- # write your SQL statement here: you are given a table 'getcount' with column 'str', return a table with column 'str' and your result in a column named 'res'.
-- Select statement choosing the str column and an alias column 'res'
SELECT 
  str, 
  -- Calculate the length of the original string
  LENGTH(str) 
    -- Subtract the length of the the string without the vowel in question
    -- This substraction is not cumulative - each REPLACE() is applied independently to the original string
    -- - But here, each REPLACE() starts fresh from LOWER(str), so you're always subtracting from the full original string.
    -- Use replace function to search the string, for 'a' and replace it with ''
    -- Use the lower function to turn all letter to lower case to 'clean' the data
    -LENGTH(REPLACE(LOWER(str), 'a', ''))
    -LENGTH(REPLACE(LOWER(str), 'e', ''))
    -LENGTH(REPLACE(LOWER(str), 'i', ''))
    -LENGTH(REPLACE(LOWER(str), 'o', ''))
    -LENGTH(REPLACE(LOWER(str), 'u', '')) AS res 
FROM getcount;