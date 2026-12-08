SELECT
   auditor_report.location_id as audit_location,
  auditor_report.true_water_source_score,
  visits.location_id as visit_location,
  visits.record_id
FROM auditor_report
left join 
  visits
  on 
  auditor_report.location_id = visits.location_id
  