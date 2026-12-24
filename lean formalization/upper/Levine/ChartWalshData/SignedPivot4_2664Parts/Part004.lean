import Levine.ChartWalshData.SignedPivot4_2664Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_2664

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 2664 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2664


namespace Levine.ChartWalshPrice.SignedPivot4_2664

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

end Levine.ChartWalshPrice.SignedPivot4_2664


namespace Levine.ChartWalshPrice.SignedPivot4_2664

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 8 0 [0x42, 0x78], 6, ![
    ⟨extendPacket1 0xb1, extendPacket1 0x7c01⟩,
    ⟨extendPacket1 0x34, extendPacket1 0x7828⟩,
    ⟨extendPacket1 0x80, extendPacket1 0x2904⟩,
    ⟨extendPacket1 0x98, extendPacket1 0x5690⟩,
    ⟨extendPacket1 0x62, extendPacket1 0x6022⟩,
    ⟨extendPacket1 0xa8, extendPacket1 0x56c0⟩], [
    ⟨16, [
      ⟨extendPacket1 0x34, extendPacket1 0x2, extendPacket1 0x7800⟩,
      ⟨extendPacket1 0x31, extendPacket1 0x5, extendPacket1 0x5500⟩,
      ⟨extendPacket1 0x29, extendPacket1 0x9, extendPacket1 0x2a80⟩,
      ⟨extendPacket1 0x18, extendPacket1 0xc, extendPacket1 0x780⟩], [
      ⟨0, 1, extendPacket1 0x6c22⟩,
      ⟨0, 2, extendPacket1 0x6150⟩,
      ⟨0, 3, extendPacket1 0x3e8a⟩,
      ⟨0, 4, extendPacket1 0x2828⟩,
      ⟨1, 2, extendPacket1 0x1073⟩,
      ⟨1, 3, extendPacket1 0x1c05⟩,
      ⟨2, 3, extendPacket1 0xb89⟩,
      ⟨2, 4, extendPacket1 0x2828⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2664


namespace Levine.ChartWalshPrice.SignedPivot4_2664

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 2664 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2664 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2664
