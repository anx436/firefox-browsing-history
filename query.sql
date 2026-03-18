SELECT 
  datetime(visit_date / 1000000, 'unixepoch', 'localtime') AS exact_visit_time,
  url,
  title
FROM moz_historyvisits
JOIN moz_places ON moz_historyvisits.place_id = moz_places.id
ORDER BY visit_date DESC;
