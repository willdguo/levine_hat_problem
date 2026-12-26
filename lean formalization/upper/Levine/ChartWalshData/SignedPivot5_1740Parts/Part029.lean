import Levine.ChartWalshData.SignedPivot5_1740Parts.Part028

namespace Levine.ChartWalshPrice.SignedPivot5_1740

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 9 2 0

def packet3 : Section.Packet :=
  ⟨2, masks 9 2 [0x1560156015300ba], 8, ![
    ⟨extendPacket3 0x51005101710171, extendPacket3 0x5441544140014001⟩,
    ⟨extendPacket3 0x92009200a400a4, extendPacket3 0x6e426e4270087008⟩,
    ⟨extendPacket3 0x1480148014801b2, extendPacket3 0x6a806a806a807a02⟩,
    ⟨extendPacket3 0x130013000920158, extendPacket3 0x144414446e426a84⟩,
    ⟨extendPacket3 0x20002000200100, extendPacket3 0x50005000501410⟩,
    ⟨extendPacket3 0x184018401300068, extendPacket3 0x6448644814447ec0⟩,
    ⟨extendPacket3 0x800080008001c8, extendPacket3 0x8200820082062a0⟩,
    ⟨extendPacket3 0x140014001400140, extendPacket3 0x1500150015001500⟩], [
    ⟨16, [
      ⟨extendPacket3 0x51005101480116, extendPacket3 0x1000100040006, extendPacket3 0x144114412a800a0a⟩,
      ⟨extendPacket3 0x148014800160067, extendPacket3 0x40004001a0007, extendPacket3 0x2a802a8006184803⟩,
      ⟨extendPacket3 0x290029008b008d, extendPacket3 0xd000d001d000b, extendPacket3 0x285028544115280⟩,
      ⟨extendPacket3 0x710071002f0016, extendPacket3 0x110011001f0016, extendPacket3 0x441144110483140a⟩,
      ⟨extendPacket3 0x11001100024017e, extendPacket3 0x18001800420026, extendPacket3 0x14141414282810c2⟩,
      ⟨extendPacket3 0x116011600120041, extendPacket3 0x22002200480029, extendPacket3 0xa0a0a0a44221441⟩,
      ⟨extendPacket3 0xf000f01480116, extendPacket3 0x27002700040006, extendPacket3 0x4b004b00000000⟩,
      ⟨extendPacket3 0x12001201480116, extendPacket3 0x42004200040006, extendPacket3 0x6600660000000000⟩], [
      ⟨0, 1, extendPacket3 0x45db45db60015135⟩,
      ⟨0, 2, extendPacket3 0x2820282208a4a4f⟩,
      ⟨0, 3, extendPacket3 0x145514550056408b⟩,
      ⟨0, 4, extendPacket3 0x51d151d10056140a⟩,
      ⟨0, 5, extendPacket3 0x5f005f0000406f⟩,
      ⟨0, 6, extendPacket3 0x4584458400000000⟩,
      ⟨1, 2, extendPacket3 0x2877287751873134⟩,
      ⟨1, 3, extendPacket3 0x225e31d0⟩,
      ⟨1, 4, extendPacket3 0x40dd140a⟩,
      ⟨1, 5, extendPacket3 0xa200a20000051d1⟩,
      ⟨1, 6, extendPacket3 0x2208220848290000⟩,
      ⟨2, 3, extendPacket3 0x2dd02dd2aaa31d0⟩,
      ⟨2, 4, extendPacket3 0x2d4140a⟩,
      ⟨2, 5, extendPacket3 0x5f005f115a0266⟩,
      ⟨2, 6, extendPacket3 0x22080000⟩,
      ⟨3, 4, extendPacket3 0x5f005f05060000⟩,
      ⟨3, 5, extendPacket3 0x7d2⟩,
      ⟨3, 6, extendPacket3 0xf260000⟩,
      ⟨4, 5, extendPacket3 0x140a⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x90009017e004e, extendPacket3 0x1d001d000e000e, extendPacket3 0x2805280510c26006⟩,
      ⟨extendPacket3 0x260026000f0082, extendPacket3 0x2a002a000f002c, extendPacket3 0x18061806004b6006⟩,
      ⟨extendPacket3 0x4300430084004e, extendPacket3 0x4300430012000e, extendPacket3 0x3003300330480000⟩,
      ⟨extendPacket3 0x900090019004e, extendPacket3 0x1d001d0015000e, extendPacket3 0x20c10000⟩], [
      ⟨0, 1, extendPacket3 0x19a719a7408b0000⟩,
      ⟨0, 2, extendPacket3 0x5f005f208a0000⟩,
      ⟨0, 3, extendPacket3 0x11051105408b0000⟩,
      ⟨0, 4, extendPacket3 0x50f050f408b0000⟩,
      ⟨0, 6, extendPacket3 0x1105110500000000⟩,
      ⟨1, 2, extendPacket3 0x28282828138e0266⟩,
      ⟨1, 3, extendPacket3 0x318f318f73d90266⟩,
      ⟨1, 4, extendPacket3 0x28282828710d0000⟩,
      ⟨1, 5, extendPacket3 0x8a208a200006001⟩,
      ⟨1, 6, extendPacket3 0x208a208a00000000⟩,
      ⟨2, 3, extendPacket3 0x5f005f20dc13d8⟩,
      ⟨2, 4, extendPacket3 0x208a0000⟩,
      ⟨2, 5, extendPacket3 0x282⟩,
      ⟨3, 4, extendPacket3 0x50f050f0000140a⟩,
      ⟨3, 5, extendPacket3 0x1105110500000736⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1740
