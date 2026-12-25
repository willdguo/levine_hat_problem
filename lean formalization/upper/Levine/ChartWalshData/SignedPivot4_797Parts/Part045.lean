import Levine.ChartWalshData.SignedPivot4_797Parts.Part044

namespace Levine.ChartWalshPrice.SignedPivot4_797

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket7 := widen 8 1 0

def packet7 : Section.Packet :=
  ⟨1, masks 8 1 [0x4c0048], 7, ![
    ⟨extendPacket7 0xb100b1, extendPacket7 0x11011101⟩,
    ⟨extendPacket7 0x7a007a, extendPacket7 0x18821882⟩,
    ⟨extendPacket7 0x4400cc, extendPacket7 0x794842c8⟩,
    ⟨extendPacket7 0x100010, extendPacket7 0x40004⟩,
    ⟨extendPacket7 0x200020, extendPacket7 0x500050⟩,
    ⟨extendPacket7 0xe800e8, extendPacket7 0x3ae03ae0⟩,
    ⟨extendPacket7 0x800080, extendPacket7 0x44004400⟩], [
    ⟨16, [
      ⟨extendPacket7 0x910007, extendPacket7 0x110007, extendPacket7 0x11110a0a⟩,
      ⟨extendPacket7 0x820081, extendPacket7 0x2a0019, extendPacket7 0x660055⟩,
      ⟨extendPacket7 0xd0086, extendPacket7 0x2d001e, extendPacket7 0x2a81806⟩,
      ⟨extendPacket7 0x130092, extendPacket7 0x3b0022, extendPacket7 0x3302222⟩,
      ⟨extendPacket7 0x2d0023, extendPacket7 0x3d0023, extendPacket7 0x2d3003⟩,
      ⟨extendPacket7 0x310082, extendPacket7 0x41002a, extendPacket7 0x55000066⟩,
      ⟨extendPacket7 0x210085, extendPacket7 0x49002d, extendPacket7 0x505002d⟩,
      ⟨extendPacket7 0x110003, extendPacket7 0x510033, extendPacket7 0x41410033⟩,
      ⟨extendPacket7 0x8e0007, extendPacket7 0x5e0007, extendPacket7 0x1860000⟩], [
      ⟨0, 1, extendPacket7 0x8880822⟩,
      ⟨0, 2, extendPacket7 0x9231273⟩,
      ⟨0, 4, extendPacket7 0x102b0000⟩,
      ⟨0, 5, extendPacket7 0x1713003⟩,
      ⟨0, 6, extendPacket7 0x11220000⟩,
      ⟨1, 2, extendPacket7 0xa20078⟩,
      ⟨1, 3, extendPacket7 0x1801⟩,
      ⟨1, 4, extendPacket7 0xda1879⟩,
      ⟨1, 5, extendPacket7 0x2820078⟩,
      ⟨1, 6, extendPacket7 0xa20000⟩,
      ⟨2, 3, extendPacket7 0x45010078⟩,
      ⟨2, 4, extendPacket7 0x44080000⟩,
      ⟨2, 5, extendPacket7 0x2820228⟩,
      ⟨2, 6, extendPacket7 0x1710000⟩,
      ⟨3, 4, extendPacket7 0x780078⟩,
      ⟨3, 6, extendPacket7 0x44080000⟩,
      ⟨4, 5, extendPacket7 0x2580078⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x2e0027, extendPacket7 0xe0017, extendPacket7 0x61800303⟩,
      ⟨extendPacket7 0x1e0024, extendPacket7 0x160024, extendPacket7 0x40925028⟩,
      ⟨extendPacket7 0x920014, extendPacket7 0x22003c, extendPacket7 0x22220078⟩,
      ⟨extendPacket7 0x230031, extendPacket7 0x230041, extendPacket7 0x3035500⟩,
      ⟨extendPacket7 0x30087, extendPacket7 0x330047, extendPacket7 0x33004b⟩,
      ⟨extendPacket7 0x2e006c, extendPacket7 0xe0054, extendPacket7 0x618⟩], [
      ⟨0, 1, extendPacket7 0x1188⟩,
      ⟨0, 2, extendPacket7 0x112213d8⟩,
      ⟨0, 3, extendPacket7 0x11220000⟩,
      ⟨0, 4, extendPacket7 0x10530101⟩,
      ⟨0, 5, extendPacket7 0x137a0000⟩,
      ⟨0, 6, extendPacket7 0x4509⟩,
      ⟨1, 2, extendPacket7 0x10530ad8⟩,
      ⟨1, 3, extendPacket7 0x10890000⟩,
      ⟨1, 4, extendPacket7 0x108900aa⟩,
      ⟨1, 5, extendPacket7 0x10531089⟩,
      ⟨1, 6, extendPacket7 0x1023⟩,
      ⟨2, 3, extendPacket7 0x64200078⟩,
      ⟨2, 4, extendPacket7 0x447044a2⟩,
      ⟨2, 5, extendPacket7 0x20504c80⟩,
      ⟨2, 6, extendPacket7 0x4620⟩,
      ⟨3, 4, extendPacket7 0x78⟩,
      ⟨3, 5, extendPacket7 0x78⟩,
      ⟨4, 5, extendPacket7 0x780078⟩,
      ⟨4, 6, extendPacket7 0x4470⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0xb20021, extendPacket7 0x320049, extendPacket7 0x22225500⟩,
      ⟨extendPacket7 0xf0026, extendPacket7 0x47004e, extendPacket7 0x30030a0a⟩,
      ⟨extendPacket7 0x10011, extendPacket7 0x590051, extendPacket7 0x50505050⟩,
      ⟨extendPacket7 0x120012, extendPacket7 0x620062, extendPacket7 0x42420660⟩,
      ⟨extendPacket7 0x830015, extendPacket7 0x730065, extendPacket7 0x330909⟩,
      ⟨extendPacket7 0xb20083, extendPacket7 0x320073, extendPacket7 0x33⟩], [
      ⟨0, 1, extendPacket7 0x18ab⟩,
      ⟨0, 2, extendPacket7 0x747345db⟩,
      ⟨0, 3, extendPacket7 0x11221122⟩,
      ⟨0, 4, extendPacket7 0x102b1023⟩,
      ⟨0, 5, extendPacket7 0x102b1122⟩,
      ⟨0, 6, extendPacket7 0x11224408⟩,
      ⟨1, 2, extendPacket7 0x44d244da⟩,
      ⟨1, 3, extendPacket7 0x822⟩,
      ⟨1, 4, extendPacket7 0x7800d2⟩,
      ⟨1, 5, extendPacket7 0x105318d3⟩,
      ⟨1, 6, extendPacket7 0x102b4408⟩,
      ⟨2, 3, extendPacket7 0x45010228⟩,
      ⟨2, 4, extendPacket7 0x642044a2⟩,
      ⟨2, 5, extendPacket7 0x6482468a⟩,
      ⟨2, 6, extendPacket7 0x21210000⟩,
      ⟨3, 4, extendPacket7 0x780000⟩,
      ⟨3, 6, extendPacket7 0x4408⟩,
      ⟨4, 5, extendPacket7 0x2580078⟩,
      ⟨5, 6, extendPacket7 0x2204408⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x8f00b2, extendPacket7 0x70032, extendPacket7 0x20c12222⟩,
      ⟨extendPacket7 0xe0016, extendPacket7 0x1e0056, extendPacket7 0x60181212⟩,
      ⟨extendPacket7 0x1d0001, extendPacket7 0x250059, extendPacket7 0x40a14141⟩,
      ⟨extendPacket7 0x8c0002, extendPacket7 0x34006a, extendPacket7 0x786060⟩,
      ⟨extendPacket7 0x8f0005, extendPacket7 0x7006d, extendPacket7 0x909⟩,
      ⟨extendPacket7 0x8f0084, extendPacket7 0x70074, extendPacket7 0x1818⟩], [
      ⟨0, 1, extendPacket7 0x18010888⟩,
      ⟨0, 2, extendPacket7 0x6c7245db⟩,
      ⟨0, 4, extendPacket7 0x101⟩,
      ⟨0, 5, extendPacket7 0x102b0101⟩,
      ⟨1, 2, extendPacket7 0x44084c52⟩,
      ⟨1, 3, extendPacket7 0x888⟩,
      ⟨1, 4, extendPacket7 0x7808f0⟩,
      ⟨1, 5, extendPacket7 0x1089105b⟩,
      ⟨1, 6, extendPacket7 0xaa⟩,
      ⟨2, 3, extendPacket7 0x645800aa⟩,
      ⟨2, 4, extendPacket7 0x64204408⟩,
      ⟨2, 5, extendPacket7 0x44084e02⟩,
      ⟨2, 6, extendPacket7 0x282⟩,
      ⟨3, 4, extendPacket7 0x780000⟩,
      ⟨3, 5, extendPacket7 0x2020⟩,
      ⟨4, 5, extendPacket7 0x7820f2⟩,
      ⟨5, 6, extendPacket7 0x2020⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x810017, extendPacket7 0x19000f, extendPacket7 0x11110942⟩,
      ⟨extendPacket7 0x1f0091, extendPacket7 0x4f0011, extendPacket7 0x10891111⟩,
      ⟨extendPacket7 0xc0004, extendPacket7 0x740034, extendPacket7 0x1981860⟩,
      ⟨extendPacket7 0x810013, extendPacket7 0x19003b, extendPacket7 0x33⟩], [
      ⟨0, 1, extendPacket7 0x10890989⟩,
      ⟨0, 2, extendPacket7 0x10911f0⟩,
      ⟨0, 3, extendPacket7 0x11220101⟩,
      ⟨0, 4, extendPacket7 0x10531122⟩,
      ⟨0, 5, extendPacket7 0x115a1023⟩,
      ⟨0, 6, extendPacket7 0x102b0000⟩,
      ⟨1, 2, extendPacket7 0x10890822⟩,
      ⟨1, 3, extendPacket7 0x10890888⟩,
      ⟨1, 4, extendPacket7 0x18d3⟩,
      ⟨1, 5, extendPacket7 0x10890822⟩,
      ⟨2, 3, extendPacket7 0x7800d2⟩,
      ⟨2, 4, extendPacket7 0x780000⟩,
      ⟨2, 5, extendPacket7 0xda0822⟩,
      ⟨2, 6, extendPacket7 0x1710000⟩,
      ⟨3, 4, extendPacket7 0x780078⟩,
      ⟨3, 5, extendPacket7 0x78⟩,
      ⟨4, 5, extendPacket7 0xda00d2⟩,
      ⟨4, 6, extendPacket7 0x780000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_797
