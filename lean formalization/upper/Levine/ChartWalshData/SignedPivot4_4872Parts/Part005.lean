import Levine.ChartWalshData.SignedPivot4_4872Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_4872

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 4872 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4872


namespace Levine.ChartWalshPrice.SignedPivot4_4872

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

end Levine.ChartWalshPrice.SignedPivot4_4872


namespace Levine.ChartWalshPrice.SignedPivot4_4872

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 8 0 [0x62, 0xfd], 6, ![
    ⟨extendPacket1 0x71, extendPacket1 0x5201⟩,
    ⟨extendPacket1 0x9c, extendPacket1 0x6fa8⟩,
    ⟨extendPacket1 0xe8, extendPacket1 0x1084⟩,
    ⟨extendPacket1 0x2a, extendPacket1 0x18a2⟩,
    ⟨extendPacket1 0x60, extendPacket1 0x740⟩,
    ⟨extendPacket1 0xf0, extendPacket1 0x6f10⟩], [
    ⟨16, [
      ⟨extendPacket1 0x99, extendPacket1 0x5, extendPacket1 0x285⟩,
      ⟨extendPacket1 0x5, extendPacket1 0x7, extendPacket1 0xc0c⟩,
      ⟨extendPacket1 0x11, extendPacket1 0x11, extendPacket1 0x5500⟩,
      ⟨extendPacket1 0xf0, extendPacket1 0x20, extendPacket1 0x4b00⟩,
      ⟨extendPacket1 0x1d, extendPacket1 0x23, extendPacket1 0x1089⟩], [
      ⟨0, 1, extendPacket1 0x1945⟩,
      ⟨0, 2, extendPacket1 0x259⟩,
      ⟨0, 4, extendPacket1 0x501e⟩,
      ⟨0, 5, extendPacket1 0x5247⟩,
      ⟨1, 2, extendPacket1 0xccc⟩,
      ⟨1, 4, extendPacket1 0x500⟩,
      ⟨1, 5, extendPacket1 0x9cc⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x18, extendPacket1 0x24, extendPacket1 0x1e00⟩,
      ⟨extendPacket1 0x46, extendPacket1 0x2a, extendPacket1 0x1818⟩,
      ⟨extendPacket1 0xc, extendPacket1 0x32, extendPacket1 0x618⟩], [
      ⟨0, 1, extendPacket1 0xa4⟩,
      ⟨0, 2, extendPacket1 0x12d0⟩,
      ⟨0, 3, extendPacket1 0x1274⟩,
      ⟨1, 2, extendPacket1 0xc42⟩,
      ⟨1, 3, extendPacket1 0x1b1c⟩,
      ⟨1, 4, extendPacket1 0xe1b⟩,
      ⟨3, 5, extendPacket1 0x158⟩,
      ⟨4, 5, extendPacket1 0x81a⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4872


namespace Levine.ChartWalshPrice.SignedPivot4_4872

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 4872 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4872 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4872
