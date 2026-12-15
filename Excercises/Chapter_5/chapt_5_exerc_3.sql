USE spsimcox_ap;
DELETE FROM terms
WHERE terms_id = 6 OR terms_id = 7;
-- WHERE terms_id IN (6,7); {same thing}
