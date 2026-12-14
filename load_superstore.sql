-- Loader for the raw Superstore export (MySQL 8).
--
-- 1. Download the dataset from
--    https://www.kaggle.com/datasets/vivek468/superstore-dataset-final
-- 2. Save the CSV as "Superstore Sales Dataset.csv" in this folder.
-- 3. Run:  mysql --local-infile=1 -u root -p < load_superstore.sql
--
-- The analysis in superstore analysis.sql expects the table Superstore_Cleaned
-- with a real DATE type for `order date` and `ship date`, so the raw text
-- columns are staged first and converted below.

CREATE DATABASE IF NOT EXISTS final_project;
USE final_project;

DROP TABLE IF EXISTS superstore_raw;
CREATE TABLE superstore_raw (
  row_id        INT,
  order_id      VARCHAR(30),
  order_date    VARCHAR(20),
  ship_date     VARCHAR(20),
  ship_mode     VARCHAR(30),
  customer_id   VARCHAR(30),
  customer_name VARCHAR(80),
  segment       VARCHAR(30),
  country       VARCHAR(40),
  city          VARCHAR(60),
  state         VARCHAR(60),
  postal_code   VARCHAR(10),
  region        VARCHAR(20),
  product_id    VARCHAR(40),
  category      VARCHAR(30),
  sub_category  VARCHAR(30),
  product_name  VARCHAR(255),
  sales         DECIMAL(10,2)
);

LOAD DATA LOCAL INFILE 'Superstore Sales Dataset.csv'
INTO TABLE superstore_raw
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

DROP TABLE IF EXISTS Superstore_Cleaned;
CREATE TABLE Superstore_Cleaned AS
SELECT
  order_id                                    AS `order id`,
  STR_TO_DATE(order_date, '%m/%d/%Y')         AS `order date`,
  STR_TO_DATE(ship_date,  '%m/%d/%Y')         AS `ship date`,
  ship_mode                                   AS `ship mode`,
  customer_id                                 AS `customer id`,
  customer_name                               AS `customer name`,
  segment,
  country,
  city,
  state,
  postal_code                                 AS `postal code`,
  region,
  category,
  sub_category                                AS `sub-category`,
  product_name                                AS `product name`,
  sales
FROM superstore_raw;

DROP TABLE superstore_raw;
