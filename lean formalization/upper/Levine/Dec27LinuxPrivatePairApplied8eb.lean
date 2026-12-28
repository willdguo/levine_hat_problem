import Levine.Dec27LinuxPrivatePair8eb
import Levine.Dec27VerifiedPendingRankFive383And392

/-! Instantiate the conditional 8eb35bc pair reduction with the actually
checked two-row rank-five proof object. All eight private chart obligations
are now supplied by proof-carrying indices. Linux shard indices and the
425 residual cases are still explicit assumptions, and the historical join
and actual public-predicate adapter have not been imported. -/
namespace Levine.Dec27LinuxPrivatePairApplied8eb
open SpaceCensus PhysicalChartRanks MiddleRankIndex Dec27LinuxShardAssembly8eb
open Dec27LinuxPrivatePair8eb
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 8192
set_option Elab.async false

theorem pair_bits : Dec27VerifiedPendingRankFive383And392.index.bits = pairMask 5 :=
  Dec27VerifiedPendingRankFive383And392.bits_eq

theorem complete
    (cert : ∀ r, Nat → Verified r)
    (eq : ∀ r s, (cert r s).bits = shardBits s r)
    (rest : RequiredFor (fun r k => (remainingMask r).testBit k)) :
    RequiredFor (fun r k => (pendingMask r).testBit k) :=
  Dec27LinuxPrivatePair8eb.complete cert eq Dec27VerifiedPendingRankFive383And392.index pair_bits rest

end Levine.Dec27LinuxPrivatePairApplied8eb
