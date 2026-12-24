import Levine.ChartWalshData.SignedPivot5_3853Parts.Part008

namespace Levine.ChartWalshPrice.SignedPivot5_3853

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 3853 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 9 0 [0x1a1, 0x126, 0x5a], 6, ![
    ⟨extendPacket0 0xb2, extendPacket0 0x7e32⟩,
    ⟨extendPacket0 0x50, extendPacket0 0x614⟩,
    ⟨extendPacket0 0x1a1, extendPacket0 0x411⟩,
    ⟨extendPacket0 0x48, extendPacket0 0x7980⟩,
    ⟨extendPacket0 0xa4, extendPacket0 0x6038⟩,
    ⟨extendPacket0 0x120, extendPacket0 0x4940⟩], [
    ⟨16, [
      ⟨extendPacket0 0x48, extendPacket0 0x8, extendPacket0 0x1980⟩,
      ⟨extendPacket0 0x18, extendPacket0 0xa, extendPacket0 0x2a80⟩,
      ⟨extendPacket0 0x33, extendPacket0 0x25, extendPacket0 0x3300⟩], [
      ⟨0, 1, extendPacket0 0x22b9⟩,
      ⟨0, 2, extendPacket0 0x3acc⟩,
      ⟨0, 3, extendPacket0 0x1a59⟩,
      ⟨0, 4, extendPacket0 0x2a51⟩,
      ⟨0, 5, extendPacket0 0x3b0c⟩,
      ⟨1, 3, extendPacket0 0x8c2⟩,
      ⟨1, 4, extendPacket0 0x233⟩,
      ⟨2, 3, extendPacket0 0x902⟩,
      ⟨3, 4, extendPacket0 0x2857⟩,
      ⟨3, 5, extendPacket0 0x902⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3853

namespace Levine.ChartWalshPrice.SignedPivot5_3853

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 3853 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 3853 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3853

namespace Levine.ChartWalshPrice.SignedPivot5_3853

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 3853 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3853
