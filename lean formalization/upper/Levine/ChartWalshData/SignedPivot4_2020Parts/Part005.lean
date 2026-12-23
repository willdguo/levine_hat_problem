import Levine.ChartWalshData.SignedPivot4_2020Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_2020

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 2020 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2020


namespace Levine.ChartWalshPrice.SignedPivot4_2020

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

end Levine.ChartWalshPrice.SignedPivot4_2020


namespace Levine.ChartWalshPrice.SignedPivot4_2020

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 8 0 [0xf1], 7, ![
    ⟨extendPacket2 0xa2, extendPacket2 0x6006⟩,
    ⟨extendPacket2 0x34, extendPacket2 0x7848⟩,
    ⟨extendPacket2 0xc8, extendPacket2 0x7880⟩,
    ⟨extendPacket2 0xd1, extendPacket2 0x5241⟩,
    ⟨extendPacket2 0x90, extendPacket2 0x650⟩,
    ⟨extendPacket2 0xa0, extendPacket2 0x660⟩,
    ⟨extendPacket2 0xc0, extendPacket2 0x700⟩], [
    ⟨16, [
      ⟨extendPacket2 0xc8, extendPacket2 0x4, extendPacket2 0x7800⟩,
      ⟨extendPacket2 0x32, extendPacket2 0x11, extendPacket2 0x606⟩,
      ⟨extendPacket2 0x6, extendPacket2 0x13, extendPacket2 0xa14⟩,
      ⟨extendPacket2 0x41, extendPacket2 0x18, extendPacket2 0x4411⟩,
      ⟨extendPacket2 0x1f, extendPacket2 0x1f, extendPacket2 0x3003⟩], [
      ⟨0, 1, extendPacket2 0x70f7⟩,
      ⟨0, 2, extendPacket2 0x4803⟩,
      ⟨0, 3, extendPacket2 0x20f3⟩,
      ⟨0, 4, extendPacket2 0x6531⟩,
      ⟨1, 2, extendPacket2 0x1801⟩,
      ⟨1, 3, extendPacket2 0x4803⟩,
      ⟨1, 4, extendPacket2 0x1b30⟩,
      ⟨2, 3, extendPacket2 0x1801⟩,
      ⟨3, 4, extendPacket2 0x530⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xa2, extendPacket2 0x1, extendPacket2 0x6006⟩,
      ⟨extendPacket2 0x6a, extendPacket2 0x5, extendPacket2 0x1806⟩,
      ⟨extendPacket2 0x2b, extendPacket2 0x1d, extendPacket2 0x4803⟩,
      ⟨extendPacket2 0x2f, extendPacket2 0x2f, extendPacket2 0x3003⟩], [
      ⟨0, 1, extendPacket2 0x20f3⟩,
      ⟨0, 2, extendPacket2 0x6007⟩,
      ⟨0, 3, extendPacket2 0x6078⟩,
      ⟨0, 4, extendPacket2 0x408b⟩,
      ⟨0, 5, extendPacket2 0x208a⟩,
      ⟨1, 3, extendPacket2 0x1801⟩,
      ⟨1, 4, extendPacket2 0xbc0⟩,
      ⟨1, 5, extendPacket2 0x13c1⟩,
      ⟨3, 4, extendPacket2 0x549⟩,
      ⟨3, 5, extendPacket2 0x549⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x34, extendPacket2 0x2, extendPacket2 0x3048⟩,
      ⟨extendPacket2 0x19, extendPacket2 0xc, extendPacket2 0x20c1⟩,
      ⟨extendPacket2 0x2d, extendPacket2 0xe, extendPacket2 0x1089⟩], [
      ⟨1, 2, extendPacket2 0x208a⟩,
      ⟨1, 3, extendPacket2 0x287b⟩,
      ⟨2, 3, extendPacket2 0x1878⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2020


namespace Levine.ChartWalshPrice.SignedPivot4_2020

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 4 2020 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2020 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2020
