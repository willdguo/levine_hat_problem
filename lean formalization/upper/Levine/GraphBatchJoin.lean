import Levine.GraphBatchEarlier
import Levine.RankThreeConditionalJoin
import Levine.NewPhysicalVerifiedBatch6
import Levine.RecoveredPhysicalVerifiedParts.Rank4AfterD20261226_0600
import Levine.RecoveredPhysicalVerifiedParts.Rank5AfterD20261226_0700
import Levine.RecoveredPhysicalVerifiedParts.Rank6AfterD20261226_0600

/-! This is the entry point that requires the historical certificates.
The numerical coverage proof can be checked separately in GraphBatchEarlier.
The first six batches use computed bit sets. The three recovered indices
expose literal bit sets with proofs that all set bits are sound. -/
namespace Levine.GraphBatch
open RecoveredPhysicalVerified
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem earlier_checked : RequiredFor earlier :=
  assembleEarlier RankThreeConditionalCoverage.complete
    NewPhysicalVerifiedBatch6.rank4 Rank4AfterD20261226_0600.rank4 (by decide +kernel) rfl
    NewPhysicalVerifiedBatch6.rank5 Rank5AfterD20261226_0700.rank5 (by decide +kernel) rfl
    NewPhysicalVerifiedBatch6.rank6 Rank6AfterD20261226_0600.rank6 (by decide +kernel) rfl

theorem upper_of_pending (rest : RequiredFor pending) : UnrestrictedUpperBound :=
  upper earlier_checked rest

end Levine.GraphBatch
