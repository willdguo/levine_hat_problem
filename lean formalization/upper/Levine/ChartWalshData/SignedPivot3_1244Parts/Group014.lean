import Levine.ChartWalshData.SignedPivot3_1244Parts.Group013


namespace Levine.ChartWalshPrice.SignedPivot3_1244

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 3 1244 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 7 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 7 1 [0x4e0041], 6, ![
    ⟨extendPacket0 0x110022, extendPacket0 0x55016742⟩,
    ⟨extendPacket0 0x2a0034, extendPacket0 0x18c27908⟩,
    ⟨extendPacket0 0x3c0008, extendPacket0 0x6887f80⟩,
    ⟨extendPacket0 0x780020, extendPacket0 0x6ec40124⟩,
    ⟨extendPacket0 0x680030, extendPacket0 0x6e900170⟩,
    ⟨extendPacket0 0x580041, extendPacket0 0x6fe04561⟩], [
    ⟨16, [
      ⟨extendPacket0 0x540008, extendPacket0 0x140004, extendPacket0 0x60181e00⟩,
      ⟨extendPacket0 0x630002, extendPacket0 0x230009, extendPacket0 0x22220660⟩,
      ⟨extendPacket0 0xd0004, extendPacket0 0x2d0012, extendPacket0 0x42091860⟩,
      ⟨extendPacket0 0xb0008, extendPacket0 0x330004, extendPacket0 0x330000⟩], [
      ⟨0, 1, extendPacket0 0x1f90000⟩,
      ⟨0, 2, extendPacket0 0x10bd0601⟩,
      ⟨0, 3, extendPacket0 0x600107f8⟩,
      ⟨0, 4, extendPacket0 0x403501cc⟩,
      ⟨0, 5, extendPacket0 0x50500000⟩,
      ⟨1, 2, extendPacket0 0x10651800⟩,
      ⟨1, 3, extendPacket0 0x22d00000⟩,
      ⟨1, 4, extendPacket0 0xbe1866⟩,
      ⟨1, 5, extendPacket0 0x11440000⟩,
      ⟨2, 3, extendPacket0 0x22080000⟩,
      ⟨2, 4, extendPacket0 0xbe0000⟩,
      ⟨2, 5, extendPacket0 0xd80000⟩,
      ⟨3, 4, extendPacket0 0x208a01aa⟩,
      ⟨3, 5, extendPacket0 0x20520000⟩,
      ⟨4, 5, extendPacket0 0xbe0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x11000a, extendPacket0 0x1000d, extendPacket0 0x55001806⟩,
      ⟨extendPacket0 0x70006, extendPacket0 0x7001b, extendPacket0 0x41411806⟩,
      ⟨extendPacket0 0x1000a, extendPacket0 0x19000d, extendPacket0 0x14410000⟩], [
      ⟨0, 1, extendPacket0 0x45f10917⟩,
      ⟨0, 2, extendPacket0 0x51170917⟩,
      ⟨0, 3, extendPacket0 0x45b23f1⟩,
      ⟨0, 4, extendPacket0 0x48301aa⟩,
      ⟨1, 2, extendPacket0 0x16641800⟩,
      ⟨1, 3, extendPacket0 0x12592115⟩,
      ⟨1, 4, extendPacket0 0x10651800⟩,
      ⟨2, 3, extendPacket0 0x31d⟩,
      ⟨3, 4, extendPacket0 0x1cc⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x6000c, extendPacket0 0x1e0016, extendPacket0 0x18060198⟩,
      ⟨extendPacket0 0xa000e, extendPacket0 0x2a001f, extendPacket0 0x18060198⟩], [
      ⟨0, 1, extendPacket0 0x888⟩,
      ⟨0, 2, extendPacket0 0x888⟩,
      ⟨0, 3, extendPacket0 0x112223f1⟩,
      ⟨0, 4, extendPacket0 0x35⟩,
      ⟨1, 2, extendPacket0 0x18530000⟩,
      ⟨1, 3, extendPacket0 0x1259208a⟩,
      ⟨1, 4, extendPacket0 0x1a6f0000⟩,
      ⟨1, 5, extendPacket0 0x18530000⟩,
      ⟨2, 3, extendPacket0 0x660282⟩,
      ⟨3, 4, extendPacket0 0x660053⟩,
      ⟨3, 5, extendPacket0 0x1470000⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x2a002a, extendPacket0 0x20005, extendPacket0 0x10c210c2⟩,
      ⟨extendPacket0 0xc0022, extendPacket0 0x340001, extendPacket0 0x4c84242⟩,
      ⟨extendPacket0 0x2d0034, extendPacket0 0x50002, extendPacket0 0x10897800⟩,
      ⟨extendPacket0 0x690016, extendPacket0 0x90003, extendPacket0 0x2850a0a⟩,
      ⟨extendPacket0 0x52001e, extendPacket0 0xa0007, extendPacket0 0x606208a⟩], [
      ⟨0, 1, extendPacket0 0x11445281⟩,
      ⟨0, 2, extendPacket0 0x6bf2851⟩,
      ⟨0, 3, extendPacket0 0x43d0000⟩,
      ⟨0, 4, extendPacket0 0x14800000⟩,
      ⟨0, 5, extendPacket0 0x14580000⟩,
      ⟨1, 2, extendPacket0 0x1e341088⟩,
      ⟨1, 3, extendPacket0 0xbe0000⟩,
      ⟨1, 4, extendPacket0 0x10650000⟩,
      ⟨1, 5, extendPacket0 0x11440000⟩,
      ⟨2, 4, extendPacket0 0x8880000⟩,
      ⟨2, 5, extendPacket0 0xd80000⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x430063, extendPacket0 0xb0021, extendPacket0 0x3032222⟩,
      ⟨extendPacket0 0x440026, extendPacket0 0xc0013, extendPacket0 0x48480a0a⟩,
      ⟨extendPacket0 0x55001a, extendPacket0 0xd0015, extendPacket0 0x90908a2⟩,
      ⟨extendPacket0 0x42002e, extendPacket0 0x120017, extendPacket0 0x4242208a⟩], [
      ⟨0, 1, extendPacket0 0x4dc723c4⟩,
      ⟨0, 2, extendPacket0 0x532b2115⟩,
      ⟨0, 3, extendPacket0 0x50502208⟩,
      ⟨0, 4, extendPacket0 0x508823a2⟩,
      ⟨0, 5, extendPacket0 0x23a2⟩,
      ⟨1, 2, extendPacket0 0x16640888⟩,
      ⟨1, 3, extendPacket0 0x10db2120⟩,
      ⟨1, 4, extendPacket0 0x12e70066⟩,
      ⟨2, 3, extendPacket0 0x2820328⟩,
      ⟨2, 4, extendPacket0 0x2820000⟩,
      ⟨3, 4, extendPacket0 0x1aa⟩,
      ⟨3, 5, extendPacket0 0x1aa⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x160014, extendPacket0 0x6000a, extendPacket0 0xa0a2828⟩,
      ⟨extendPacket0 0x6e0028, extendPacket0 0xe000c, extendPacket0 0x208a2a80⟩,
      ⟨extendPacket0 0x68001c, extendPacket0 0x10000e, extendPacket0 0x2a8002a8⟩], [
      ⟨0, 1, extendPacket0 0x23c4⟩,
      ⟨0, 2, extendPacket0 0x2115⟩,
      ⟨0, 3, extendPacket0 0x2208⟩,
      ⟨1, 2, extendPacket0 0xab40888⟩,
      ⟨1, 3, extendPacket0 0x208a2120⟩,
      ⟨1, 4, extendPacket0 0x8880066⟩,
      ⟨2, 3, extendPacket0 0x208a0328⟩,
      ⟨2, 4, extendPacket0 0x2820000⟩,
      ⟨3, 4, extendPacket0 0x208a0000⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x53003e, extendPacket0 0x13000f, extendPacket0 0x22116006⟩,
      ⟨extendPacket0 0x450032, extendPacket0 0x150019, extendPacket0 0x24096006⟩,
      ⟨extendPacket0 0x2c003e, extendPacket0 0x1c000f, extendPacket0 0x6180000⟩], [
      ⟨0, 1, extendPacket0 0x4e56916⟩,
      ⟨0, 2, extendPacket0 0x123f6916⟩,
      ⟨0, 3, extendPacket0 0x145823f1⟩,
      ⟨0, 4, extendPacket0 0xbe61ab⟩,
      ⟨1, 2, extendPacket0 0x1e340000⟩,
      ⟨1, 3, extendPacket0 0x30892115⟩,
      ⟨1, 4, extendPacket0 0xd80000⟩,
      ⟨2, 3, extendPacket0 0x2208031d⟩,
      ⟨2, 4, extendPacket0 0x8360000⟩,
      ⟨3, 4, extendPacket0 0xd801cc⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1244
