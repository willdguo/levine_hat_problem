import Levine.ChartWalshData.SignedPivot4_4182Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_4182

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 4182 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4182


namespace Levine.ChartWalshPrice.SignedPivot4_4182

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

end Levine.ChartWalshPrice.SignedPivot4_4182


namespace Levine.ChartWalshPrice.SignedPivot4_4182

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 8 0 [0x26, 0xfa], 6, ![
    ⟨extendPacket1 0x91, extendPacket1 0x4901⟩,
    ⟨extendPacket1 0xe2, extendPacket1 0x7922⟩,
    ⟨extendPacket1 0xc0, extendPacket1 0x1e04⟩,
    ⟨extendPacket1 0xf4, extendPacket1 0x6728⟩,
    ⟨extendPacket1 0xd8, extendPacket1 0x6190⟩,
    ⟨extendPacket1 0x88, extendPacket1 0x63c0⟩], [
    ⟨16, [
      ⟨extendPacket1 0x73, extendPacket1 0x3, extendPacket1 0x3003⟩,
      ⟨extendPacket1 0xc0, extendPacket1 0x4, extendPacket1 0x1e00⟩,
      ⟨extendPacket1 0x22, extendPacket1 0x6, extendPacket1 0x2222⟩,
      ⟨extendPacket1 0x65, extendPacket1 0x9, extendPacket1 0xc21⟩], [
      ⟨0, 1, extendPacket1 0x3107⟩,
      ⟨0, 2, extendPacket1 0xd50⟩,
      ⟨0, 3, extendPacket1 0x171⟩,
      ⟨1, 2, extendPacket1 0x334b⟩,
      ⟨1, 3, extendPacket1 0x171⟩,
      ⟨2, 3, extendPacket1 0xc21⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4182


namespace Levine.ChartWalshPrice.SignedPivot4_4182

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 4182 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4182 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4182
