create or replace TABLE FLOWER_DETAILS (
	PLANT_NAME VARCHAR(25),
	ROOT_DEPTH_CODE VARCHAR(1)
);


create sequence SEQ_AUTHOR_UID
    start = 1
    increment = 1
    ORDER
    comment = 'Use this to fill in AUTHOR_UID';
    comment = 'Use this to fill in AUTHOR_UID';