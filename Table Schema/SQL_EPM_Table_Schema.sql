-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema mydb
-- -----------------------------------------------------
-- -----------------------------------------------------
-- Schema employee_performance_mapping
-- -----------------------------------------------------

-- -----------------------------------------------------
-- Schema employee_performance_mapping
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `employee_performance_mapping` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci ;
USE `employee_performance_mapping` ;

-- -----------------------------------------------------
-- Table `employee_performance_mapping`.`emp_record_table`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `employee_performance_mapping`.`emp_record_table` (
  `EMP_ID` VARCHAR(20) NOT NULL,
  `FIRST_NAME` VARCHAR(50) NULL DEFAULT NULL,
  `LAST_NAME` VARCHAR(50) NULL DEFAULT NULL,
  `GENDER` VARCHAR(20) NULL DEFAULT NULL,
  `ROLE` VARCHAR(50) NULL DEFAULT NULL,
  `DEPT` VARCHAR(50) NULL DEFAULT NULL,
  `EXP` INT NULL DEFAULT NULL,
  `COUNTRY` VARCHAR(20) NULL DEFAULT NULL,
  `CONTINENT` VARCHAR(50) NULL DEFAULT NULL,
  `SALARY` VARCHAR(50) NULL DEFAULT NULL,
  `EMP_RATING` INT NULL DEFAULT NULL,
  `MANAGER_ID` VARCHAR(20) NULL DEFAULT NULL,
  `PROJ_ID` VARCHAR(20) NULL DEFAULT NULL,
  PRIMARY KEY (`EMP_ID`),
  INDEX `I_EMP_FIRSTNAME` (`FIRST_NAME` ASC) VISIBLE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `employee_performance_mapping`.`data_science_team`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `employee_performance_mapping`.`data_science_team` (
  `EMP_ID` VARCHAR(20) NULL DEFAULT NULL,
  `FIRST_NAME` VARCHAR(50) NULL DEFAULT NULL,
  `LAST_NAME` VARCHAR(50) NULL DEFAULT NULL,
  `GENDER` VARCHAR(20) NULL DEFAULT NULL,
  `ROLE` VARCHAR(50) NULL DEFAULT NULL,
  `DEPT` VARCHAR(50) NULL DEFAULT NULL,
  `EXP` INT NULL DEFAULT NULL,
  `COUNTRY` VARCHAR(50) NULL DEFAULT NULL,
  `CONTINENT` VARCHAR(50) NULL DEFAULT NULL,
  INDEX `EMP_ID` (`EMP_ID` ASC) VISIBLE,
  CONSTRAINT `data_science_team_ibfk_1`
    FOREIGN KEY (`EMP_ID`)
    REFERENCES `employee_performance_mapping`.`emp_record_table` (`EMP_ID`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `employee_performance_mapping`.`proj_table`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `employee_performance_mapping`.`proj_table` (
  `PROJECT_ID` VARCHAR(20) NOT NULL,
  `PROJ_NAME` VARCHAR(50) NULL DEFAULT NULL,
  `DOMAIN` VARCHAR(50) NULL DEFAULT NULL,
  `START_DATE` VARCHAR(50) NULL DEFAULT NULL,
  `CLOSURE_DATE` VARCHAR(50) NULL DEFAULT NULL,
  `DEV_QTR` VARCHAR(20) NULL DEFAULT NULL,
  `STATUS` VARCHAR(20) NULL DEFAULT NULL,
  PRIMARY KEY (`PROJECT_ID`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;

USE `employee_performance_mapping` ;

-- -----------------------------------------------------
-- Placeholder table for view `employee_performance_mapping`.`emp_sal_6k`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `employee_performance_mapping`.`emp_sal_6k` (`Emp_id` INT, `First_name` INT, `Last_name` INT, `Country` INT, `Salary` INT);

-- -----------------------------------------------------
-- procedure EMP_Exp_3YRS
-- -----------------------------------------------------

DELIMITER $$
USE `employee_performance_mapping`$$
CREATE DEFINER=`root`@`localhost` PROCEDURE `EMP_Exp_3YRS`()
BEGIN
Select * from emp_record_table
WHERE exp > 3;
END$$

DELIMITER ;

-- -----------------------------------------------------
-- procedure Employee_Standard_check
-- -----------------------------------------------------

DELIMITER $$
USE `employee_performance_mapping`$$
CREATE DEFINER=`root`@`localhost` PROCEDURE `Employee_Standard_check`()
BEGIN
SELECT EMP_ID, First_Name, Last_Name, Role, Exp,
(Case WHEN Exp < 2 AND ROLE = 'JUNIOR DATA SCIENTIST'
		THEN 'Met' ELSE
			CASE WHEN Exp BETWEEN 2 AND 5 AND ROLE = 'ASSOCIATE DATA SCIENTIST'
				THEN 'Met' 	ELSE
					CASE WHEN Exp BETWEEN 5 AND 10 AND ROLE = 'SENIOR DATA SCIENTIST'
						THEN 'Met' 	ELSE
							CASE WHEN Exp BETWEEN 10 AND 12 AND ROLE = 'LEAD DATA SCIENTIST'
								THEN 'Met' 	ELSE
									CASE WHEN Exp BETWEEN 12 AND 16 AND ROLE = 'MANAGER'
										THEN 'Met' 	ELSE 'Not Met'
									END
							END
                     END
             END
END) Standard_Check
FROM Data_Science_team
ORDER BY EXP DESC;
END$$

DELIMITER ;

-- -----------------------------------------------------
-- View `employee_performance_mapping`.`emp_sal_6k`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `employee_performance_mapping`.`emp_sal_6k`;
USE `employee_performance_mapping`;
CREATE  OR REPLACE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `employee_performance_mapping`.`emp_sal_6k` AS select `employee_performance_mapping`.`emp_record_table`.`EMP_ID` AS `Emp_id`,`employee_performance_mapping`.`emp_record_table`.`FIRST_NAME` AS `First_name`,`employee_performance_mapping`.`emp_record_table`.`LAST_NAME` AS `Last_name`,`employee_performance_mapping`.`emp_record_table`.`COUNTRY` AS `Country`,`employee_performance_mapping`.`emp_record_table`.`SALARY` AS `Salary` from `employee_performance_mapping`.`emp_record_table` where (`employee_performance_mapping`.`emp_record_table`.`SALARY` > 6000);

SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
