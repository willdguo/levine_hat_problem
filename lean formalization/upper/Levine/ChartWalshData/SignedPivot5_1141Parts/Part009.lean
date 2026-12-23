import Levine.ChartWalshData.SignedPivot5_1141Parts.Part008

namespace Levine.ChartWalshPrice.SignedPivot5_1141

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 1141 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 9 1 [0x3201f2, 0x1940024, 0xd800a8], 6, ![
    ⟨extendPacket0 0xf90051, extendPacket0 0x2ba15501⟩,
    ⟨extendPacket0 0xda00da, extendPacket0 0x18a218a2⟩,
    ⟨extendPacket0 0xb00110, extendPacket0 0x1242604⟩,
    ⟨extendPacket0 0x18801e4, extendPacket0 0x58905f08⟩,
    ⟨extendPacket0 0x14c00c8, extendPacket0 0x21a87ec0⟩,
    ⟨extendPacket0 0x1c00188, extendPacket0 0x27405890⟩], [
    ⟨16, [
      ⟨extendPacket0 0xda00a5, extendPacket0 0x2000d, extendPacket0 0x8a22805⟩,
      ⟨extendPacket0 0x23002e, extendPacket0 0x3000e, extendPacket0 0x3030186⟩,
      ⟨extendPacket0 0x4900c8, extendPacket0 0x50010, extendPacket0 0x2a802a80⟩,
      ⟨extendPacket0 0x1710043, extendPacket0 0x90013, extendPacket0 0x21210303⟩], [
      ⟨0, 1, extendPacket0 0xbab0c17⟩,
      ⟨0, 2, extendPacket0 0x2a80301f⟩,
      ⟨0, 3, extendPacket0 0x212b1753⟩,
      ⟨0, 4, extendPacket0 0x151f⟩,
      ⟨1, 2, extendPacket0 0x1c9e⟩,
      ⟨1, 3, extendPacket0 0x18d3⟩,
      ⟨1, 4, extendPacket0 0x1a9f⟩,
      ⟨2, 3, extendPacket0 0x2500⟩,
      ⟨2, 4, extendPacket0 0x2409⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1141

namespace Levine.ChartWalshPrice.SignedPivot5_1141

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 1141 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 1141 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1141

namespace Levine.ChartWalshPrice.SignedPivot5_1141

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 1141 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1141
