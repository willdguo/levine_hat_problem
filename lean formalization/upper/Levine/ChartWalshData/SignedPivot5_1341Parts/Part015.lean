import Levine.ChartWalshData.SignedPivot5_1341Parts.Part014

namespace Levine.ChartWalshPrice.SignedPivot5_1341

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 1341 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 9 0 [0x53, 0x64], 7, ![
    ⟨extendPacket0 0x91, extendPacket0 0x4451⟩,
    ⟨extendPacket0 0x188, extendPacket0 0x4880⟩,
    ⟨extendPacket0 0x112, extendPacket0 0x4062⟩,
    ⟨extendPacket0 0x24, extendPacket0 0x7848⟩,
    ⟨extendPacket0 0x70, extendPacket0 0x64⟩,
    ⟨extendPacket0 0x80, extendPacket0 0x1100⟩,
    ⟨extendPacket0 0x100, extendPacket0 0x2600⟩], [
    ⟨16, [
      ⟨extendPacket0 0x91, extendPacket0 0x1, extendPacket0 0x4411⟩,
      ⟨extendPacket0 0x183, extendPacket0 0x5, extendPacket0 0x33⟩,
      ⟨extendPacket0 0x9a, extendPacket0 0x6, extendPacket0 0x8a2⟩,
      ⟨extendPacket0 0xb, extendPacket0 0x7, extendPacket0 0x4c80⟩], [
      ⟨0, 1, extendPacket0 0xec6⟩,
      ⟨0, 2, extendPacket0 0x37⟩,
      ⟨1, 2, extendPacket0 0x486a⟩,
      ⟨2, 3, extendPacket0 0x2a80⟩,
      ⟨2, 6, extendPacket0 0x2409⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1341
