import Levine.ChartWalshData.SignedPivot4_1062Parts.Part020

namespace Levine.ChartWalshPrice.SignedPivot4_1062

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 3 0

def packet1 : Section.Packet :=
  ⟨3, masks 8 3 [0x46004600460046004600a200a20072, 0x7a007a007a007a00b800b800540054], 3, ![
    ⟨extendPacket1 0x10001000100010001000100010001, extendPacket1 0x55555555555555555555555555555555⟩,
    ⟨extendPacket1 0x160016001600160018000400220016, extendPacket1 0x1e1a1e1a1e1a1e1a7f84787866361e1a⟩,
    ⟨extendPacket1 0x260026002600260028001800440022, extendPacket1 0x1e4e1e4e1e4e1e4e7fd07f847d686636⟩], [
    ⟨16, [
      ⟨extendPacket1 0x10001000100010001001800010017, extendPacket1 0x10001000100010001000400010003, extendPacket1 0x44444444444444444444780050050303⟩,
      ⟨extendPacket1 0x170017001700170019001900220023, extendPacket1 0x30003000300030003000500020005, extendPacket1 0x48484848484848480a412a8060060303⟩,
      ⟨extendPacket1 0x260026002600260028001d00230017, extendPacket1 0x40004000400040004000700030003, extendPacket1 0x18061806180618066600528030030000⟩,
      ⟨extendPacket1 0x270027002700270029001800010017, extendPacket1 0x50005000500050005000400010003, extendPacket1 0x410a410a410a410a2805000000000000⟩,
      ⟨extendPacket1 0x310031003100310001001800010017, extendPacket1 0x70007000700070001000400010003, extendPacket1 0x55005500550055000000000000000000⟩], [
      ⟨0, 1, extendPacket1 0x1b081b081b081b0823db608464a743b1⟩,
      ⟨0, 2, extendPacket1 0x21e021e021e021e4589184804a61399⟩,
      ⟨1, 2, extendPacket1 0xc590c590c590c590b1512c714055312⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1062
