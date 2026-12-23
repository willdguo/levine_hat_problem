import Levine.ChartWalshData.SignedPivot4_5330Parts.Part013

namespace Levine.ChartWalshPrice.SignedPivot4_5330

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 1 0

def packet1 : Section.Packet :=
  ⟨1, masks 8 1 [0x3600c6], 7, ![
    ⟨extendPacket1 0xb10011, extendPacket1 0x1c015541⟩,
    ⟨extendPacket1 0xe20042, extendPacket1 0x39227062⟩,
    ⟨extendPacket1 0xc800c8, extendPacket1 0x21802180⟩,
    ⟨extendPacket1 0x800020, extendPacket1 0x48040144⟩,
    ⟨extendPacket1 0x300030, extendPacket1 0x1500150⟩,
    ⟨extendPacket1 0x940094, extendPacket1 0x30683068⟩,
    ⟨extendPacket1 0xc000c0, extendPacket1 0x5e005e00⟩], [
    ⟨16, [
      ⟨extendPacket1 0x2a0011, extendPacket1 0x60001, extendPacket1 0x8a21441⟩,
      ⟨extendPacket1 0x9b0031, extendPacket1 0x70009, extendPacket1 0x4835005⟩,
      ⟨extendPacket1 0x810021, extendPacket1 0x110011, extendPacket1 0x14414411⟩,
      ⟨extendPacket1 0x940001, extendPacket1 0x200019, extendPacket1 0x30480055⟩,
      ⟨extendPacket1 0x140011, extendPacket1 0x280001, extendPacket1 0x28280000⟩], [
      ⟨0, 1, extendPacket1 0x120b0000⟩,
      ⟨0, 2, extendPacket1 0x7930000⟩,
      ⟨0, 3, extendPacket1 0x5008⟩,
      ⟨0, 4, extendPacket1 0x1fc74402⟩,
      ⟨1, 2, extendPacket1 0xa2d0000⟩,
      ⟨1, 3, extendPacket1 0x68890000⟩,
      ⟨1, 4, extendPacket1 0xa2d0000⟩,
      ⟨1, 5, extendPacket1 0x19b40000⟩,
      ⟨1, 6, extendPacket1 0x44050000⟩,
      ⟨3, 4, extendPacket1 0x5f⟩,
      ⟨3, 5, extendPacket1 0x2a0000⟩,
      ⟨4, 5, extendPacket1 0x1e00000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x31008a, extendPacket1 0x90006, extendPacket1 0x50051122⟩,
      ⟨extendPacket1 0x1b0094, extendPacket1 0xf0020, extendPacket1 0x44223048⟩,
      ⟨extendPacket1 0x10085, extendPacket1 0x190021, extendPacket1 0x5052121⟩,
      ⟨extendPacket1 0x8f000f, extendPacket1 0x2f0027, extendPacket1 0x3003004b⟩,
      ⟨extendPacket1 0x13008a, extendPacket1 0x4b0006, extendPacket1 0x21210000⟩], [
      ⟨0, 1, extendPacket1 0x13eb⟩,
      ⟨0, 2, extendPacket1 0x1e0d334b⟩,
      ⟨0, 3, extendPacket1 0x5a080000⟩,
      ⟨0, 4, extendPacket1 0x6010000⟩,
      ⟨0, 5, extendPacket1 0xa07139e⟩,
      ⟨0, 6, extendPacket1 0x48030000⟩,
      ⟨1, 2, extendPacket1 0x21180000⟩,
      ⟨1, 3, extendPacket1 0x5a080000⟩,
      ⟨1, 4, extendPacket1 0x2a8d0000⟩,
      ⟨1, 5, extendPacket1 0x3886002a⟩,
      ⟨1, 6, extendPacket1 0x2d340000⟩,
      ⟨2, 3, extendPacket1 0x48030000⟩,
      ⟨2, 4, extendPacket1 0x21400000⟩,
      ⟨2, 5, extendPacket1 0x72002a⟩,
      ⟨3, 4, extendPacket1 0xa070000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x1a008b, extendPacket1 0x16001f, extendPacket1 0x11220033⟩,
      ⟨extendPacket1 0xf0084, extendPacket1 0x270038, extendPacket1 0x30030078⟩,
      ⟨extendPacket1 0x15001f, extendPacket1 0x31003f, extendPacket1 0x2121004b⟩], [
      ⟨0, 1, extendPacket1 0x13b301e0⟩,
      ⟨0, 2, extendPacket1 0xa070000⟩,
      ⟨0, 4, extendPacket1 0x120b1254⟩,
      ⟨0, 5, extendPacket1 0x5f⟩,
      ⟨1, 2, extendPacket1 0x2b350000⟩,
      ⟨1, 4, extendPacket1 0x208a13b4⟩,
      ⟨1, 5, extendPacket1 0x13b3002a⟩,
      ⟨2, 4, extendPacket1 0x5f⟩,
      ⟨2, 5, extendPacket1 0x2a⟩,
      ⟨4, 5, extendPacket1 0x75⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5330
