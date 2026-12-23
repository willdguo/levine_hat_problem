import Levine.ChartWalshData.SignedPivot3_568Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot3_568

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

end Levine.ChartWalshPrice.SignedPivot3_568


namespace Levine.ChartWalshPrice.SignedPivot3_568

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 7 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 7 0 [0x63, 0x44], 5, ![
    ⟨extendPacket1 0x21, extendPacket1 0x5411⟩,
    ⟨extendPacket1 0x8, extendPacket1 0x7f80⟩,
    ⟨extendPacket1 0x10, extendPacket1 0x14⟩,
    ⟨extendPacket1 0x22, extendPacket1 0x6722⟩,
    ⟨extendPacket1 0x74, extendPacket1 0x5d48⟩], [
    ⟨16, [
      ⟨extendPacket1 0x8, extendPacket1 0x2, extendPacket1 0x3300⟩,
      ⟨extendPacket1 0x3, extendPacket1 0x9, extendPacket1 0x3300⟩], [
      ⟨0, 1, extendPacket1 0x3602⟩,
      ⟨0, 3, extendPacket1 0x1588⟩,
      ⟨1, 3, extendPacket1 0x2701⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_568


namespace Levine.ChartWalshPrice.SignedPivot3_568

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 3 568 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 568 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_568


namespace Levine.ChartWalshPrice.SignedPivot3_568

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 3 568 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_568
