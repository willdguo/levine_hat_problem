import Levine.RecoveredPhysicalVerifiedParts.Rank6AfterD20261224_1700
import Levine.ChartWalshData.SignedPivot6_110

namespace Levine.RecoveredPhysicalVerified.Rank6AfterD20261224_1900
open MiddleRankIndex (Verified)
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private def delta : Verified 6 := Verified.ofList [
  Verified.single (r := 6) (k := 110) ChartWalshPrice.SignedPivot6_110.checked]

private def computedRank6 : Verified 6 := Verified.union Levine.RecoveredPhysicalVerified.Rank6AfterD20261224_1700.rank6 delta

private theorem bitsRank6 : computedRank6.bits = 0x108001401204200a0080101010000000000e0400400c01010d0e00822100400910000020000004008000008121001000010638030400c2001040230000000010000004000000004080800c0c040000100 := by
  decide +kernel

def rank6 : Verified 6 := ⟨0x108001401204200a0080101010000000000e0400400c01010d0e00822100400910000020000004008000008121001000010638030400c2001040230000000010000004000000004080800c0c040000100, by
  intro k h
  apply computedRank6.sound
  rw [bitsRank6]
  exact h⟩

theorem acceptedRank6 : ([8, 30, 38, 39, 46, 47, 59, 67, 74, 110, 136, 172, 173, 177, 186, 192, 205, 210, 211, 222, 228, 229, 239, 240, 241, 245, 246, 252, 272, 284, 289, 292, 299, 323, 334, 361, 384, 388, 391, 402, 412, 417, 421, 427, 437, 438, 439, 444, 446, 447, 452, 460, 470, 471, 482, 494, 501, 502, 503, 544, 552, 560, 571, 581, 583, 593, 598, 605, 608, 618, 620, 635, 640] : List ℕ).all rank6.bits.testBit = true := by
  decide +kernel

end Levine.RecoveredPhysicalVerified.Rank6AfterD20261224_1900
