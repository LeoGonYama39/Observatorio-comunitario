CREATE TABLE `p_centro` (
  `id` INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  `nombre` varchar(40) NOT NULL,
  `ap_pat` varchar(40) NOT NULL,
  `ap_mat` varchar(40),
  `cargo` ENUM ('coordinador_general', 'asistente_de_coordinación', 'administración', 'recepción', 'coordinador', 'responsable'),
  `usuario` varchar(20) UNIQUE,
  `password` varchar(255),
  `remember_token` varchar(100)
);

CREATE TABLE `area` (
  `id` INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  `nombre` varchar(50) NOT NULL,
  `centro_id` INT UNSIGNED
);

CREATE TABLE `responsabilidad` (
  `id` INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  `nombre` varchar(50) NOT NULL,
  `area_id` INT UNSIGNED NOT NULL,
  `centro_id` INT UNSIGNED
);

CREATE TABLE `eje` (
  `id` INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  `nombre` varchar(50)
);

CREATE TABLE `responsabilidad_eje` (
  `responsabilidad_id` INT UNSIGNED NOT NULL,
  `eje_id` INT UNSIGNED NOT NULL,
  PRIMARY KEY (`responsabilidad_id`, `eje_id`)
);

CREATE TABLE `instituciones` (
  `id` INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  `nombre` varchar(50) NOT NULL,
  `nombre_contacto` varchar(50),
  `area` varchar(50),
  `universidad` bool NOT NULL,
  `correo` varchar(100),
  `telefono` varchar(20)
);

CREATE TABLE `p_externo` (
  `id` INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  `nombre` varchar(40) NOT NULL,
  `ap_pat` varchar(40) NOT NULL,
  `ap_mat` varchar(40),
  `responsabilidad_id` INT UNSIGNED,
  `universidad_id` INT UNSIGNED,
  `correo` varchar(100),
  `matricula` varchar(30),
  `carrera` varchar(50),
  `usuario` varchar(20) UNIQUE,
  `password` varchar(255),
  `remember_token` varchar(100)
);

CREATE TABLE `participaciones` (
  `id` INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  `externo_id` INT UNSIGNED NOT NULL,
  `temporada` ENUM ('primavera', 'otoño') NOT NULL,
  `anio` year NOT NULL,
  `aport` text,
  `tipo` ENUM ('servicio_social', 'voluntariado', 'prácticas_profecionales', 'prácticas_de_psicología', 'materias_de_inmersión') NOT NULL
);

CREATE TABLE `p_comunidad` (
  `id` INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  `nombre` varchar(40) NOT NULL,
  `ap_pat` varchar(40) NOT NULL,
  `ap_mat` varchar(40),
  `genero` ENUM ('masculino', 'femenino', 'no_binario') NOT NULL,
  `birth_date` date NOT NULL,
  `estado_civil` ENUM ('soltero', 'casado', 'divorciado', 'viudo', 'unión_libre'),
  `num_hijos` TINYINT UNSIGNED,
  `nv_escolar` ENUM ('ninguna', 'primaria', 'secundaria', 'carrera_técnica', 'preparatoria', 'tsu', 'licenciatura', 'maestría', 'doctorado'),
  `ocupacion` varchar(50),
  `direccion` varchar(200),
  `colonia_id` INT UNSIGNED,
  `colonia_otro` varchar(50),
  `alcaldia` ENUM ('álvaro_obregón', 'azcapotzalco', 'benito_juárez', 'coyoacán', 'cuajimalpa_de_morelos', 'cuauhtémoc', 'gustavo_a_madero', 'iztacalco', 'iztapalapa', 'la_magdalena_contreras', 'miguel_hidalgo', 'milpa_alta', 'tláhuac', 'tlalpan', 'venustiano_carranza', 'xochimilco', 'otro'),
  `alcaldia_otro` varchar(50),
  `telefono_casa` varchar(20),
  `telefono_celular` varchar(20),
  `correo` varchar(100),
  `ingreso_mensual` ENUM ('1000_2000', '2500_4000', '4000_5500', '5500_7000', '7000_8500', '8500_10000', '10000_20000', 'más_de_20000', 'no_aplica'),
  `tipo_hogar` ENUM ('familiar', 'prestada', 'propia', 'rentada'),
  `tipo_vivienda` ENUM ('casa', 'departamento', 'cuarto'),
  `habitantes_menos_18` TINYINT UNSIGNED,
  `habitantes_mas_18` TINYINT UNSIGNED,
  `habitantes_mas_60` TINYINT UNSIGNED,
  `lider` bool NOT NULL,
  `saberes` varchar(255),
  `temporada` ENUM ('primavera', 'otoño') NOT NULL,
  `anio` year NOT NULL
);

CREATE TABLE `difucion` (
  `id` INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  `nombre` varchar(50)
);

CREATE TABLE `sustento` (
  `id` INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  `nombre` varchar(50)
);

CREATE TABLE `no_trabaja` (
  `id` INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  `nombre` varchar(50)
);

CREATE TABLE `servicio_medico` (
  `id` INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  `nombre` varchar(50)
);

CREATE TABLE `personas_dependen` (
  `id` INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  `nombre` varchar(50)
);

CREATE TABLE `comunidad_difucion` (
  `comunidad_id` INT UNSIGNED NOT NULL,
  `difucion_id` INT UNSIGNED NOT NULL,
  PRIMARY KEY (`comunidad_id`, `difucion_id`)
);

CREATE TABLE `comunidad_sustento` (
  `comunidad_id` INT UNSIGNED NOT NULL,
  `sustento_id` INT UNSIGNED NOT NULL,
  PRIMARY KEY (`comunidad_id`, `sustento_id`)
);

CREATE TABLE `comunidad_no_trabaja` (
  `comunidad_id` INT UNSIGNED NOT NULL,
  `no_trabaja_id` INT UNSIGNED NOT NULL,
  PRIMARY KEY (`comunidad_id`, `no_trabaja_id`)
);

CREATE TABLE `comunidad_servicio_medico` (
  `comunidad_id` INT UNSIGNED NOT NULL,
  `servicio_medico_id` INT UNSIGNED NOT NULL,
  PRIMARY KEY (`comunidad_id`, `servicio_medico_id`)
);

CREATE TABLE `comunidad_personas_dependen` (
  `comunidad_id` INT UNSIGNED NOT NULL,
  `personas_dependen_id` INT UNSIGNED NOT NULL,
  PRIMARY KEY (`comunidad_id`, `personas_dependen_id`)
);

CREATE TABLE `problematicas` (
  `id` INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  `nombre` varchar(50) NOT NULL
);

CREATE TABLE `proyecto` (
  `id` INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  `nombre` varchar(50) NOT NULL,
  `fecha_inicio` date NOT NULL,
  `fecha_fin` date,
  `antecedentes` text,
  `objetivos` text,
  `alcance` text,
  `evaluacion` text,
  `observacion` text,
  `repo` varchar(2048),
  `auditable` varchar(2048),
  `prioritario` bool,
  `estado` ENUM ('en_proceso', 'concluido', 'cancelado', 'pausado') NOT NULL,
  `pobl_obj_low` SMALLINT UNSIGNED,
  `pobl_obj_high` SMALLINT UNSIGNED
);

CREATE TABLE `rol_proyecto_centro` (
  `centro_id` INT UNSIGNED NOT NULL,
  `proyecto_id` INT UNSIGNED NOT NULL,
  `rol` ENUM ('responsable_en_meneses', 'docente', 'líder_comunitario', 'institución', 'otro') NOT NULL,
  `otros` varchar(30),
  PRIMARY KEY (`centro_id`, `proyecto_id`)
);

CREATE TABLE `rol_proyecto_externo` (
  `participacion_id` INT UNSIGNED NOT NULL,
  `proyecto_id` INT UNSIGNED NOT NULL,
  `rol` ENUM ('responsable_en_meneses', 'docente', 'líder_comunitario', 'institución', 'otro') NOT NULL,
  `otros` varchar(30),
  PRIMARY KEY (`participacion_id`, `proyecto_id`)
);

CREATE TABLE `rol_proyecto_comunidad` (
  `comunidad_id` INT UNSIGNED NOT NULL,
  `proyecto_id` INT UNSIGNED NOT NULL,
  `rol` ENUM ('responsable_en_meneses', 'docente', 'líder_comunitario', 'institución', 'otro') NOT NULL,
  `otros` varchar(30),
  PRIMARY KEY (`comunidad_id`, `proyecto_id`)
);

CREATE TABLE `proyecto_institucion` (
  `proyecto_id` INT UNSIGNED NOT NULL,
  `institucion_id` INT UNSIGNED NOT NULL,
  `rol` ENUM ('responsable_en_meneses', 'docente', 'líder_comunitario', 'institución', 'otro') NOT NULL,
  `otros` varchar(30),
  PRIMARY KEY (`proyecto_id`, `institucion_id`)
);

CREATE TABLE `problematica_proyecto` (
  `problematica_id` INT UNSIGNED NOT NULL,
  `proyecto_id` INT UNSIGNED NOT NULL,
  PRIMARY KEY (`problematica_id`, `proyecto_id`)
);

CREATE TABLE `proyecto_eje` (
  `proyecto_id` INT UNSIGNED NOT NULL,
  `eje_id` INT UNSIGNED NOT NULL,
  PRIMARY KEY (`proyecto_id`, `eje_id`)
);

CREATE TABLE `proyecto_colonia` (
  `proyecto_id` INT UNSIGNED NOT NULL,
  `colonia_id` INT UNSIGNED NOT NULL,
  PRIMARY KEY (`colonia_id`, `proyecto_id`)
);

CREATE TABLE `historial_proyecto` (
  `id` INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  `proyecto_id` INT UNSIGNED NOT NULL,
  `fecha` timestamp NOT NULL,
  `comentario` text NOT NULL
);

CREATE TABLE `expediente` (
  `id` INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  `comunidad_id` INT UNSIGNED UNIQUE NOT NULL,
  `contacto_emergencia` varchar(20)
);

CREATE TABLE `expediente_tutor` (
  `expediente_id` INT UNSIGNED NOT NULL,
  `comunidad_id` INT UNSIGNED NOT NULL,
  `parentesco` ENUM ('madre', 'padre', 'hermano', 'tio', 'abuelo', 'otro') NOT NULL,
  `otro` varchar(30),
  PRIMARY KEY (`expediente_id`, `comunidad_id`)
);

CREATE TABLE `caso` (
  `id` INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  `expediente_id` INT UNSIGNED NOT NULL,
  `init` date NOT NULL,
  `temporada` ENUM ('primavera', 'otoño') NOT NULL,
  `tipo` ENUM ('psicoeducativa', 'académica', 'evaluación_psicológica') NOT NULL,
  `estado` ENUM ('activo', 'baja', 'cerrado') NOT NULL,
  `peticion` text,
  `canalizado` bool NOT NULL,
  `canalizado_site` varchar(255)
);

CREATE TABLE `seguimiento_caso` (
  `id` INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  `caso_id` INT UNSIGNED NOT NULL,
  `fecha` date NOT NULL,
  `nota` text NOT NULL
);

CREATE TABLE `seguimiento_centro` (
  `centro_id` INT UNSIGNED NOT NULL,
  `seguimiento_caso_id` INT UNSIGNED NOT NULL,
  PRIMARY KEY (`centro_id`, `seguimiento_caso_id`)
);

CREATE TABLE `seguimiento_externo` (
  `participacion_id` INT UNSIGNED NOT NULL,
  `seguimiento_caso_id` INT UNSIGNED NOT NULL,
  PRIMARY KEY (`participacion_id`, `seguimiento_caso_id`)
);

CREATE TABLE `list_padec_caso` (
  `id` INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  `nombre` varchar(50) NOT NULL
);

CREATE TABLE `caso_motivo` (
  `caso_id` INT UNSIGNED NOT NULL,
  `padec_caso_id` INT UNSIGNED NOT NULL,
  PRIMARY KEY (`caso_id`, `padec_caso_id`)
);

CREATE TABLE `proc_grup` (
  `id` INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  `nombre` varchar(30),
  `participacion_id` INT UNSIGNED,
  `responsable_otro` varchar(100)
);

CREATE TABLE `talleres_proc_grup` (
  `id` INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  `proc_grup_id` INT UNSIGNED NOT NULL,
  `temporada` ENUM ('primavera', 'otoño') NOT NULL,
  `anio` year NOT NULL
);

CREATE TABLE `talleres_proc_grup_grupos` (
  `taller_proc_grup` INT UNSIGNED NOT NULL,
  `comunidad_id` INT UNSIGNED NOT NULL,
  `baja` bool NOT NULL,
  PRIMARY KEY (`comunidad_id`, `taller_proc_grup`)
);

CREATE TABLE `tallerista_proc_grup_centro` (
  `taller_proc_grup` INT UNSIGNED NOT NULL,
  `centro_id` INT UNSIGNED NOT NULL,
  PRIMARY KEY (`centro_id`, `taller_proc_grup`)
);

CREATE TABLE `tallerista_proc_grup_externo` (
  `taller_proc_grup` INT UNSIGNED NOT NULL,
  `participacion_id` INT UNSIGNED NOT NULL,
  PRIMARY KEY (`participacion_id`, `taller_proc_grup`)
);

CREATE TABLE `colonia` (
  `id` INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `viviendas` MEDIUMINT UNSIGNED,
  `adultos` MEDIUMINT UNSIGNED,
  `ninos` MEDIUMINT UNSIGNED
);

CREATE TABLE `historial_colonia` (
  `id` INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  `colonia_id` INT UNSIGNED NOT NULL,
  `fecha` timestamp NOT NULL,
  `comentario` text NOT NULL
);

CREATE TABLE `problem_colonia` (
  `problematica_id` INT UNSIGNED NOT NULL,
  `colonia_id` INT UNSIGNED NOT NULL,
  PRIMARY KEY (`colonia_id`, `problematica_id`)
);

CREATE TABLE `mapeos` (
  `id` INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  `nombre` varchar(50),
  `enlace` varchar(2048)
);

CREATE TABLE `cursos` (
  `id` INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  `nombre` varchar(40) NOT NULL,
  `tipo` ENUM ('básica', 'media_superior') NOT NULL
);

CREATE TABLE `materias` (
  `id` INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  `nombre` varchar(40) NOT NULL
);

CREATE TABLE `cursos_materias` (
  `cursos_id` INT UNSIGNED NOT NULL,
  `materias_id` INT UNSIGNED NOT NULL,
  PRIMARY KEY (`cursos_id`, `materias_id`)
);

CREATE TABLE `inscripciones_educativas` (
  `id` INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  `comunidad_id` INT UNSIGNED UNIQUE NOT NULL,
  `rfe` char(20),
  `curp` char(20),
  `matricula` char(20)
);

CREATE TABLE `inscripcion_curso` (
  `id` INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  `insc_edu_id` INT UNSIGNED NOT NULL,
  `cursos_id` INT UNSIGNED NOT NULL,
  `fecha_ingreso` date NOT NULL,
  `temporada` ENUM ('primavera', 'otoño') NOT NULL,
  `estado` ENUM ('activo', 'concluido', 'baja') NOT NULL
);

CREATE TABLE `inscripcion_materia` (
  `insc_curso_id` INT UNSIGNED NOT NULL,
  `materia_id` INT UNSIGNED NOT NULL,
  `cursado` bool NOT NULL,
  PRIMARY KEY (`insc_curso_id`, `materia_id`)
);

CREATE TABLE `taller` (
  `id` INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  `nombre` varchar(50) NOT NULL,
  `estado` ENUM ('activo', 'pausado', 'cancelado') NOT NULL,
  `alcance` text,
  `evaluacion` text,
  `objetivos` text,
  `auditable` varchar(2048),
  `repo` varchar(2048),
  `pobl_obj_low` SMALLINT UNSIGNED,
  `pobl_obj_high` SMALLINT UNSIGNED
);

CREATE TABLE `taller_eje` (
  `taller_id` INT UNSIGNED NOT NULL,
  `eje_id` INT UNSIGNED NOT NULL,
  PRIMARY KEY (`taller_id`, `eje_id`)
);

CREATE TABLE `taller_gen` (
  `id` INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  `taller_id` INT UNSIGNED NOT NULL,
  `anio` year NOT NULL,
  `temporada` ENUM ('primavera', 'otoño') NOT NULL,
  `evaluacion` text,
  `observacion` text
);

CREATE TABLE `taller_grupos` (
  `taller_gen_id` INT UNSIGNED NOT NULL,
  `comunidad_id` INT UNSIGNED NOT NULL,
  `baja` bool,
  PRIMARY KEY (`comunidad_id`, `taller_gen_id`)
);

CREATE TABLE `tallerista_centro` (
  `taller_gen_id` INT UNSIGNED NOT NULL,
  `centro_id` INT UNSIGNED NOT NULL,
  PRIMARY KEY (`centro_id`, `taller_gen_id`)
);

CREATE TABLE `tallerista_externo` (
  `taller_gen_id` INT UNSIGNED NOT NULL,
  `participacion_id` INT UNSIGNED NOT NULL,
  PRIMARY KEY (`participacion_id`, `taller_gen_id`)
);

CREATE TABLE `tallerista_comunidad` (
  `taller_gen_id` INT UNSIGNED NOT NULL,
  `comunidad_id` INT UNSIGNED NOT NULL,
  PRIMARY KEY (`comunidad_id`, `taller_gen_id`)
);

CREATE TABLE `rol_taller_centro` (
  `taller_id` INT UNSIGNED NOT NULL,
  `centro_id` INT UNSIGNED NOT NULL,
  `rol` ENUM ('responsable_en_meneses', 'docente', 'líder_comunitario', 'vecino', 'estudiante', 'voluntario', 'institución', 'otro') NOT NULL,
  `otros` varchar(30),
  PRIMARY KEY (`taller_id`, `centro_id`)
);

CREATE TABLE `rol_taller_externo` (
  `taller_id` INT UNSIGNED NOT NULL,
  `participacion_id` INT UNSIGNED NOT NULL,
  `rol` ENUM ('responsable_en_meneses', 'docente', 'líder_comunitario', 'vecino', 'estudiante', 'voluntario', 'institución', 'otro') NOT NULL,
  `otros` varchar(30),
  PRIMARY KEY (`taller_id`, `participacion_id`)
);

CREATE TABLE `rol_taller_comunidad` (
  `taller_id` INT UNSIGNED NOT NULL,
  `comunidad_id` INT UNSIGNED NOT NULL,
  `rol` ENUM ('responsable_en_meneses', 'docente', 'líder_comunitario', 'vecino', 'estudiante', 'voluntario', 'institución', 'otro') NOT NULL,
  `otros` varchar(30),
  PRIMARY KEY (`taller_id`, `comunidad_id`)
);

CREATE TABLE `taller_institucion` (
  `taller_id` INT UNSIGNED NOT NULL,
  `institucion_id` INT UNSIGNED NOT NULL,
  `rol` ENUM ('responsable_en_meneses', 'docente', 'líder_comunitario', 'vecino', 'estudiante', 'voluntario', 'institución', 'otro') NOT NULL,
  `otros` varchar(30),
  PRIMARY KEY (`taller_id`, `institucion_id`)
);

CREATE TABLE `evento` (
  `id` INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  `nombre` varchar(50) NOT NULL,
  `alcance` text,
  `evaluacion` text,
  `objetivos` text,
  `pobl_obj_low` SMALLINT UNSIGNED,
  `pobl_obj_high` SMALLINT UNSIGNED
);

CREATE TABLE `edicion` (
  `id` INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  `evento_id` INT UNSIGNED NOT NULL,
  `fecha` date,
  `repo` varchar(2028),
  `locacion` ENUM ('en_centro_meneses', 'afuera_de_centro_meneses'),
  `lugar` varchar(50),
  `modalidad` ENUM ('en_línea', 'presencial', 'itinerante', 'cine_club', 'otros'),
  `modalidad_otro` varchar(50),
  `auditable` varchar(2028),
  `hombres` SMALLINT UNSIGNED,
  `mujeres` SMALLINT UNSIGNED,
  `no_binario` SMALLINT UNSIGNED
);

CREATE TABLE `edicion_colonia` (
  `edicion_id` INT UNSIGNED NOT NULL,
  `colonia_id` INT UNSIGNED NOT NULL,
  PRIMARY KEY (`colonia_id`, `edicion_id`)
);

CREATE TABLE `evento_eje` (
  `evento_id` INT UNSIGNED NOT NULL,
  `eje_id` INT UNSIGNED NOT NULL,
  PRIMARY KEY (`evento_id`, `eje_id`)
);

CREATE TABLE `eventos_institucion` (
  `institucion_id` INT UNSIGNED NOT NULL,
  `evento_id` INT UNSIGNED NOT NULL,
  `rol` ENUM ('responsable_en_meneses', 'otro') NOT NULL,
  `otros` varchar(30),
  PRIMARY KEY (`institucion_id`, `evento_id`)
);

CREATE TABLE `rol_evento_centro` (
  `centro_id` INT UNSIGNED NOT NULL,
  `evento_id` INT UNSIGNED NOT NULL,
  `rol` ENUM ('responsable_en_meneses', 'otro') NOT NULL,
  `otros` varchar(30),
  PRIMARY KEY (`centro_id`, `evento_id`)
);

CREATE TABLE `rol_evento_externo` (
  `participacion_id` INT UNSIGNED NOT NULL,
  `evento_id` INT UNSIGNED NOT NULL,
  `rol` ENUM ('responsable_en_meneses', 'otro') NOT NULL,
  `otros` varchar(30),
  PRIMARY KEY (`participacion_id`, `evento_id`)
);

CREATE TABLE `rol_evento_comunidad` (
  `comunidad_id` INT UNSIGNED NOT NULL,
  `evento_id` INT UNSIGNED NOT NULL,
  `rol` ENUM ('responsable_en_meneses', 'otro') NOT NULL,
  `otros` varchar(30),
  PRIMARY KEY (`comunidad_id`, `evento_id`)
);

CREATE TABLE `asesoria` (
  `id` INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  `temporada` ENUM ('primavera', 'otoño') NOT NULL,
  `init` date NOT NULL,
  `estado` ENUM ('canalizado', 'acompañamiento', 'asunto_concluido') NOT NULL
);

CREATE TABLE `a_juridica` (
  `id` INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  `asesoria_id` INT UNSIGNED UNIQUE NOT NULL,
  `comunidad_id` INT UNSIGNED NOT NULL
);

CREATE TABLE `a_familiar` (
  `id` INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  `asesoria_id` INT UNSIGNED UNIQUE NOT NULL,
  `nombre_familia` varchar(50) NOT NULL
);

CREATE TABLE `conflicto` (
  `id` INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  `nombre` varchar(100)
);

CREATE TABLE `rama` (
  `id` INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  `nombre` varchar(30)
);

CREATE TABLE `involucrados_asesoria` (
  `id` INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  `asesoria_id` INT UNSIGNED NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `familiar_directo` bool NOT NULL
);

CREATE TABLE `asesoria_conflicto` (
  `asesoria_id` INT UNSIGNED NOT NULL,
  `conflicto_id` INT UNSIGNED NOT NULL,
  PRIMARY KEY (`asesoria_id`, `conflicto_id`)
);

CREATE TABLE `asesoria_rama` (
  `asesoria_id` INT UNSIGNED NOT NULL,
  `rama_id` INT UNSIGNED NOT NULL,
  PRIMARY KEY (`asesoria_id`, `rama_id`)
);

ALTER TABLE `seguimiento_caso` ADD FOREIGN KEY (`caso_id`) REFERENCES `caso` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `caso_motivo` ADD FOREIGN KEY (`caso_id`) REFERENCES `caso` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `caso_motivo` ADD FOREIGN KEY (`padec_caso_id`) REFERENCES `list_padec_caso` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `seguimiento_centro` ADD FOREIGN KEY (`centro_id`) REFERENCES `p_centro` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `seguimiento_externo` ADD FOREIGN KEY (`seguimiento_caso_id`) REFERENCES `seguimiento_caso` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `seguimiento_centro` ADD FOREIGN KEY (`seguimiento_caso_id`) REFERENCES `seguimiento_caso` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `seguimiento_externo` ADD FOREIGN KEY (`participacion_id`) REFERENCES `participaciones` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `expediente_tutor` ADD FOREIGN KEY (`comunidad_id`) REFERENCES `p_comunidad` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `caso` ADD FOREIGN KEY (`expediente_id`) REFERENCES `expediente` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `expediente` ADD FOREIGN KEY (`comunidad_id`) REFERENCES `p_comunidad` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `expediente_tutor` ADD FOREIGN KEY (`expediente_id`) REFERENCES `expediente` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `talleres_proc_grup` ADD FOREIGN KEY (`proc_grup_id`) REFERENCES `proc_grup` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `talleres_proc_grup_grupos` ADD FOREIGN KEY (`taller_proc_grup`) REFERENCES `talleres_proc_grup` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `tallerista_proc_grup_centro` ADD FOREIGN KEY (`taller_proc_grup`) REFERENCES `talleres_proc_grup` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `tallerista_proc_grup_externo` ADD FOREIGN KEY (`taller_proc_grup`) REFERENCES `talleres_proc_grup` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `talleres_proc_grup_grupos` ADD FOREIGN KEY (`comunidad_id`) REFERENCES `p_comunidad` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `tallerista_proc_grup_centro` ADD FOREIGN KEY (`centro_id`) REFERENCES `p_centro` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `tallerista_proc_grup_externo` ADD FOREIGN KEY (`participacion_id`) REFERENCES `participaciones` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `proc_grup` ADD FOREIGN KEY (`participacion_id`) REFERENCES `participaciones` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `eventos_institucion` ADD FOREIGN KEY (`institucion_id`) REFERENCES `instituciones` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `eventos_institucion` ADD FOREIGN KEY (`evento_id`) REFERENCES `evento` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `evento_eje` ADD FOREIGN KEY (`eje_id`) REFERENCES `eje` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `evento_eje` ADD FOREIGN KEY (`evento_id`) REFERENCES `evento` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `rol_evento_centro` ADD FOREIGN KEY (`evento_id`) REFERENCES `evento` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `rol_evento_externo` ADD FOREIGN KEY (`evento_id`) REFERENCES `evento` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `rol_evento_comunidad` ADD FOREIGN KEY (`evento_id`) REFERENCES `evento` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `rol_evento_centro` ADD FOREIGN KEY (`centro_id`) REFERENCES `p_centro` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `rol_evento_externo` ADD FOREIGN KEY (`participacion_id`) REFERENCES `participaciones` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `rol_evento_comunidad` ADD FOREIGN KEY (`comunidad_id`) REFERENCES `p_comunidad` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `edicion` ADD FOREIGN KEY (`evento_id`) REFERENCES `evento` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `edicion_colonia` ADD FOREIGN KEY (`edicion_id`) REFERENCES `edicion` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `edicion_colonia` ADD FOREIGN KEY (`colonia_id`) REFERENCES `colonia` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `area` ADD FOREIGN KEY (`centro_id`) REFERENCES `p_centro` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

ALTER TABLE `participaciones` ADD FOREIGN KEY (`externo_id`) REFERENCES `p_externo` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `p_externo` ADD FOREIGN KEY (`universidad_id`) REFERENCES `instituciones` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

ALTER TABLE `responsabilidad` ADD FOREIGN KEY (`centro_id`) REFERENCES `p_centro` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

ALTER TABLE `responsabilidad` ADD FOREIGN KEY (`area_id`) REFERENCES `area` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `responsabilidad_eje` ADD FOREIGN KEY (`responsabilidad_id`) REFERENCES `responsabilidad` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `responsabilidad_eje` ADD FOREIGN KEY (`eje_id`) REFERENCES `eje` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `p_externo` ADD FOREIGN KEY (`responsabilidad_id`) REFERENCES `responsabilidad` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `comunidad_difucion` ADD FOREIGN KEY (`comunidad_id`) REFERENCES `p_comunidad` (`id`) ON DELETE CASCADE;

ALTER TABLE `comunidad_difucion` ADD FOREIGN KEY (`difucion_id`) REFERENCES `difucion` (`id`) ON DELETE CASCADE;

ALTER TABLE `comunidad_sustento` ADD FOREIGN KEY (`comunidad_id`) REFERENCES `p_comunidad` (`id`) ON DELETE CASCADE;

ALTER TABLE `comunidad_sustento` ADD FOREIGN KEY (`sustento_id`) REFERENCES `sustento` (`id`) ON DELETE CASCADE;

ALTER TABLE `comunidad_no_trabaja` ADD FOREIGN KEY (`comunidad_id`) REFERENCES `p_comunidad` (`id`) ON DELETE CASCADE;

ALTER TABLE `comunidad_no_trabaja` ADD FOREIGN KEY (`no_trabaja_id`) REFERENCES `no_trabaja` (`id`) ON DELETE CASCADE;

ALTER TABLE `comunidad_servicio_medico` ADD FOREIGN KEY (`comunidad_id`) REFERENCES `p_comunidad` (`id`) ON DELETE CASCADE;

ALTER TABLE `comunidad_servicio_medico` ADD FOREIGN KEY (`servicio_medico_id`) REFERENCES `servicio_medico` (`id`) ON DELETE CASCADE;

ALTER TABLE `comunidad_personas_dependen` ADD FOREIGN KEY (`comunidad_id`) REFERENCES `p_comunidad` (`id`) ON DELETE CASCADE;

ALTER TABLE `comunidad_personas_dependen` ADD FOREIGN KEY (`personas_dependen_id`) REFERENCES `personas_dependen` (`id`) ON DELETE CASCADE;

ALTER TABLE `proyecto_eje` ADD FOREIGN KEY (`proyecto_id`) REFERENCES `proyecto` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `proyecto_eje` ADD FOREIGN KEY (`eje_id`) REFERENCES `eje` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `historial_proyecto` ADD FOREIGN KEY (`proyecto_id`) REFERENCES `proyecto` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `rol_proyecto_centro` ADD FOREIGN KEY (`proyecto_id`) REFERENCES `proyecto` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `rol_proyecto_centro` ADD FOREIGN KEY (`centro_id`) REFERENCES `p_centro` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `rol_proyecto_externo` ADD FOREIGN KEY (`proyecto_id`) REFERENCES `proyecto` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `rol_proyecto_externo` ADD FOREIGN KEY (`participacion_id`) REFERENCES `participaciones` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `rol_proyecto_comunidad` ADD FOREIGN KEY (`proyecto_id`) REFERENCES `proyecto` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `rol_proyecto_comunidad` ADD FOREIGN KEY (`comunidad_id`) REFERENCES `p_comunidad` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `proyecto_institucion` ADD FOREIGN KEY (`proyecto_id`) REFERENCES `proyecto` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `proyecto_institucion` ADD FOREIGN KEY (`institucion_id`) REFERENCES `instituciones` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `problematica_proyecto` ADD FOREIGN KEY (`proyecto_id`) REFERENCES `proyecto` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `problematica_proyecto` ADD FOREIGN KEY (`problematica_id`) REFERENCES `problematicas` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `proyecto_colonia` ADD FOREIGN KEY (`proyecto_id`) REFERENCES `proyecto` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `problem_colonia` ADD FOREIGN KEY (`colonia_id`) REFERENCES `colonia` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `problem_colonia` ADD FOREIGN KEY (`problematica_id`) REFERENCES `problematicas` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `proyecto_colonia` ADD FOREIGN KEY (`colonia_id`) REFERENCES `colonia` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `p_comunidad` ADD FOREIGN KEY (`colonia_id`) REFERENCES `colonia` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

ALTER TABLE `historial_colonia` ADD FOREIGN KEY (`colonia_id`) REFERENCES `colonia` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `taller_gen` ADD FOREIGN KEY (`taller_id`) REFERENCES `taller` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `taller_eje` ADD FOREIGN KEY (`taller_id`) REFERENCES `taller` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `taller_eje` ADD FOREIGN KEY (`eje_id`) REFERENCES `eje` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `tallerista_centro` ADD FOREIGN KEY (`taller_gen_id`) REFERENCES `taller_gen` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `tallerista_centro` ADD FOREIGN KEY (`centro_id`) REFERENCES `p_centro` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `tallerista_externo` ADD FOREIGN KEY (`taller_gen_id`) REFERENCES `taller_gen` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `tallerista_externo` ADD FOREIGN KEY (`participacion_id`) REFERENCES `participaciones` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `taller_grupos` ADD FOREIGN KEY (`comunidad_id`) REFERENCES `p_comunidad` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `taller_grupos` ADD FOREIGN KEY (`taller_gen_id`) REFERENCES `taller_gen` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `taller_institucion` ADD FOREIGN KEY (`taller_id`) REFERENCES `taller` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `taller_institucion` ADD FOREIGN KEY (`institucion_id`) REFERENCES `instituciones` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `tallerista_comunidad` ADD FOREIGN KEY (`taller_gen_id`) REFERENCES `taller_gen` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `rol_taller_comunidad` ADD FOREIGN KEY (`taller_id`) REFERENCES `taller` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `rol_taller_comunidad` ADD FOREIGN KEY (`comunidad_id`) REFERENCES `p_comunidad` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `rol_taller_centro` ADD FOREIGN KEY (`taller_id`) REFERENCES `taller` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `rol_taller_externo` ADD FOREIGN KEY (`taller_id`) REFERENCES `taller` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `rol_taller_centro` ADD FOREIGN KEY (`centro_id`) REFERENCES `p_centro` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `rol_taller_externo` ADD FOREIGN KEY (`participacion_id`) REFERENCES `participaciones` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `tallerista_comunidad` ADD FOREIGN KEY (`comunidad_id`) REFERENCES `p_comunidad` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `inscripciones_educativas` ADD FOREIGN KEY (`comunidad_id`) REFERENCES `p_comunidad` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `inscripcion_curso` ADD FOREIGN KEY (`insc_edu_id`) REFERENCES `inscripciones_educativas` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `cursos_materias` ADD FOREIGN KEY (`cursos_id`) REFERENCES `cursos` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `cursos_materias` ADD FOREIGN KEY (`materias_id`) REFERENCES `materias` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `inscripcion_materia` ADD FOREIGN KEY (`materia_id`) REFERENCES `materias` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `inscripcion_curso` ADD FOREIGN KEY (`cursos_id`) REFERENCES `cursos` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `inscripcion_materia` ADD FOREIGN KEY (`insc_curso_id`) REFERENCES `inscripcion_curso` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `involucrados_asesoria` ADD FOREIGN KEY (`asesoria_id`) REFERENCES `asesoria` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `asesoria_rama` ADD FOREIGN KEY (`asesoria_id`) REFERENCES `asesoria` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `a_juridica` ADD FOREIGN KEY (`asesoria_id`) REFERENCES `asesoria` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `a_familiar` ADD FOREIGN KEY (`asesoria_id`) REFERENCES `asesoria` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `a_juridica` ADD FOREIGN KEY (`comunidad_id`) REFERENCES `p_comunidad` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `asesoria_conflicto` ADD FOREIGN KEY (`asesoria_id`) REFERENCES `asesoria` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `asesoria_conflicto` ADD FOREIGN KEY (`conflicto_id`) REFERENCES `conflicto` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `asesoria_rama` ADD FOREIGN KEY (`rama_id`) REFERENCES `rama` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
