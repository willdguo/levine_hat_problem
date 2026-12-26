import Levine.ChartWalshData.SignedPivot4_984Parts.Part044

namespace Levine.ChartWalshPrice.SignedPivot4_984

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket7 := widen 8 1 0

def packet7 : Section.Packet :=
  ⟨1, masks 8 1 [0x1f0055], 7, ![
    ⟨extendPacket7 0xb100f2, extendPacket7 0x50016002⟩,
    ⟨extendPacket7 0xf200b1, extendPacket7 0x60025001⟩,
    ⟨extendPacket7 0x4c0088, extendPacket7 0x4c87a80⟩,
    ⟨extendPacket7 0x9800f0, extendPacket7 0x7a840664⟩,
    ⟨extendPacket7 0x200020, extendPacket7 0x500050⟩,
    ⟨extendPacket7 0xe000c4, extendPacket7 0x6607e48⟩,
    ⟨extendPacket7 0x800080, extendPacket7 0x5000500⟩], [
    ⟨16, [
      ⟨extendPacket7 0x4c00f0, extendPacket7 0x40008, extendPacket7 0x4c80660⟩,
      ⟨extendPacket7 0xf008a, extendPacket7 0x7000d, extendPacket7 0x4b0066⟩,
      ⟨extendPacket7 0x290022, extendPacket7 0x90019, extendPacket7 0x2850606⟩,
      ⟨extendPacket7 0x90085, extendPacket7 0x19002a, extendPacket7 0x55002d⟩,
      ⟨extendPacket7 0xe0000d, extendPacket7 0x20002e, extendPacket7 0x660002d⟩,
      ⟨extendPacket7 0x1b00f0, extendPacket7 0x3b0008, extendPacket7 0x330000⟩], [
      ⟨0, 1, extendPacket7 0x70047088⟩,
      ⟨0, 2, extendPacket7 0x407f5002⟩,
      ⟨0, 3, extendPacket7 0x62a907f8⟩,
      ⟨0, 4, extendPacket7 0x5002408b⟩,
      ⟨0, 5, extendPacket7 0x407f0000⟩,
      ⟨1, 2, extendPacket7 0x407f6001⟩,
      ⟨1, 3, extendPacket7 0x50020000⟩,
      ⟨1, 4, extendPacket7 0x407f5002⟩,
      ⟨1, 5, extendPacket7 0x407f0000⟩,
      ⟨2, 3, extendPacket7 0x2d00000⟩,
      ⟨2, 4, extendPacket7 0x1205⟩,
      ⟨2, 5, extendPacket7 0x780005c⟩,
      ⟨3, 4, extendPacket7 0x1005050c⟩,
      ⟨3, 5, extendPacket7 0x2a80000⟩,
      ⟨4, 5, extendPacket7 0x780000⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x430043, extendPacket7 0x30003, extendPacket7 0x30033003⟩,
      ⟨extendPacket7 0x260002, extendPacket7 0xe0009, extendPacket7 0x6066060⟩,
      ⟨extendPacket7 0x910091, extendPacket7 0x110012, extendPacket7 0x50505050⟩,
      ⟨extendPacket7 0x6001b, extendPacket7 0x1e001f, extendPacket7 0x1e0033⟩,
      ⟨extendPacket7 0x120043, extendPacket7 0x220003, extendPacket7 0x66000000⟩,
      ⟨extendPacket7 0x170043, extendPacket7 0x4f0003, extendPacket7 0x4b0000⟩], [
      ⟨0, 2, extendPacket7 0x407f5002⟩,
      ⟨0, 3, extendPacket7 0x6001208a⟩,
      ⟨0, 4, extendPacket7 0x7840d7⟩,
      ⟨0, 6, extendPacket7 0x40070000⟩,
      ⟨1, 2, extendPacket7 0x40076001⟩,
      ⟨1, 3, extendPacket7 0x500240f3⟩,
      ⟨1, 4, extendPacket7 0x407f1089⟩,
      ⟨1, 5, extendPacket7 0x60010000⟩,
      ⟨1, 6, extendPacket7 0x40070000⟩,
      ⟨2, 3, extendPacket7 0x5500078⟩,
      ⟨2, 4, extendPacket7 0x78005c⟩,
      ⟨2, 5, extendPacket7 0x7800000⟩,
      ⟨2, 6, extendPacket7 0x780000⟩,
      ⟨3, 4, extendPacket7 0x107d0078⟩,
      ⟨3, 5, extendPacket7 0x2d00000⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x2f0087, extendPacket7 0x170023, extendPacket7 0x1089004b⟩,
      ⟨extendPacket7 0x14000f, extendPacket7 0x3c0027, extendPacket7 0x1818004b⟩,
      ⟨extendPacket7 0x890087, extendPacket7 0x590023, extendPacket7 0x8910000⟩], [
      ⟨0, 1, extendPacket7 0x10057088⟩,
      ⟨0, 2, extendPacket7 0x107d5002⟩,
      ⟨0, 3, extendPacket7 0x18010000⟩,
      ⟨0, 4, extendPacket7 0x780000⟩,
      ⟨0, 6, extendPacket7 0x10050000⟩,
      ⟨1, 2, extendPacket7 0x8c6001⟩,
      ⟨2, 3, extendPacket7 0x1aa90000⟩,
      ⟨2, 4, extendPacket7 0xf40000⟩,
      ⟨2, 5, extendPacket7 0x25c005c⟩,
      ⟨2, 6, extendPacket7 0xf40000⟩,
      ⟨3, 4, extendPacket7 0x2a80000⟩,
      ⟨3, 5, extendPacket7 0x18010000⟩,
      ⟨3, 6, extendPacket7 0x18010000⟩,
      ⟨4, 5, extendPacket7 0x25c0000⟩,
      ⟨4, 6, extendPacket7 0x780000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_984
