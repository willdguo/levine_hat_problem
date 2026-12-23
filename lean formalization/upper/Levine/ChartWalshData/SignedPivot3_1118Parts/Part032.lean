import Levine.ChartWalshData.SignedPivot3_1118Parts.Part031

namespace Levine.ChartWalshPrice.SignedPivot3_1118

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 7 1 0

def packet4 : Section.Packet :=
  ⟨1, masks 7 1 [0x370074], 6, ![
    ⟨extendPacket4 0x610061, extendPacket4 0x52015201⟩,
    ⟨extendPacket4 0x520052, extendPacket4 0x60426042⟩,
    ⟨extendPacket4 0x80008, extendPacket4 0x7f807f80⟩,
    ⟨extendPacket4 0x140050, extendPacket4 0x784c0624⟩,
    ⟨extendPacket4 0x400030, extendPacket4 0x6100170⟩,
    ⟨extendPacket4 0x700044, extendPacket4 0x7607e68⟩], [
    ⟨16, [
      ⟨extendPacket4 0x460008, extendPacket4 0xa0004, extendPacket4 0x18066600⟩,
      ⟨extendPacket4 0x700002, extendPacket4 0x20000a, extendPacket4 0x6602442⟩,
      ⟨extendPacket4 0x110016, extendPacket4 0x210022, extendPacket4 0x14410a0a⟩,
      ⟨extendPacket4 0x190014, extendPacket4 0x250028, extendPacket4 0x2a804848⟩,
      ⟨extendPacket4 0x2a0008, extendPacket4 0x260004, extendPacket4 0x8a20000⟩,
      ⟨extendPacket4 0x50008, extendPacket4 0x290004, extendPacket4 0x28050000⟩], [
      ⟨0, 1, extendPacket4 0x5064628c⟩,
      ⟨0, 2, extendPacket4 0x4b02406⟩,
      ⟨0, 3, extendPacket4 0x52d51688⟩,
      ⟨0, 5, extendPacket4 0x12524206⟩,
      ⟨1, 2, extendPacket4 0x20866c05⟩,
      ⟨1, 3, extendPacket4 0x6067605b⟩,
      ⟨1, 5, extendPacket4 0x66005a⟩,
      ⟨2, 3, extendPacket4 0x3111e00⟩,
      ⟨2, 5, extendPacket4 0xa350000⟩,
      ⟨3, 5, extendPacket4 0x1c6005a⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x8000a, extendPacket4 0x4000e, extendPacket4 0x34800942⟩,
      ⟨extendPacket4 0x1c001e, extendPacket4 0xc0026, extendPacket4 0x4c8208a⟩,
      ⟨extendPacket4 0x1a001c, extendPacket4 0x16002c, extendPacket4 0x10c204c8⟩,
      ⟨extendPacket4 0xe0015, extendPacket4 0x1e0031, extendPacket4 0x208a2d00⟩], [
      ⟨0, 1, extendPacket4 0x5064628c⟩,
      ⟨0, 2, extendPacket4 0x4b1e⟩,
      ⟨0, 3, extendPacket4 0x42501688⟩,
      ⟨0, 4, extendPacket4 0x50024206⟩,
      ⟨1, 2, extendPacket4 0x6b94⟩,
      ⟨1, 3, extendPacket4 0x606b005a⟩,
      ⟨1, 4, extendPacket4 0x60016001⟩,
      ⟨1, 5, extendPacket4 0x5a⟩,
      ⟨2, 3, extendPacket4 0x6011f90⟩,
      ⟨2, 4, extendPacket4 0xf25⟩,
      ⟨2, 5, extendPacket4 0x924⟩,
      ⟨3, 4, extendPacket4 0x6a0000⟩,
      ⟨3, 5, extendPacket4 0x5a⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x140003, extendPacket4 0x80013, extendPacket4 0x48480033⟩,
      ⟨extendPacket4 0x12000b, extendPacket4 0x120017, extendPacket4 0x42420033⟩,
      ⟨extendPacket4 0x60003, extendPacket4 0x1a0013, extendPacket4 0xa0a0000⟩], [
      ⟨0, 1, extendPacket4 0x4250628c⟩,
      ⟨0, 2, extendPacket4 0x6001⟩,
      ⟨0, 3, extendPacket4 0x42500000⟩,
      ⟨0, 4, extendPacket4 0x50020000⟩,
      ⟨1, 2, extendPacket4 0xa354206⟩,
      ⟨1, 3, extendPacket4 0x6a0000⟩,
      ⟨2, 4, extendPacket4 0x1801003c⟩,
      ⟨3, 4, extendPacket4 0x6a0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0xd0001, extendPacket4 0x2d0019, extendPacket4 0x12210055⟩,
      ⟨extendPacket4 0x30009, extendPacket4 0x33001d, extendPacket4 0x12210055⟩], [
      ⟨0, 1, extendPacket4 0x52d5628c⟩,
      ⟨0, 2, extendPacket4 0x56036001⟩,
      ⟨0, 3, extendPacket4 0x10e30000⟩,
      ⟨0, 4, extendPacket4 0x56030000⟩,
      ⟨1, 2, extendPacket4 0x4141425c⟩,
      ⟨1, 4, extendPacket4 0x40e10000⟩,
      ⟨1, 5, extendPacket4 0x1a00000⟩,
      ⟨2, 3, extendPacket4 0x311003c⟩,
      ⟨2, 4, extendPacket4 0x3c⟩,
      ⟨2, 5, extendPacket4 0x660000⟩,
      ⟨3, 5, extendPacket4 0x1a00000⟩,
      ⟨4, 5, extendPacket4 0x660000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x17001d, extendPacket4 0x3b0035, extendPacket4 0x4b4209⟩,
      ⟨extendPacket4 0x1f0017, extendPacket4 0x3f003b, extendPacket4 0x4b4209⟩], [
      ⟨0, 1, extendPacket4 0x62b06001⟩,
      ⟨0, 2, extendPacket4 0x60016001⟩,
      ⟨0, 3, extendPacket4 0x1089⟩,
      ⟨1, 2, extendPacket4 0x42360000⟩,
      ⟨1, 3, extendPacket4 0x4260⟩,
      ⟨1, 5, extendPacket4 0x3c⟩,
      ⟨2, 3, extendPacket4 0x6a1238⟩,
      ⟨2, 5, extendPacket4 0x3c⟩,
      ⟨3, 5, extendPacket4 0x5a⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x69001f, extendPacket4 0x5003f, extendPacket4 0x2d003480⟩,
      ⟨extendPacket4 0x750069, extendPacket4 0x90005, extendPacket4 0x28052d00⟩,
      ⟨extendPacket4 0x7d005a, extendPacket4 0xd0006, extendPacket4 0x5051980⟩], [
      ⟨0, 1, extendPacket4 0x20e0628c⟩,
      ⟨0, 2, extendPacket4 0x60012992⟩,
      ⟨0, 3, extendPacket4 0x42505002⟩,
      ⟨0, 4, extendPacket4 0x5002⟩,
      ⟨0, 5, extendPacket4 0x5002⟩,
      ⟨1, 2, extendPacket4 0x60010f19⟩,
      ⟨1, 3, extendPacket4 0x60016001⟩,
      ⟨1, 4, extendPacket4 0x6001⟩,
      ⟨1, 5, extendPacket4 0x6001⟩,
      ⟨2, 3, extendPacket4 0xf2504b0⟩,
      ⟨2, 4, extendPacket4 0x48c⟩,
      ⟨2, 5, extendPacket4 0x4b0⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1118
