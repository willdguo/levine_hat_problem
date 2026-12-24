import Levine.ChartWalshData.SignedPivot4_3004Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_3004

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 3004 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3004


namespace Levine.ChartWalshPrice.SignedPivot4_3004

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

end Levine.ChartWalshPrice.SignedPivot4_3004


namespace Levine.ChartWalshPrice.SignedPivot4_3004

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 1 0

def packet2 : Section.Packet :=
  ⟨1, masks 8 1 [0x3e002e], 7, ![
    ⟨extendPacket2 0x190091, extendPacket2 0x2ac14041⟩,
    ⟨extendPacket2 0xe200e2, extendPacket2 0x70027002⟩,
    ⟨extendPacket2 0x7c00f4, extendPacket2 0x4886e08⟩,
    ⟨extendPacket2 0xc000c0, extendPacket2 0x16041604⟩,
    ⟨extendPacket2 0xa800a8, extendPacket2 0x6ae06ae0⟩,
    ⟨extendPacket2 0x5800d0, extendPacket2 0x7c901610⟩,
    ⟨extendPacket2 0x800080, extendPacket2 0x15001500⟩], [
    ⟨16, [
      ⟨extendPacket2 0x190073, extendPacket2 0x10003, extendPacket2 0x2a803003⟩,
      ⟨extendPacket2 0x220016, extendPacket2 0xa0006, extendPacket2 0x60061e00⟩,
      ⟨extendPacket2 0xbc0022, extendPacket2 0xc000a, extendPacket2 0x120c6600⟩,
      ⟨extendPacket2 0x470047, extendPacket2 0xf000f, extendPacket2 0x48484803⟩,
      ⟨extendPacket2 0x4a0073, extendPacket2 0x120003, extendPacket2 0x10c20000⟩], [
      ⟨0, 1, extendPacket2 0x6830313c⟩,
      ⟨0, 2, extendPacket2 0xd4c4803⟩,
      ⟨0, 3, extendPacket2 0x2f5a402b⟩,
      ⟨0, 4, extendPacket2 0xd80000⟩,
      ⟨1, 2, extendPacket2 0x519d1116⟩,
      ⟨1, 3, extendPacket2 0x1116402b⟩,
      ⟨1, 4, extendPacket2 0x11160000⟩,
      ⟨2, 3, extendPacket2 0x2252f22⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x2f002f, extendPacket2 0x170017, extendPacket2 0x10890483⟩,
      ⟨extendPacket2 0xd001b, extendPacket2 0x1d001b, extendPacket2 0x10890483⟩], [
      ⟨0, 1, extendPacket2 0x2250000⟩,
      ⟨0, 2, extendPacket2 0x61⟩,
      ⟨0, 3, extendPacket2 0x20330061⟩,
      ⟨1, 2, extendPacket2 0xb91116⟩,
      ⟨1, 3, extendPacket2 0x3300202a⟩,
      ⟨2, 3, extendPacket2 0xb93420⟩,
      ⟨2, 4, extendPacket2 0xc1⟩,
      ⟨3, 4, extendPacket2 0xc1⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3004


namespace Levine.ChartWalshPrice.SignedPivot4_3004

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 4 3004 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3004 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3004
