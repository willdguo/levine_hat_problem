import Levine.ChartWalshData.SignedPivot4_1093Parts.Part028

namespace Levine.ChartWalshPrice.SignedPivot4_1093

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 8 1 0

def packet3 : Section.Packet :=
  ⟨1, masks 8 1 [0x550071, 0x39006c], 6, ![
    ⟨extendPacket3 0xf2003a, extendPacket3 0x492219b2⟩,
    ⟨extendPacket3 0xb900ec, extendPacket3 0x8128b8⟩,
    ⟨extendPacket3 0x700071, extendPacket3 0x5445011⟩,
    ⟨extendPacket3 0xa800d8, extendPacket3 0x55d05094⟩,
    ⟨extendPacket3 0x440060, extendPacket3 0x7d680540⟩,
    ⟨extendPacket3 0x800080, extendPacket3 0x2a002a00⟩], [
    ⟨16, [
      ⟨extendPacket3 0x6100b6, extendPacket3 0xe0013, extendPacket3 0x50052442⟩,
      ⟨extendPacket3 0xf0011, extendPacket3 0x130014, extendPacket3 0x24095050⟩,
      ⟨extendPacket3 0x1e00b8, extendPacket3 0x190018, extendPacket3 0x410a4114⟩,
      ⟨extendPacket3 0x39001f, extendPacket3 0x22001f, extendPacket3 0x2a800483⟩,
      ⟨extendPacket3 0x200ba, extendPacket3 0x250021, extendPacket3 0x6063300⟩,
      ⟨extendPacket3 0x280029, extendPacket3 0x28002c, extendPacket3 0x19800285⟩], [
      ⟨0, 1, extendPacket3 0x40a11bc1⟩,
      ⟨0, 2, extendPacket3 0xa561a83⟩,
      ⟨0, 3, extendPacket3 0xac70a0a⟩,
      ⟨0, 4, extendPacket3 0x690611d4⟩,
      ⟨0, 5, extendPacket3 0xa0a1bc1⟩,
      ⟨1, 2, extendPacket3 0x48d1007⟩,
      ⟨1, 3, extendPacket3 0x10890000⟩,
      ⟨1, 4, extendPacket3 0xbb2355⟩,
      ⟨1, 5, extendPacket3 0xa0a2802⟩,
      ⟨2, 3, extendPacket3 0x50cf4094⟩,
      ⟨2, 4, extendPacket3 0x440045f⟩,
      ⟨2, 5, extendPacket3 0xf540a15⟩,
      ⟨3, 4, extendPacket3 0xcd051d⟩,
      ⟨3, 5, extendPacket3 0x10440a15⟩,
      ⟨4, 5, extendPacket3 0x28020000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x11000e, extendPacket3 0xa000b, extendPacket3 0x1441408c⟩,
      ⟨extendPacket3 0x2a002b, extendPacket3 0xd0015, extendPacket3 0x180640a1⟩,
      ⟨extendPacket3 0xb60025, extendPacket3 0x11001e, extendPacket3 0x2442002d⟩,
      ⟨extendPacket3 0x25000e, extendPacket3 0x1e000b, extendPacket3 0x28050000⟩], [
      ⟨0, 1, extendPacket3 0xa2010bc⟩,
      ⟨0, 2, extendPacket3 0x55e0091⟩,
      ⟨0, 3, extendPacket3 0x110600a4⟩,
      ⟨0, 4, extendPacket3 0x28020091⟩,
      ⟨1, 2, extendPacket3 0x48d501d⟩,
      ⟨1, 3, extendPacket3 0x10440000⟩,
      ⟨1, 4, extendPacket3 0x22b3001f⟩,
      ⟨2, 3, extendPacket3 0x158b4005⟩,
      ⟨2, 4, extendPacket3 0x2614401a⟩,
      ⟨3, 4, extendPacket3 0x22c5001f⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0xbb006c, extendPacket3 0x270022, extendPacket3 0x66002a8⟩,
      ⟨extendPacket3 0x13001d, extendPacket3 0x2f0026, extendPacket3 0x3305280⟩,
      ⟨extendPacket3 0xa80027, extendPacket3 0x80027, extendPacket3 0x5504803⟩,
      ⟨extendPacket3 0xbb0013, extendPacket3 0x27002d, extendPacket3 0x3003⟩,
      ⟨extendPacket3 0xbb00ec, extendPacket3 0x270002, extendPacket3 0x2828⟩], [
      ⟨0, 1, extendPacket3 0x2802⟩,
      ⟨0, 2, extendPacket3 0x45184030⟩,
      ⟨0, 3, extendPacket3 0xa7c1032⟩,
      ⟨0, 5, extendPacket3 0x35⟩,
      ⟨1, 2, extendPacket3 0x5023225⟩,
      ⟨1, 3, extendPacket3 0x5c2222⟩,
      ⟨1, 5, extendPacket3 0x281d⟩,
      ⟨2, 3, extendPacket3 0x445a0091⟩,
      ⟨2, 5, extendPacket3 0x5020a0a⟩,
      ⟨3, 5, extendPacket3 0xa560000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1093
