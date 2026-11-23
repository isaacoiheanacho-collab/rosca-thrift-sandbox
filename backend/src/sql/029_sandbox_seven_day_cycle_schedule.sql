-- 029_sandbox_seven_day_cycle_schedule.sql
-- Align existing active sandbox circles with the five-day contribution
-- window and seven-day payout/cycle schedule. The sandbox repository has
-- its own database; this migration must never be copied to production.

UPDATE tenants
SET cycle_contribution_deadline_at = cycle_started_at + INTERVAL '5 days',
    cycle_payout_at = cycle_started_at + INTERVAL '7 days',
    cycle_ends_at = cycle_started_at + INTERVAL '7 days'
WHERE status = 'ACTIVE'
  AND cycle_started_at IS NOT NULL;
