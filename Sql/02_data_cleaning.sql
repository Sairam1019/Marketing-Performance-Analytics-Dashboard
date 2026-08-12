-- Convert imported date values
ALTER TABLE marketing_data
MODIFY COLUMN date VARCHAR(25);

UPDATE marketing_data
SET date = STR_TO_DATE(date, '%d-%m-%Y %H:%i');

-- Fix Social Media spelling
UPDATE marketing_data
SET channel = 'Social Media'
WHERE channel = 'Socail Media';

-- Check region values
SELECT DISTINCT region
FROM marketing_data
ORDER BY region;

-- Fix region spelling variations found during validation
UPDATE marketing_data
SET region = 'North'
WHERE LOWER(TRIM(region)) IN ('north', 'norht', 'nort');

-- Verify cleaned regions
SELECT DISTINCT region
FROM marketing_data
ORDER BY region;

SET SQL_SAFE_UPDATES = 0;
