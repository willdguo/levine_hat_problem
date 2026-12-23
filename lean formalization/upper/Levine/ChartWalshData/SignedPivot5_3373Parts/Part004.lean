import Levine.ChartWalshData.SignedPivot5_3373Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot5_3373

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 3373 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3373


namespace Levine.ChartWalshPrice.SignedPivot5_3373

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

end Levine.ChartWalshPrice.SignedPivot5_3373


namespace Levine.ChartWalshPrice.SignedPivot5_3373

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 9 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 9 0 [0x115], 8, ![
    ⟨extendPacket1 0xe2, extendPacket1 0x4302⟩,
    ⟨extendPacket1 0x91, extendPacket1 0x7141⟩,
    ⟨extendPacket1 0x88, extendPacket1 0x5b80⟩,
    ⟨extendPacket1 0x20, extendPacket1 0x44⟩,
    ⟨extendPacket1 0x74, extendPacket1 0x7908⟩,
    ⟨extendPacket1 0x40, extendPacket1 0x120⟩,
    ⟨extendPacket1 0x80, extendPacket1 0x2400⟩,
    ⟨extendPacket1 0x150, extendPacket1 0x4110⟩], [
    ⟨16, [
      ⟨extendPacket1 0x19, extendPacket1 0x6, extendPacket1 0xa41⟩,
      ⟨extendPacket1 0x4a, extendPacket1 0xd, extendPacket1 0x8c4⟩,
      ⟨extendPacket1 0x39, extendPacket1 0xe, extendPacket1 0x285⟩], [
      ⟨0, 2, extendPacket1 0x888⟩,
      ⟨0, 3, extendPacket1 0x37c⟩,
      ⟨1, 2, extendPacket1 0x888⟩,
      ⟨1, 3, extendPacket1 0x45⟩,
      ⟨2, 3, extendPacket1 0x933⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3373


namespace Levine.ChartWalshPrice.SignedPivot5_3373

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 5 3373 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 3373 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3373
