import Levine.ChartWalshData.SignedPivot3_572Parts.Group021


namespace Levine.ChartWalshPrice.SignedPivot3_572

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 7 1 0

def packet2 : Section.Packet :=
  ⟨1, masks 7 1 [0x2d0028], 6, ![
    ⟨extendPacket2 0x420011, extendPacket2 0x40425541⟩,
    ⟨extendPacket2 0x190042, extendPacket2 0x2ac14042⟩,
    ⟨extendPacket2 0x5c0054, extendPacket2 0x21c85e48⟩,
    ⟨extendPacket2 0x280028, extendPacket2 0x7ec47ec4⟩,
    ⟨extendPacket2 0x380038, extendPacket2 0x7ed07ed0⟩,
    ⟨extendPacket2 0x680068, extendPacket2 0x58e058e0⟩], [
    ⟨16, [
      ⟨extendPacket2 0x210001, extendPacket2 0x120019, extendPacket2 0x44111111⟩,
      ⟨extendPacket2 0x2a0006, extendPacket2 0x21001e, extendPacket2 0x8a21818⟩,
      ⟨extendPacket2 0x400017, extendPacket2 0x28001f, extendPacket2 0x24240303⟩,
      ⟨extendPacket2 0x1b0014, extendPacket2 0x2b002c, extendPacket2 0x4c802828⟩,
      ⟨extendPacket2 0x50012, extendPacket2 0x2e0032, extendPacket2 0x2d2222⟩,
      ⟨extendPacket2 0x120001, extendPacket2 0x310019, extendPacket2 0x22220000⟩,
      ⟨extendPacket2 0xc0001, extendPacket2 0x340019, extendPacket2 0x6180000⟩], [
      ⟨0, 1, extendPacket2 0x62fc1143⟩,
      ⟨0, 2, extendPacket2 0x40f41143⟩,
      ⟨0, 3, extendPacket2 0x44e002a8⟩,
      ⟨0, 4, extendPacket2 0x408b00b4⟩,
      ⟨0, 5, extendPacket2 0x40490000⟩,
      ⟨1, 2, extendPacket2 0xa5f0a5f⟩,
      ⟨1, 3, extendPacket2 0x789722c3⟩,
      ⟨1, 4, extendPacket2 0x201d00b4⟩,
      ⟨1, 5, extendPacket2 0x1221007f⟩,
      ⟨2, 3, extendPacket2 0x445d22c3⟩,
      ⟨2, 4, extendPacket2 0x7f083c⟩,
      ⟨2, 5, extendPacket2 0x8350aeb⟩,
      ⟨3, 4, extendPacket2 0x206b⟩,
      ⟨3, 5, extendPacket2 0x6010263⟩,
      ⟨4, 5, extendPacket2 0x7f0263⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x190011, extendPacket2 0x20001, extendPacket2 0x2a804141⟩,
      ⟨extendPacket2 0x1e0007, extendPacket2 0x50007, extendPacket2 0x208a0303⟩,
      ⟨extendPacket2 0x450040, extendPacket2 0x60028, extendPacket2 0x9092424⟩,
      ⟨extendPacket2 0x70002, extendPacket2 0x7002a, extendPacket2 0x3036666⟩], [
      ⟨0, 1, extendPacket2 0x22774523⟩,
      ⟨0, 2, extendPacket2 0x41fc0101⟩,
      ⟨0, 3, extendPacket2 0x42e8⟩,
      ⟨0, 5, extendPacket2 0x4496⟩,
      ⟨1, 2, extendPacket2 0x28ea0263⟩,
      ⟨1, 3, extendPacket2 0x2277⟩,
      ⟨1, 5, extendPacket2 0x7f⟩,
      ⟨2, 3, extendPacket2 0x42230263⟩,
      ⟨2, 5, extendPacket2 0x601⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x9002a, extendPacket2 0x1a0022, extendPacket2 0x28508a2⟩,
      ⟨extendPacket2 0xe003c, extendPacket2 0x1d0024, extendPacket2 0x18602a8⟩,
      ⟨extendPacket2 0x170005, extendPacket2 0x1f002d, extendPacket2 0x3030909⟩,
      ⟨extendPacket2 0x90003, extendPacket2 0x1a0033, extendPacket2 0x303⟩], [
      ⟨0, 1, extendPacket2 0x42230563⟩,
      ⟨0, 2, extendPacket2 0x93d⟩,
      ⟨0, 3, extendPacket2 0xbd03a9⟩,
      ⟨0, 4, extendPacket2 0x101⟩,
      ⟨0, 5, extendPacket2 0x4d6⟩,
      ⟨1, 2, extendPacket2 0x1b50c21⟩,
      ⟨1, 3, extendPacket2 0x403602a8⟩,
      ⟨1, 4, extendPacket2 0xcb⟩,
      ⟨1, 5, extendPacket2 0xb4⟩,
      ⟨2, 3, extendPacket2 0x2150888⟩,
      ⟨2, 4, extendPacket2 0x263⟩,
      ⟨2, 5, extendPacket2 0x462⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x20045, extendPacket2 0x290005, extendPacket2 0x6600909⟩,
      ⟨extendPacket2 0x1c0016, extendPacket2 0x2c0006, extendPacket2 0x6600a0a⟩,
      ⟨extendPacket2 0x20013, extendPacket2 0x29002b, extendPacket2 0x303⟩], [
      ⟨0, 1, extendPacket2 0x2a80563⟩,
      ⟨0, 2, extendPacket2 0x40f4093d⟩,
      ⟨0, 3, extendPacket2 0x4a903a9⟩,
      ⟨0, 5, extendPacket2 0xbd05d7⟩,
      ⟨1, 2, extendPacket2 0xa200c5e⟩,
      ⟨1, 3, extendPacket2 0xcb⟩,
      ⟨1, 5, extendPacket2 0xcb⟩,
      ⟨2, 3, extendPacket2 0x44220263⟩,
      ⟨2, 5, extendPacket2 0x8350601⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0xb0004, extendPacket2 0x330034, extendPacket2 0x4837800⟩,
      ⟨extendPacket2 0x150028, extendPacket2 0x360008, extendPacket2 0x24097800⟩,
      ⟨extendPacket2 0x280004, extendPacket2 0x80034, extendPacket2 0x2a800000⟩,
      ⟨extendPacket2 0x360004, extendPacket2 0xd0034, extendPacket2 0xa0a0000⟩], [
      ⟨0, 1, extendPacket2 0x4aab0000⟩,
      ⟨0, 2, extendPacket2 0x7f5002⟩,
      ⟨0, 3, extendPacket2 0x46b5002⟩,
      ⟨0, 4, extendPacket2 0xc25002⟩,
      ⟨0, 5, extendPacket2 0xc25002⟩,
      ⟨1, 2, extendPacket2 0x201d0000⟩,
      ⟨1, 3, extendPacket2 0x70a20000⟩,
      ⟨1, 4, extendPacket2 0x20a00000⟩,
      ⟨1, 5, extendPacket2 0x30940000⟩,
      ⟨2, 3, extendPacket2 0x46b28e3⟩,
      ⟨2, 4, extendPacket2 0x26a0843⟩,
      ⟨2, 5, extendPacket2 0x84a0a94⟩,
      ⟨3, 4, extendPacket2 0x206b⟩,
      ⟨3, 5, extendPacket2 0x2208⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_572
