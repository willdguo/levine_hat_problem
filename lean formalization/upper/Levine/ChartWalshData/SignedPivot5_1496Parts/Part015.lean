import Levine.ChartWalshData.SignedPivot5_1496Parts.Part014

namespace Levine.ChartWalshPrice.SignedPivot5_1496

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 1496 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 9 1 [0xf100f2, 0xd60024], 7, ![
    ⟨extendPacket0 0x1320051, extendPacket0 0x6125401⟩,
    ⟨extendPacket0 0x1c801c8, extendPacket0 0xa800a80⟩,
    ⟨extendPacket0 0x710112, extendPacket0 0x54310622⟩,
    ⟨extendPacket0 0x900090, extendPacket0 0x14141414⟩,
    ⟨extendPacket0 0x1a401a4, extendPacket0 0xc180c18⟩,
    ⟨extendPacket0 0x1000100, extendPacket0 0x60406040⟩,
    ⟨extendPacket0 0x1c001c0, extendPacket0 0x75007500⟩], [
    ⟨16, [
      ⟨extendPacket0 0xfa00da, extendPacket0 0x30006, extendPacket0 0xc1208a2⟩,
      ⟨extendPacket0 0x90001b, extendPacket0 0x8000f, extendPacket0 0x14144cb3⟩,
      ⟨extendPacket0 0x1b006c, extendPacket0 0xf0012, extendPacket0 0x4830618⟩,
      ⟨extendPacket0 0x96003d, extendPacket0 0x110013, extendPacket0 0xa0a4209⟩,
      ⟨extendPacket0 0x1d00da, extendPacket0 0x160006, extendPacket0 0x10890000⟩,
      ⟨extendPacket0 0x600da, extendPacket0 0x190006, extendPacket0 0x6060000⟩], [
      ⟨0, 1, extendPacket0 0x8880888⟩,
      ⟨0, 2, extendPacket0 0x169757eb⟩,
      ⟨0, 3, extendPacket0 0x29d4141⟩,
      ⟨0, 4, extendPacket0 0xd98415d⟩,
      ⟨0, 6, extendPacket0 0x14150000⟩,
      ⟨1, 2, extendPacket0 0x1b100000⟩,
      ⟨1, 3, extendPacket0 0x8880888⟩,
      ⟨1, 4, extendPacket0 0x8880000⟩,
      ⟨2, 3, extendPacket0 0x505b113b⟩,
      ⟨2, 4, extendPacket0 0x198d0000⟩,
      ⟨3, 4, extendPacket0 0x8970513⟩,
      ⟨3, 5, extendPacket0 0x60010000⟩,
      ⟨3, 6, extendPacket0 0x24500000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1496
