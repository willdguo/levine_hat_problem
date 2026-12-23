import Levine.ChartWalshData.SignedPivot5_1163Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot5_1163

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 1163 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 9 0 [0x53], 8, ![
    ⟨extendPacket0 0xb1, extendPacket0 0x5661⟩,
    ⟨extendPacket0 0x124, extendPacket0 0x4048⟩,
    ⟨extendPacket0 0x188, extendPacket0 0x4480⟩,
    ⟨extendPacket0 0x12, extendPacket0 0x6662⟩,
    ⟨extendPacket0 0x20, extendPacket0 0x30⟩,
    ⟨extendPacket0 0x70, extendPacket0 0x64⟩,
    ⟨extendPacket0 0x80, extendPacket0 0x300⟩,
    ⟨extendPacket0 0x100, extendPacket0 0x3800⟩], [
    ⟨16, [
      ⟨extendPacket0 0xac, extendPacket0 0x6, extendPacket0 0x4c8⟩,
      ⟨extendPacket0 0x1d, extendPacket0 0x7, extendPacket0 0x40a1⟩,
      ⟨extendPacket0 0x12, extendPacket0 0x8, extendPacket0 0x4422⟩,
      ⟨extendPacket0 0xf, extendPacket0 0xf, extendPacket0 0x4b⟩], [
      ⟨0, 1, extendPacket0 0x78⟩,
      ⟨0, 2, extendPacket0 0x4cc⟩,
      ⟨0, 3, extendPacket0 0x443f⟩,
      ⟨1, 2, extendPacket0 0x4447⟩,
      ⟨1, 3, extendPacket0 0x4f⟩,
      ⟨2, 3, extendPacket0 0x37⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1163
