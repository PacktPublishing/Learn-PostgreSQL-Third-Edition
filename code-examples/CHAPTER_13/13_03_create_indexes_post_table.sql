--
-- Chapter 13
--

-- inspecting costs

SELECT name, setting
FROM pg_settings
WHERE
    name like 'cpu%cost'
    OR name like '%page%cost'
ORDER BY 1;
