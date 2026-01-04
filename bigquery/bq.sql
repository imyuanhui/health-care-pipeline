-- 1) Age: risk by age group
CREATE OR REPLACE VIEW `cc-hadoop-480211.cc_diabetes.risk_age` AS
SELECT
  feature,
  count_0,
  count_1,
  readmission_rate,
  REGEXP_EXTRACT(feature, r'age=(.+)') AS age_group
FROM `cc-hadoop-480211.cc_diabetes.risk_by_feature`
WHERE feature LIKE 'age=%';


-- 2) Gender: risk by gender
CREATE OR REPLACE VIEW `cc-hadoop-480211.cc_diabetes.risk_gender` AS
SELECT
  feature,
  count_0,
  count_1,
  readmission_rate,
  REGEXP_EXTRACT(feature, r'gender=(.+)') AS gender
FROM `cc-hadoop-480211.cc_diabetes.risk_by_feature`
WHERE feature LIKE 'gender=%';


-- 3) Labs: risk by number of lab procedures
CREATE OR REPLACE VIEW `cc-hadoop-480211.cc_diabetes.risk_labs` AS
WITH labs AS (
  SELECT
    feature,
    count_0,
    count_1,
    readmission_rate,
    CAST(REGEXP_EXTRACT(feature, r'=(\d+)') AS INT64) AS labs_num
  FROM `cc-hadoop-480211.cc_diabetes.risk_by_feature`
  WHERE feature LIKE 'labs=%'
)
SELECT
  feature,
  count_0,
  count_1,
  readmission_rate,
  labs_num
FROM labs
ORDER BY labs_num;


-- 4) Meds: risk by number of medications
CREATE OR REPLACE VIEW `cc-hadoop-480211.cc_diabetes.risk_med` AS
WITH meds AS (
  SELECT
    feature,
    count_0,
    count_1,
    readmission_rate,
    CAST(REGEXP_EXTRACT(feature, r'=(\d+)') AS INT64) AS meds_num
  FROM `cc-hadoop-480211.cc_diabetes.risk_by_feature`
  WHERE feature LIKE 'med=%'
)
SELECT
  feature,
  count_0,
  count_1,
  readmission_rate,
  meds_num
FROM meds
ORDER BY meds_num;


-- 5) Admission type: risk by admission type
CREATE OR REPLACE VIEW `cc-hadoop-480211.cc_diabetes.risk_admission_type` AS
SELECT
  feature,
  count_0,
  count_1,
  readmission_rate,
  REGEXP_EXTRACT(feature, r'admission_type=(.+)') AS admission_type
FROM `cc-hadoop-480211.cc_diabetes.risk_by_feature`
WHERE feature LIKE 'admission_type=%';
