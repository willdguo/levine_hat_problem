import Levine.ChartWalshData.SignedPivot4_262Parts.Part020

namespace Levine.ChartWalshPrice.SignedPivot4_262

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 3 0

def packet1 : Section.Packet :=
  ⟨3, masks 8 3 [0xb500b500b5004600f100a600f60073, 0x480048004800da004800eb00bb0035], 3, ![
    ⟨extendPacket1 0x20002000200010002000700070007, extendPacket1 0x666666666666555566664b4b4b4b4b4b⟩,
    ⟨extendPacket1 0x480048004800dd0049007d007d0045, extendPacket1 0x7cc07cc07cc04de9299551f951f92e6d⟩,
    ⟨extendPacket1 0x810081008100630081005f005f00fa, extendPacket1 0x49554955495530634955378f378f06b2⟩], [
    ⟨8, [
      ⟨extendPacket1 0x20002000200010002005f005f00fa, extendPacket1 0x10001000100010001000400040004, extendPacket1 0x222222222222500566002409240904b0⟩,
      ⟨extendPacket1 0x830083008300be004b0025002500fd, extendPacket1 0x50005000500060003000700070005, extendPacket1 0x221122112211780044112409240904b0⟩,
      ⟨extendPacket1 0xcb00cb00cb00bf0083005f005f00fa, extendPacket1 0x70007000700070005000400040004, extendPacket1 0x330033003328052211000000000000⟩], [
      ⟨0, 1, extendPacket1 0x87e087e087e4a045c5d228116011682⟩,
      ⟨0, 2, extendPacket1 0x2e622e622e62718c0a1524d8346802b5⟩,
      ⟨1, 2, extendPacket1 0x45f045f045f1305245d2e482e480303⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_262
