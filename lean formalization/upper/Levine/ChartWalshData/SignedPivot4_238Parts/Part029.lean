import Levine.ChartWalshData.SignedPivot4_238Parts.Part028

namespace Levine.ChartWalshPrice.SignedPivot4_238

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 8 1 0

def packet3 : Section.Packet :=
  ⟨1, masks 8 1 [0x6300b5, 0xc00b9], 6, ![
    ⟨extendPacket3 0x310092, extendPacket3 0x55416f02⟩,
    ⟨extendPacket3 0x6c00f1, extendPacket3 0x4c85f01⟩,
    ⟨extendPacket3 0x1000d0, extendPacket3 0x40a44⟩,
    ⟨extendPacket3 0x52006c, extendPacket3 0x654204c8⟩,
    ⟨extendPacket3 0xe00040, extendPacket3 0xa500320⟩,
    ⟨extendPacket3 0x8000e0, extendPacket3 0x9600a50⟩], [
    ⟨8, [
      ⟨extendPacket3 0x6c006c, extendPacket3 0x20008, extendPacket3 0x4c804c8⟩,
      ⟨extendPacket3 0xf000f, extendPacket3 0xb000b, extendPacket3 0x4b004b⟩,
      ⟨extendPacket3 0x2e002e, extendPacket3 0xe000d, extendPacket3 0x1866180⟩,
      ⟨extendPacket3 0xf00002, extendPacket3 0x140015, extendPacket3 0xa140606⟩,
      ⟨extendPacket3 0x9000f1, extendPacket3 0x240002, extendPacket3 0x9244b00⟩,
      ⟨extendPacket3 0x1c00b3, extendPacket3 0x360007, extendPacket3 0x6182805⟩,
      ⟨extendPacket3 0x22006c, extendPacket3 0x3c0008, extendPacket3 0x660000⟩,
      ⟨extendPacket3 0x93006c, extendPacket3 0x1d0008, extendPacket3 0x550000⟩,
      ⟨extendPacket3 0xff006c, extendPacket3 0x1f0008, extendPacket3 0x1e0000⟩], [
      ⟨0, 1, extendPacket3 0x1236122⟩,
      ⟨0, 2, extendPacket3 0x40b4a23⟩,
      ⟨0, 3, extendPacket3 0x15864de⟩,
      ⟨0, 4, extendPacket3 0x123040b⟩,
      ⟨0, 5, extendPacket3 0x1580000⟩,
      ⟨1, 2, extendPacket3 0xf30237⟩,
      ⟨1, 3, extendPacket3 0xf3017f⟩,
      ⟨1, 4, extendPacket3 0x6600000⟩,
      ⟨1, 5, extendPacket3 0x40b0000⟩,
      ⟨2, 3, extendPacket3 0x7b0483⟩,
      ⟨2, 4, extendPacket3 0x314⟩,
      ⟨3, 5, extendPacket3 0x7b0000⟩,
      ⟨4, 5, extendPacket3 0xb780000⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x320063, extendPacket3 0x380003, extendPacket3 0x6603003⟩,
      ⟨extendPacket3 0x30021, extendPacket3 0x390006, extendPacket3 0x3035005⟩,
      ⟨extendPacket3 0xc10023, extendPacket3 0x150013, extendPacket3 0x5052222⟩,
      ⟨extendPacket3 0x9c0090, extendPacket3 0x160014, extendPacket3 0xc0c0924⟩,
      ⟨extendPacket3 0xfc0092, extendPacket3 0x260001, extendPacket3 0xc0c4b00⟩,
      ⟨extendPacket3 0xcd0063, extendPacket3 0x270003, extendPacket3 0x2d0000⟩,
      ⟨extendPacket3 0xf30063, extendPacket3 0x2d0003, extendPacket3 0x660000⟩,
      ⟨extendPacket3 0x9f0063, extendPacket3 0x2f0003, extendPacket3 0x2d0000⟩], [
      ⟨0, 1, extendPacket3 0x5121⟩,
      ⟨0, 2, extendPacket3 0x5534b00⟩,
      ⟨0, 3, extendPacket3 0x5280000⟩,
      ⟨0, 4, extendPacket3 0xa20263e⟩,
      ⟨0, 5, extendPacket3 0xd630000⟩,
      ⟨1, 2, extendPacket3 0x1315⟩,
      ⟨1, 3, extendPacket3 0x1580000⟩,
      ⟨1, 4, extendPacket3 0x40b0528⟩,
      ⟨1, 5, extendPacket3 0x1580000⟩,
      ⟨2, 3, extendPacket3 0x7b0000⟩,
      ⟨2, 4, extendPacket3 0x934⟩,
      ⟨2, 5, extendPacket3 0x7b0000⟩,
      ⟨3, 4, extendPacket3 0x1230000⟩,
      ⟨3, 5, extendPacket3 0x4700000⟩,
      ⟨4, 5, extendPacket3 0x9680000⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x21002c, extendPacket3 0x50018, extendPacket3 0x550002a8⟩,
      ⟨extendPacket3 0x63000d, extendPacket3 0x9001e, extendPacket3 0x300340a1⟩,
      ⟨extendPacket3 0x3e001e, extendPacket3 0xa0029, extendPacket3 0x410a410a⟩,
      ⟨extendPacket3 0x3d00fe, extendPacket3 0x330009, extendPacket3 0x42090a0a⟩,
      ⟨extendPacket3 0xb2009d, extendPacket3 0x18000a, extendPacket3 0x66000909⟩], [
      ⟨0, 1, extendPacket3 0x7b4814⟩,
      ⟨0, 2, extendPacket3 0x552a4268⟩,
      ⟨0, 3, extendPacket3 0x352b0000⟩,
      ⟨0, 4, extendPacket3 0x7434b00⟩,
      ⟨0, 5, extendPacket3 0x4003434b⟩,
      ⟨1, 2, extendPacket3 0x123⟩,
      ⟨1, 3, extendPacket3 0x7b0088⟩,
      ⟨1, 4, extendPacket3 0x26b0123⟩,
      ⟨1, 5, extendPacket3 0x1580000⟩,
      ⟨2, 3, extendPacket3 0x2e3⟩,
      ⟨2, 4, extendPacket3 0x968⟩,
      ⟨2, 5, extendPacket3 0x26b⟩,
      ⟨3, 4, extendPacket3 0x2269005c⟩,
      ⟨3, 5, extendPacket3 0x26b⟩,
      ⟨4, 5, extendPacket3 0x3480000⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x310011, extendPacket3 0x10022, extendPacket3 0x41411441⟩,
      ⟨extendPacket3 0x60003f, extendPacket3 0x30002f, extendPacket3 0x3303003⟩,
      ⟨extendPacket3 0xc0042, extendPacket3 0x320005, extendPacket3 0x786006⟩,
      ⟨extendPacket3 0xbd00bc, extendPacket3 0x13000c, extendPacket3 0x42090c0c⟩,
      ⟨extendPacket3 0x3100be, extendPacket3 0x10019, extendPacket3 0x4848⟩], [
      ⟨0, 1, extendPacket3 0x415b363f⟩,
      ⟨0, 2, extendPacket3 0x4d3c⟩,
      ⟨0, 3, extendPacket3 0x640a⟩,
      ⟨0, 4, extendPacket3 0x4a234814⟩,
      ⟨0, 5, extendPacket3 0xd182662⟩,
      ⟨1, 2, extendPacket3 0x1349⟩,
      ⟨1, 3, extendPacket3 0x1001⟩,
      ⟨1, 4, extendPacket3 0x2100000⟩,
      ⟨1, 5, extendPacket3 0x5280000⟩,
      ⟨2, 3, extendPacket3 0x5c⟩,
      ⟨2, 5, extendPacket3 0x26b⟩,
      ⟨3, 4, extendPacket3 0x5c⟩,
      ⟨4, 5, extendPacket3 0x3480000⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x1f0032, extendPacket3 0xf0031, extendPacket3 0x14414242⟩,
      ⟨extendPacket3 0x2d003d, extendPacket3 0x37003a, extendPacket3 0x50284209⟩,
      ⟨extendPacket3 0xb100f3, extendPacket3 0x210017, extendPacket3 0xc210066⟩,
      ⟨extendPacket3 0xbe009f, extendPacket3 0x2a001f, extendPacket3 0x4848002d⟩], [
      ⟨0, 1, extendPacket3 0x40b4003⟩,
      ⟨0, 2, extendPacket3 0x4473026b⟩,
      ⟨0, 3, extendPacket3 0x5409417c⟩,
      ⟨0, 4, extendPacket3 0x50020000⟩,
      ⟨0, 5, extendPacket3 0x1c410123⟩,
      ⟨1, 2, extendPacket3 0x7b026b⟩,
      ⟨1, 3, extendPacket3 0x1580000⟩,
      ⟨1, 4, extendPacket3 0x84b0000⟩,
      ⟨1, 5, extendPacket3 0x1230123⟩,
      ⟨2, 3, extendPacket3 0x5c⟩,
      ⟨2, 5, extendPacket3 0x7b0000⟩,
      ⟨3, 4, extendPacket3 0x9680123⟩,
      ⟨3, 5, extendPacket3 0x26b⟩,
      ⟨4, 5, extendPacket3 0x1230000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_238
