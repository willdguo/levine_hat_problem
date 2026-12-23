import Levine.ChartWalshData.SignedPivot3_1289Parts.Part035

namespace Levine.ChartWalshPrice.SignedPivot3_1289

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket5 := widen 7 1 0

def packet5 : Section.Packet :=
  ⟨1, masks 7 1 [0x4f0013], 6, ![
    ⟨extendPacket5 0x510011, extendPacket5 0x7b015501⟩,
    ⟨extendPacket5 0x620004, extendPacket5 0x49427878⟩,
    ⟨extendPacket5 0x740048, extendPacket5 0x57085180⟩,
    ⟨extendPacket5 0x200052, extendPacket5 0x1244832⟩,
    ⟨extendPacket5 0x300020, extendPacket5 0x1700124⟩,
    ⟨extendPacket5 0x480040, extendPacket5 0x51802e00⟩], [
    ⟨16, [
      ⟨extendPacket5 0x50004, extendPacket5 0xd0002, extendPacket5 0x28050078⟩,
      ⟨extendPacket5 0x3000b, extendPacket5 0x13000d, extendPacket5 0x30030033⟩,
      ⟨extendPacket5 0x6000f, extendPacket5 0x1e000f, extendPacket5 0x1806004b⟩], [
      ⟨0, 1, extendPacket5 0x2a0b40ed⟩,
      ⟨0, 2, extendPacket5 0x31170000⟩,
      ⟨0, 3, extendPacket5 0x38bf5018⟩,
      ⟨0, 4, extendPacket5 0x29a90000⟩,
      ⟨1, 2, extendPacket5 0x396007c⟩,
      ⟨1, 3, extendPacket5 0x9ce507e⟩,
      ⟨3, 4, extendPacket5 0x1cd0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x62000c, extendPacket5 0x20026, extendPacket5 0x9420078⟩,
      ⟨extendPacket5 0x2a0003, extendPacket5 0x220029, extendPacket5 0x10c20033⟩,
      ⟨extendPacket5 0xa0007, extendPacket5 0x2a002b, extendPacket5 0x1980004b⟩], [
      ⟨0, 1, extendPacket5 0x114440ed⟩,
      ⟨0, 3, extendPacket5 0x9a85018⟩,
      ⟨0, 4, extendPacket5 0x660000⟩,
      ⟨1, 2, extendPacket5 0x7c⟩,
      ⟨1, 3, extendPacket5 0x507e⟩,
      ⟨1, 5, extendPacket5 0x19470000⟩,
      ⟨3, 5, extendPacket5 0x10890000⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0xf0011, extendPacket5 0x270001, extendPacket5 0x4c85500⟩,
      ⟨extendPacket5 0xc0008, extendPacket5 0x340024, extendPacket5 0x4c85500⟩], [
      ⟨0, 1, extendPacket5 0x1b06⟩,
      ⟨0, 2, extendPacket5 0x408410e⟩,
      ⟨0, 3, extendPacket5 0x11220000⟩,
      ⟨0, 4, extendPacket5 0x660000⟩,
      ⟨0, 5, extendPacket5 0x99c5d8c⟩,
      ⟨1, 2, extendPacket5 0x4081b06⟩,
      ⟨1, 4, extendPacket5 0x1cd0000⟩,
      ⟨1, 5, extendPacket5 0x99c0000⟩,
      ⟨2, 4, extendPacket5 0x4080000⟩,
      ⟨2, 5, extendPacket5 0xc0b⟩,
      ⟨3, 5, extendPacket5 0x11220000⟩,
      ⟨4, 5, extendPacket5 0x1ab0000⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x25004c, extendPacket5 0x50006, extendPacket5 0x24090078⟩,
      ⟨extendPacket5 0x510043, extendPacket5 0x10009, extendPacket5 0x4b000033⟩,
      ⟨extendPacket5 0x330047, extendPacket5 0x3000b, extendPacket5 0x3003004b⟩,
      ⟨extendPacket5 0x74004c, extendPacket5 0x40006, extendPacket5 0x55000000⟩,
      ⟨extendPacket5 0x16004c, extendPacket5 0x60006, extendPacket5 0xa0a0000⟩], [
      ⟨0, 1, extendPacket5 0x388b40ed⟩,
      ⟨0, 2, extendPacket5 0x779d0000⟩,
      ⟨0, 3, extendPacket5 0x5018⟩,
      ⟨1, 2, extendPacket5 0xa0a007c⟩,
      ⟨1, 3, extendPacket5 0x507e⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x420015, extendPacket5 0xa0003, extendPacket5 0x662828⟩,
      ⟨extendPacket5 0x36001a, extendPacket5 0xe000c, extendPacket5 0x180608a2⟩,
      ⟨extendPacket5 0x61001e, extendPacket5 0x11000e, extendPacket5 0x3030208a⟩,
      ⟨extendPacket5 0x440015, extendPacket5 0x140003, extendPacket5 0x780000⟩,
      ⟨extendPacket5 0x150015, extendPacket5 0x150003, extendPacket5 0x28280000⟩], [
      ⟨0, 1, extendPacket5 0x18d86938⟩,
      ⟨0, 2, extendPacket5 0x30880000⟩,
      ⟨0, 3, extendPacket5 0x188a5018⟩,
      ⟨0, 4, extendPacket5 0x18d80000⟩,
      ⟨1, 2, extendPacket5 0x5229a9⟩,
      ⟨1, 3, extendPacket5 0x1f9782e⟩,
      ⟨1, 4, extendPacket5 0x1cd0000⟩,
      ⟨2, 3, extendPacket5 0x340000⟩,
      ⟨2, 4, extendPacket5 0x340000⟩,
      ⟨3, 4, extendPacket5 0x1ab0000⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x520079, extendPacket5 0x120015, extendPacket5 0x48300505⟩,
      ⟨extendPacket5 0x68007d, extendPacket5 0x280017, extendPacket5 0x10a41111⟩,
      ⟨extendPacket5 0x90063, extendPacket5 0x390019, extendPacket5 0x8911414⟩,
      ⟨extendPacket5 0x710079, extendPacket5 0x90015, extendPacket5 0x50050000⟩], [
      ⟨0, 1, extendPacket5 0x59cc0185⟩,
      ⟨0, 3, extendPacket5 0x41141688⟩,
      ⟨0, 4, extendPacket5 0x40d90000⟩,
      ⟨0, 5, extendPacket5 0x10890000⟩,
      ⟨1, 2, extendPacket5 0x1b32⟩,
      ⟨1, 3, extendPacket5 0x8510034⟩,
      ⟨1, 4, extendPacket5 0x3401b1⟩,
      ⟨1, 5, extendPacket5 0x19150000⟩,
      ⟨2, 4, extendPacket5 0x2e⟩,
      ⟨2, 5, extendPacket5 0xc0b⟩,
      ⟨3, 4, extendPacket5 0x1f90034⟩,
      ⟨3, 5, extendPacket5 0x340000⟩,
      ⟨4, 5, extendPacket5 0x19f0000⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x13005d, extendPacket5 0xb0007, extendPacket5 0x22221860⟩,
      ⟨extendPacket5 0x540076, extendPacket5 0xc001a, extendPacket5 0x42240066⟩,
      ⟨extendPacket5 0x67003a, extendPacket5 0xf001c, extendPacket5 0x60061806⟩], [
      ⟨0, 1, extendPacket5 0x42d05a74⟩,
      ⟨0, 2, extendPacket5 0x2b940000⟩,
      ⟨0, 3, extendPacket5 0x3965018⟩,
      ⟨0, 4, extendPacket5 0x660000⟩,
      ⟨1, 2, extendPacket5 0x8030052⟩,
      ⟨1, 3, extendPacket5 0x344ae7⟩,
      ⟨1, 4, extendPacket5 0x1ae5⟩,
      ⟨2, 3, extendPacket5 0x3a2001a⟩,
      ⟨2, 4, extendPacket5 0x2e⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1289
