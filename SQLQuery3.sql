SELECT TOP 100*
FROM dbo.BYAGE;

SELECT COUNT(*) AS TotalRecords
FROM dbo.BYAGE;

--Identify different cancer types 
SELECT DISTINCT SITE
FROM dbo.BYAGE;

--Check for supressed cancer counts
SELECT COUNT(*) AS SuppressedRecords
FROM dbo.BYAGE
WHERE [COUNT] = '~';

--Check for missing cancer counts 
SELECT COUNT(*) AS MissingRecords
FROM dbo.BYAGE
WHERE [COUNT] IS NULL
	OR LTRIM(RTRIM([COUNT])) = '';

--Identify nonumeric cancer counts
SELECT DISTINCT [COUNT]
FROM dbo.BYAGE
WHERE TRY_CAST([COUNT] AS BIGINT) IS NULL;

-- Create a cleaned cancer dataset
SELECT
    AGE,
    TRY_CAST(CI_LOWER AS DECIMAL(18,4)) AS CI_Lower,
    TRY_CAST(CI_UPPER AS DECIMAL(18,4)) AS CI_Upper,
    TRY_CAST([COUNT] AS BIGINT) AS CancerCount,
    EVENT_TYPE,
    POPULATION,
    RACE,
    TRY_CAST(RATE AS DECIMAL(18,4)) AS CancerRate,
    SEX,
    SITE,
    YEAR
INTO dbo.CancerDataClean
FROM dbo.BYAGE;

--Preview cleaned cancer data
SELECT TOP 100 *
FROM dbo.CancerDataClean;

--Verify cleaned dataset record count
SELECT COUNT(*) AS TotalCleanedRecords
FROM dbo.CancerDataClean;

-- Identify available age groups
SELECT DISTINCT AGE
FROM dbo.CancerDataClean
ORDER BY AGE;

-- Identify available reporting years
SELECT DISTINCT YEAR
FROM dbo.CancerDataClean
ORDER BY YEAR;

