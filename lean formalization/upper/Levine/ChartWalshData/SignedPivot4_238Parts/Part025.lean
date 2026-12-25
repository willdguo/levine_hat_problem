import Levine.ChartWalshData.SignedPivot4_238Parts.Part024

namespace Levine.ChartWalshPrice.SignedPivot4_238

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 2 0

def packet2 : Section.Packet :=
  ⟨2, masks 8 2 [0x6000600b400b2, 0xbb00bb000900b4], 6, ![
    ⟨extendPacket2 0xf100f100920031, extendPacket2 0x5f015f016f025541⟩,
    ⟨extendPacket2 0x3e003e00390008, extendPacket2 0x618a618a2ac17f80⟩,
    ⟨extendPacket2 0x18001800d000f6, extendPacket2 0x7f847f840a44144a⟩,
    ⟨extendPacket2 0x280028006400d0, extendPacket2 0x7f907f907b480a44⟩,
    ⟨extendPacket2 0x40004000400040, extendPacket2 0x320032003200320⟩,
    ⟨extendPacket2 0xc800c800e000e0, extendPacket2 0x75c075c00a500a50⟩], [
    ⟨16, [
      ⟨extendPacket2 0x3e003e00390008, extendPacket2 0x2000200020002, extendPacket2 0x208a208a0a416180⟩,
      ⟨extendPacket2 0x18001800f60039, extendPacket2 0x4000400090003, extendPacket2 0x34803480140a20c1⟩,
      ⟨extendPacket2 0x260026002600c7, extendPacket2 0x60006000d0005, extendPacket2 0x60606061e00410a⟩,
      ⟨extendPacket2 0x160016001f001f, extendPacket2 0xa000a000f000f, extendPacket2 0x12121212004b004b⟩,
      ⟨extendPacket2 0xe000e00390008, extendPacket2 0xe000e00020002, extendPacket2 0x1e001e00000000⟩], [
      ⟨0, 1, extendPacket2 0x14001400081f67c0⟩,
      ⟨0, 2, extendPacket2 0x126012602c4b4455⟩,
      ⟨0, 3, extendPacket2 0x126012600a2002e3⟩,
      ⟨1, 2, extendPacket2 0x226922692269057f⟩,
      ⟨1, 3, extendPacket2 0x2e902e9005d0000⟩,
      ⟨2, 3, extendPacket2 0xd600d61008000a⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x280028003b0031, extendPacket2 0x8000800170001, extendPacket2 0x6180618048031441⟩,
      ⟨extendPacket2 0x390039001d00f6, extendPacket2 0x210021001a0004, extendPacket2 0x20c120c14209140a⟩,
      ⟨extendPacket2 0x21002100090017, extendPacket2 0x2500250026000d, extendPacket2 0x414141410a41004b⟩,
      ⟨extendPacket2 0x280028002f0031, extendPacket2 0x80008002b0001, extendPacket2 0x4b0000⟩], [
      ⟨0, 1, extendPacket2 0x2080208003480660⟩,
      ⟨0, 2, extendPacket2 0x40814081400a117f⟩,
      ⟨0, 3, extendPacket2 0x41204120400a02e3⟩,
      ⟨0, 4, extendPacket2 0x81f0000⟩,
      ⟨0, 5, extendPacket2 0x42b442b40b0a0000⟩,
      ⟨1, 2, extendPacket2 0x1a101a102620575⟩,
      ⟨1, 3, extendPacket2 0x2080208002620000⟩,
      ⟨1, 4, extendPacket2 0x3480000⟩,
      ⟨1, 5, extendPacket2 0x2121212100000000⟩,
      ⟨2, 3, extendPacket2 0xa⟩,
      ⟨2, 5, extendPacket2 0x2e302e300000000⟩,
      ⟨3, 4, extendPacket2 0x5d0000⟩,
      ⟨3, 5, extendPacket2 0x12a0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x7000700020026, extendPacket2 0x2300230015000c, extendPacket2 0x4b004b60600606⟩,
      ⟨extendPacket2 0x1f001f00240016, extendPacket2 0x27002700180024, extendPacket2 0x4b004b60601212⟩,
      ⟨extendPacket2 0x7000700020001, extendPacket2 0x23002300150029, extendPacket2 0x1414⟩], [
      ⟨0, 2, extendPacket2 0x1a101a163491400⟩,
      ⟨0, 3, extendPacket2 0x63141396⟩,
      ⟨0, 4, extendPacket2 0x9350000⟩,
      ⟨0, 5, extendPacket2 0x394039400000796⟩,
      ⟨1, 2, extendPacket2 0x1ab01ab02620000⟩,
      ⟨1, 3, extendPacket2 0x2620342⟩,
      ⟨1, 4, extendPacket2 0x8420000⟩,
      ⟨1, 5, extendPacket2 0x1a101a100000342⟩,
      ⟨2, 3, extendPacket2 0x57⟩,
      ⟨2, 4, extendPacket2 0x12a0000⟩,
      ⟨2, 5, extendPacket2 0x2e302e300000057⟩,
      ⟨3, 4, extendPacket2 0x1770000⟩,
      ⟨3, 5, extendPacket2 0x57⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_238
