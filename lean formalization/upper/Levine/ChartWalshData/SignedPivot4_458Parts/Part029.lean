import Levine.ChartWalshData.SignedPivot4_458Parts.Part028

namespace Levine.ChartWalshPrice.SignedPivot4_458

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 8 2 0

def packet3 : Section.Packet :=
  ⟨2, masks 8 2 [0x11001100e10031, 0x2a002a00fa002a], 3, ![
    ⟨extendPacket3 0x4000400040004, extendPacket3 0x7878787878787878⟩,
    ⟨extendPacket3 0x11001100120011, extendPacket3 0x5551555166625551⟩,
    ⟨extendPacket3 0x22002200230023, extendPacket3 0x6656665633033303⟩], [
    ⟨16, [
      ⟨extendPacket3 0x15001500160015, extendPacket3 0x3000300030003, extendPacket3 0x2d002d001e002d00⟩,
      ⟨extendPacket3 0x26002600270027, extendPacket3 0x5000500050005, extendPacket3 0x140a140a0a410942⟩,
      ⟨extendPacket3 0x33003300310032, extendPacket3 0x6000600060006, extendPacket3 0x3300330014412442⟩,
      ⟨extendPacket3 0x37003700160015, extendPacket3 0x7000700030003, extendPacket3 0xa0a0a0a00000000⟩], [
      ⟨0, 1, extendPacket3 0x511851180d450d45⟩,
      ⟨0, 2, extendPacket3 0x6b116b1118016917⟩,
      ⟨1, 2, extendPacket3 0x4d324d3206014d1e⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_458
