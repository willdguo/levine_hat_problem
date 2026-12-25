import Levine.ChartWalshData.SignedPivot4_600Parts.Part030

namespace Levine.ChartWalshPrice.SignedPivot4_600

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 8 1 0

def packet4 : Section.Packet :=
  ⟨1, masks 8 1 [0x4b004d], 7, ![
    ⟨extendPacket4 0xb9007a, extendPacket4 0x48118a2⟩,
    ⟨extendPacket4 0x2400b9, extendPacket4 0x78280481⟩,
    ⟨extendPacket4 0xf200ac, extendPacket4 0x492229a8⟩,
    ⟨extendPacket4 0x100010, extendPacket4 0x40004⟩,
    ⟨extendPacket4 0xc800c8, extendPacket4 0x50905090⟩,
    ⟨extendPacket4 0xe800e8, extendPacket4 0x50c050c0⟩,
    ⟨extendPacket4 0x800080, extendPacket4 0x2e002e00⟩], [
    ⟨16, [
      ⟨extendPacket4 0x510071, extendPacket4 0x210012, extendPacket4 0x14414411⟩,
      ⟨extendPacket4 0x410064, extendPacket4 0x290014, extendPacket4 0x50056018⟩,
      ⟨extendPacket4 0x65000e, extendPacket4 0x2b001d, extendPacket4 0x2424208a⟩,
      ⟨extendPacket4 0xa004f, extendPacket4 0x2c0037, extendPacket4 0x660483⟩,
      ⟨extendPacket4 0x2e0071, extendPacket4 0x2e0012, extendPacket4 0x60060000⟩], [
      ⟨0, 1, extendPacket4 0x74f000db⟩,
      ⟨0, 2, extendPacket4 0x1089⟩,
      ⟨0, 3, extendPacket4 0x60100db⟩,
      ⟨0, 4, extendPacket4 0x40a1⟩,
      ⟨0, 5, extendPacket4 0x1058408b⟩,
      ⟨0, 6, extendPacket4 0x2409⟩,
      ⟨1, 2, extendPacket4 0x22220601⟩,
      ⟨1, 4, extendPacket4 0x40a14050⟩,
      ⟨1, 5, extendPacket4 0x601⟩,
      ⟨2, 3, extendPacket4 0x2208⟩,
      ⟨2, 4, extendPacket4 0x40a150f3⟩,
      ⟨2, 5, extendPacket4 0xd10000⟩,
      ⟨3, 4, extendPacket4 0x10890000⟩,
      ⟨3, 5, extendPacket4 0xd10000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x2400b2, extendPacket4 0x20011, extendPacket4 0x78004830⟩,
      ⟨extendPacket4 0x1e0061, extendPacket4 0x16001a, extendPacket4 0x61804411⟩,
      ⟨extendPacket4 0x2a002b, extendPacket4 0x1c0023, extendPacket4 0x19800483⟩,
      ⟨extendPacket4 0x24004a, extendPacket4 0x20039, extendPacket4 0x8a2⟩], [
      ⟨0, 1, extendPacket4 0xdb⟩,
      ⟨0, 2, extendPacket4 0x3281⟩,
      ⟨0, 3, extendPacket4 0xafb⟩,
      ⟨0, 4, extendPacket4 0x407a⟩,
      ⟨0, 5, extendPacket4 0xa20⟩,
      ⟨0, 6, extendPacket4 0x2409⟩,
      ⟨1, 2, extendPacket4 0x29000000⟩,
      ⟨1, 3, extendPacket4 0xa200601⟩,
      ⟨1, 4, extendPacket4 0x38a14651⟩,
      ⟨1, 5, extendPacket4 0x601⟩,
      ⟨2, 3, extendPacket4 0x1280000⟩,
      ⟨2, 4, extendPacket4 0x502810a3⟩,
      ⟨3, 4, extendPacket4 0x10894050⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x45007a, extendPacket4 0x1b0001, extendPacket4 0x282808a2⟩,
      ⟨extendPacket4 0xe0015, extendPacket4 0x1e0006, extendPacket4 0x208a0c21⟩,
      ⟨extendPacket4 0x1a000b, extendPacket4 0x240013, extendPacket4 0x8a20483⟩], [
      ⟨0, 1, extendPacket4 0x28280afb⟩,
      ⟨0, 2, extendPacket4 0x38a1⟩,
      ⟨0, 4, extendPacket4 0x2a⟩,
      ⟨0, 6, extendPacket4 0x2409⟩,
      ⟨1, 2, extendPacket4 0x782a0601⟩,
      ⟨1, 3, extendPacket4 0x1a520000⟩,
      ⟨1, 4, extendPacket4 0x5a220601⟩,
      ⟨1, 5, extendPacket4 0x1a830000⟩,
      ⟨2, 3, extendPacket4 0x2a0000⟩,
      ⟨2, 4, extendPacket4 0x500210a3⟩,
      ⟨2, 5, extendPacket4 0x2a0000⟩,
      ⟨3, 4, extendPacket4 0x10890000⟩,
      ⟨4, 5, extendPacket4 0x10890000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x4006a, extendPacket4 0x320009, extendPacket4 0x7808a2⟩,
      ⟨extendPacket4 0x6b0005, extendPacket4 0x35000e, extendPacket4 0x330c21⟩,
      ⟨extendPacket4 0x4f001b, extendPacket4 0x37001b, extendPacket4 0x4b0483⟩], [
      ⟨0, 1, extendPacket4 0xfb0afb⟩,
      ⟨0, 2, extendPacket4 0x38a1⟩,
      ⟨0, 4, extendPacket4 0x1058002a⟩,
      ⟨0, 5, extendPacket4 0x10580000⟩,
      ⟨0, 6, extendPacket4 0x2409⟩,
      ⟨1, 2, extendPacket4 0x2a0601⟩,
      ⟨1, 4, extendPacket4 0xd10601⟩,
      ⟨2, 4, extendPacket4 0xd110a3⟩,
      ⟨2, 5, extendPacket4 0xd10000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x4b006f, extendPacket4 0x50007, extendPacket4 0x483208a⟩,
      ⟨extendPacket4 0x6f001e, extendPacket4 0x70015, extendPacket4 0x483208a⟩], [
      ⟨0, 1, extendPacket4 0x60106da⟩,
      ⟨0, 2, extendPacket4 0x3281⟩,
      ⟨0, 4, extendPacket4 0x2a⟩,
      ⟨0, 6, extendPacket4 0x2409⟩,
      ⟨1, 2, extendPacket4 0x50022208⟩,
      ⟨1, 4, extendPacket4 0x40a10000⟩,
      ⟨2, 4, extendPacket4 0x502832ab⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_600
