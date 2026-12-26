import Levine.ChartWalshData.SignedPivot5_3291Batched.Batch003

namespace Levine.ChartWalshPrice.SignedPivot5_3291

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid1 : Section.Scores.paid block1 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3291

namespace Levine.ChartWalshPrice.SignedPivot5_3291

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 9 5 0

def packet2 : Section.Packet :=
  ⟨5, masks 9 5 [0x1af01af01af01af01af01af01af01af01af01af01af01af01af01af01af01af01de016b00db005a015901d8006601df015f012f009f004e013b009900670151], 3, ![
    ⟨extendPacket2 0x820082008200820082008200820082008200820082008200820082008200820001000300030001000200010001003200f30032003200010033003300320002, extendPacket2 0x72667266726672667266726672667266726672667266726672667266726672665555333333335555666655555555663626436636663655553363336366366666⟩,
    ⟨extendPacket2 0x1fb01fb01fb01fb01fb01fb01fb01fb01fb01fb01fb01fb01fb01fb01fb01fb01d1019201b301d1012c01d10191013f0121013f013e0191013f013e013f00d8, extendPacket2 0x39e339e339e339e339e339e339e339e339e339e339e339e339e339e339e339e32041125247432041679c2041216154bb353154bb01ee216154bb01ee54bb6ab4⟩,
    ⟨extendPacket2 0x1d301d301d301d301d301d301d301d301d301d301d301d301d301d301d301d3007001aa00c7007001cb007001ab019b0034019b019a01ab019a019b019b0017, extendPacket2 0x462746274627462746274627462746274627462746274627462746274627462701706d825e6b017039b3017038d73887782838876dd238d76dd2388738874b5f⟩], [
    ⟨8, [
      ⟨extendPacket2 0x8200820082008200820082008200820082008200820082008200820082008200010003000300010002000101aa013f00c7013f013e01aa013f013e013f0017, extendPacket2 0x10001000100010001000100010001000100010001000100010001000100010001000100010001000100010005000200050002000200050002000200020004, extendPacket2 0x22222222222222222222222222222222222222222222222222222222222222224141033022114141244241414c8004b0484840a101e04c8040a101e044114209⟩,
      ⟨extendPacket2 0x1d301d301d301d301d301d301d301d301d301d301d301d301d301d301d301d301a101a900c701a101cb01a1003a01a901e601a901a8003b01a901a801a900cd, extendPacket2 0x40004000400040004000400040004000400040004000400040004000400040006000500040006000400060006000500070005000500070005000500050007, extendPacket2 0x442244224422442244224422442244224422442244224422442244224422442221214830420921213003212108a204b0484840a101e04c8040a101e044114209⟩,
      ⟨extendPacket2 0x2800280028002800280028002800280028002800280028002800280028002801a0003800c401a001c901a0003b013f00c7013f013e01aa013f013e013f0017, extendPacket2 0x60006000600060006000600060006000600060006000600060006000600060007000600050007000500070007000200050002000200050002000200020004, extendPacket2 0x660066006600660066006600660066006600660066006600660066006600660060604b0060186060144160604422000000000000000000000000000000000000⟩], [
      ⟨0, 1, extendPacket2 0x261e261e261e261e261e261e261e261e261e261e261e261e261e261e261e261e60010282140a611b2121600154ea0cb360ec69e239b2740b09a74de67cd60a0a⟩,
      ⟨0, 2, extendPacket2 0x136013601360136013601360136013601360136013601360136013601360136041204b2a671b4120574f41200bca043b2121404b104e2121400f456e54eb6889⟩,
      ⟨1, 2, extendPacket2 0x745e745e745e745e745e745e745e745e745e745e745e745e745e745e745e745e454f491f11920055626445451fc00282688923a323f61d8943a202822237740b⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3291

namespace Levine.ChartWalshPrice.SignedPivot5_3291

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 5 3291 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 3291 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3291

namespace Levine.ChartWalshPrice.SignedPivot5_3291

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 5 3291 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3291

namespace Levine.ChartWalshPrice.SignedPivot5_3291

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid2 : Section.Scores.paid block2 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3291

namespace Levine.ChartWalshPrice.SignedPivot5_3291

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 9 3 0

def packet3 : Section.Packet :=
  ⟨3, masks 9 3 [0x5b005b005b016a0193016201a801eb], 3, ![
    ⟨extendPacket3 0x30003000300010003000100010003, extendPacket3 0x33333333333355553333555555553333⟩,
    ⟨extendPacket3 0x40004000400040004000400020004, extendPacket3 0x78787878787878787878787866667878⟩,
    ⟨extendPacket3 0x900090009000a0008000800040009, extendPacket3 0x2ad52ad52ad519e67f807f8078782ad5⟩], [
    ⟨16, [
      ⟨extendPacket3 0x300030003000a000400080002000a, extendPacket3 0x10001000100040002000400020005, extendPacket3 0x33003300330019807800618060060186⟩,
      ⟨extendPacket3 0x400040004000b000700090004000d, extendPacket3 0x20002000200050003000500040006, extendPacket3 0x7800780078004c80484820946018408c⟩,
      ⟨extendPacket3 0x900090009000e0008000c0006000e, extendPacket3 0x40004000400060004000600060007, extendPacket3 0x2a802a802a80618034800330001e410a⟩,
      ⟨extendPacket3 0xe000e000e000f000c000d0002000a, extendPacket3 0x70007000700070006000700020005, extendPacket3 0x618061806180348004c8422400000000⟩], [
      ⟨0, 1, extendPacket3 0x7510751075107c602e4c003630c84f1e⟩,
      ⟨0, 2, extendPacket3 0x6398639863986260605462e024c20cbc⟩,
      ⟨1, 2, extendPacket3 0x699269926992434116dd4143745e06b6⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x7000700070004000b000400010004, extendPacket3 0x30003000300020005000200010002, extendPacket3 0x4b004b004b0028280483282814144848⟩,
      ⟨extendPacket3 0xa000a000a0005000f000500030007, extendPacket3 0x50005000500030007000300030003, extendPacket3 0x19801980198028280483282830304848⟩,
      ⟨extendPacket3 0xd000d000d0004000b000400050004, extendPacket3 0x60006000600020005000200050002, extendPacket3 0x52805280528000000000000024240000⟩], [
      ⟨0, 1, extendPacket3 0x751075107510294a628349a830c86889⟩,
      ⟨0, 2, extendPacket3 0x63986398639862606054606224c26460⟩,
      ⟨1, 2, extendPacket3 0x69926992699243412691414321742121⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3291
