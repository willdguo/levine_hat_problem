import Levine.ChartWalshData.SignedPivot5_114Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot5_114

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

end Levine.ChartWalshPrice.SignedPivot5_114


namespace Levine.ChartWalshPrice.SignedPivot5_114

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 9 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 9 0 [0x1b5, 0x1ab], 7, ![
    ⟨extendPacket2 0x179, extendPacket2 0x40a1⟩,
    ⟨extendPacket2 0x152, extendPacket2 0xc02⟩,
    ⟨extendPacket2 0x98, extendPacket2 0x7ea4⟩,
    ⟨extendPacket2 0x1ec, extendPacket2 0x6ca8⟩,
    ⟨extendPacket2 0x40, extendPacket2 0x40⟩,
    ⟨extendPacket2 0x120, extendPacket2 0x6a30⟩,
    ⟨extendPacket2 0x180, extendPacket2 0x6b00⟩], [
    ⟨16, [
      ⟨extendPacket2 0x179, extendPacket2 0x1, extendPacket2 0x40a1⟩,
      ⟨extendPacket2 0x2b, extendPacket2 0x3, extendPacket2 0x4c80⟩,
      ⟨extendPacket2 0x95, extendPacket2 0x9, extendPacket2 0x2409⟩,
      ⟨extendPacket2 0xd, extendPacket2 0xd, extendPacket2 0x2a8⟩,
      ⟨extendPacket2 0x59, extendPacket2 0x21, extendPacket2 0x2a80⟩], [
      ⟨0, 1, extendPacket2 0x4190⟩,
      ⟨0, 2, extendPacket2 0x7aa⟩,
      ⟨0, 3, extendPacket2 0x483⟩,
      ⟨0, 5, extendPacket2 0x3a4⟩,
      ⟨1, 2, extendPacket2 0xd10⟩,
      ⟨2, 3, extendPacket2 0x263b⟩,
      ⟨2, 5, extendPacket2 0x2b2b⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_114


namespace Levine.ChartWalshPrice.SignedPivot5_114

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 5 114 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 114 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_114


namespace Levine.ChartWalshPrice.SignedPivot5_114

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 5 114 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_114
