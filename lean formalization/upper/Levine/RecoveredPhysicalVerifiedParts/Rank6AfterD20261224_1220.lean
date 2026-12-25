import Levine.RecoveredPhysicalVerifiedParts.Rank6
import Levine.ChartWalshData.SignedPivot6_67

namespace Levine.RecoveredPhysicalVerified.Rank6AfterD20261224_1220
open MiddleRankIndex (Verified)
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private def delta : Verified 6 := Verified.ofList [
  Verified.single (r := 6) (k := 67) ChartWalshPrice.SignedPivot6_67.checked]

private def computedRank6 : Verified 6 := Verified.union Levine.RecoveredPhysicalVerified.rank6 delta

private theorem bitsRank6 : computedRank6.bits = 0x108001401204200a0080101010000000000e0400400c01010d0e0082210040091000002000000400800000812100100001062003040082001040030000000010000000000000004080800c0c040000100 := by
  decide +kernel

def rank6 : Verified 6 := ⟨0x108001401204200a0080101010000000000e0400400c01010d0e0082210040091000002000000400800000812100100001062003040082001040030000000010000000000000004080800c0c040000100, by
  intro k h
  apply computedRank6.sound
  rw [bitsRank6]
  exact h⟩

theorem acceptedRank6 : ([8, 30, 38, 39, 46, 47, 59, 67, 74, 136, 172, 173, 186, 192, 205, 211, 222, 228, 229, 241, 245, 246, 252, 272, 284, 289, 292, 299, 323, 334, 361, 384, 388, 391, 402, 412, 417, 421, 427, 437, 438, 439, 444, 446, 447, 452, 460, 470, 471, 482, 494, 501, 502, 503, 544, 552, 560, 571, 581, 583, 593, 598, 605, 608, 618, 620, 635, 640] : List ℕ).all rank6.bits.testBit = true := by
  decide +kernel

end Levine.RecoveredPhysicalVerified.Rank6AfterD20261224_1220
