import Levine.ChartWalshData.SignedPivot4_463Parts.Part021

namespace Levine.ChartWalshPrice.SignedPivot4_463

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 8 0 0

def packet3 : Section.Packet :=
  ⟨0, masks 8 0 [0xde], 7, ![
    ⟨extendPacket3 0x51, extendPacket3 0x5401⟩,
    ⟨extendPacket3 0xf2, extendPacket3 0x4302⟩,
    ⟨extendPacket3 0xa4, extendPacket3 0x5c48⟩,
    ⟨extendPacket3 0x90, extendPacket3 0x2404⟩,
    ⟨extendPacket3 0xc0, extendPacket3 0x2550⟩,
    ⟨extendPacket3 0xe0, extendPacket3 0x2560⟩,
    ⟨extendPacket3 0x88, extendPacket3 0x5b80⟩], [
    ⟨16, [
      ⟨extendPacket3 0x32, extendPacket3 0x12, extendPacket3 0x2442⟩,
      ⟨extendPacket3 0x12, extendPacket3 0x22, extendPacket3 0x2222⟩,
      ⟨extendPacket3 0x82, extendPacket3 0x2a, extendPacket3 0x66⟩,
      ⟨extendPacket3 0x26, extendPacket3 0x2e, extendPacket3 0x606⟩], [
      ⟨0, 3, extendPacket3 0x5002⟩,
      ⟨0, 4, extendPacket3 0x44ce⟩,
      ⟨0, 5, extendPacket3 0x44ce⟩,
      ⟨1, 2, extendPacket3 0x282⟩,
      ⟨1, 3, extendPacket3 0x4209⟩,
      ⟨1, 4, extendPacket3 0x408b⟩,
      ⟨1, 5, extendPacket3 0x408b⟩,
      ⟨2, 3, extendPacket3 0x14b4⟩,
      ⟨2, 4, extendPacket3 0x445⟩,
      ⟨2, 5, extendPacket3 0x445⟩,
      ⟨3, 4, extendPacket3 0x2409⟩,
      ⟨3, 5, extendPacket3 0x2471⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x34, extendPacket3 0xc, extendPacket3 0x7800⟩,
      ⟨extendPacket3 0x35, extendPacket3 0x15, extendPacket3 0x2d00⟩,
      ⟨extendPacket3 0x1, extendPacket3 0x19, extendPacket3 0x5500⟩], [
      ⟨0, 2, extendPacket3 0x58f2⟩,
      ⟨0, 3, extendPacket3 0x5002⟩,
      ⟨0, 4, extendPacket3 0x704e⟩,
      ⟨1, 3, extendPacket3 0x4139⟩,
      ⟨2, 3, extendPacket3 0x1801⟩,
      ⟨2, 4, extendPacket3 0xd07⟩,
      ⟨3, 4, extendPacket3 0x2409⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x6, extendPacket3 0x1e, extendPacket3 0xc0c⟩,
      ⟨extendPacket3 0x15, extendPacket3 0x25, extendPacket3 0x909⟩,
      ⟨extendPacket3 0x21, extendPacket3 0x29, extendPacket3 0x505⟩], [
      ⟨0, 1, extendPacket3 0x4504⟩,
      ⟨0, 2, extendPacket3 0x487b⟩,
      ⟨0, 3, extendPacket3 0x543f⟩,
      ⟨0, 4, extendPacket3 0x1ca⟩,
      ⟨1, 2, extendPacket3 0x4d8c⟩,
      ⟨1, 3, extendPacket3 0x4504⟩,
      ⟨2, 3, extendPacket3 0x1c3c⟩,
      ⟨2, 4, extendPacket3 0x888⟩,
      ⟨2, 5, extendPacket3 0x888⟩,
      ⟨3, 4, extendPacket3 0x445⟩,
      ⟨3, 5, extendPacket3 0x445⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x83, extendPacket3 0x33, extendPacket3 0x33⟩,
      ⟨extendPacket3 0x84, extendPacket3 0x34, extendPacket3 0x78⟩,
      ⟨extendPacket3 0x27, extendPacket3 0x37, extendPacket3 0x4b⟩], [
      ⟨0, 1, extendPacket3 0x4504⟩,
      ⟨0, 2, extendPacket3 0x408b⟩,
      ⟨0, 4, extendPacket3 0x1b2⟩,
      ⟨0, 5, extendPacket3 0x78⟩,
      ⟨1, 2, extendPacket3 0x44ce⟩,
      ⟨1, 4, extendPacket3 0x78⟩,
      ⟨1, 5, extendPacket3 0x78⟩,
      ⟨2, 4, extendPacket3 0x1b2⟩,
      ⟨2, 5, extendPacket3 0x1b2⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x7, extendPacket3 0x7, extendPacket3 0x303⟩,
      ⟨extendPacket3 0x33, extendPacket3 0xb, extendPacket3 0x303⟩], [
      ⟨0, 1, extendPacket3 0x4504⟩,
      ⟨0, 2, extendPacket3 0x40f3⟩,
      ⟨0, 3, extendPacket3 0x408b⟩,
      ⟨0, 4, extendPacket3 0x1ca⟩,
      ⟨1, 2, extendPacket3 0x4786⟩,
      ⟨1, 3, extendPacket3 0x43bb⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_463
