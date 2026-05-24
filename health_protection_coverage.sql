/*VIEW OF THE "HEALTH PROTECTION COVERAGE TABLE"*/
SELECT *
   FROM health_protection_coverage_table;

/*NUMBER OF COUNTRIES IN THE TABLE - 162*/
SELECT count(*)
   FROM health_protection_coverage_table;

/*MAX % SHARE OF POPULATION WITH HEALTH INSURANCE - 100*/
SELECT max(Share_of_population_covered_by_health_insurance)
   FROM health_protection_coverage_table;

/*NUMBER OF COUNTRIES WITH ALL POPULATION THAT ARE INSURED - 45*/
SELECT count(Entity)
   FROM health_protection_coverage_table
   WHERE Share_of_population_covered_by_health_insurance = (SELECT max(Share_of_population_covered_by_health_insurance)
   FROM health_protection_coverage_table); /*Max % share of populaion with health insurance*/

/*COUNTRIES WITH ALL POPULATION THAT ARE INSURED*/
SELECT Entity
   FROM health_protection_coverage_table
   WHERE Share_of_population_covered_by_health_insurance = 100; /*Max % share of populaion with health insurance*/

/*MIN % SHARE OF POPULATION WITH HEALTH INSURANCE - 0%*/
SELECT min(Share_of_population_covered_by_health_insurance)
   FROM health_protection_coverage_table;

/*NUMBER OF COUNTRIES WITH UNINSURED POPULATION - 2*/   
SELECT count(Entity)
   FROM health_protection_coverage_table
   WHERE Share_of_population_covered_by_health_insurance = (SELECT min(Share_of_population_covered_by_health_insurance)
   FROM health_protection_coverage_table);/*Max % share of populaion with health insurance*/

/*COUNTRIES WITH ALL POPULATION THAT ARE NOT INSURED*/
SELECT Entity, Share_of_population_covered_by_health_insurance
   FROM health_protection_coverage_table
   WHERE Share_of_population_covered_by_health_insurance = 0; /*Min % share of populaion with health insurance*/

/*NUMBER OF COUNTRIES WITH MORE THAN HALF OF THE POPULATION INSURED - 100*/   
SELECT count(Entity)
   FROM health_protection_coverage_table
   WHERE Share_of_population_covered_by_health_insurance > 50; 

/*NAMES OF COUNTRIES WITH MORE THAN HALF OF THE POPULATION INSURED*/
SELECT Entity, Share_of_population_covered_by_health_insurance
   FROM health_protection_coverage_table
   WHERE Share_of_population_covered_by_health_insurance > 50; 