import Levine.ChartWalshData.SignedPivot3_200Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot3_200

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 3 200 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_200


namespace Levine.ChartWalshPrice.SignedPivot3_200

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

end Levine.ChartWalshPrice.SignedPivot3_200


namespace Levine.ChartWalshPrice.SignedPivot3_200

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 7 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 7 0 [0x5], 6, ![
    ⟨extendPacket1 0x12, extendPacket1 0x6662⟩,
    ⟨extendPacket1 0x75, extendPacket1 0x29⟩,
    ⟨extendPacket1 0x68, extendPacket1 0x5280⟩,
    ⟨extendPacket1 0x10, extendPacket1 0x4⟩,
    ⟨extendPacket1 0x40, extendPacket1 0x2c50⟩,
    ⟨extendPacket1 0x60, extendPacket1 0x2d00⟩], [
    ⟨4, [
      ⟨extendPacket1 0x12, extendPacket1 0x1, extendPacket1 0x660⟩,
      ⟨extendPacket1 0x68, extendPacket1 0x4, extendPacket1 0x5280⟩,
      ⟨extendPacket1 0x1d, extendPacket1 0x6, extendPacket1 0x40a1⟩,
      ⟨extendPacket1 0x2, extendPacket1 0x9, extendPacket1 0x4224⟩,
      ⟨extendPacket1 0xd, extendPacket1 0xe, extendPacket1 0x2d⟩,
      ⟨extendPacket1 0x60, extendPacket1 0x20, extendPacket1 0x2d00⟩,
      ⟨extendPacket1 0x5, extendPacket1 0x2a, extendPacket1 0x2d⟩,
      ⟨extendPacket1 0x77, extendPacket1 0xb, extendPacket1 0x2244⟩,
      ⟨extendPacket1 0x5d, extendPacket1 0x16, extendPacket1 0x1818⟩,
      ⟨extendPacket1 0x25, extendPacket1 0x1a, extendPacket1 0x2d⟩,
      ⟨extendPacket1 0x58, extendPacket1 0x3c, extendPacket1 0x4114⟩], [
      ⟨0, 1, extendPacket1 0x6340⟩,
      ⟨0, 2, extendPacket1 0x4740⟩,
      ⟨0, 3, extendPacket1 0x2400⟩,
      ⟨0, 4, extendPacket1 0x4200⟩,
      ⟨0, 5, extendPacket1 0x64a1⟩,
      ⟨1, 2, extendPacket1 0x1080⟩,
      ⟨1, 3, extendPacket1 0x9⟩,
      ⟨1, 4, extendPacket1 0x933⟩,
      ⟨1, 5, extendPacket1 0x9⟩,
      ⟨2, 4, extendPacket1 0x1b40⟩,
      ⟨2, 5, extendPacket1 0x512⟩,
      ⟨3, 4, extendPacket1 0x52⟩,
      ⟨3, 5, extendPacket1 0x512⟩,
      ⟨4, 5, extendPacket1 0x910⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_200


namespace Levine.ChartWalshPrice.SignedPivot3_200

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 3 200 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 200 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_200
