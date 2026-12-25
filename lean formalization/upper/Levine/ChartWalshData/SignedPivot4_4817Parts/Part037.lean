import Levine.ChartWalshData.SignedPivot4_4817Parts.Part036

namespace Levine.ChartWalshPrice.SignedPivot4_4817

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket5 := widen 8 1 0

def packet5 : Section.Packet :=
  ⟨1, masks 8 1 [0xae00a4], 7, ![
    ⟨extendPacket5 0xf100f1, extendPacket5 0x22012201⟩,
    ⟨extendPacket5 0x820052, extendPacket5 0x14026212⟩,
    ⟨extendPacket5 0x940008, extendPacket5 0xa087f80⟩,
    ⟨extendPacket5 0xc80010, extendPacket5 0x9840014⟩,
    ⟨extendPacket5 0xd80094, extendPacket5 0x9900a08⟩,
    ⟨extendPacket5 0xa000a0, extendPacket5 0x73207320⟩,
    ⟨extendPacket5 0xe000e0, extendPacket5 0x77407740⟩], [
    ⟨16, [
      ⟨extendPacket5 0x160008, extendPacket5 0x60004, extendPacket5 0x1e007800⟩,
      ⟨extendPacket5 0x4c0042, extendPacket5 0x14000a, extendPacket5 0x1986006⟩,
      ⟨extendPacket5 0x920084, extendPacket5 0x1a0018, extendPacket5 0x14140a14⟩,
      ⟨extendPacket5 0x1b00f2, extendPacket5 0x2b0022, extendPacket5 0x48031122⟩,
      ⟨extendPacket5 0xd0003, extendPacket5 0x2d0023, extendPacket5 0x2850330⟩,
      ⟨extendPacket5 0x110008, extendPacket5 0x410004, extendPacket5 0x41410000⟩,
      ⟨extendPacket5 0x70008, extendPacket5 0x470004, extendPacket5 0x4b0000⟩], [
      ⟨0, 1, extendPacket5 0x62fc⟩,
      ⟨0, 2, extendPacket5 0x22086a62⟩,
      ⟨0, 3, extendPacket5 0x9fc2208⟩,
      ⟨0, 4, extendPacket5 0x2a80⟩,
      ⟨0, 5, extendPacket5 0x1e0⟩,
      ⟨1, 2, extendPacket5 0x62b5a61⟩,
      ⟨1, 3, extendPacket5 0x4d6421f⟩,
      ⟨1, 4, extendPacket5 0x14b42a80⟩,
      ⟨1, 5, extendPacket5 0x50020016⟩,
      ⟨1, 6, extendPacket5 0x10620000⟩,
      ⟨2, 3, extendPacket5 0x1740a63⟩,
      ⟨2, 4, extendPacket5 0x81c0a63⟩,
      ⟨2, 5, extendPacket5 0x3b02120b⟩,
      ⟨2, 6, extendPacket5 0x9680000⟩,
      ⟨3, 4, extendPacket5 0x9fc0016⟩,
      ⟨3, 5, extendPacket5 0x50960000⟩,
      ⟨3, 6, extendPacket5 0xb010000⟩,
      ⟨5, 6, extendPacket5 0x50020000⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x84000b, extendPacket5 0x1c0027, extendPacket5 0xa140033⟩,
      ⟨extendPacket5 0x60001, extendPacket5 0x1e0049, extendPacket5 0x1e000055⟩,
      ⟨extendPacket5 0xb0002, extendPacket5 0x33006a, extendPacket5 0x4830066⟩,
      ⟨extendPacket5 0x1d000b, extendPacket5 0x350027, extendPacket5 0x10890000⟩,
      ⟨extendPacket5 0x1000b, extendPacket5 0x590027, extendPacket5 0x550000⟩,
      ⟨extendPacket5 0x17000b, extendPacket5 0x5f0027, extendPacket5 0x4b0000⟩], [
      ⟨0, 1, extendPacket5 0x1420421f⟩,
      ⟨0, 2, extendPacket5 0x4209⟩,
      ⟨0, 3, extendPacket5 0x9402fd⟩,
      ⟨0, 4, extendPacket5 0x940000⟩,
      ⟨0, 5, extendPacket5 0x2eb⟩,
      ⟨0, 6, extendPacket5 0x2eb⟩,
      ⟨1, 2, extendPacket5 0x62b097e⟩,
      ⟨1, 3, extendPacket5 0xcca0016⟩,
      ⟨1, 4, extendPacket5 0x2a80⟩,
      ⟨1, 5, extendPacket5 0x4420000⟩,
      ⟨1, 6, extendPacket5 0x106201f6⟩,
      ⟨2, 3, extendPacket5 0x31d030b⟩,
      ⟨2, 4, extendPacket5 0x942103⟩,
      ⟨2, 5, extendPacket5 0x81c0968⟩,
      ⟨2, 6, extendPacket5 0x968030b⟩,
      ⟨3, 5, extendPacket5 0x190a01f6⟩,
      ⟨3, 6, extendPacket5 0xb950000⟩,
      ⟨4, 5, extendPacket5 0xb83⟩,
      ⟨4, 6, extendPacket5 0x940000⟩,
      ⟨5, 6, extendPacket5 0x111601e0⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0xa0018, extendPacket5 0x6a000c, extendPacket5 0x11224b00⟩,
      ⟨extendPacket5 0x1c0013, extendPacket5 0x6c002b, extendPacket5 0x5280303⟩,
      ⟨extendPacket5 0x730037, extendPacket5 0x30013, extendPacket5 0x30034803⟩,
      ⟨extendPacket5 0xe70018, extendPacket5 0x7000c, extendPacket5 0x24090000⟩], [
      ⟨0, 1, extendPacket5 0x4420000⟩,
      ⟨0, 2, extendPacket5 0x287d486a⟩,
      ⟨0, 3, extendPacket5 0x96802eb⟩,
      ⟨0, 4, extendPacket5 0x20e3⟩,
      ⟨0, 5, extendPacket5 0x1116030b⟩,
      ⟨1, 2, extendPacket5 0x81c4209⟩,
      ⟨1, 3, extendPacket5 0xd2a40e2⟩,
      ⟨1, 4, extendPacket5 0x6a62⟩,
      ⟨1, 5, extendPacket5 0x536030b⟩,
      ⟨1, 6, extendPacket5 0x5360000⟩,
      ⟨2, 3, extendPacket5 0x2690a63⟩,
      ⟨2, 4, extendPacket5 0xa63⟩,
      ⟨2, 5, extendPacket5 0x968030b⟩,
      ⟨2, 6, extendPacket5 0x81c0000⟩,
      ⟨3, 5, extendPacket5 0x190a0000⟩,
      ⟨3, 6, extendPacket5 0xb010000⟩,
      ⟨5, 6, extendPacket5 0x11160000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4817
