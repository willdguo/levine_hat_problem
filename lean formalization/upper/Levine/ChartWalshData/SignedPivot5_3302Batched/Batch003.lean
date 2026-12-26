import Levine.ChartWalshData.SignedPivot5_3302Batched.Batch002

namespace Levine.ChartWalshPrice.SignedPivot5_3302

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 3302 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 3302 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3302

namespace Levine.ChartWalshPrice.SignedPivot5_3302

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 3302 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3302

namespace Levine.ChartWalshPrice.SignedPivot5_3302

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid0 : Section.Scores.paid block0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3302

namespace Levine.ChartWalshPrice.SignedPivot5_3302

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 9 3 0

def packet1 : Section.Packet :=
  ⟨3, masks 9 3 [0x1ae01ae01af01eb015a01a601960073], 3, ![
    ⟨extendPacket1 0x10001000300920001004e004e0112, extendPacket1 0x5555555533337252555560be60be0672⟩,
    ⟨extendPacket1 0x18701870107004800da00a000a201f9, extendPacket1 0x3f6b3f6b2b4b7ea00cf2146472025f85⟩,
    ⟨extendPacket1 0x1ca01ca00fa0184001700340034016b, extendPacket1 0x6ce66ce60cb60c584b5f782878282dd7⟩], [
    ⟨8, [
      ⟨extendPacket1 0x10001010700480017004e004e01f9, extendPacket1 0x10001000200020004000100010002, extendPacket1 0x14141414034834804803208a20941980⟩,
      ⟨extendPacket1 0x1ca01ca00f900da0016003400d800eb, extendPacket1 0x40004000500030005000400070003, extendPacket1 0x44444444078004b00a0a282820941980⟩,
      ⟨extendPacket1 0x4d004d01fe01cc00cd00da004e01f9, extendPacket1 0x60006000700060006000700010002, extendPacket1 0x5280528004c83030420908a200000000⟩,
      ⟨extendPacket1 0x4c004c010700480017004e004e01f9, extendPacket1 0x70007000200020004000100010002, extendPacket1 0x2d002d0000000000000000000000000⟩], [
      ⟨0, 1, extendPacket1 0x521452144bea0da0491919aa0df51d52⟩,
      ⟨0, 2, extendPacket1 0x16dd16dd6a0b28b5263a38ca02d71688⟩,
      ⟨1, 2, extendPacket1 0x55005535eb1122371808882132067a⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3302

namespace Levine.ChartWalshPrice.SignedPivot5_3302

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 5 3302 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 3302 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3302

namespace Levine.ChartWalshPrice.SignedPivot5_3302

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 5 3302 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3302
