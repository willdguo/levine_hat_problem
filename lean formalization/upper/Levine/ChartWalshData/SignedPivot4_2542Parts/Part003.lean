import Levine.ChartWalshData.SignedPivot4_2542Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_2542

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 2542 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2542


namespace Levine.ChartWalshPrice.SignedPivot4_2542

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

end Levine.ChartWalshPrice.SignedPivot4_2542


namespace Levine.ChartWalshPrice.SignedPivot4_2542

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 1 0

def packet1 : Section.Packet :=
  ⟨1, masks 8 1 [0x820082, 0x78007c], 6, ![
    ⟨extendPacket1 0x510051, extendPacket1 0x50415041⟩,
    ⟨extendPacket1 0x340074, extendPacket1 0x78287d28⟩,
    ⟨extendPacket1 0x600060, extendPacket1 0x5440544⟩,
    ⟨extendPacket1 0x300030, extendPacket1 0x500050⟩,
    ⟨extendPacket1 0x480048, extendPacket1 0x7a807a80⟩,
    ⟨extendPacket1 0xe200e2, extendPacket1 0x4a024a02⟩], [
    ⟨16, [
      ⟨extendPacket1 0x340025, extendPacket1 0x20003, extendPacket1 0x28280909⟩,
      ⟨extendPacket1 0x40044, extendPacket1 0xa000a, extendPacket1 0x781818⟩,
      ⟨extendPacket1 0x190001, extendPacket1 0x11000d, extendPacket1 0x20c11111⟩,
      ⟨extendPacket1 0x290025, extendPacket1 0x190003, extendPacket1 0x8910000⟩], [
      ⟨0, 1, extendPacket1 0x2802190f⟩,
      ⟨0, 2, extendPacket1 0x159⟩,
      ⟨0, 3, extendPacket1 0x550055⟩,
      ⟨1, 2, extendPacket1 0x11d0⟩,
      ⟨1, 3, extendPacket1 0x7d08df⟩,
      ⟨1, 4, extendPacket1 0x28020000⟩,
      ⟨2, 3, extendPacket1 0x159⟩,
      ⟨3, 4, extendPacket1 0x8df0000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2542


namespace Levine.ChartWalshPrice.SignedPivot4_2542

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 2542 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2542 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2542
