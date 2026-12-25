import Levine.ChartWalshData.SignedPivot5_3819Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot5_3819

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

end Levine.ChartWalshPrice.SignedPivot5_3819


namespace Levine.ChartWalshPrice.SignedPivot5_3819

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 9 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 9 0 [0x26, 0x1eb], 7, ![
    ⟨extendPacket1 0x111, extendPacket1 0x441⟩,
    ⟨extendPacket1 0x22, extendPacket1 0x6622⟩,
    ⟨extendPacket1 0x140, extendPacket1 0x5404⟩,
    ⟨extendPacket1 0x1f4, extendPacket1 0x2628⟩,
    ⟨extendPacket1 0x150, extendPacket1 0x5410⟩,
    ⟨extendPacket1 0xc0, extendPacket1 0xf00⟩,
    ⟨extendPacket1 0x108, extendPacket1 0x2e80⟩], [
    ⟨16, [
      ⟨extendPacket1 0x51, extendPacket1 0x5, extendPacket1 0x5005⟩,
      ⟨extendPacket1 0x41, extendPacket1 0x11, extendPacket1 0x5050⟩,
      ⟨extendPacket1 0x101, extendPacket1 0x15, extendPacket1 0x55⟩], [
      ⟨0, 2, extendPacket1 0x15ca⟩,
      ⟨0, 4, extendPacket1 0x158b⟩,
      ⟨1, 2, extendPacket1 0x4589⟩,
      ⟨1, 4, extendPacket1 0x4589⟩,
      ⟨2, 4, extendPacket1 0x1014⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3819


namespace Levine.ChartWalshPrice.SignedPivot5_3819

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 5 3819 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 3819 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3819


namespace Levine.ChartWalshPrice.SignedPivot5_3819

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 5 3819 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3819
