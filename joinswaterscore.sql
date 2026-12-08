SELECT 
   auditor_report.location_id as audit_location,
  auditor_report.true_water_source_score,
  visits.location_id as visit_location,
  visits.record_id,
  water_quality.subjective_quality_score,
  visits.visit_count
FROM auditor_report
left join 
  visits 
  on 
  auditor_report.location_id = visits.location_id
  left join
  water_quality
  on
  water_quality.record_id=visits.record_id
  where 
  visits.visit_count=1
  and true_water_source_score = subjective_quality_score
  limit 10000