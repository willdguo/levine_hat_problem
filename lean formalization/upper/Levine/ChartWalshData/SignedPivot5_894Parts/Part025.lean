import Levine.ChartWalshData.SignedPivot5_894Parts.Part024

namespace Levine.ChartWalshPrice.SignedPivot5_894

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 9 2 0

def packet2 : Section.Packet :=
  ⟨2, masks 9 2 [0xab009b003b00b1], 3, ![
    ⟨extendPacket2 0x3000300030002, extendPacket2 0x3333333333336666⟩,
    ⟨extendPacket2 0x4000400040004, extendPacket2 0x7878787878787878⟩,
    ⟨extendPacket2 0x9000900090008, extendPacket2 0x2ad52ad52ad57f80⟩], [
    ⟨16, [
      ⟨extendPacket2 0x9000900090002, extendPacket2 0x4000400040001, extendPacket2 0x2a802a802a806600⟩,
      ⟨extendPacket2 0xa000a000a0006, extendPacket2 0x5000500050003, extendPacket2 0x8a208a208a21806⟩,
      ⟨extendPacket2 0xd000d000d0008, extendPacket2 0x6000600060004, extendPacket2 0x2a802a802a81e00⟩,
      ⟨extendPacket2 0xe000e000e000e, extendPacket2 0x7000700070007, extendPacket2 0x208a208a208a6006⟩], [
      ⟨0, 1, extendPacket2 0x2a002a002a5481⟩,
      ⟨0, 2, extendPacket2 0x3c083c083c084e37⟩,
      ⟨1, 2, extendPacket2 0x3602360236023c22⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x300030003000a, extendPacket2 0x1000100010005, extendPacket2 0x33003300330001e0⟩,
      ⟨extendPacket2 0x400040004000c, extendPacket2 0x2000200020006, extendPacket2 0x30483048304801e0⟩,
      ⟨extendPacket2 0x700070007000a, extendPacket2 0x3000300030005, extendPacket2 0x348034803480000⟩], [
      ⟨0, 1, extendPacket2 0x1d481d481d482b60⟩,
      ⟨0, 2, extendPacket2 0x3c083c083c0829c8⟩,
      ⟨1, 2, extendPacket2 0x36023602360223c2⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_894
