import Levine.ChartWalshData.SignedPivot4_704Parts.Part016

namespace Levine.ChartWalshPrice.SignedPivot4_704

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 704 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 8 3 [0xf300f300f300e20072002600320036, 0xfd00fd00fd00fc007c0038003c0038], 3, ![
    ⟨extendPacket0 0x70007000700010001000100010001, extendPacket0 0x4b4b4b4b4b4b55555555555555555555⟩,
    ⟨extendPacket0 0xb000b000b000c000c0006006b0006, extendPacket0 0x4cb34cb34cb307f807f81e1e4dc31e1e⟩,
    ⟨extendPacket0 0x1100110011001400160018000d001a, extendPacket0 0x555155515551787c1e1a7f8452ad19e2⟩], [
    ⟨16, [
      ⟨extendPacket0 0xc000c000c0015001700190001001b, extendPacket0 0x30003000300050005000500010005, extendPacket0 0x780078007802d00094220c1500540a1⟩,
      ⟨extendPacket0 0x16001600160018001a001e000d001d, extendPacket0 0x50005000500060006000600040007, extendPacket0 0x1e001e001e00078001e0208a500540a1⟩,
      ⟨extendPacket0 0x1a001a001a0019001b001f0001001b, extendPacket0 0x60006000600070007000700010005, extendPacket0 0x1980198019802a8008a2004b00000000⟩], [
      ⟨0, 1, extendPacket0 0xa800a800a804f9819f807eb10895123⟩,
      ⟨0, 2, extendPacket0 0x13a013a013a0031800d8269858c4140a⟩,
      ⟨1, 2, extendPacket0 0x1480148014806913385325b1105135a1⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_704
