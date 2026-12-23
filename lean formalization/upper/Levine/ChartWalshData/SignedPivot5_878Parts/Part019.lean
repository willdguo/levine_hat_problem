import Levine.ChartWalshData.SignedPivot5_878Parts.Part018

namespace Levine.ChartWalshPrice.SignedPivot5_878

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 9 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 9 0 [], 9, ![
    ⟨extendPacket1 0xf1, extendPacket1 0x4001⟩,
    ⟨extendPacket1 0x152, extendPacket1 0x4302⟩,
    ⟨extendPacket1 0x1e4, extendPacket1 0x4908⟩,
    ⟨extendPacket1 0x88, extendPacket1 0x6b80⟩,
    ⟨extendPacket1 0x10, extendPacket1 0x4⟩,
    ⟨extendPacket1 0x20, extendPacket1 0x10⟩,
    ⟨extendPacket1 0x40, extendPacket1 0x140⟩,
    ⟨extendPacket1 0x80, extendPacket1 0x1400⟩,
    ⟨extendPacket1 0x180, extendPacket1 0x3020⟩], [
    ⟨16, [
      ⟨extendPacket1 0x1a3, extendPacket1 0x3, extendPacket1 0x303⟩,
      ⟨extendPacket1 0x115, extendPacket1 0x5, extendPacket1 0x909⟩,
      ⟨extendPacket1 0x36, extendPacket1 0x86, extendPacket1 0x140a⟩,
      ⟨extendPacket1 0x8, extendPacket1 0x88, extendPacket1 0x1e00⟩], [
      ⟨0, 1, extendPacket1 0x43c3⟩,
      ⟨0, 2, extendPacket1 0x49c9⟩,
      ⟨1, 2, extendPacket1 0x408b⟩,
      ⟨1, 3, extendPacket1 0x348⟩,
      ⟨1, 7, extendPacket1 0x16a2⟩,
      ⟨2, 3, extendPacket1 0x942⟩,
      ⟨2, 7, extendPacket1 0x1ca8⟩,
      ⟨3, 7, extendPacket1 0x1420⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_878
