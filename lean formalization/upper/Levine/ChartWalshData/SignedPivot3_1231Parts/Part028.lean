import Levine.ChartWalshData.SignedPivot3_1231Parts.Part027

namespace Levine.ChartWalshPrice.SignedPivot3_1231

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 7 1 0

def packet3 : Section.Packet :=
  ⟨1, masks 7 1 [0x590054], 6, ![
    ⟨extendPacket3 0x520051, extendPacket3 0x62025131⟩,
    ⟨extendPacket3 0x3c0052, extendPacket3 0x6886202⟩,
    ⟨extendPacket3 0x110008, extendPacket3 0x55017f80⟩,
    ⟨extendPacket3 0x200020, extendPacket3 0x1240124⟩,
    ⟨extendPacket3 0x480034, extendPacket3 0x7bb07908⟩,
    ⟨extendPacket3 0x700070, extendPacket3 0x5400540⟩], [
    ⟨16, [
      ⟨extendPacket3 0x110008, extendPacket3 0x40004, extendPacket3 0x55001e00⟩,
      ⟨extendPacket3 0x60002, extendPacket3 0x1b002a, extendPacket3 0x6060606⟩,
      ⟨extendPacket3 0x4c000a, extendPacket3 0x22002e, extendPacket3 0x3481806⟩,
      ⟨extendPacket3 0xf0008, extendPacket3 0x270004, extendPacket3 0x30480000⟩,
      ⟨extendPacket3 0x20008, extendPacket3 0x290004, extendPacket3 0x60060000⟩], [
      ⟨0, 1, extendPacket3 0x245b1144⟩,
      ⟨0, 2, extendPacket3 0x70100528⟩,
      ⟨0, 3, extendPacket3 0x61605002⟩,
      ⟨0, 4, extendPacket3 0x22e0000⟩,
      ⟨0, 5, extendPacket3 0x41461584⟩,
      ⟨1, 2, extendPacket3 0x11dc0f07⟩,
      ⟨1, 3, extendPacket3 0x3d74209⟩,
      ⟨1, 5, extendPacket3 0x7060000⟩,
      ⟨2, 3, extendPacket3 0xc6d⟩,
      ⟨2, 4, extendPacket3 0x5840000⟩,
      ⟨2, 5, extendPacket3 0x14580f07⟩,
      ⟨3, 4, extendPacket3 0x1cd0000⟩,
      ⟨3, 5, extendPacket3 0x51c0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0xd0003, extendPacket3 0xe0003, extendPacket3 0x40a10033⟩,
      ⟨extendPacket3 0xb000b, extendPacket3 0x150007, extendPacket3 0x40a10033⟩], [
      ⟨0, 1, extendPacket3 0x429143c4⟩,
      ⟨0, 2, extendPacket3 0x155423d⟩,
      ⟨0, 3, extendPacket3 0x43680000⟩,
      ⟨0, 4, extendPacket3 0x42090000⟩,
      ⟨1, 2, extendPacket3 0x1554146⟩,
      ⟨1, 3, extendPacket3 0x3e30000⟩,
      ⟨1, 4, extendPacket3 0x2820000⟩,
      ⟨2, 3, extendPacket3 0x1610000⟩,
      ⟨2, 4, extendPacket3 0x1610000⟩,
      ⟨3, 4, extendPacket3 0x1610000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x40001, extendPacket3 0x320029, extendPacket3 0x28500055⟩,
      ⟨extendPacket3 0x90009, extendPacket3 0x3c002d, extendPacket3 0x28500055⟩], [
      ⟨0, 1, extendPacket3 0x60010000⟩,
      ⟨0, 2, extendPacket3 0x22080539⟩,
      ⟨0, 3, extendPacket3 0x22080000⟩,
      ⟨0, 5, extendPacket3 0x42094586⟩,
      ⟨1, 2, extendPacket3 0x46400000⟩,
      ⟨1, 3, extendPacket3 0x6530000⟩,
      ⟨1, 4, extendPacket3 0x8100000⟩,
      ⟨1, 5, extendPacket3 0x6534209⟩,
      ⟨2, 3, extendPacket3 0x25⟩,
      ⟨2, 4, extendPacket3 0x8100000⟩,
      ⟨2, 5, extendPacket3 0x445a034f⟩,
      ⟨3, 4, extendPacket3 0x8100000⟩,
      ⟨3, 5, extendPacket3 0x4490000⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x6e0059, extendPacket3 0x30005, extendPacket3 0x208a0891⟩,
      ⟨extendPacket3 0x720072, extendPacket3 0x9000a, extendPacket3 0x22226006⟩,
      ⟨extendPacket3 0x1c0023, extendPacket3 0xa000b, extendPacket3 0x2a82211⟩,
      ⟨extendPacket3 0x6e0028, extendPacket3 0x3000c, extendPacket3 0x5280⟩,
      ⟨extendPacket3 0x6e007a, extendPacket3 0x3000e, extendPacket3 0x1806⟩], [
      ⟨0, 1, extendPacket3 0x66ca7099⟩,
      ⟨0, 2, extendPacket3 0x51c4ab5⟩,
      ⟨0, 3, extendPacket3 0x21730011⟩,
      ⟨1, 2, extendPacket3 0x41460a0a⟩,
      ⟨1, 3, extendPacket3 0x1f90000⟩,
      ⟨2, 3, extendPacket3 0x8ad⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x43002a, extendPacket3 0x50026, extendPacket3 0x330010c2⟩,
      ⟨extendPacket3 0x2d004c, extendPacket3 0x60034, extendPacket3 0x52800348⟩,
      ⟨extendPacket3 0x4e005a, extendPacket3 0xb0006, extendPacket3 0x61801980⟩,
      ⟨extendPacket3 0x430066, extendPacket3 0x50012, extendPacket3 0xa0a⟩], [
      ⟨0, 1, extendPacket3 0x22900000⟩,
      ⟨0, 2, extendPacket3 0x70100000⟩,
      ⟨0, 3, extendPacket3 0x60010000⟩,
      ⟨0, 5, extendPacket3 0x5002⟩,
      ⟨1, 2, extendPacket3 0x1144034f⟩,
      ⟨1, 3, extendPacket3 0x4d10000⟩,
      ⟨1, 4, extendPacket3 0x34f⟩,
      ⟨1, 5, extendPacket3 0x4146⟩,
      ⟨2, 3, extendPacket3 0x5280000⟩,
      ⟨2, 4, extendPacket3 0xac0a0a⟩,
      ⟨2, 5, extendPacket3 0x282⟩,
      ⟨4, 5, extendPacket3 0x1cd⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x630071, extendPacket3 0xd0009, extendPacket3 0x22225005⟩,
      ⟨extendPacket3 0x480079, extendPacket3 0x10000d, extendPacket3 0x2a802805⟩,
      ⟨extendPacket3 0x1a002b, extendPacket3 0x11000f, extendPacket3 0x8a24803⟩,
      ⟨extendPacket3 0x63003f, extendPacket3 0xd0017, extendPacket3 0x3003⟩], [
      ⟨0, 1, extendPacket3 0x42915280⟩,
      ⟨0, 2, extendPacket3 0x20125a2d⟩,
      ⟨0, 3, extendPacket3 0x20121089⟩,
      ⟨0, 4, extendPacket3 0x28021801⟩,
      ⟨1, 2, extendPacket3 0x43c40945⟩,
      ⟨1, 3, extendPacket3 0x732208a⟩,
      ⟨1, 4, extendPacket3 0x6672147⟩,
      ⟨2, 3, extendPacket3 0x5280025⟩,
      ⟨2, 4, extendPacket3 0x5840000⟩,
      ⟨3, 4, extendPacket3 0x1610000⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x7f0065, extendPacket3 0x70011, extendPacket3 0x30032828⟩,
      ⟨extendPacket3 0x74006d, extendPacket3 0x120015, extendPacket3 0x780002a8⟩,
      ⟨extendPacket3 0x37006e, extendPacket3 0x170016, extendPacket3 0x4803208a⟩,
      ⟨extendPacket3 0x7f0046, extendPacket3 0x7001a, extendPacket3 0xa0a⟩], [
      ⟨0, 1, extendPacket3 0x61cc⟩,
      ⟨0, 2, extendPacket3 0x701043c4⟩,
      ⟨0, 4, extendPacket3 0x28020960⟩,
      ⟨1, 2, extendPacket3 0x6bc6⟩,
      ⟨1, 3, extendPacket3 0x282⟩,
      ⟨2, 3, extendPacket3 0x960⟩,
      ⟨2, 4, extendPacket3 0x18010000⟩,
      ⟨3, 4, extendPacket3 0x1e8⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1231
