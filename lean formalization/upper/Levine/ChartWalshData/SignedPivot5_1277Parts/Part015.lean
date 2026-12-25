import Levine.ChartWalshData.SignedPivot5_1277Parts.Part014

namespace Levine.ChartWalshPrice.SignedPivot5_1277

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 1277 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 9 1 [0x530134, 0x480168], 7, ![
    ⟨extendPacket0 0x1910119, extendPacket0 0xa4172c1⟩,
    ⟨extendPacket0 0x240072, extendPacket0 0x78486602⟩,
    ⟨extendPacket0 0x1320150, extendPacket0 0x3e425844⟩,
    ⟨extendPacket0 0x10000ac, extendPacket0 0x581000c8⟩,
    ⟨extendPacket0 0x1d800c8, extendPacket0 0x20c478d0⟩,
    ⟨extendPacket0 0x800080, extendPacket0 0x7000700⟩,
    ⟨extendPacket0 0x1200120, extendPacket0 0x58205820⟩], [
    ⟨16, [
      ⟨extendPacket0 0x1910072, extendPacket0 0x10002, extendPacket0 0xa416600⟩,
      ⟨extendPacket0 0xa30049, extendPacket0 0x50005, extendPacket0 0x30030285⟩,
      ⟨extendPacket0 0x4901a3, extendPacket0 0x110013, extendPacket0 0x28054411⟩,
      ⟨extendPacket0 0x16d0198, extendPacket0 0x1b0014, extendPacket0 0x552094⟩,
      ⟨extendPacket0 0x230072, extendPacket0 0x250002, extendPacket0 0x3030000⟩,
      ⟨extendPacket0 0x110072, extendPacket0 0x290002, extendPacket0 0x11110000⟩], [
      ⟨0, 1, extendPacket0 0x20416625⟩,
      ⟨0, 2, extendPacket0 0x684d⟩,
      ⟨0, 3, extendPacket0 0x34c0000⟩,
      ⟨0, 4, extendPacket0 0x287a6bd7⟩,
      ⟨0, 5, extendPacket0 0x8740000⟩,
      ⟨1, 2, extendPacket0 0x30344369⟩,
      ⟨1, 3, extendPacket0 0x10750000⟩,
      ⟨1, 4, extendPacket0 0x2835065c⟩,
      ⟨1, 5, extendPacket0 0x10750000⟩,
      ⟨2, 4, extendPacket0 0x5d⟩,
      ⟨2, 5, extendPacket0 0x3030000⟩,
      ⟨3, 4, extendPacket0 0x8740000⟩,
      ⟨3, 5, extendPacket0 0xb380000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x6d016b, extendPacket0 0x130003, extendPacket0 0x50050483⟩,
      ⟨extendPacket0 0x3501c7, extendPacket0 0x2b000b, extendPacket0 0x2409140a⟩,
      ⟨extendPacket0 0x4e002d, extendPacket0 0x36001d, extendPacket0 0x60061089⟩,
      ⟨extendPacket0 0x36016b, extendPacket0 0x460003, extendPacket0 0x140a0000⟩], [
      ⟨0, 1, extendPacket0 0x484c10f1⟩,
      ⟨0, 2, extendPacket0 0x34c1801⟩,
      ⟨0, 3, extendPacket0 0x4f10f1⟩,
      ⟨0, 4, extendPacket0 0x283518c5⟩,
      ⟨0, 5, extendPacket0 0x6010000⟩,
      ⟨0, 6, extendPacket0 0x184e0000⟩,
      ⟨1, 2, extendPacket0 0x700c0000⟩,
      ⟨1, 3, extendPacket0 0x200e055f⟩,
      ⟨1, 4, extendPacket0 0x38400000⟩,
      ⟨1, 5, extendPacket0 0x40380000⟩,
      ⟨1, 6, extendPacket0 0x184e0000⟩,
      ⟨2, 3, extendPacket0 0x54d1898⟩,
      ⟨2, 4, extendPacket0 0x4f0000⟩,
      ⟨2, 5, extendPacket0 0x64e0000⟩,
      ⟨2, 6, extendPacket0 0x5020000⟩,
      ⟨3, 4, extendPacket0 0x869⟩,
      ⟨4, 5, extendPacket0 0x4f0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x24003b, extendPacket0 0x20007, extendPacket0 0x30480483⟩,
      ⟨extendPacket0 0x32002c, extendPacket0 0xc0028, extendPacket0 0x244204c8⟩,
      ⟨extendPacket0 0x160017, extendPacket0 0xe002f, extendPacket0 0x140a004b⟩], [
      ⟨0, 1, extendPacket0 0x1b0243f0⟩,
      ⟨0, 2, extendPacket0 0x406a⟩,
      ⟨0, 3, extendPacket0 0x184e0099⟩,
      ⟨0, 5, extendPacket0 0x268b⟩,
      ⟨1, 2, extendPacket0 0x367a4568⟩,
      ⟨1, 3, extendPacket0 0x380f055f⟩,
      ⟨1, 5, extendPacket0 0x2612⟩,
      ⟨2, 3, extendPacket0 0x99⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1277
