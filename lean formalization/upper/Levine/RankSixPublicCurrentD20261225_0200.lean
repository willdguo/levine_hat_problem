import Levine.RankSixConditionalJoin
import Levine.RecoveredPhysicalVerifiedParts.Rank6AfterD20261224_1900
import Levine.RankSixPublishedIndex

/-! Exact rank-six remaining obligations after the immutable 0200
snapshot. All excluded rows have proof-carrying receipts. -/
namespace Levine.RankSixPublicCurrentD20261225_0200
open SpaceCensus PhysicalChartRanks MiddleRankIndex
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def newMask : ℕ := 0x108001401204200a0080101010000000000e0400400c01018d8e00822100400910004022000004048000008121001000058638030400c2001042230000000010000004000000004480801c0e040400100
def residualMask : ℕ := 0x1280041a200047000206001b2028150c010c0018100022230280016b301020823180889b10080508060400001e803b85100a00015058c821488015440a9261d2e6a755369fa087e028321e1f80ee5f

def current : Verified 6 :=
  Verified.union RankSixPublishedIndex.index RecoveredPhysicalVerified.Rank6AfterD20261224_1900.rank6

theorem new_bits : current.bits = newMask := by
  decide +kernel

def remaining (k : ℕ) : Bool := residualMask.testBit k

private theorem mask_eq : OldMiddleRankSix.openMask &&& (OldMiddleRankSix.openMask ^^^ newMask) = residualMask := by
  decide +kernel

theorem remaining_eq (k : ℕ) :
    RankSixConditionalCoverage.remaining current k =
      remaining k := by
  rw [RankSixConditionalCoverage.remaining, new_bits, remaining, ← mask_eq,
    Nat.testBit_and, Nat.testBit_xor]
  cases ho : OldMiddleRankSix.openMask.testBit k <;>
    cases hn : newMask.testBit k <;> simp_all

theorem count :
    ((List.range (Archive.count 6)).filter remaining).length = 178 := by
  decide +kernel

def Required : Prop := ∀ k : Fin (Archive.count 6),
    remaining k.val = true → Checked (Archive.basis 6 k.val)

theorem checked_of_remaining (rest : Required) (k : Fin (Archive.count 6))
    (keep : MarkedCensus.remaining 6 k.val = true) :
    Checked (Archive.basis 6 k.val) :=
  RankSixConditionalCoverage.checked_of_remaining current k keep
    (fun h => rest k ((remaining_eq k.val) ▸ h))

end Levine.RankSixPublicCurrentD20261225_0200
