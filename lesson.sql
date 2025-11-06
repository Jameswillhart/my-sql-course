SELECT 
    ps.PatientId
    ,ps.Hospital
    ,ps.ward
    ,ps.AdmittedDate
    ,ps.DischargeDate
    ,DATEADD(WEEK, -2, ps.AdmittedDate) AS ReminderDate
    ,DATEDIFF(DAY, ps.admitteddate, ps.dischargedate) +1 AS DaysInHospital
FROM PatientStay ps --ps is table alias - convention is lower case for alias
WHERE ps.Hospital IN ('pruh', 'Kingston')
ORDER BY
     ps.PatientId DESC
--    , DischargeDate DESC
--and Ward in ('day surgery', 'general surgery')
--and ward like '%surgery'
--and AdmittedDate between '2024-02-27' and '2024-03-01' --region indipendent date format
--and AdmittedDate <='2024-03-02'


--SELECT DATEADD(WEEK, -2, '2025-11-06')
--SELECT DATEDIFF(DAY, '2025-11-06', '2025-11-10')+1
select * from DimHospitalBad
select * from patientstay

select
    ps.PatientId
    , ps.AdmittedDate
    , h.HospitalType
    , ps.Hospital
    , h.Hospital
from PatientStay ps RIGHT join DimHospitalBad h on ps.hospital=h.hospital    --WHERE h.HospitalType is NULL

/* Join is the deafult inner join on its own.   
Never use right joins as a rule.
LEFT JOIN Everyting in Key Field table and the items that match from the right DIMENSION/META/FACTtable
FULL OUTER join tends to be for checking data quality
There are also CROSS Joins
INNER are for perfect referential integrity tables
*/

