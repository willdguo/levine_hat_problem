import Levine.ChartWalshData.SignedPivot5_484Parts.Part032

namespace Levine.ChartWalshPrice.SignedPivot5_484

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 9 2 0

def packet4 : Section.Packet :=
  ⟨2, masks 9 2 [0x1a3017f015f01f7], 3, ![
    ⟨extendPacket4 0x3000300030003, extendPacket4 0x3333333333333333⟩,
    ⟨extendPacket4 0xd900d900d900d9, extendPacket4 0x2db12db12db12db1⟩,
    ⟨extendPacket4 0x17001700170017, extendPacket4 0x4b4f4b4f4b4f4b4f⟩], [
    ⟨16, [
      ⟨extendPacket4 0x3000300030003, extendPacket4 0x1000100010001, extendPacket4 0x3030030303030303⟩,
      ⟨extendPacket4 0x17001700170017, extendPacket4 0x4000400040004, extendPacket4 0x4848030303030303⟩,
      ⟨extendPacket4 0x14000300030003, extendPacket4 0x5000100010001, extendPacket4 0x7878000000000000⟩], [
      ⟨0, 1, extendPacket4 0x4b004b000b4c4b00⟩,
      ⟨0, 2, extendPacket4 0x51f82e032e032e03⟩,
      ⟨1, 2, extendPacket4 0x3300330033003300⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0xd900d900d900d9, extendPacket4 0x2000200020002, extendPacket4 0xc210c210c210c21⟩,
      ⟨extendPacket4 0xda001400140014, extendPacket4 0x3000500050005, extendPacket4 0x1e00780078007800⟩,
      ⟨extendPacket4 0xce00ce00ce00ce, extendPacket4 0x6000600060006, extendPacket4 0x660606060606060⟩,
      ⟨extendPacket4 0xcd00cd00cd00cd, extendPacket4 0x7000700070007, extendPacket4 0x1441144114411441⟩], [
      ⟨0, 1, extendPacket4 0x4b00350135013501⟩,
      ⟨0, 2, extendPacket4 0x33614d604d604d60⟩,
      ⟨1, 2, extendPacket4 0x33004d014d014d01⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_484
