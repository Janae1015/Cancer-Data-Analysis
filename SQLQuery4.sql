-- Identify available age groups
SELECT DISTINCT AGE
FROM dbo.CancerDataClean
ORDER BY AGE;

-- Identify available reporting years
SELECT DISTINCT YEAR
FROM dbo.CancerDataClean
ORDER BY YEAR;

-- Identify available sex categories
SELECT DISTINCT SEX
FROM dbo.CancerDataClean;

-- Identify available racial groups
SELECT DISTINCT RACE
FROM dbo.CancerDataClean;

-- Identify available event types
SELECT DISTINCT EVENT_TYPE
FROM dbo.CancerDataClean;

-- Analyze cancer incidence by age group
SELECT AGE, CancerCount, CancerRate
FROM dbo.CancerDataClean
WHERE EVENT_TYPE = 'Incidence'
AND RACE = 'All Races'
AND SEX = 'Male and Female'
AND SITE = 'All Cancer Sites Combined'
AND YEAR = '2023'
AND CancerRate IS NOT NULL
ORDER BY CancerRate DESC;

-- Analyze cancer mortality by age group
SELECT AGE, CancerCount, CancerRate
FROM dbo.CancerDataClean
WHERE EVENT_TYPE = 'Mortality'
AND RACE = 'All Races'
AND SEX = 'Male and Female'
AND SITE = 'All Cancer Sites Combined'
AND YEAR = '2023'
AND CancerRate IS NOT NULL
ORDER BY CancerRate DESC;

-- Analyze cancer incidence by sex
SELECT AGE, SEX, CancerCount, CancerRate
FROM dbo.CancerDataClean
WHERE EVENT_TYPE = 'Incidence'
AND RACE = 'All Races'
AND SEX IN ('Male', 'Female')
AND SITE = 'All Cancer Sites Combined'
AND YEAR = '2023'
AND CancerRate IS NOT NULL
ORDER BY AGE, CancerRate DESC;

-- Analyze cancer incidence by race
SELECT AGE, RACE, CancerCount, CancerRate
FROM dbo.CancerDataClean
WHERE EVENT_TYPE = 'Incidence'
AND SEX = 'Male and Female'
AND SITE = 'All Cancer Sites Combined'
AND YEAR = '2023'
AND AGE = '65-69'
AND RACE <> 'All Races'
AND CancerRate IS NOT NULL
ORDER BY CancerRate DESC;

-- Identify top 10 cancer site categories
SELECT TOP 10 SITE, CancerCount, CancerRate
FROM dbo.CancerDataClean
WHERE EVENT_TYPE = 'Incidence'
AND RACE = 'All Races'
AND SEX = 'Male and Female'
AND YEAR = '2023'
AND AGE = '65-69'
AND SITE <> 'All Cancer Sites Combined'
AND CancerRate IS NOT NULL
ORDER BY CancerRate DESC;

-- Analyze yearly cancer trends
SELECT YEAR, EVENT_TYPE, CancerCount, CancerRate
FROM dbo.CancerDataClean
WHERE RACE = 'All Races'
AND SEX = 'Male and Female'
AND SITE = 'All Cancer Sites Combined'
AND AGE = '65-69'
AND TRY_CAST(YEAR AS INT) BETWEEN 1999 AND 2023
AND CancerRate IS NOT NULL
ORDER BY YEAR, EVENT_TYPE;
