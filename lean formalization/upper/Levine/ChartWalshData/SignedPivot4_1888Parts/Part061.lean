import Levine.ChartWalshData.SignedPivot4_1888Parts.Part060

namespace Levine.ChartWalshPrice.SignedPivot4_1888

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket11 := widen 8 0 0

def packet11 : Section.Packet :=
  ⟨0, masks 8 0 [], 8, ![
    ⟨extendPacket11 0x71, extendPacket11 0x4021⟩,
    ⟨extendPacket11 0x92, extendPacket11 0x262⟩,
    ⟨extendPacket11 0x24, extendPacket11 0x7808⟩,
    ⟨extendPacket11 0x48, extendPacket11 0x6a80⟩,
    ⟨extendPacket11 0x10, extendPacket11 0x4⟩,
    ⟨extendPacket11 0x20, extendPacket11 0x70⟩,
    ⟨extendPacket11 0xc0, extendPacket11 0x7100⟩,
    ⟨extendPacket11 0x80, extendPacket11 0x6400⟩], [
    ⟨16, [
      ⟨extendPacket11 0xe3, extendPacket11 0x3, extendPacket11 0x4242⟩,
      ⟨extendPacket11 0x24, extendPacket11 0x4, extendPacket11 0x7800⟩,
      ⟨extendPacket11 0x4, extendPacket11 0x24, extendPacket11 0x1860⟩,
      ⟨extendPacket11 0xb1, extendPacket11 0x41, extendPacket11 0x2121⟩,
      ⟨extendPacket11 0x7, extendPacket11 0x47, extendPacket11 0x303⟩], [
      ⟨0, 1, extendPacket11 0x61⟩,
      ⟨0, 2, extendPacket11 0x6001⟩,
      ⟨1, 2, extendPacket11 0x5662⟩,
      ⟨1, 5, extendPacket11 0x61⟩,
      ⟨1, 6, extendPacket11 0x113b⟩,
      ⟨2, 5, extendPacket11 0x1980⟩,
      ⟨2, 6, extendPacket11 0x2d00⟩,
      ⟨3, 6, extendPacket11 0xa0a⟩]⟩,
    ⟨16, [
      ⟨extendPacket11 0x48, extendPacket11 0x8, extendPacket11 0x2a80⟩,
      ⟨extendPacket11 0x1d, extendPacket11 0xd, extendPacket11 0x1221⟩,
      ⟨extendPacket11 0x19, extendPacket11 0x29, extendPacket11 0x20c1⟩,
      ⟨extendPacket11 0x1a, extendPacket11 0x4a, extendPacket11 0x1860⟩], [
      ⟨0, 2, extendPacket11 0x6001⟩,
      ⟨0, 3, extendPacket11 0x282⟩,
      ⟨0, 5, extendPacket11 0x61⟩,
      ⟨0, 6, extendPacket11 0x54b2⟩,
      ⟨1, 2, extendPacket11 0x1b31⟩,
      ⟨1, 5, extendPacket11 0x61⟩,
      ⟨1, 6, extendPacket11 0x2d0⟩,
      ⟨2, 5, extendPacket11 0x2d00⟩,
      ⟨2, 6, extendPacket11 0x5481⟩,
      ⟨3, 5, extendPacket11 0x888⟩,
      ⟨3, 6, extendPacket11 0xa0a⟩]⟩,
    ⟨16, [
      ⟨extendPacket11 0x9, extendPacket11 0x39, extendPacket11 0x20c1⟩,
      ⟨extendPacket11 0x88, extendPacket11 0x48, extendPacket11 0x1980⟩,
      ⟨extendPacket11 0xa, extendPacket11 0x5a, extendPacket11 0x942⟩,
      ⟨extendPacket11 0x3, extendPacket11 0x63, extendPacket11 0x3003⟩], [
      ⟨0, 1, extendPacket11 0x33⟩,
      ⟨0, 2, extendPacket11 0x4d32⟩,
      ⟨0, 3, extendPacket11 0x8bb⟩,
      ⟨0, 4, extendPacket11 0x4589⟩,
      ⟨0, 5, extendPacket11 0x45e8⟩,
      ⟨0, 6, extendPacket11 0x5481⟩,
      ⟨1, 2, extendPacket11 0x2fb1⟩,
      ⟨1, 3, extendPacket11 0x33⟩,
      ⟨1, 4, extendPacket11 0x282⟩,
      ⟨1, 5, extendPacket11 0x2e3⟩,
      ⟨1, 6, extendPacket11 0x13d8⟩,
      ⟨2, 3, extendPacket11 0x3602⟩,
      ⟨2, 4, extendPacket11 0x7981⟩,
      ⟨2, 5, extendPacket11 0x5481⟩,
      ⟨2, 6, extendPacket11 0x6001⟩,
      ⟨3, 4, extendPacket11 0x282⟩,
      ⟨3, 5, extendPacket11 0x282⟩,
      ⟨3, 6, extendPacket11 0x282⟩,
      ⟨4, 6, extendPacket11 0x1108⟩]⟩,
    ⟨16, [
      ⟨extendPacket11 0xd, extendPacket11 0x1d, extendPacket11 0x5028⟩,
      ⟨extendPacket11 0x14, extendPacket11 0x34, extendPacket11 0x1860⟩,
      ⟨extendPacket11 0x17, extendPacket11 0x57, extendPacket11 0x4848⟩], [
      ⟨0, 1, extendPacket11 0x45e8⟩,
      ⟨0, 3, extendPacket11 0x4d32⟩,
      ⟨0, 6, extendPacket11 0x54b2⟩,
      ⟨1, 2, extendPacket11 0x888⟩,
      ⟨1, 5, extendPacket11 0x61⟩,
      ⟨1, 6, extendPacket11 0x61⟩,
      ⟨2, 3, extendPacket11 0x1108⟩,
      ⟨2, 5, extendPacket11 0x1980⟩,
      ⟨2, 6, extendPacket11 0x888⟩]⟩,
    ⟨16, [
      ⟨extendPacket11 0x1e, extendPacket11 0x6e, extendPacket11 0x2112⟩,
      ⟨extendPacket11 0x13, extendPacket11 0x73, extendPacket11 0x330⟩,
      ⟨extendPacket11 0x12, extendPacket11 0x82, extendPacket11 0x2222⟩], [
      ⟨0, 2, extendPacket11 0x79b2⟩,
      ⟨0, 3, extendPacket11 0xa0a⟩,
      ⟨0, 4, extendPacket11 0x45ba⟩,
      ⟨0, 5, extendPacket11 0x45ba⟩,
      ⟨0, 6, extendPacket11 0x1108⟩,
      ⟨0, 7, extendPacket11 0x6032⟩,
      ⟨1, 2, extendPacket11 0x282⟩,
      ⟨1, 3, extendPacket11 0x33⟩,
      ⟨1, 4, extendPacket11 0x2b1⟩,
      ⟨1, 5, extendPacket11 0x282⟩,
      ⟨1, 6, extendPacket11 0x33⟩,
      ⟨1, 7, extendPacket11 0x282⟩,
      ⟨2, 3, extendPacket11 0x3602⟩,
      ⟨2, 4, extendPacket11 0x5481⟩,
      ⟨2, 5, extendPacket11 0x6032⟩,
      ⟨2, 6, extendPacket11 0x2d00⟩,
      ⟨2, 7, extendPacket11 0x6001⟩,
      ⟨3, 5, extendPacket11 0x33⟩,
      ⟨3, 6, extendPacket11 0x1b02⟩,
      ⟨4, 5, extendPacket11 0x33⟩,
      ⟨4, 6, extendPacket11 0x1108⟩]⟩,
    ⟨16, [
      ⟨extendPacket11 0xe, extendPacket11 0x7e, extendPacket11 0x208a⟩,
      ⟨extendPacket11 0xf, extendPacket11 0x8f, extendPacket11 0x3480⟩,
      ⟨extendPacket11 0x16, extendPacket11 0xa6, extendPacket11 0x140a⟩], [
      ⟨0, 3, extendPacket11 0x45ba⟩,
      ⟨0, 6, extendPacket11 0x54b2⟩,
      ⟨0, 7, extendPacket11 0x2588⟩,
      ⟨1, 3, extendPacket11 0x33⟩,
      ⟨1, 4, extendPacket11 0x282⟩,
      ⟨1, 6, extendPacket11 0x33⟩,
      ⟨1, 7, extendPacket11 0x282⟩,
      ⟨2, 3, extendPacket11 0x7109⟩,
      ⟨2, 4, extendPacket11 0x2588⟩,
      ⟨2, 5, extendPacket11 0x1980⟩,
      ⟨2, 6, extendPacket11 0x6889⟩,
      ⟨2, 7, extendPacket11 0x888⟩,
      ⟨3, 4, extendPacket11 0x282⟩,
      ⟨3, 5, extendPacket11 0x888⟩,
      ⟨3, 6, extendPacket11 0x888⟩,
      ⟨3, 7, extendPacket11 0x2f82⟩,
      ⟨5, 7, extendPacket11 0x2588⟩]⟩,
    ⟨16, [
      ⟨extendPacket11 0x2, extendPacket11 0x92, extendPacket11 0x4422⟩,
      ⟨extendPacket11 0x7a, extendPacket11 0xaa, extendPacket11 0xc12⟩,
      ⟨extendPacket11 0x1b, extendPacket11 0xbb, extendPacket11 0x4830⟩], [
      ⟨0, 2, extendPacket11 0x2d00⟩,
      ⟨0, 5, extendPacket11 0x45ba⟩,
      ⟨0, 7, extendPacket11 0x6032⟩,
      ⟨1, 3, extendPacket11 0x33⟩,
      ⟨1, 4, extendPacket11 0x33⟩,
      ⟨1, 5, extendPacket11 0x282⟩,
      ⟨1, 7, extendPacket11 0x2b1⟩,
      ⟨2, 3, extendPacket11 0x6001⟩,
      ⟨2, 4, extendPacket11 0x2d00⟩,
      ⟨2, 5, extendPacket11 0x2d00⟩,
      ⟨2, 7, extendPacket11 0x6001⟩,
      ⟨3, 5, extendPacket11 0xa0a⟩,
      ⟨3, 7, extendPacket11 0x270a⟩,
      ⟨4, 5, extendPacket11 0x33⟩,
      ⟨4, 7, extendPacket11 0x2588⟩,
      ⟨5, 7, extendPacket11 0x2588⟩]⟩,
    ⟨16, [
      ⟨extendPacket11 0x1f, extendPacket11 0x9f, extendPacket11 0x483⟩,
      ⟨extendPacket11 0xb, extendPacket11 0xab, extendPacket11 0x483⟩], [
      ⟨0, 2, extendPacket11 0x6001⟩,
      ⟨0, 4, extendPacket11 0x4589⟩,
      ⟨0, 5, extendPacket11 0x4589⟩,
      ⟨0, 7, extendPacket11 0x6032⟩,
      ⟨1, 2, extendPacket11 0x282⟩,
      ⟨1, 4, extendPacket11 0x282⟩,
      ⟨1, 5, extendPacket11 0x282⟩,
      ⟨1, 7, extendPacket11 0x2b1⟩,
      ⟨2, 3, extendPacket11 0x282⟩,
      ⟨2, 4, extendPacket11 0x6001⟩,
      ⟨2, 5, extendPacket11 0x6001⟩,
      ⟨2, 7, extendPacket11 0x4d01⟩,
      ⟨3, 4, extendPacket11 0x282⟩,
      ⟨3, 5, extendPacket11 0x282⟩,
      ⟨3, 7, extendPacket11 0xa0a⟩,
      ⟨4, 7, extendPacket11 0x2588⟩,
      ⟨5, 7, extendPacket11 0x2588⟩]⟩,
    ⟨16, [
      ⟨extendPacket11 0x6, extendPacket11 0xb6, extendPacket11 0x1e00⟩,
      ⟨extendPacket11 0x8, extendPacket11 0xc8, extendPacket11 0x1e00⟩], [
      ⟨0, 2, extendPacket11 0x2d00⟩,
      ⟨0, 3, extendPacket11 0x4d32⟩,
      ⟨0, 4, extendPacket11 0x45ba⟩,
      ⟨0, 7, extendPacket11 0x6032⟩,
      ⟨1, 2, extendPacket11 0x3480⟩,
      ⟨1, 3, extendPacket11 0xa39⟩,
      ⟨1, 4, extendPacket11 0x2b1⟩,
      ⟨1, 7, extendPacket11 0x2739⟩,
      ⟨2, 3, extendPacket11 0x7b03⟩,
      ⟨2, 4, extendPacket11 0x7981⟩,
      ⟨2, 5, extendPacket11 0x3480⟩,
      ⟨2, 6, extendPacket11 0x3480⟩,
      ⟨2, 7, extendPacket11 0x5481⟩,
      ⟨3, 5, extendPacket11 0xa0a⟩,
      ⟨3, 6, extendPacket11 0xa0a⟩,
      ⟨3, 7, extendPacket11 0x270a⟩,
      ⟨4, 7, extendPacket11 0x2588⟩,
      ⟨5, 7, extendPacket11 0x2588⟩,
      ⟨6, 7, extendPacket11 0x3480⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1888
