import Levine.ChartWalshData.SignedPivot3_1244Parts.Group021


namespace Levine.ChartWalshPrice.SignedPivot3_1244

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 7 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 7 0 [0x14], 6, ![
    ⟨extendPacket2 0x41, extendPacket2 0x4561⟩,
    ⟨extendPacket2 0x22, extendPacket2 0x6742⟩,
    ⟨extendPacket2 0x8, extendPacket2 0x7f80⟩,
    ⟨extendPacket2 0x20, extendPacket2 0x124⟩,
    ⟨extendPacket2 0x34, extendPacket2 0x7908⟩,
    ⟨extendPacket2 0x60, extendPacket2 0x1110⟩], [
    ⟨16, [
      ⟨extendPacket2 0x3, extendPacket2 0x23, extendPacket2 0x33⟩,
      ⟨extendPacket2 0xb, extendPacket2 0x27, extendPacket2 0x33⟩], [
      ⟨0, 2, extendPacket2 0x1161⟩,
      ⟨0, 5, extendPacket2 0x1144⟩,
      ⟨1, 2, extendPacket2 0x43⟩,
      ⟨1, 5, extendPacket2 0x2c1⟩,
      ⟨2, 5, extendPacket2 0x31d⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x1, extendPacket2 0x29, extendPacket2 0x55⟩,
      ⟨extendPacket2 0x9, extendPacket2 0x2d, extendPacket2 0x55⟩], [
      ⟨0, 2, extendPacket2 0x1161⟩,
      ⟨0, 5, extendPacket2 0x1144⟩,
      ⟨1, 5, extendPacket2 0x2c1⟩,
      ⟨2, 3, extendPacket2 0x25⟩,
      ⟨2, 5, extendPacket2 0x31d⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x63, extendPacket2 0x3, extendPacket2 0x2222⟩,
      ⟨extendPacket2 0x2, extendPacket2 0xa, extendPacket2 0x66⟩,
      ⟨extendPacket2 0xa, extendPacket2 0xe, extendPacket2 0x186⟩,
      ⟨extendPacket2 0x49, extendPacket2 0x5, extendPacket2 0x20c1⟩,
      ⟨extendPacket2 0x43, extendPacket2 0xb, extendPacket2 0x303⟩], [
      ⟨0, 1, extendPacket2 0x2c1⟩,
      ⟨0, 2, extendPacket2 0x2c1⟩,
      ⟨0, 3, extendPacket2 0x1f9⟩,
      ⟨1, 2, extendPacket2 0x208a⟩,
      ⟨1, 3, extendPacket2 0x282⟩,
      ⟨2, 3, extendPacket2 0x19f⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x8, extendPacket2 0x4, extendPacket2 0x5500⟩,
      ⟨extendPacket2 0x2a, extendPacket2 0x6, extendPacket2 0x10c2⟩,
      ⟨extendPacket2 0x41, extendPacket2 0x1, extendPacket2 0x4141⟩,
      ⟨extendPacket2 0x6b, extendPacket2 0x7, extendPacket2 0x483⟩], [
      ⟨0, 1, extendPacket2 0x55f⟩,
      ⟨0, 2, extendPacket2 0x408b⟩,
      ⟨1, 2, extendPacket2 0x1144⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x61, extendPacket2 0x9, extendPacket2 0x4444⟩,
      ⟨extendPacket2 0x22, extendPacket2 0x2, extendPacket2 0x4242⟩,
      ⟨extendPacket2 0x69, extendPacket2 0xd, extendPacket2 0x285⟩,
      ⟨extendPacket2 0x4b, extendPacket2 0xf, extendPacket2 0x483⟩], [
      ⟨0, 1, extendPacket2 0x444b⟩,
      ⟨0, 2, extendPacket2 0x624⟩,
      ⟨0, 3, extendPacket2 0x40c8⟩,
      ⟨1, 2, extendPacket2 0x282⟩,
      ⟨1, 3, extendPacket2 0x282⟩,
      ⟨2, 3, extendPacket2 0x25⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x28, extendPacket2 0xc, extendPacket2 0x2a80⟩,
      ⟨extendPacket2 0x16, extendPacket2 0x12, extendPacket2 0xa0a⟩,
      ⟨extendPacket2 0x1e, extendPacket2 0x16, extendPacket2 0x208a⟩], [
      ⟨0, 2, extendPacket2 0x954⟩,
      ⟨0, 4, extendPacket2 0x954⟩,
      ⟨1, 2, extendPacket2 0xbd6⟩,
      ⟨1, 3, extendPacket2 0x2208⟩,
      ⟨1, 4, extendPacket2 0x23d4⟩,
      ⟨2, 3, extendPacket2 0x888⟩,
      ⟨2, 4, extendPacket2 0x888⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x57, extendPacket2 0x13, extendPacket2 0x909⟩,
      ⟨extendPacket2 0x5f, extendPacket2 0x17, extendPacket2 0x2409⟩,
      ⟨extendPacket2 0x55, extendPacket2 0x19, extendPacket2 0x2d00⟩], [
      ⟨0, 1, extendPacket2 0x51c⟩,
      ⟨0, 2, extendPacket2 0xc6d⟩,
      ⟨0, 3, extendPacket2 0x4c0⟩,
      ⟨0, 4, extendPacket2 0x954⟩,
      ⟨1, 2, extendPacket2 0x2841⟩,
      ⟨1, 3, extendPacket2 0x20c9⟩,
      ⟨1, 4, extendPacket2 0x2c1⟩,
      ⟨2, 3, extendPacket2 0x932⟩,
      ⟨2, 4, extendPacket2 0x31d⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1244
