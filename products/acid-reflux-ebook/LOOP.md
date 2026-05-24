# Acid Reflux Ebook — Loop config

> Read at the start of every cron run.
> Conservative defaults for the first 7 days. Tighten after a week of clean data.
> See [../../CLAUDE.md#the-optimisation-loop-auto-pilot-with-guardrails](../../CLAUDE.md) for what each key means.

```yaml
product: acid-reflux-ebook
displayName: "Acid Reflux Ebook"

# Money + budget
aov: 19                          # average order value, USD
targetCac: 9                     # acquisition cost ceiling, USD (50% of AOV)
dailyBudgetCap: 200              # absolute hard cap across all ad sets, USD/day
launchBudgetPerAdSet: 75         # USD/day, first 3-5 days per ad set
maxBudgetMultipleOfLaunch: 3     # never scale total daily spend above 3x without Matt's written approval

# Geo + timing
timezone: "America/New_York"
cronSchedule: "0 6 * * *"        # 06:00 NYC

# Thresholds — kill, scale, fatigue
thresholds:
  # Auto-kill an individual creative when ANY of these is true
  ctrKillBelow: 0.005            # CTR < 0.5% after >=1000 impressions
  minImpressionsToJudge: 1000
  frequencyFatigue: 2.5          # AND ctrDropFromPeak threshold also breached
  ctrDropFromPeak: 0.30          # 30% drop from 3-day peak CTR

  # Auto-pause the whole ad set
  cacCeilingFraction: 0.80       # CAC > 80% of AOV sustained over...
  cacCeilingDays: 3              # ...3 consecutive days → pause ad set

  # Auto-scale
  scaleRoasAbove: 1.5            # ROAS > 1.5 for 3 consecutive days
  scaleRoasDays: 3
  scaleDailyIncrease: 0.20       # raise budget +20%, never more in one cron run
  scaleCreativeMinAgeDays: 0     # no min age, but require fresh rotation if >7 days
  scaleCreativeMaxAgeBeforeRefresh: 7

# A/B test rules
abTesting:
  flagKey: "landing_variant"
  minSamplePerVariant: 2000
  minSignificance: 0.95
  maxConcurrentTestsPerPage: 1

# Stop conditions — when ANY fire, the cron pauses ALL spend and writes CEILING.md
stopConditions:
  noLiftAfterAngles: 8           # tested >=8 hook angles, none produced >20% CTR lift in 14 days
  noLiftCtrThreshold: 0.20
  flatConversionDays: 14         # 3 consecutive A/B tests with no winner AND CVR flat ±10% over 14 days
  flatConversionTolerance: 0.10
  cacAtCeilingDays: 14           # CAC within 10% of target ceiling for 14 days, no improving trend
  cacAtCeilingTolerance: 0.10
  frequencySaturation: 3.5       # avg frequency >3.5 AND CPM rising >25% week-over-week
  cpmRisingPerWeek: 0.25

# Safety paddles
safety:
  pauseOnAccountDisabled: true
  pauseOnAdRejected: false       # ad-rejection is per-ad; pause the rejected ad, not all
  maxConsecutiveCronFailures: 2  # after this, email Matt and stop the cron
  heartbeatStaleHours: 26        # >26h since last heartbeat = something's wrong

# Where the cron writes
state:
  runsDir: "state/runs"
  journalFile: "state/journal.md"
  escalationsDir: "state/escalations"
  heartbeatFile: "state/heartbeat.json"
  ceilingFile: "state/CEILING.md"

# Alerting
alerts:
  email: "matt@yourdomain.com"   # overrides ALERT_EMAIL env if set
  escalateOn: ["budget-cap-hit", "account-disabled", "stop-condition-fired", "two-failures-in-a-row"]
```
