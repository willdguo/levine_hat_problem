import Levine.ChartWalshData.SignedPivot4_855Parts.Part040

namespace Levine.ChartWalshPrice.SignedPivot4_855

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket6 := widen 8 1 0

def packet6 : Section.Packet :=
  ⟨1, masks 8 1 [0x390033], 7, ![
    ⟨extendPacket6 0xb20051, extendPacket6 0xa025461⟩,
    ⟨extendPacket6 0x840084, extendPacket6 0x14481448⟩,
    ⟨extendPacket6 0x3900c8, extendPacket6 0x2a811280⟩,
    ⟨extendPacket6 0xd80012, extendPacket6 0x12846662⟩,
    ⟨extendPacket6 0xe800b0, extendPacket6 0x12d06c64⟩,
    ⟨extendPacket6 0x680080, extendPacket6 0x7ee06c30⟩,
    ⟨extendPacket6 0xc000c0, extendPacket6 0x6d006d00⟩], [
    ⟨16, [
      ⟨extendPacket6 0x390029, extendPacket6 0x40015, extendPacket6 0x2a800285⟩,
      ⟨extendPacket6 0xf0019, extendPacket6 0x70025, extendPacket6 0x34800891⟩,
      ⟨extendPacket6 0x6a0016, extendPacket6 0x9002a, extendPacket6 0x18061e00⟩,
      ⟨extendPacket6 0x6c00b4, extendPacket6 0x120032, extendPacket6 0x6181414⟩,
      ⟨extendPacket6 0x60029, extendPacket6 0x1b0015, extendPacket6 0x1e0000⟩], [
      ⟨0, 1, extendPacket6 0x71f0000⟩,
      ⟨0, 2, extendPacket6 0x2a800000⟩,
      ⟨0, 3, extendPacket6 0x26bc⟩,
      ⟨0, 4, extendPacket6 0x2372d1d⟩,
      ⟨0, 5, extendPacket6 0x37⟩,
      ⟨1, 2, extendPacket6 0x34800000⟩,
      ⟨1, 3, extendPacket6 0xcd02b5⟩,
      ⟨1, 4, extendPacket6 0x15a10914⟩,
      ⟨1, 5, extendPacket6 0x37⟩,
      ⟨2, 3, extendPacket6 0x123c⟩,
      ⟨2, 4, extendPacket6 0x199d⟩,
      ⟨2, 5, extendPacket6 0x2b5⟩,
      ⟨3, 4, extendPacket6 0x103c0ba1⟩,
      ⟨3, 5, extendPacket6 0x95b0000⟩,
      ⟨4, 5, extendPacket6 0x37⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0xb4004c, extendPacket6 0x1a0006, extendPacket6 0x141404c8⟩,
      ⟨extendPacket6 0xd001d, extendPacket6 0x2e0007, extendPacket6 0x408c02a8⟩,
      ⟨extendPacket6 0x40012, extendPacket6 0x320008, extendPacket6 0x18180660⟩,
      ⟨extendPacket6 0xc0004c, extendPacket6 0x400006, extendPacket6 0x2d000000⟩,
      ⟨extendPacket6 0x18004c, extendPacket6 0x480006, extendPacket6 0x61800000⟩], [
      ⟨0, 1, extendPacket6 0xe4415ee⟩,
      ⟨0, 2, extendPacket6 0x1596⟩,
      ⟨0, 3, extendPacket6 0x176c⟩,
      ⟨0, 4, extendPacket6 0xb6c0000⟩,
      ⟨0, 5, extendPacket6 0xb140000⟩,
      ⟨0, 6, extendPacket6 0xe3c0000⟩,
      ⟨1, 2, extendPacket6 0x2fa1244⟩,
      ⟨1, 3, extendPacket6 0x780000⟩,
      ⟨1, 4, extendPacket6 0xcd0000⟩,
      ⟨1, 5, extendPacket6 0x44c50000⟩,
      ⟨2, 3, extendPacket6 0x2194123c⟩,
      ⟨2, 4, extendPacket6 0x2820000⟩,
      ⟨2, 5, extendPacket6 0x43da0000⟩,
      ⟨2, 6, extendPacket6 0x2820000⟩,
      ⟨3, 4, extendPacket6 0xb50000⟩,
      ⟨3, 5, extendPacket6 0x10440000⟩,
      ⟨3, 6, extendPacket6 0x5280000⟩,
      ⟨4, 5, extendPacket6 0x5500000⟩,
      ⟨5, 6, extendPacket6 0x44080000⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x21000b, extendPacket6 0x4c002d, extendPacket6 0x55000483⟩,
      ⟨extendPacket6 0x28002d, extendPacket6 0x500037, extendPacket6 0x7800285⟩,
      ⟨extendPacket6 0x1e0022, extendPacket6 0x530038, extendPacket6 0x40920606⟩,
      ⟨extendPacket6 0x11000b, extendPacket6 0x54002d, extendPacket6 0x11110000⟩,
      ⟨extendPacket6 0x27000b, extendPacket6 0x57002d, extendPacket6 0x3030000⟩], [
      ⟨0, 1, extendPacket6 0x1e000037⟩,
      ⟨0, 2, extendPacket6 0x2370528⟩,
      ⟨0, 3, extendPacket6 0x108923a3⟩,
      ⟨0, 4, extendPacket6 0x7834b7⟩,
      ⟨0, 5, extendPacket6 0x41580000⟩,
      ⟨0, 6, extendPacket6 0x5280000⟩,
      ⟨1, 2, extendPacket6 0xb50282⟩,
      ⟨1, 3, extendPacket6 0x10f10000⟩,
      ⟨1, 4, extendPacket6 0x15140037⟩,
      ⟨1, 5, extendPacket6 0x41950000⟩,
      ⟨1, 6, extendPacket6 0x9230000⟩,
      ⟨2, 3, extendPacket6 0x282⟩,
      ⟨2, 4, extendPacket6 0x7810be⟩,
      ⟨2, 5, extendPacket6 0x41580000⟩,
      ⟨2, 6, extendPacket6 0x5280000⟩,
      ⟨3, 4, extendPacket6 0x37⟩,
      ⟨3, 5, extendPacket6 0x41580000⟩,
      ⟨3, 6, extendPacket6 0x5280000⟩,
      ⟨4, 5, extendPacket6 0x44080000⟩,
      ⟨4, 6, extendPacket6 0x5280000⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0xb0043, extendPacket6 0x350009, extendPacket6 0x48033003⟩,
      ⟨extendPacket6 0x2e000f, extendPacket6 0x4b000f, extendPacket6 0x410a3003⟩,
      ⟨extendPacket6 0x170043, extendPacket6 0x4f0009, extendPacket6 0x9090000⟩], [
      ⟨0, 1, extendPacket6 0x7670037⟩,
      ⟨0, 2, extendPacket6 0x282004f⟩,
      ⟨0, 3, extendPacket6 0x2820000⟩,
      ⟨0, 4, extendPacket6 0x9230000⟩,
      ⟨0, 5, extendPacket6 0x95b0000⟩,
      ⟨0, 6, extendPacket6 0xc0b0000⟩,
      ⟨1, 2, extendPacket6 0x175b1244⟩,
      ⟨1, 3, extendPacket6 0x23a3⟩,
      ⟨1, 4, extendPacket6 0x15a10000⟩,
      ⟨1, 5, extendPacket6 0x54810000⟩,
      ⟨1, 6, extendPacket6 0x1c370000⟩,
      ⟨2, 3, extendPacket6 0x120b2116⟩,
      ⟨2, 4, extendPacket6 0xcd0000⟩,
      ⟨2, 5, extendPacket6 0x41950000⟩,
      ⟨2, 6, extendPacket6 0x59d0000⟩,
      ⟨3, 4, extendPacket6 0x10890000⟩,
      ⟨3, 5, extendPacket6 0x588a0000⟩,
      ⟨3, 6, extendPacket6 0x10890000⟩,
      ⟨4, 5, extendPacket6 0x44080000⟩,
      ⟨5, 6, extendPacket6 0x44080000⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x90026, extendPacket6 0x1c001a, extendPacket6 0x22441806⟩,
      ⟨extendPacket6 0x2006a, extendPacket6 0x29001c, extendPacket6 0x22441806⟩], [
      ⟨0, 1, extendPacket6 0x10440000⟩,
      ⟨0, 2, extendPacket6 0x21940078⟩,
      ⟨0, 3, extendPacket6 0x1b9d0000⟩,
      ⟨1, 2, extendPacket6 0x1244⟩,
      ⟨1, 3, extendPacket6 0x282⟩,
      ⟨1, 4, extendPacket6 0x10440914⟩,
      ⟨1, 5, extendPacket6 0x10440000⟩,
      ⟨2, 3, extendPacket6 0xb140037⟩,
      ⟨2, 4, extendPacket6 0x236e0914⟩,
      ⟨2, 5, extendPacket6 0x23160000⟩,
      ⟨3, 4, extendPacket6 0x10440000⟩,
      ⟨3, 5, extendPacket6 0x10440000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_855
