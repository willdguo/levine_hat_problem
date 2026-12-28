import Levine.Dec27LinuxShardAssembly8eb
import Levine.Dec27VerifiedPendingRankFour620And1254And1813And1888
import Levine.Dec27VerifiedPendingRankFive2475
import Levine.Dec27VerifiedPendingRankSix233

/-! Apply the six actually checked nonpublic cases to the conditional
Linux assembly. This proves a reduction of the frozen 8eb residual mask,
not actual GraphBatch predicate equality or the end-to-end theorem. -/
namespace Levine.Dec27LinuxPrivateAssembly8eb
open SpaceCensus PhysicalChartRanks MiddleRankIndex Dec27LinuxShardAssembly8eb
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 8192
set_option Elab.async false

def privateMask : Nat → Nat
  | 4 => 2 ^ 620 ||| 2 ^ 1254 ||| 2 ^ 1813 ||| 2 ^ 1888
  | 5 => 2 ^ 2475
  | 6 => 2 ^ 233
  | _ => 0

def remainingMask : Nat → Nat
  | 4 => 0x80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000000008000000000000400000000000000000000000000004000000000000400000000000004000000000000000000000000008000000000020000000000000008000000040000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000080041000000200000000000200000000000200002000000000000000000400004000000000000000000000000000000000000020800000000000001000000000000000000000000000014040000000000000000100000001c001000600000000000000000000000000000000000000000000000000000600000020000000000000000000000500840000000003000940000002502040002880000002e00001c000
  | 5 => 0x20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000202000000000004000000000000000000000040000000000000000000000040000000000000000000000000000000400000000000000000040001000040000000000000000000000000000000001000000400010000420000000004000000000000000000020002a0801182000000c00800000000000000000000000000000000068080000000000000000000a0000000000000000004000004000100010000000000000001000000000040000000000000000200000008000000000000000000000084000000060000000000011400004008000000000000000000080100100020000000000000000000008320020410000000000000000000400000800040000000100160000000140801410010004028408401087002008062160c0001001040000004000000000000000000000000000000200000000000000000000000020000002c0000100120002000000000004104302038180c0000000110004000000000002400408002144020210002000330040000240000001000400010300800014004100000080001400b1000c4a1010250080000001a047400084540300000000021008000002f08000240003259009880001001500000018008001000e00000200282a241400945a2a2004c2004300e80541e000a80075640d0000200e80f
  | 6 => 0x1000000800000000020000132000000800040000000020000080006a000000001000881100080108000000001080290510000001005880210880010002826000e4844536998002c008201e0280aa47
  | _ => 0

theorem splitResidual {r : Nat} (lo : 4 ≤ r) (hi : r ≤ 6) :
    residualMask r = privateMask r ||| remainingMask r := by
  rcases (show r = 4 ∨ r = 5 ∨ r = 6 by omega) with rfl | rfl | rfl <;> decide +kernel

theorem privateChecked {r : Nat} (lo : 4 ≤ r) (hi : r ≤ 6)
    (k : Fin (Archive.count r)) (mem : (privateMask r).testBit k.val = true) :
    Checked (Archive.basis r k.val) := by
  intro n
  rcases (show r = 4 ∨ r = 5 ∨ r = 6 by omega) with rfl | rfl | rfl
  · have bit : Dec27VerifiedPendingRankFour620And1254And1813And1888.index.bits.testBit k.val = true := by
      rw [Dec27VerifiedPendingRankFour620And1254And1813And1888.bits_eq]
      exact mem
    exact @Dec27VerifiedPendingRankFour620And1254And1813And1888.checked k bit n
  · have bit : Dec27VerifiedPendingRankFive2475.index.bits.testBit k.val = true := by
      rw [Dec27VerifiedPendingRankFive2475.bits_eq]
      exact mem
    exact @Dec27VerifiedPendingRankFive2475.checked k bit n
  · have bit : Dec27VerifiedPendingRankSix233.index.bits.testBit k.val = true := by
      rw [Dec27VerifiedPendingRankSix233.bits_eq]
      exact mem
    exact @Dec27VerifiedPendingRankSix233.checked k bit n

theorem residualComplete
    (rest : RequiredFor (fun r k => (remainingMask r).testBit k)) :
    RequiredFor (fun r k => (residualMask r).testBit k) := by
  intro r lo hi k mem n
  change (residualMask r).testBit k.val = true at mem
  by_cases eq3 : r = 3
  · subst r
    simp [residualMask] at mem
  · have lo' : 4 ≤ r := by omega
    rw [splitResidual lo' hi, Nat.testBit_or, Bool.or_eq_true] at mem
    rcases mem with h | h
    · exact @privateChecked r lo' hi k h n
    · exact @rest r lo hi k h n

/-- It now remains to give the published Linux shard indices and typed
proofs of the remaining 427 bits. No historical join is claimed. -/
theorem complete
    (cert : ∀ r, Nat → Verified r)
    (eq : ∀ r s, (cert r s).bits = shardBits s r)
    (rest : RequiredFor (fun r k => (remainingMask r).testBit k)) :
    RequiredFor (fun r k => (pendingMask r).testBit k) :=
  Dec27LinuxShardAssembly8eb.complete cert eq (residualComplete rest)

end Levine.Dec27LinuxPrivateAssembly8eb
