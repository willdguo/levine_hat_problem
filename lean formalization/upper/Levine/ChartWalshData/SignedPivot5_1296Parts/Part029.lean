import Levine.ChartWalshData.SignedPivot5_1296Parts.Part028

namespace Levine.ChartWalshPrice.SignedPivot5_1296

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 9 1 0

def packet3 : Section.Packet :=
  ⟨1, masks 9 1 [0xd9], 3, ![
    ⟨extendPacket3 0x10002, extendPacket3 0x55556666⟩,
    ⟨extendPacket3 0x20004, extendPacket3 0x66667878⟩,
    ⟨extendPacket3 0x40009, extendPacket3 0x78782ad5⟩], [
    ⟨16, [
      ⟨extendPacket3 0x40004, extendPacket3 0x40002, extendPacket3 0x78001818⟩,
      ⟨extendPacket3 0x50006, extendPacket3 0x50003, extendPacket3 0x2d001818⟩,
      ⟨extendPacket3 0x60009, extendPacket3 0x60004, extendPacket3 0x140a0891⟩,
      ⟨extendPacket3 0x7000b, extendPacket3 0x70005, extendPacket3 0x410a0891⟩], [
      ⟨0, 1, extendPacket3 0x5023b88⟩,
      ⟨0, 2, extendPacket3 0x6e886889⟩,
      ⟨1, 2, extendPacket3 0x55006302⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x1000d, extendPacket3 0x10006, extendPacket3 0x5501089⟩,
      ⟨extendPacket3 0x2000f, extendPacket3 0x20007, extendPacket3 0x6601089⟩,
      ⟨extendPacket3 0x3000d, extendPacket3 0x30006, extendPacket3 0x3300000⟩], [
      ⟨0, 1, extendPacket3 0x77703b88⟩,
      ⟨0, 2, extendPacket3 0x66006889⟩,
      ⟨1, 2, extendPacket3 0x55006302⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1296
