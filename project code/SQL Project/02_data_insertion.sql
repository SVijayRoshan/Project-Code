-- 02_data_insertion.sql
-- DML commands to insert sample data

INSERT INTO locations VALUES (1700, 'Seattle', 'Washington', 'US');
INSERT INTO locations VALUES (1800, 'Toronto', 'Ontario', 'CA');
INSERT INTO locations VALUES (2500, 'Oxford', 'Oxford', 'UK');

INSERT INTO departments VALUES (10, 'Administration', 1700);
INSERT INTO departments VALUES (20, 'Marketing', 1800);
INSERT INTO departments VALUES (30, 'Purchasing', 1700);
INSERT INTO departments VALUES (50, 'Shipping', 1700);
INSERT INTO departments VALUES (60, 'IT', 1700);
INSERT INTO departments VALUES (80, 'Sales', 2500);
INSERT INTO departments VALUES (90, 'Executive', 1700);

INSERT INTO jobs VALUES ('AD_PRES', 'President', 20000, 40000);
INSERT INTO jobs VALUES ('AD_VP', 'Administration Vice President', 15000, 30000);
INSERT INTO jobs VALUES ('IT_PROG', 'Programmer', 4000, 10000);
INSERT INTO jobs VALUES ('SA_REP', 'Sales Representative', 6000, 12000);
INSERT INTO jobs VALUES ('ST_CLERK', 'Stock Clerk', 2000, 5000);

-- Insert King (President)
INSERT INTO employees VALUES (100, 'Steven', 'King', 'SKING', '515.123.4567', TO_DATE('17-JUN-2003', 'DD-MON-YYYY'), 'AD_PRES', 24000, NULL, NULL, 90);
-- Insert Kochhar (VP)
INSERT INTO employees VALUES (101, 'Neena', 'Kochhar', 'NKOCHHAR', '515.123.4568', TO_DATE('21-SEP-2005', 'DD-MON-YYYY'), 'AD_VP', 17000, NULL, 100, 90);
-- Insert IT Programmers
INSERT INTO employees VALUES (103, 'Alexander', 'Hunold', 'AHUNOLD', '590.423.4567', TO_DATE('03-JAN-2006', 'DD-MON-YYYY'), 'IT_PROG', 9000, NULL, 101, 60);
INSERT INTO employees VALUES (104, 'Bruce', 'Ernst', 'BERNST', '590.423.4568', TO_DATE('21-MAY-2007', 'DD-MON-YYYY'), 'IT_PROG', 6000, NULL, 103, 60);
-- Insert Sales Reps
INSERT INTO employees VALUES (145, 'John', 'Russell', 'JRUSSEL', '011.44.1344.429268', TO_DATE('01-OCT-2004', 'DD-MON-YYYY'), 'SA_REP', 14000, .4, 100, 80);
INSERT INTO employees VALUES (146, 'Karen', 'Partners', 'KPARTNER', '011.44.1344.467268', TO_DATE('05-JAN-2005', 'DD-MON-YYYY'), 'SA_REP', 13500, .3, 100, 80);

COMMIT;
