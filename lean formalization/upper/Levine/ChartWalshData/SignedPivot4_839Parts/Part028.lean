import Levine.ChartWalshData.SignedPivot4_839Parts.Part027

namespace Levine.ChartWalshPrice.SignedPivot4_839

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 8 1 0

def packet3 : Section.Packet :=
  ⟨1, masks 8 1 [0x670063], 7, ![
    ⟨extendPacket3 0x310031, extendPacket3 0x55015501⟩,
    ⟨extendPacket3 0xb20084, extendPacket3 0x6021848⟩,
    ⟨extendPacket3 0x80008, extendPacket3 0x7f807f80⟩,
    ⟨extendPacket3 0x100010, extendPacket3 0x40004⟩,
    ⟨extendPacket3 0x4400b2, extendPacket3 0x79480602⟩,
    ⟨extendPacket3 0x600060, extendPacket3 0x1600160⟩,
    ⟨extendPacket3 0xe000e0, extendPacket3 0x61506150⟩], [
    ⟨16, [
      ⟨extendPacket3 0x310021, extendPacket3 0x10009, extendPacket3 0x55000505⟩,
      ⟨extendPacket3 0x390029, extendPacket3 0x5000d, extendPacket3 0x2a800285⟩,
      ⟨extendPacket3 0x240026, extendPacket3 0x30001a, extendPacket3 0x78000606⟩,
      ⟨extendPacket3 0x27002e, extendPacket3 0x53001e, extendPacket3 0x3030186⟩,
      ⟨extendPacket3 0x2f0021, extendPacket3 0x570009, extendPacket3 0x4830000⟩], [
      ⟨0, 1, extendPacket3 0x7b80532⟩,
      ⟨0, 2, extendPacket3 0x2e1101b1⟩,
      ⟨0, 4, extendPacket3 0x501007b0⟩,
      ⟨0, 5, extendPacket3 0x50100000⟩,
      ⟨1, 2, extendPacket3 0x2820282⟩,
      ⟨1, 4, extendPacket3 0x6010000⟩,
      ⟨1, 6, extendPacket3 0x6010000⟩,
      ⟨2, 4, extendPacket3 0x29d10282⟩,
      ⟨2, 5, extendPacket3 0x28100000⟩,
      ⟨2, 6, extendPacket3 0x1c10000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x210008, extendPacket3 0x90004, extendPacket3 0x5051980⟩,
      ⟨extendPacket3 0x290025, extendPacket3 0xd006b, extendPacket3 0x2850909⟩,
      ⟨extendPacket3 0x2c002d, extendPacket3 0x34006f, extendPacket3 0x7801089⟩,
      ⟨extendPacket3 0x60008, extendPacket3 0x5a0004, extendPacket3 0x1e0000⟩,
      ⟨extendPacket3 0xe0008, extendPacket3 0x5e0004, extendPacket3 0x1e0000⟩], [
      ⟨0, 1, extendPacket3 0x7b819b0⟩,
      ⟨0, 2, extendPacket3 0x1b901b1⟩,
      ⟨1, 2, extendPacket3 0x53a0888⟩,
      ⟨1, 3, extendPacket3 0x6011801⟩,
      ⟨1, 4, extendPacket3 0x6010000⟩,
      ⟨1, 5, extendPacket3 0x6011801⟩,
      ⟨1, 6, extendPacket3 0x1801⟩,
      ⟨2, 3, extendPacket3 0x1b901b1⟩,
      ⟨2, 4, extendPacket3 0x1b90000⟩,
      ⟨2, 5, extendPacket3 0x1c101c9⟩,
      ⟨2, 6, extendPacket3 0x7801c9⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x80007, extendPacket3 0x40013, extendPacket3 0x1980004b⟩,
      ⟨extendPacket3 0x15000f, extendPacket3 0x310017, extendPacket3 0x909004b⟩,
      ⟨extendPacket3 0x1d0007, extendPacket3 0x350013, extendPacket3 0x10890000⟩], [
      ⟨0, 2, extendPacket3 0x1b90601⟩,
      ⟨0, 4, extendPacket3 0x19c007b0⟩,
      ⟨0, 5, extendPacket3 0x11480000⟩,
      ⟨1, 2, extendPacket3 0x78⟩,
      ⟨2, 4, extendPacket3 0x8880532⟩,
      ⟨2, 5, extendPacket3 0x8880000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x180017, extendPacket3 0xc001b, extendPacket3 0x1980004b⟩,
      ⟨extendPacket3 0x5001f, extendPacket3 0x39001f, extendPacket3 0x909004b⟩,
      ⟨extendPacket3 0xd0017, extendPacket3 0x3d001b, extendPacket3 0x10890000⟩], [
      ⟨0, 2, extendPacket3 0x1b90601⟩,
      ⟨0, 4, extendPacket3 0x19c007b0⟩,
      ⟨0, 5, extendPacket3 0x11480000⟩,
      ⟨1, 2, extendPacket3 0x78⟩,
      ⟨2, 4, extendPacket3 0x8880532⟩,
      ⟨2, 5, extendPacket3 0x8880000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_839
