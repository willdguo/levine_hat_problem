import Levine.ChartWalshData.SignedPivot4_297Parts.Part067

namespace Levine.ChartWalshPrice.SignedPivot4_297

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket7 := widen 8 0 0

def packet7 : Section.Packet :=
  ⟨0, masks 8 0 [0xe2, 0x18], 3, ![
    ⟨extendPacket7 0x1, extendPacket7 0x5555⟩,
    ⟨extendPacket7 0xc5, extendPacket7 0x300d⟩,
    ⟨extendPacket7 0xdc, extendPacket7 0x1adc⟩], [
    ⟨8, [
      ⟨extendPacket7 0x1, extendPacket7 0x1, extendPacket7 0x55⟩,
      ⟨extendPacket7 0xdc, extendPacket7 0x4, extendPacket7 0xa14⟩,
      ⟨extendPacket7 0x19, extendPacket7 0x6, extendPacket7 0xa41⟩], [
      ⟨0, 1, extendPacket7 0xd7⟩,
      ⟨0, 2, extendPacket7 0x50⟩,
      ⟨1, 2, extendPacket7 0xb17⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0xdd, extendPacket7 0x5, extendPacket7 0x4b00⟩,
      ⟨extendPacket7 0x18, extendPacket7 0x7, extendPacket7 0x4b00⟩], [
      ⟨0, 1, extendPacket7 0x41bc⟩,
      ⟨0, 2, extendPacket7 0x200d⟩,
      ⟨1, 2, extendPacket7 0xb17⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_297
