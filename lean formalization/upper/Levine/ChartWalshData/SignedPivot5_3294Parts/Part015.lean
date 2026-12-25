import Levine.ChartWalshData.SignedPivot5_3294Parts.Part014

namespace Levine.ChartWalshPrice.SignedPivot5_3294

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 3294 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 9 1 [0x1170076, 0x1790168], 7, ![
    ⟨extendPacket0 0x18a0131, extendPacket0 0x63c23b21⟩,
    ⟨extendPacket0 0x91002a, extendPacket0 0x414119a2⟩,
    ⟨extendPacket0 0xa80108, extendPacket0 0x6bc411a4⟩,
    ⟨extendPacket0 0xfc01d0, extendPacket0 0x12887b10⟩,
    ⟨extendPacket0 0xc80074, extendPacket0 0x6aa07908⟩,
    ⟨extendPacket0 0x800080, extendPacket0 0x14001400⟩,
    ⟨extendPacket0 0x1580168, extendPacket0 0x109010c0⟩], [
    ⟨16, [
      ⟨extendPacket0 0x39002a, extendPacket0 0x60002, extendPacket0 0x2a801122⟩,
      ⟨extendPacket0 0x1420108, extendPacket0 0x110004, extendPacket0 0x94210a4⟩,
      ⟨extendPacket0 0x340039, extendPacket0 0x180005, extendPacket0 0x28280285⟩,
      ⟨extendPacket0 0xd0013, extendPacket0 0x1e0007, extendPacket0 0x2d0303⟩,
      ⟨extendPacket0 0x11002a, extendPacket0 0x220002, extendPacket0 0x14410000⟩,
      ⟨extendPacket0 0x28002a, extendPacket0 0x240002, extendPacket0 0x7800000⟩,
      ⟨extendPacket0 0x1a2002a, extendPacket0 0x250002, extendPacket0 0x18060000⟩], [
      ⟨0, 1, extendPacket0 0x220816af⟩,
      ⟨0, 2, extendPacket0 0x21661d7c⟩,
      ⟨0, 3, extendPacket0 0x34800000⟩,
      ⟨0, 4, extendPacket0 0x219f0000⟩,
      ⟨0, 5, extendPacket0 0x3970000⟩,
      ⟨1, 2, extendPacket0 0x8dd081b⟩,
      ⟨1, 3, extendPacket0 0xf90000⟩,
      ⟨1, 4, extendPacket0 0xf90000⟩,
      ⟨1, 5, extendPacket0 0x145f0000⟩,
      ⟨2, 3, extendPacket0 0x8dd0000⟩,
      ⟨2, 4, extendPacket0 0xbe0000⟩,
      ⟨2, 5, extendPacket0 0x1c3c0000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3294
