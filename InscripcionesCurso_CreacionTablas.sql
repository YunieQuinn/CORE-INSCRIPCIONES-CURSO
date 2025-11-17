-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema InscripcionCursos
-- -----------------------------------------------------

-- -----------------------------------------------------
-- Schema InscripcionCursos
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `InscripcionCursos` DEFAULT CHARACTER SET utf8 ;
USE `InscripcionCursos` ;

-- -----------------------------------------------------
-- Table `InscripcionCursos`.`Estudiantes`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `InscripcionCursos`.`Estudiantes` (
  `id_estudiante` INT NOT NULL AUTO_INCREMENT,
  `nombre` VARCHAR(45) NOT NULL,
  `edad` INT NOT NULL,
  PRIMARY KEY (`id_estudiante`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `InscripcionCursos`.`Cursos`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `InscripcionCursos`.`Cursos` (
  `id_curso` INT NOT NULL AUTO_INCREMENT,
  `nombre` VARCHAR(45) NOT NULL,
  `duracion` DOUBLE NOT NULL,
  PRIMARY KEY (`id_curso`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `InscripcionCursos`.`Inscripciones`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `InscripcionCursos`.`Inscripciones` (
  `Estudiantes_id_estudiante` INT NOT NULL,
  `Cursos_id_curso` INT NOT NULL,
  PRIMARY KEY (`Estudiantes_id_estudiante`, `Cursos_id_curso`),
  INDEX `fk_Estudiantes_has_Cursos_Cursos1_idx` (`Cursos_id_curso` ASC) VISIBLE,
  INDEX `fk_Estudiantes_has_Cursos_Estudiantes_idx` (`Estudiantes_id_estudiante` ASC) VISIBLE,
  CONSTRAINT `fk_Estudiantes_has_Cursos_Estudiantes`
    FOREIGN KEY (`Estudiantes_id_estudiante`)
    REFERENCES `InscripcionCursos`.`Estudiantes` (`id_estudiante`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_Estudiantes_has_Cursos_Cursos1`
    FOREIGN KEY (`Cursos_id_curso`)
    REFERENCES `InscripcionCursos`.`Cursos` (`id_curso`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
