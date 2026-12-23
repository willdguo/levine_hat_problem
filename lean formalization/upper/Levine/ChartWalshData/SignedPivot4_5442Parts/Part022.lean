import Levine.ChartWalshData.SignedPivot4_5442Parts.Part021

namespace Levine.ChartWalshPrice.SignedPivot4_5442

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 8 0 [], 8, ![
    ⟨extendPacket2 0xf1, extendPacket2 0x2041⟩,
    ⟨extendPacket2 0x82, extendPacket2 0x3822⟩,
    ⟨extendPacket2 0xd4, extendPacket2 0xc28⟩,
    ⟨extendPacket2 0xa8, extendPacket2 0x2080⟩,
    ⟨extendPacket2 0xc0, extendPacket2 0x7444⟩,
    ⟨extendPacket2 0xd0, extendPacket2 0x7450⟩,
    ⟨extendPacket2 0x40, extendPacket2 0x2a00⟩,
    ⟨extendPacket2 0xe0, extendPacket2 0x7500⟩], [
    ⟨16, [
      ⟨extendPacket2 0xe1, extendPacket2 0x31, extendPacket2 0x55⟩,
      ⟨extendPacket2 0xb8, extendPacket2 0x38, extendPacket2 0x2094⟩,
      ⟨extendPacket2 0xb1, extendPacket2 0x41, extendPacket2 0xa41⟩,
      ⟨extendPacket2 0xd, extendPacket2 0x5d, extendPacket2 0x5280⟩,
      ⟨extendPacket2 0x12, extendPacket2 0x62, extendPacket2 0x6600⟩,
      ⟨extendPacket2 0x6, extendPacket2 0x76, extendPacket2 0x1e00⟩], [
      ⟨0, 1, extendPacket2 0x38f4⟩,
      ⟨0, 2, extendPacket2 0x536⟩,
      ⟨0, 3, extendPacket2 0x23c2⟩,
      ⟨0, 4, extendPacket2 0x679f⟩,
      ⟨0, 5, extendPacket2 0x2397⟩,
      ⟨0, 6, extendPacket2 0x55⟩,
      ⟨1, 2, extendPacket2 0x2c81⟩,
      ⟨1, 3, extendPacket2 0x113c⟩,
      ⟨1, 4, extendPacket2 0x4e28⟩,
      ⟨1, 5, extendPacket2 0x1b49⟩,
      ⟨2, 3, extendPacket2 0x26a1⟩,
      ⟨2, 4, extendPacket2 0x4422⟩,
      ⟨3, 4, extendPacket2 0x445d⟩,
      ⟨3, 5, extendPacket2 0x2397⟩,
      ⟨3, 6, extendPacket2 0x2397⟩,
      ⟨4, 5, extendPacket2 0x4141⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x49, extendPacket2 0x39, extendPacket2 0x55⟩,
      ⟨extendPacket2 0x1d, extendPacket2 0x6d, extendPacket2 0x5028⟩,
      ⟨extendPacket2 0xae, extendPacket2 0x7e, extendPacket2 0x1e⟩,
      ⟨extendPacket2 0xe0, extendPacket2 0x80, extendPacket2 0x5500⟩,
      ⟨extendPacket2 0xa2, extendPacket2 0x92, extendPacket2 0x66⟩,
      ⟨extendPacket2 0x5, extendPacket2 0x95, extendPacket2 0x505⟩], [
      ⟨0, 1, extendPacket2 0x1b1c⟩,
      ⟨0, 2, extendPacket2 0x7f⟩,
      ⟨0, 3, extendPacket2 0x55⟩,
      ⟨0, 4, extendPacket2 0x67ca⟩,
      ⟨0, 5, extendPacket2 0x2397⟩,
      ⟨0, 6, extendPacket2 0x29c8⟩,
      ⟨0, 7, extendPacket2 0x2397⟩,
      ⟨1, 2, extendPacket2 0x2cab⟩,
      ⟨1, 3, extendPacket2 0x1116⟩,
      ⟨1, 4, extendPacket2 0x26a1⟩,
      ⟨1, 5, extendPacket2 0x32fe⟩,
      ⟨1, 6, extendPacket2 0x388b⟩,
      ⟨1, 7, extendPacket2 0x32ab⟩,
      ⟨2, 3, extendPacket2 0x536⟩,
      ⟨2, 4, extendPacket2 0x4408⟩,
      ⟨2, 5, extendPacket2 0x55⟩,
      ⟨2, 6, extendPacket2 0x29b7⟩,
      ⟨2, 7, extendPacket2 0x1116⟩,
      ⟨3, 4, extendPacket2 0x4408⟩,
      ⟨4, 5, extendPacket2 0x4141⟩,
      ⟨4, 6, extendPacket2 0x4114⟩,
      ⟨4, 7, extendPacket2 0x4141⟩,
      ⟨5, 6, extendPacket2 0x55⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x56, extendPacket2 0x6, extendPacket2 0x140a⟩,
      ⟨extendPacket2 0xa7, extendPacket2 0x7, extendPacket2 0x4b⟩,
      ⟨extendPacket2 0x2a, extendPacket2 0xa, extendPacket2 0x8a2⟩,
      ⟨extendPacket2 0x14, extendPacket2 0x14, extendPacket2 0x1860⟩,
      ⟨extendPacket2 0x1b, extendPacket2 0x1b, extendPacket2 0x483⟩], [
      ⟨0, 1, extendPacket2 0x23e8⟩,
      ⟨0, 2, extendPacket2 0x7f⟩,
      ⟨0, 3, extendPacket2 0x2397⟩,
      ⟨0, 4, extendPacket2 0x549⟩,
      ⟨1, 2, extendPacket2 0xa20⟩,
      ⟨1, 3, extendPacket2 0xa20⟩,
      ⟨1, 4, extendPacket2 0x388b⟩,
      ⟨2, 4, extendPacket2 0x563⟩,
      ⟨3, 4, extendPacket2 0x268b⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xfe, extendPacket2 0xe, extendPacket2 0x140a⟩,
      ⟨extendPacket2 0x21, extendPacket2 0x21, extendPacket2 0x4411⟩,
      ⟨extendPacket2 0xa3, extendPacket2 0x23, extendPacket2 0x4803⟩,
      ⟨extendPacket2 0x4, extendPacket2 0x24, extendPacket2 0x1818⟩], [
      ⟨0, 1, extendPacket2 0xa5f⟩,
      ⟨0, 5, extendPacket2 0x51c⟩,
      ⟨1, 2, extendPacket2 0xa0a⟩,
      ⟨1, 3, extendPacket2 0x1116⟩,
      ⟨1, 4, extendPacket2 0x4408⟩,
      ⟨1, 5, extendPacket2 0x1143⟩,
      ⟨2, 3, extendPacket2 0x51c⟩,
      ⟨2, 5, extendPacket2 0x51c⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x31, extendPacket2 0x11, extendPacket2 0x5005⟩,
      ⟨extendPacket2 0x1f, extendPacket2 0x3f, extendPacket2 0x34cb⟩,
      ⟨extendPacket2 0x3c, extendPacket2 0x4c, extendPacket2 0x2a8⟩,
      ⟨extendPacket2 0x2, extendPacket2 0x52, extendPacket2 0x6666⟩], [
      ⟨0, 1, extendPacket2 0x29b7⟩,
      ⟨0, 2, extendPacket2 0x23bd⟩,
      ⟨0, 3, extendPacket2 0x2397⟩,
      ⟨0, 4, extendPacket2 0x4114⟩,
      ⟨0, 5, extendPacket2 0x549⟩,
      ⟨0, 6, extendPacket2 0x29c8⟩,
      ⟨1, 2, extendPacket2 0x32ab⟩,
      ⟨1, 3, extendPacket2 0x32ab⟩,
      ⟨1, 4, extendPacket2 0x68dc⟩,
      ⟨1, 5, extendPacket2 0x1143⟩,
      ⟨1, 6, extendPacket2 0x2397⟩,
      ⟨2, 4, extendPacket2 0x2a⟩,
      ⟨2, 5, extendPacket2 0x549⟩,
      ⟨2, 6, extendPacket2 0x268b⟩,
      ⟨3, 4, extendPacket2 0x268b⟩,
      ⟨3, 5, extendPacket2 0x23c2⟩,
      ⟨3, 6, extendPacket2 0x2397⟩,
      ⟨4, 6, extendPacket2 0x4b1e⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xf, extendPacket2 0xf, extendPacket2 0x140a⟩,
      ⟨extendPacket2 0xb, extendPacket2 0x2b, extendPacket2 0xc12⟩,
      ⟨extendPacket2 0xac, extendPacket2 0x2c, extendPacket2 0x1818⟩], [
      ⟨0, 1, extendPacket2 0x1b1c⟩,
      ⟨0, 2, extendPacket2 0x51c⟩,
      ⟨0, 5, extendPacket2 0x51c⟩,
      ⟨1, 2, extendPacket2 0xa0a⟩,
      ⟨1, 5, extendPacket2 0x1116⟩,
      ⟨2, 5, extendPacket2 0x51c⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x16, extendPacket2 0x46, extendPacket2 0x140a⟩,
      ⟨extendPacket2 0xa5, extendPacket2 0x55, extendPacket2 0x120c⟩,
      ⟨extendPacket2 0xaa, extendPacket2 0x5a, extendPacket2 0x606⟩], [
      ⟨0, 1, extendPacket2 0x1b1c⟩,
      ⟨0, 2, extendPacket2 0x51c⟩,
      ⟨0, 4, extendPacket2 0x51c⟩,
      ⟨0, 6, extendPacket2 0xa0a⟩,
      ⟨1, 2, extendPacket2 0xa0a⟩,
      ⟨1, 3, extendPacket2 0xa0a⟩,
      ⟨1, 4, extendPacket2 0x1116⟩,
      ⟨1, 6, extendPacket2 0xa20⟩,
      ⟨2, 4, extendPacket2 0x51c⟩,
      ⟨2, 6, extendPacket2 0xa20⟩,
      ⟨3, 4, extendPacket2 0x51c⟩,
      ⟨3, 6, extendPacket2 0xa0a⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x11, extendPacket2 0x81, extendPacket2 0x1441⟩,
      ⟨extendPacket2 0xa, extendPacket2 0x9a, extendPacket2 0x1144⟩,
      ⟨extendPacket2 0xad, extendPacket2 0x9d, extendPacket2 0x505⟩], [
      ⟨0, 1, extendPacket2 0x113c⟩,
      ⟨0, 2, extendPacket2 0x26a1⟩,
      ⟨0, 3, extendPacket2 0x55⟩,
      ⟨0, 4, extendPacket2 0x55⟩,
      ⟨0, 7, extendPacket2 0x51c⟩,
      ⟨1, 2, extendPacket2 0x3281⟩,
      ⟨1, 3, extendPacket2 0x113c⟩,
      ⟨1, 4, extendPacket2 0x1475⟩,
      ⟨1, 7, extendPacket2 0x51c⟩,
      ⟨2, 3, extendPacket2 0x536⟩,
      ⟨2, 4, extendPacket2 0x536⟩,
      ⟨2, 7, extendPacket2 0x1116⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5442
