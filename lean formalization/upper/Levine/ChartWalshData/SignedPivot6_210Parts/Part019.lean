import Levine.ChartWalshData.SignedPivot6_210Parts.Part018

namespace Levine.ChartWalshPrice.SignedPivot6_210

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 10 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 10 0 [0x313, 0xa5], 8, ![
    ⟨extendPacket1 0x371, extendPacket1 0x4801⟩,
    ⟨extendPacket1 0x308, extendPacket1 0x6280⟩,
    ⟨extendPacket1 0x52, extendPacket1 0x6622⟩,
    ⟨extendPacket1 0x64, extendPacket1 0x7828⟩,
    ⟨extendPacket1 0x40, extendPacket1 0x40⟩,
    ⟨extendPacket1 0x3a0, extendPacket1 0x1e10⟩,
    ⟨extendPacket1 0x210, extendPacket1 0x1404⟩,
    ⟨extendPacket1 0x300, extendPacket1 0x1d00⟩], [
    ⟨16, [
      ⟨extendPacket1 0x52, extendPacket1 0x4, extendPacket1 0x4422⟩,
      ⟨extendPacket1 0x2b, extendPacket1 0x7, extendPacket1 0x4422⟩], [
      ⟨0, 1, extendPacket1 0x4b00⟩,
      ⟨0, 2, extendPacket1 0x7ae⟩,
      ⟨1, 2, extendPacket1 0x516⟩,
      ⟨1, 3, extendPacket1 0x933⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x64, extendPacket1 0x8, extendPacket1 0x5028⟩,
      ⟨extendPacket1 0x1d, extendPacket1 0xb, extendPacket1 0x5028⟩], [
      ⟨0, 1, extendPacket1 0x4b00⟩,
      ⟨0, 2, extendPacket1 0x2b8⟩,
      ⟨0, 3, extendPacket1 0x111c⟩,
      ⟨1, 3, extendPacket1 0x182f⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot6_210
