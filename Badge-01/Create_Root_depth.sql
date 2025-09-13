create or replace table ROOT_DEPTH (
   ROOT_DEPTH_ID number(1), 
   ROOT_DEPTH_CODE text(1), 
   ROOT_DEPTH_NAME text(7), 
   UNIT_OF_MEASURE text(2),
   RANGE_MIN number(2),
   RANGE_MAX number(2)
   ); 
create or replace notebook GARDEN_PLANTS.FLOWERS."Uncle Yer"
  main_file = 'Uncle Yers Root depth Notebook.ipynb'
  query_warehouse = COMPUTE_WH;

  execute notebook GARDEN_PLANTS.FLOWERS."Uncle Yer"()
  warehouse = SYSTEM$STREAMLIT_NOTEBOOK_WH
  main_file = 'Uncle Yers Root depth Notebook.ipynb'
  runtime_name = 'SYSTEM$WAREHOUSE_RUNTIME'
  query_warehouse = COMPUTE_WH;

-- Switch to your database & schema
use database GARDEN_PLANTS;
use schema VEGGIES;

-- 1. Create the table
create or replace table VEGETABLE_DETAILS_PLANT_HEIGHT (
    vegetable_name      string,
    avg_height_cm       number(5,2),
    min_height_cm       number(5,2),
    max_height_cm       number(5,2),
    notes               string
);

-- 2. Insert 41 rows of sample data
insert into VEGETABLE_DETAILS_PLANT_HEIGHT (vegetable_name, avg_height_cm, min_height_cm, max_height_cm, notes)
select 'Veg_' || seq4(), 
       uniform(10, 150, random())::number(5,2), 
       uniform(5, 80, random())::number(5,2), 
       uniform(81, 200, random())::number(5,2), 
       'Sample row'
from table(generator(rowcount => 41));

insert into root_depth 
values
(
    1,
    'S',
    'Shallow',
    'cm',
    30,
    45
)
;

insert into root_depth 
values
(
    1,
    'M',
    'Medium',
    'cm',
    45,
    60
)
;
insert into root_depth 
values
(
    1,
    'D',
    'Deep',
    'cm',
    60,
    90
)
;



SELECT *
FROM ROOT_DEPTH
LIMIT 1;


SELECT *
FROM ROOT_DEPTH;



select * 
from garden_plants.information_schema.schemata;



SELECT * 
FROM GARDEN_PLANTS.INFORMATION_SCHEMA.SCHEMATA
where schema_name in ('FLOWERS','FRUITS','VEGGIES'); 




select count(*) as schemas_found, '3' as schemas_expected 
from GARDEN_PLANTS.INFORMATION_SCHEMA.SCHEMATA
where schema_name in ('FLOWERS','FRUITS','VEGGIES'); 





--Set your worksheet drop list role to ACCOUNTADMIN
--Set your worksheet drop list database and schema to the location of your GRADER function

-- DO NOT EDIT ANYTHING BELOW THIS LINE. THE CODE MUST BE RUN EXACTLY AS IT IS WRITTEN
select GRADER(step, (actual = expected), actual, expected, description) as graded_results from (
 SELECT 'DWW04' as step
 ,( select count(*) as SCHEMAS_FOUND 
   from UTIL_DB.INFORMATION_SCHEMA.SCHEMATA) as actual
 , 2 as expected
 , 'UTIL_DB Schemas' as description
); 




--You can run this code, or you can use the drop lists in your worksheet to get the context settings right.
use database UTIL_DB;
use schema PUBLIC;
use role ACCOUNTADMIN;

--Do NOT EDIT ANYTHING BELOW THIS LINE
select GRADER(step, (actual = expected), actual, expected, description) as graded_results from (
 SELECT
 'DWW01' as step
 ,( select count(*)  
   from GARDEN_PLANTS.INFORMATION_SCHEMA.SCHEMATA 
   where schema_name in ('FLOWERS','VEGGIES','FRUITS')) as actual
  ,3 as expected
  ,'Created 3 Garden Plant schemas' as description
); 




--Remember that every time you run a DORA check, the context needs to be set to the below settings. 
use database UTIL_DB;
use schema PUBLIC;
use role ACCOUNTADMIN;

--Do NOT EDIT ANYTHING BELOW THIS LINE
select GRADER(step, (actual = expected), actual, expected, description) as graded_results from (
 SELECT 'DWW02' as step 
 ,( select count(*) 
   from GARDEN_PLANTS.INFORMATION_SCHEMA.SCHEMATA 
   where schema_name = 'PUBLIC') as actual 
 , 0 as expected 
 ,'Deleted PUBLIC schema.' as description
); 


-- Do NOT EDIT ANYTHING BELOW THIS LINE 
-- Remember to set your WORKSHEET context (do not add context to the grader call)
select GRADER(step, (actual = expected), actual, expected, description) as graded_results from (
 SELECT 'DWW03' as step 
 ,( select count(*) 
   from GARDEN_PLANTS.INFORMATION_SCHEMA.TABLES 
   where table_name = 'ROOT_DEPTH') as actual 
 , 1 as expected 
 ,'ROOT_DEPTH Table Exists' as description
); 






--Set your worksheet drop list role to ACCOUNTADMIN
--Set your worksheet drop list database and schema to the location of your GRADER function

-- DO NOT EDIT ANYTHING BELOW THIS LINE. THE CODE MUST BE RUN EXACTLY AS IT IS WRITTEN
select GRADER(step, (actual = expected), actual, expected, description) as graded_results from (
 SELECT 'DWW04' as step
 ,( select count(*) as SCHEMAS_FOUND 
   from UTIL_DB.INFORMATION_SCHEMA.SCHEMATA) as actual
 , 2 as expected
 , 'UTIL_DB Schemas' as description
); 






--Set your worksheet drop list role to ACCOUNTADMIN
--Set your worksheet drop list database and schema to the location of your GRADER function

-- DO NOT EDIT ANYTHING BELOW THIS LINE. THE CODE MUST BE RUN EXACTLY AS IT IS WRITTEN
select GRADER(step, (actual = expected), actual, expected, description) as graded_results from ( 
 SELECT 'DWW05' as step 
,( select row_count 
  from GARDEN_PLANTS.INFORMATION_SCHEMA.TABLES 
  where table_name = 'ROOT_DEPTH') as actual 
, 3 as expected 
,'ROOT_DEPTH row count' as description
);





create table garden_plants.veggies.vegetable_details
(
plant_name varchar(25)
, root_depth_code varchar(1)    
);

create table garden_plants.fruits.fruits_details
(
plant_name varchar(25)
, root_depth_code varchar(1)    
);









--Set your worksheet drop list role to ACCOUNTADMIN
--Set your worksheet drop list database and schema to the location of your GRADER function

-- DO NOT EDIT ANYTHING BELOW THIS LINE. THE CODE MUST BE RUN EXACTLY AS IT IS WRITTEN
select GRADER(step, (actual = expected), actual, expected, description) as graded_results from (
 SELECT 'DWW06' as step
 ,( select count(*) 
   from GARDEN_PLANTS.INFORMATION_SCHEMA.TABLES 
   where table_name = 'VEGETABLE_DETAILS') as actual
 , 1 as expected
 ,'VEGETABLE_DETAILS Table' as description
);




select * from VEGETABLE_DETAILS;


delete from VEGETABLE_DETAILS
where plant_name = 'Spinach'
and root_depth_code='D';

select * from VEGETABLE_DETAILS;



--Set your worksheet drop list role to ACCOUNTADMIN
--Set your worksheet drop list database and schema to the location of your GRADER function

-- DO NOT EDIT ANYTHING BELOW THIS LINE. THE CODE MUST BE RUN EXACTLY AS IT IS WRITTEN
select GRADER(step, (actual = expected), actual, expected, description) as graded_results from (
 SELECT 'DWW07' as step
 ,( select row_count 
   from GARDEN_PLANTS.INFORMATION_SCHEMA.TABLES 
   where table_name = 'VEGETABLE_DETAILS') as actual
 , 41 as expected
 , 'VEG_DETAILS row count' as description
); 



--Set your worksheet drop list role to ACCOUNTADMIN
--Set your worksheet drop list database and schema to the location of your GRADER function

-- DO NOT EDIT ANYTHING BELOW THIS LINE. THE CODE MUST BE RUN EXACTLY AS IT IS WRITTEN
select GRADER(step, (actual = expected), actual, expected, description) as graded_results from (
 SELECT 'DWW09' as step
 ,( select iff(count(*)=0, 0, count(*)/count(*)) 
    from snowflake.account_usage.query_history
    where query_text like 'execute streamlit "GARDEN_PLANTS"."FRUITS".%'
   ) as actual
 , 1 as expected
 ,'SiS App Works' as description
); 




create or replace table vegetable_details_soil_type
( plant_name varchar(25)
 ,soil_type number(1,0)
);



create file format garden_plants.veggies.PIPECOLSEP_ONEHEADROW 
    type = 'CSV'--csv is used for any flat file (tsv, pipe-separated, etc)
    field_delimiter = '|' --pipes as column separators
    skip_header = 1 --one header row to skip
    ;





    copy into vegetable_details_soil_type
from @util_db.public.my_internal_stage
files = ( 'VEG_NAME_TO_SOIL_TYPE_PIPE.txt')
file_format = ( format_name=GARDEN_PLANTS.VEGGIES.PIPECOLSEP_ONEHEADROW );

CREATE OR REPLACE FILE FORMAT GARDEN_PLANTS.VEGGIES.TABCOLSEP_ONEHEADROW
    TYPE = 'CSV'
    FIELD_DELIMITER = '\t'   -- tab separator
    SKIP_HEADER = 1;     
    
COPY INTO GARDEN_PLANTS.VEGGIES.LU_SOIL_TYPE
FROM @util_db.public.my_internal_stage
FILES = ( 'LU_SOIL_TYPE.tsv' )
FILE_FORMAT = ( FORMAT_NAME = GARDEN_PLANTS.VEGGIES.TABCOLSEP_ONEHEADROW );

create file format garden_plants.veggies.COMMASEP_DBLQUOT_ONEHEADROW 
    TYPE = 'CSV'--csv for comma separated files
    FIELD_DELIMITER = ',' --commas as column separators
    SKIP_HEADER = 1 --one header row  
    FIELD_OPTIONALLY_ENCLOSED_BY = '"' --this means that some values will be wrapped in double-quotes bc they have commas in them
    ;



    select $1
from @util_db.public.my_internal_stage/LU_SOIL_TYPE.tsv;

--Same file but with one of the file formats we created earlier  
select $1, $2, $3
from @util_db.public.my_internal_stage/LU_SOIL_TYPE.tsv
(file_format => garden_plants.veggies.COMMASEP_DBLQUOT_ONEHEADROW);

--Same file but with the other file format we created earlier
select $1, $2, $3
from @util_db.public.my_internal_stage/LU_SOIL_TYPE.tsv
(file_format => garden_plants.veggies.PIPECOLSEP_ONEHEADROW );




create or replace table LU_SOIL_TYPE(
SOIL_TYPE_ID number,	
SOIL_TYPE varchar(15),
SOIL_DESCRIPTION varchar(75)
 );

copy into vegetable_details_plant_height
from @util_db.public.my_internal_stage
files = ( 'veg_plant_height.csv')
file_format = ( format_name=GARDEN_PLANTS.VEGGIES.PIPECOLSEP_ONEHEADROW );


CREATE OR REPLACE TABLE GARDEN_PLANTS.VEGGIES.VEGETABLE_DETAILS_SOIL_TYPE (
    PLANT_NAME VARCHAR(25),
    SOIL_TYPE NUMBER(1,0)
);

CREATE OR REPLACE FILE FORMAT GARDEN_PLANTS.VEGGIES.PIPECOLSEP_ONEHEADROW
    TYPE = 'CSV'                  -- Works for pipe/tsv too
    FIELD_DELIMITER = '|'         -- Use pipe as column separator
    SKIP_HEADER = 1;  



COPY INTO GARDEN_PLANTS.VEGGIES.VEGETABLE_DETAILS_SOIL_TYPE
FROM @util_db.public.my_internal_stage
FILES = ( 'VEG_NAME_TO_SOIL_TYPE_PIPE.txt' )
FILE_FORMAT = ( FORMAT_NAME = GARDEN_PLANTS.VEGGIES.PIPECOLSEP_ONEHEADROW );


SELECT * 
FROM GARDEN_PLANTS.VEGGIES.LU_SOIL_TYPE;
CREATE OR REPLACE FILE FORMAT GARDEN_PLANTS.VEGGIES.L9_CHALLENGE_FF
    TYPE = 'CSV'
    FIELD_DELIMITER = '\t'
    SKIP_HEADER = 1;


DELETE 
FROM GARDEN_PLANTS.VEGGIES.VEGETABLE_DETAILS_SOIL_TYPE
WHERE PLANT_NAME = 'Arugula';


















use role sysadmin;

// Create a new database and set the context to use the new database
create database library_card_catalog comment = 'DWW Lesson 10 ';

//Set the worksheet context to use the new database
use database library_card_catalog;

 