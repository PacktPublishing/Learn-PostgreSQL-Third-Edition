--
-- chapter 16
--

-- inspecting parameters

SELECT name, setting || ' ' || unit AS current_value
       , short_desc, extra_desc
       , min_val, max_val
       , boot_val, reset_val
       FROM pg_settings
       WHERE name like '%work_mem';



SELECT name, setting, sourcefile, sourceline, pending_restart
FROM pg_settings
WHERE name like 'max\_%';
