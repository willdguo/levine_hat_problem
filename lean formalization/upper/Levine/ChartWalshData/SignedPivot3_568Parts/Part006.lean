import Levine.ChartWalshData.SignedPivot3_568Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot3_568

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

end Levine.ChartWalshPrice.SignedPivot3_568


namespace Levine.ChartWalshPrice.SignedPivot3_568

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 7 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 7 0 [0x37, 0x1b], 5, ![
    ⟨extendPacket2 0x11, extendPacket2 0x5541⟩,
    ⟨extendPacket2 0x6a, extendPacket2 0x3cc2⟩,
    ⟨extendPacket2 0x5c, extendPacket2 0x238c⟩,
    ⟨extendPacket2 0x38, extendPacket2 0x7ed0⟩,
    ⟨extendPacket2 0x40, extendPacket2 0x2460⟩], [
    ⟨16, [
      ⟨extendPacket2 0xe, extendPacket2 0xe, extendPacket2 0x186⟩,
      ⟨extendPacket2 0x1f, extendPacket2 0xf, extendPacket2 0x483⟩,
      ⟨extendPacket2 0x1c, extendPacket2 0x14, extendPacket2 0x528⟩,
      ⟨extendPacket2 0xd, extendPacket2 0x15, extendPacket2 0x2d⟩], [
      ⟨0, 1, extendPacket2 0x5d3⟩,
      ⟨0, 2, extendPacket2 0xc⟩,
      ⟨0, 3, extendPacket2 0x545⟩,
      ⟨0, 4, extendPacket2 0x1525⟩,
      ⟨1, 2, extendPacket2 0xe5⟩,
      ⟨1, 3, extendPacket2 0xe5⟩,
      ⟨1, 4, extendPacket2 0x1085⟩,
      ⟨2, 3, extendPacket2 0xe5⟩,
      ⟨2, 4, extendPacket2 0x96⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x12, extendPacket2 0x1a, extendPacket2 0x2442⟩,
      ⟨extendPacket2 0x6a, extendPacket2 0x2, extendPacket2 0x2442⟩], [
      ⟨0, 1, extendPacket2 0x2140⟩,
      ⟨0, 3, extendPacket2 0x440⟩,
      ⟨0, 4, extendPacket2 0x3416⟩,
      ⟨1, 2, extendPacket2 0x311⟩,
      ⟨1, 3, extendPacket2 0x2222⟩,
      ⟨1, 4, extendPacket2 0x3056⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_568


namespace Levine.ChartWalshPrice.SignedPivot3_568

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 3 568 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 568 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_568


namespace Levine.ChartWalshPrice.SignedPivot3_568

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 3 568 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_568
