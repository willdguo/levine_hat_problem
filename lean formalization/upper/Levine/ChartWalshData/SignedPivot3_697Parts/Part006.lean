import Levine.ChartWalshData.SignedPivot3_697Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot3_697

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

end Levine.ChartWalshPrice.SignedPivot3_697


namespace Levine.ChartWalshPrice.SignedPivot3_697

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 7 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 7 0 [0x22, 0x24], 5, ![
    ⟨extendPacket2 0x11, extendPacket2 0x5541⟩,
    ⟨extendPacket2 0x8, extendPacket2 0x7f80⟩,
    ⟨extendPacket2 0x10, extendPacket2 0x14⟩,
    ⟨extendPacket2 0x76, extendPacket2 0x5b0a⟩,
    ⟨extendPacket2 0x40, extendPacket2 0x4460⟩], [
    ⟨8, [
      ⟨extendPacket2 0x1, extendPacket2 0x5, extendPacket2 0x505⟩,
      ⟨extendPacket2 0x9, extendPacket2 0x7, extendPacket2 0x285⟩,
      ⟨extendPacket2 0x77, extendPacket2 0xd, extendPacket2 0x606⟩,
      ⟨extendPacket2 0x7f, extendPacket2 0xf, extendPacket2 0x186⟩], [
      ⟨0, 1, extendPacket2 0x301⟩,
      ⟨0, 3, extendPacket2 0x7a0⟩,
      ⟨1, 3, extendPacket2 0x282⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x11, extendPacket2 0x1, extendPacket2 0x5500⟩,
      ⟨extendPacket2 0x8, extendPacket2 0x2, extendPacket2 0x6180⟩,
      ⟨extendPacket2 0x6f, extendPacket2 0xb, extendPacket2 0x3003⟩,
      ⟨extendPacket2 0x2f, extendPacket2 0x1b, extendPacket2 0x483⟩], [
      ⟨0, 1, extendPacket2 0x73c0⟩,
      ⟨0, 3, extendPacket2 0x16a0⟩,
      ⟨0, 4, extendPacket2 0x183⟩,
      ⟨1, 3, extendPacket2 0x2080⟩,
      ⟨1, 4, extendPacket2 0x4c0⟩,
      ⟨3, 4, extendPacket2 0x183⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_697


namespace Levine.ChartWalshPrice.SignedPivot3_697

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 3 697 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 697 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_697


namespace Levine.ChartWalshPrice.SignedPivot3_697

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 3 697 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_697
