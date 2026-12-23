import Levine.ChartWalshData.SignedPivot3_732Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot3_732

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 3 732 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 732 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_732


namespace Levine.ChartWalshPrice.SignedPivot3_732

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 3 732 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_732


namespace Levine.ChartWalshPrice.SignedPivot3_732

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

end Levine.ChartWalshPrice.SignedPivot3_732


namespace Levine.ChartWalshPrice.SignedPivot3_732

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 7 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 7 0 [0x51, 0x6], 5, ![
    ⟨extendPacket2 0x56, extendPacket2 0xa0a⟩,
    ⟨extendPacket2 0x8, extendPacket2 0x7f80⟩,
    ⟨extendPacket2 0x11, extendPacket2 0x5541⟩,
    ⟨extendPacket2 0x20, extendPacket2 0x164⟩,
    ⟨extendPacket2 0x70, extendPacket2 0x1570⟩], [
    ⟨28, [
      ⟨extendPacket2 0x8, extendPacket2 0x2, extendPacket2 0x780⟩,
      ⟨extendPacket2 0x6, extendPacket2 0x19, extendPacket2 0x606⟩,
      ⟨extendPacket2 0x47, extendPacket2 0x5, extendPacket2 0x303⟩,
      ⟨extendPacket2 0x49, extendPacket2 0x1e, extendPacket2 0x285⟩], [
      ⟨0, 1, extendPacket2 0x504⟩,
      ⟨0, 2, extendPacket2 0x2d7⟩,
      ⟨0, 3, extendPacket2 0x2d7⟩,
      ⟨0, 4, extendPacket2 0x282⟩,
      ⟨1, 2, extendPacket2 0x2d7⟩,
      ⟨1, 3, extendPacket2 0x2d7⟩,
      ⟨1, 4, extendPacket2 0x786⟩,
      ⟨2, 3, extendPacket2 0x4a5⟩,
      ⟨2, 4, extendPacket2 0x1a1⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_732
