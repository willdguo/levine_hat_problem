import Levine.ChartWalshData.SignedPivot4_943Parts.Part014

namespace Levine.ChartWalshPrice.SignedPivot4_943

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 943 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0xf3, 0x1c], 3, ![
    ⟨extendPacket0 0x3, extendPacket0 0x3333⟩,
    ⟨extendPacket0 0xc, extendPacket0 0x7f8⟩,
    ⟨extendPacket0 0x15, extendPacket0 0x2d29⟩], [
    ⟨16, [
      ⟨extendPacket0 0x16, extendPacket0 0x5, extendPacket0 0x1212⟩,
      ⟨extendPacket0 0x19, extendPacket0 0x6, extendPacket0 0x2d0⟩,
      ⟨extendPacket0 0x1a, extendPacket0 0x7, extendPacket0 0x10c2⟩], [
      ⟨0, 1, extendPacket0 0x1afb⟩,
      ⟨0, 2, extendPacket0 0xb8⟩,
      ⟨1, 2, extendPacket0 0x37⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_943
