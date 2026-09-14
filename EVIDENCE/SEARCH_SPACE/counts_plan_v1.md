# User-requested search-space resource assessment v1

Family links: campaign resource assessment; relevant to promoted COMPONENT-AVERAGING-001 and PREFIX_EXTENSION coverage. Not a new proof route or independent-wave credit. Agent search allowlists are unchanged.

Before execution: count exact partitions of m labelled complementary pairs with each pair separated, by actual nonempty class count c, for0<=m<=15 and0<=c<=30. Restricted-growth recurrence A(m+1,c)=c(c-1)A(m,c)+2(c-1)A(m,c-1)+A(m,c-2), A(0,0)=1. Independently check totals against inclusion-exclusion sum_j(-1)^j binom(m,j)Bell(2m-j). Connected class-graph counts are recovered by the component containing the first frequency, subtracting every proper component size and its class count. Check connected trees C(15,16)=2^67 via labelled Prüfer coding. Counts are exact integer arithmetic, not score verification.

At most16*31*16*31 integer operations for connected counts, <250000 small big-integer operations, and small Bell recurrence. Expected<1second, hard30second subprocess timeout. Source counts_v1.py, runner counts_runner_v1.py, log counts_run_v1.log, output counts_v1.json, certificate counts_certificate_v1.json, all in this directory. Existing outputs must not be overwritten. No inline stdin. No stochastic benchmark or asserted per-partition throughput is executed.
