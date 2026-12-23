import Levine.ChartWalshData.SignedPivot3_1325Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot3_1325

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

end Levine.ChartWalshPrice.SignedPivot3_1325


namespace Levine.ChartWalshPrice.SignedPivot3_1325

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 7 1 0

def packet2 : Section.Packet :=
  ⟨1, masks 7 1 [0x620062, 0xc0065], 5, ![
    ⟨extendPacket2 0x710075, extendPacket2 0x38014079⟩,
    ⟨extendPacket2 0x6c0068, extendPacket2 0x6af81280⟩,
    ⟨extendPacket2 0x100010, extendPacket2 0x540054⟩,
    ⟨extendPacket2 0x420046, extendPacket2 0xa42723a⟩,
    ⟨extendPacket2 0x600060, extendPacket2 0x6d006d00⟩], [
    ⟨16, [
      ⟨extendPacket2 0xd000d, extendPacket2 0x70007, extendPacket2 0x2d5280⟩,
      ⟨extendPacket2 0xc0060, extendPacket2 0x120010, extendPacket2 0x782d00⟩,
      ⟨extendPacket2 0x10008, extendPacket2 0x150012, extendPacket2 0x557f80⟩], [
      ⟨0, 1, extendPacket2 0x48791082⟩,
      ⟨0, 2, extendPacket2 0x4108⟩,
      ⟨0, 3, extendPacket2 0x2380⟩,
      ⟨0, 4, extendPacket2 0x4803600a⟩,
      ⟨1, 2, extendPacket2 0x23e1082⟩,
      ⟨1, 3, extendPacket2 0x28500000⟩,
      ⟨1, 4, extendPacket2 0x7a3d80⟩,
      ⟨2, 3, extendPacket2 0x2580289⟩,
      ⟨2, 4, extendPacket2 0x1c0000⟩,
      ⟨3, 4, extendPacket2 0x284c0289⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1325


namespace Levine.ChartWalshPrice.SignedPivot3_1325

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 3 1325 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 1325 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1325


namespace Levine.ChartWalshPrice.SignedPivot3_1325

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 3 1325 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1325
