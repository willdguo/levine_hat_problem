import Levine.ChartWalshData.SignedPivot6_140Affine.Prefix007

namespace Levine.ChartWalshPrice.SignedPivot6_140

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 10 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 10 0 [0x71, 0x212], 3, ![
    ⟨extendPacket1 0x4, extendPacket1 0x7878⟩,
    ⟨extendPacket1 0x13, extendPacket1 0x3337⟩,
    ⟨extendPacket1 0x21, extendPacket1 0x5545⟩], [
    ⟨16, [
      ⟨extendPacket1 0x21, extendPacket1 0x4, extendPacket1 0x505⟩,
      ⟨extendPacket1 0x25, extendPacket1 0x5, extendPacket1 0x2d2d⟩,
      ⟨extendPacket1 0x32, extendPacket1 0x6, extendPacket1 0x2222⟩,
      ⟨extendPacket1 0x36, extendPacket1 0x7, extendPacket1 0xa0a⟩], [
      ⟨0, 1, extendPacket1 0x7faa⟩,
      ⟨0, 2, extendPacket1 0x3607⟩,
      ⟨1, 2, extendPacket1 0x7800⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x4, extendPacket1 0x1, extendPacket1 0x7800⟩,
      ⟨extendPacket1 0x13, extendPacket1 0x2, extendPacket1 0x3003⟩,
      ⟨extendPacket1 0x17, extendPacket1 0x3, extendPacket1 0x4803⟩], [
      ⟨0, 1, extendPacket1 0x2807⟩,
      ⟨0, 2, extendPacket1 0x3006⟩,
      ⟨1, 2, extendPacket1 0x7800⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot6_140

namespace Levine.ChartWalshPrice.SignedPivot6_140

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 6 140 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 6 140 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot6_140

namespace Levine.ChartWalshPrice.SignedPivot6_140

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 6 140 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot6_140

namespace Levine.ChartWalshPrice.SignedPivot6_140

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

end Levine.ChartWalshPrice.SignedPivot6_140
