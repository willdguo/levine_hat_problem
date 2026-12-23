import Levine.ChartWalshData.SignedPivot5_2614Parts.Part013

namespace Levine.ChartWalshPrice.SignedPivot5_2614

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 2614 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 9 0 [0x98], 8, ![
    ⟨extendPacket0 0x39, extendPacket0 0x2a81⟩,
    ⟨extendPacket0 0x1f2, extendPacket0 0x5a02⟩,
    ⟨extendPacket0 0x124, extendPacket0 0x5008⟩,
    ⟨extendPacket0 0x58, extendPacket0 0x7a84⟩,
    ⟨extendPacket0 0x88, extendPacket0 0x6e90⟩,
    ⟨extendPacket0 0x40, extendPacket0 0x500⟩,
    ⟨extendPacket0 0xa8, extendPacket0 0x6ec0⟩,
    ⟨extendPacket0 0x100, extendPacket0 0x2820⟩], [
    ⟨16, [
      ⟨extendPacket0 0xd6, extendPacket0 0x6, extendPacket0 0xa0a⟩,
      ⟨extendPacket0 0xef, extendPacket0 0x7, extendPacket0 0x208a⟩,
      ⟨extendPacket0 0x61, extendPacket0 0x9, extendPacket0 0x5005⟩,
      ⟨extendPacket0 0xd0, extendPacket0 0x18, extendPacket0 0x1414⟩,
      ⟨extendPacket0 0x15d, extendPacket0 0x25, extendPacket0 0x7f80⟩,
      ⟨extendPacket0 0x1e, extendPacket0 0x36, extendPacket0 0x198⟩,
      ⟨extendPacket0 0x158, extendPacket0 0x88, extendPacket0 0x10a4⟩,
      ⟨extendPacket0 0x45, extendPacket0 0x8d, extendPacket0 0x2d⟩], [
      ⟨0, 1, extendPacket0 0x282⟩,
      ⟨0, 2, extendPacket0 0xaf5⟩,
      ⟨0, 3, extendPacket0 0x282⟩,
      ⟨0, 4, extendPacket0 0x282⟩,
      ⟨0, 5, extendPacket0 0x2d52⟩,
      ⟨0, 7, extendPacket0 0xaf5⟩,
      ⟨1, 2, extendPacket0 0x4209⟩,
      ⟨1, 3, extendPacket0 0x4209⟩,
      ⟨1, 4, extendPacket0 0x17dc⟩,
      ⟨1, 5, extendPacket0 0x4759⟩,
      ⟨1, 7, extendPacket0 0x2a55⟩,
      ⟨2, 3, extendPacket0 0x100e⟩,
      ⟨2, 4, extendPacket0 0x155e⟩,
      ⟨2, 5, extendPacket0 0x100e⟩,
      ⟨2, 7, extendPacket0 0x1879⟩,
      ⟨3, 4, extendPacket0 0x155e⟩,
      ⟨4, 5, extendPacket0 0x550⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x39, extendPacket0 0x1, extendPacket0 0x2a80⟩,
      ⟨extendPacket0 0xb1, extendPacket0 0x11, extendPacket0 0x4411⟩,
      ⟨extendPacket0 0x6, extendPacket0 0x1e, extendPacket0 0x618⟩,
      ⟨extendPacket0 0x24, extendPacket0 0x84, extendPacket0 0x2828⟩,
      ⟨extendPacket0 0x1d, extendPacket0 0x85, extendPacket0 0x40a1⟩], [
      ⟨0, 1, extendPacket0 0x685c⟩,
      ⟨0, 2, extendPacket0 0x28d7⟩,
      ⟨0, 4, extendPacket0 0x4759⟩,
      ⟨0, 7, extendPacket0 0x22f7⟩,
      ⟨1, 2, extendPacket0 0x1259⟩,
      ⟨1, 3, extendPacket0 0x1259⟩,
      ⟨1, 4, extendPacket0 0x550⟩,
      ⟨1, 7, extendPacket0 0x7a05⟩,
      ⟨2, 3, extendPacket0 0x10db⟩,
      ⟨2, 4, extendPacket0 0x45db⟩,
      ⟨2, 7, extendPacket0 0x100e⟩,
      ⟨3, 4, extendPacket0 0x550⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x27, extendPacket0 0x37, extendPacket0 0x4803⟩,
      ⟨extendPacket0 0x15b, extendPacket0 0x3b, extendPacket0 0x4092⟩,
      ⟨extendPacket0 0xaa, extendPacket0 0x8a, extendPacket0 0x8a2⟩,
      ⟨extendPacket0 0x43, extendPacket0 0x93, extendPacket0 0x33⟩], [
      ⟨0, 1, extendPacket0 0x282⟩,
      ⟨0, 2, extendPacket0 0xaf5⟩,
      ⟨0, 3, extendPacket0 0x282⟩,
      ⟨0, 5, extendPacket0 0x877⟩,
      ⟨0, 7, extendPacket0 0x877⟩,
      ⟨1, 2, extendPacket0 0x257⟩,
      ⟨1, 3, extendPacket0 0x4209⟩,
      ⟨1, 4, extendPacket0 0x408b⟩,
      ⟨2, 4, extendPacket0 0x5085⟩,
      ⟨3, 4, extendPacket0 0x10db⟩,
      ⟨3, 7, extendPacket0 0x8a2⟩,
      ⟨4, 5, extendPacket0 0xd5⟩,
      ⟨4, 7, extendPacket0 0x877⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2614
