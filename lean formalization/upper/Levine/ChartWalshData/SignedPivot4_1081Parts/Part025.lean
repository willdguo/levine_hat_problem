import Levine.ChartWalshData.SignedPivot4_1081Parts.Part024

namespace Levine.ChartWalshPrice.SignedPivot4_1081

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 2 0

def packet2 : Section.Packet :=
  ⟨2, masks 8 2 [0xd200d200d400f7, 0xf400f4006a006a], 3, ![
    ⟨extendPacket2 0x1000100010005, extendPacket2 0x5555555555552d2d⟩,
    ⟨extendPacket2 0x80008000a000b, extendPacket2 0x7f807f8019e64cb3⟩,
    ⟨extendPacket2 0x16001600140011, extendPacket2 0x1e1a1e1a787c5551⟩], [
    ⟨16, [
      ⟨extendPacket2 0x1700170001000e, extendPacket2 0x5000500010003, extendPacket2 0x410a410a50506018⟩,
      ⟨extendPacket2 0x1e001e00140011, extendPacket2 0x6000600040004, extendPacket2 0x6180618030485050⟩,
      ⟨extendPacket2 0x1f001f001e0014, extendPacket2 0x7000700060005, extendPacket2 0x208a208a60183048⟩], [
      ⟨0, 1, extendPacket2 0x7398739870647708⟩,
      ⟨0, 2, extendPacket2 0x528052804336367a⟩,
      ⟨1, 2, extendPacket2 0x503e503e355c4538⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x100010015001a, extendPacket2 0x1000100050006, extendPacket2 0x50505050240910c2⟩,
      ⟨extendPacket2 0x80008001f001f, extendPacket2 0x2000200070007, extendPacket2 0x78007800240910c2⟩,
      ⟨extendPacket2 0x900090015001a, extendPacket2 0x3000300050006, extendPacket2 0x2850285000000000⟩], [
      ⟨0, 1, extendPacket2 0x6a4a6a4a24711792⟩,
      ⟨0, 2, extendPacket2 0x52805280016216f0⟩,
      ⟨1, 2, extendPacket2 0x5014501421590528⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1081
