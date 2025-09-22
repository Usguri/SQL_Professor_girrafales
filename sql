-- 1 Horas dos Professores
SELECT 
    p.id as id_professor,
    /*d.name as nome_departamento,
    COUNT(DISTINCT c.id) as numero_de_classes,*/
    SUM(
        CASE 
            WHEN cs.start_time IS NOT NULL AND cs.end_time IS NOT NULL 
            THEN TIME_TO_SEC(TIMEDIFF(cs.end_time, cs.start_time)) / 3600 
            ELSE 1 
        END
    ) as total_horas
FROM PROFESSOR p
/*INNER JOIN DEPARTMENT d ON p.department_id = d.id*/
INNER JOIN SUBJECT s ON s.taught_by = p.id
INNER JOIN CLASS c ON c.subject_id = s.id
LEFT JOIN CLASS_SCHEDULE cs ON cs.class_id = c.id
GROUP BY p.id
ORDER BY total_horas DESC;

---------------------------------------------------------------------
-- 2 Sala com horários
SELECT 
    r.id as id_sala,
    cs.start_time as inicio_aula,
    cs.end_time as fim_aula,
    cs.day_of_week as dia_da_semana,
    CASE 
        WHEN cs.id IS NOT NULL THEN 'OCUPADO'
        ELSE 'LIVRE'
    END as status
    /*b.name as nome_predio,
    s.name as nome_materia*/
FROM ROOM r
LEFT JOIN CLASS_SCHEDULE cs ON cs.room_id = r.id
/*INNER JOIN BUILDING b ON r.building_id = b.id
LEFT JOIN CLASS c ON cs.class_id = c.id
LEFT JOIN SUBJECT s ON c.subject_id = s.id*/
ORDER BY r.id, cs.day_of_week, cs.start_time;