import Levine.ChartWalshData.SignedPivot4_5280Parts.Part011

namespace Levine.ChartWalshPrice.SignedPivot4_5280

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet12_ok : packet12.valid 4 5280 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5280 ledger0.rates packet12 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5280

namespace Levine.ChartWalshPrice.SignedPivot4_5280

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block12 : Section.Block 4 5280 := ⟨ledger0, packet12, ⟨packet12_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5280

namespace Levine.ChartWalshPrice.SignedPivot4_5280

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid12 : Section.Scores.paid block12 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5280

namespace Levine.ChartWalshPrice.SignedPivot4_5280

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket13 := widen 8 0 0

def packet13 : Section.Packet :=
  ⟨0, masks 8 0 [0xb2], 7, ![
    ⟨extendPacket13 0x31, extendPacket13 0x5405⟩,
    ⟨extendPacket13 0xd4, extendPacket13 0xc28⟩,
    ⟨extendPacket13 0xe8, extendPacket13 0xa80⟩,
    ⟨extendPacket13 0xc2, extendPacket13 0x1222⟩,
    ⟨extendPacket13 0x90, extendPacket13 0x6010⟩,
    ⟨extendPacket13 0x40, extendPacket13 0x1440⟩,
    ⟨extendPacket13 0xe0, extendPacket13 0x7500⟩], [
    ⟨16, [
      ⟨extendPacket13 0xe1, extendPacket13 0x31, extendPacket13 0x55⟩,
      ⟨extendPacket13 0x9, extendPacket13 0x35, extendPacket13 0x2094⟩,
      ⟨extendPacket13 0x1f, extendPacket13 0x3f, extendPacket13 0x4c8⟩,
      ⟨extendPacket13 0x5, extendPacket13 0x43, extendPacket13 0x528⟩,
      ⟨extendPacket13 0x13, extendPacket13 0x49, extendPacket13 0x2121⟩], [
      ⟨0, 2, extendPacket13 0x54c⟩,
      ⟨0, 3, extendPacket13 0x4111⟩,
      ⟨0, 4, extendPacket13 0x6001⟩,
      ⟨0, 5, extendPacket13 0x4111⟩,
      ⟨0, 6, extendPacket13 0x6001⟩,
      ⟨1, 2, extendPacket13 0x7cb⟩,
      ⟨1, 3, extendPacket13 0xf69⟩,
      ⟨1, 4, extendPacket13 0x549⟩,
      ⟨1, 5, extendPacket13 0x549⟩,
      ⟨1, 6, extendPacket13 0x549⟩,
      ⟨2, 3, extendPacket13 0x888⟩,
      ⟨2, 4, extendPacket13 0x2110⟩,
      ⟨2, 5, extendPacket13 0x549⟩,
      ⟨3, 4, extendPacket13 0x6001⟩,
      ⟨3, 5, extendPacket13 0x549⟩,
      ⟨3, 6, extendPacket13 0x549⟩,
      ⟨4, 5, extendPacket13 0x6001⟩,
      ⟨4, 6, extendPacket13 0x6001⟩]⟩,
    ⟨16, [
      ⟨extendPacket13 0xfe, extendPacket13 0xe, extendPacket13 0x140a⟩,
      ⟨extendPacket13 0x94, extendPacket13 0x22, extendPacket13 0x1860⟩,
      ⟨extendPacket13 0x82, extendPacket13 0x28, extendPacket13 0x660⟩,
      ⟨extendPacket13 0x56, extendPacket13 0x2a, extendPacket13 0xa0a⟩], [
      ⟨0, 1, extendPacket13 0x1420⟩,
      ⟨0, 2, extendPacket13 0x140a⟩,
      ⟨0, 3, extendPacket13 0x1420⟩,
      ⟨0, 5, extendPacket13 0x140a⟩,
      ⟨1, 2, extendPacket13 0x2a⟩,
      ⟨1, 3, extendPacket13 0xa20⟩,
      ⟨1, 5, extendPacket13 0x1169⟩,
      ⟨2, 3, extendPacket13 0x2a⟩,
      ⟨3, 5, extendPacket13 0x563⟩]⟩,
    ⟨16, [
      ⟨extendPacket13 0x3c, extendPacket13 0x6, extendPacket13 0x2a8⟩,
      ⟨extendPacket13 0x16, extendPacket13 0xa, extendPacket13 0xa0a⟩,
      ⟨extendPacket13 0x2a, extendPacket13 0xc, extendPacket13 0x8a2⟩], [
      ⟨1, 2, extendPacket13 0x888⟩,
      ⟨1, 3, extendPacket13 0x2a⟩,
      ⟨2, 3, extendPacket13 0x282⟩]⟩,
    ⟨16, [
      ⟨extendPacket13 0x31, extendPacket13 0x1, extendPacket13 0x5005⟩,
      ⟨extendPacket13 0xd, extendPacket13 0x7, extendPacket13 0x10a4⟩,
      ⟨extendPacket13 0x1b, extendPacket13 0xd, extendPacket13 0x40a1⟩], [
      ⟨0, 1, extendPacket13 0x1146⟩,
      ⟨0, 2, extendPacket13 0x5057⟩,
      ⟨0, 3, extendPacket13 0x4111⟩,
      ⟨1, 2, extendPacket13 0x282⟩,
      ⟨1, 3, extendPacket13 0xa20⟩,
      ⟨2, 3, extendPacket13 0x888⟩]⟩,
    ⟨16, [
      ⟨extendPacket13 0x8e, extendPacket13 0x5e, extendPacket13 0x198⟩,
      ⟨extendPacket13 0xc, extendPacket13 0x76, extendPacket13 0x78⟩,
      ⟨extendPacket13 0x1a, extendPacket13 0x7c, extendPacket13 0x1e0⟩], [
      ⟨0, 3, extendPacket13 0x4458⟩,
      ⟨1, 2, extendPacket13 0x282⟩,
      ⟨1, 3, extendPacket13 0x2a8⟩,
      ⟨1, 5, extendPacket13 0x19cb⟩,
      ⟨1, 6, extendPacket13 0x1143⟩,
      ⟨2, 5, extendPacket13 0x888⟩,
      ⟨3, 4, extendPacket13 0x4111⟩,
      ⟨3, 5, extendPacket13 0x549⟩,
      ⟨4, 5, extendPacket13 0x2110⟩,
      ⟨5, 6, extendPacket13 0x2110⟩]⟩,
    ⟨16, [
      ⟨extendPacket13 0x4, extendPacket13 0x32, extendPacket13 0x6060⟩,
      ⟨extendPacket13 0x12, extendPacket13 0x38, extendPacket13 0x6060⟩], [
      ⟨1, 3, extendPacket13 0x1420⟩,
      ⟨1, 4, extendPacket13 0x6001⟩,
      ⟨1, 5, extendPacket13 0x1143⟩,
      ⟨3, 4, extendPacket13 0x6001⟩,
      ⟨3, 5, extendPacket13 0x549⟩]⟩,
    ⟨16, [
      ⟨extendPacket13 0xe0, extendPacket13 0x40, extendPacket13 0x5500⟩,
      ⟨extendPacket13 0x1, extendPacket13 0x71, extendPacket13 0x5500⟩], [
      ⟨0, 4, extendPacket13 0x7142⟩,
      ⟨0, 5, extendPacket13 0x140a⟩,
      ⟨0, 6, extendPacket13 0x2110⟩,
      ⟨4, 5, extendPacket13 0x6001⟩,
      ⟨4, 6, extendPacket13 0x549⟩,
      ⟨5, 6, extendPacket13 0x2110⟩]⟩,
    ⟨16, [
      ⟨extendPacket13 0x8, extendPacket13 0x44, extendPacket13 0x4b00⟩,
      ⟨extendPacket13 0x17, extendPacket13 0x7b, extendPacket13 0x4b00⟩], [
      ⟨0, 1, extendPacket13 0x5052⟩,
      ⟨0, 2, extendPacket13 0x4e52⟩,
      ⟨0, 3, extendPacket13 0x4458⟩,
      ⟨0, 4, extendPacket13 0x6548⟩,
      ⟨0, 6, extendPacket13 0x2110⟩,
      ⟨1, 2, extendPacket13 0xa20⟩,
      ⟨1, 6, extendPacket13 0x1143⟩,
      ⟨2, 3, extendPacket13 0xa20⟩,
      ⟨2, 4, extendPacket13 0xa0a⟩,
      ⟨2, 5, extendPacket13 0xa0a⟩,
      ⟨2, 6, extendPacket13 0x549⟩,
      ⟨3, 6, extendPacket13 0x549⟩,
      ⟨4, 5, extendPacket13 0x6001⟩,
      ⟨4, 6, extendPacket13 0x549⟩,
      ⟨5, 6, extendPacket13 0x2110⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5280

namespace Levine.ChartWalshPrice.SignedPivot4_5280

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet13_ok : packet13.valid 4 5280 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5280 ledger0.rates packet13 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5280

namespace Levine.ChartWalshPrice.SignedPivot4_5280

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block13 : Section.Block 4 5280 := ⟨ledger0, packet13, ⟨packet13_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5280

namespace Levine.ChartWalshPrice.SignedPivot4_5280

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid13 : Section.Scores.paid block13 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5280

namespace Levine.ChartWalshPrice.SignedPivot4_5280

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket14 := widen 8 1 0

def packet14 : Section.Packet :=
  ⟨1, masks 8 1 [0x760093], 7, ![
    ⟨extendPacket14 0xb10051, extendPacket14 0x34014101⟩,
    ⟨extendPacket14 0xc200d4, extendPacket14 0x12220c28⟩,
    ⟨extendPacket14 0xe80008, extendPacket14 0xa807f80⟩,
    ⟨extendPacket14 0x8000c2, extendPacket14 0x60041222⟩,
    ⟨extendPacket14 0xd00060, extendPacket14 0x74501504⟩,
    ⟨extendPacket14 0x940040, extendPacket14 0x18681440⟩,
    ⟨extendPacket14 0xe00090, extendPacket14 0x75006010⟩], [
    ⟨16, [
      ⟨extendPacket14 0x31001e, extendPacket14 0x9000e, extendPacket14 0x5005410a⟩,
      ⟨extendPacket14 0x500056, extendPacket14 0x18002a, extendPacket14 0x14140a0a⟩,
      ⟨extendPacket14 0x90015, extendPacket14 0x1d0043, extendPacket14 0x8910909⟩,
      ⟨extendPacket14 0x56001d, extendPacket14 0x220047, extendPacket14 0xa0a4209⟩,
      ⟨extendPacket14 0xf001e, extendPacket14 0x27000e, extendPacket14 0x4830000⟩,
      ⟨extendPacket14 0x1d001e, extendPacket14 0x35000e, extendPacket14 0x42090000⟩], [
      ⟨0, 1, extendPacket14 0x53b0c44⟩,
      ⟨0, 2, extendPacket14 0x2b1f275b⟩,
      ⟨0, 3, extendPacket14 0x41144114⟩,
      ⟨0, 4, extendPacket14 0x551e0000⟩,
      ⟨0, 5, extendPacket14 0x242e0000⟩,
      ⟨0, 6, extendPacket14 0x6184⟩,
      ⟨1, 2, extendPacket14 0x2820000⟩,
      ⟨1, 3, extendPacket14 0xc44⟩,
      ⟨1, 4, extendPacket14 0x2a80000⟩,
      ⟨1, 5, extendPacket14 0x888002a⟩,
      ⟨1, 6, extendPacket14 0xc44⟩,
      ⟨2, 3, extendPacket14 0x6889064e⟩,
      ⟨2, 4, extendPacket14 0xd990000⟩,
      ⟨2, 5, extendPacket14 0x8880a0a⟩,
      ⟨2, 6, extendPacket14 0x64e⟩,
      ⟨3, 4, extendPacket14 0x44050000⟩,
      ⟨3, 5, extendPacket14 0x6001002a⟩,
      ⟨4, 5, extendPacket14 0x2a0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket14 0x94004f, extendPacket14 0x20000f, extendPacket14 0x1860208a⟩,
      ⟨extendPacket14 0xe00004, extendPacket14 0x400062, extendPacket14 0x55006018⟩,
      ⟨extendPacket14 0x7000c, extendPacket14 0x630066, extendPacket14 0x484804b0⟩,
      ⟨extendPacket14 0x1c0012, extendPacket14 0x6c0068, extendPacket14 0x5284422⟩], [
      ⟨0, 1, extendPacket14 0x328c413e⟩,
      ⟨0, 2, extendPacket14 0xa0a2090⟩,
      ⟨0, 3, extendPacket14 0x413e⟩,
      ⟨0, 4, extendPacket14 0x414c0000⟩,
      ⟨0, 5, extendPacket14 0x300e0000⟩,
      ⟨1, 2, extendPacket14 0x549⟩,
      ⟨1, 3, extendPacket14 0x6001002a⟩,
      ⟨1, 4, extendPacket14 0x5490000⟩,
      ⟨1, 5, extendPacket14 0x888002a⟩,
      ⟨1, 6, extendPacket14 0x1688002a⟩,
      ⟨2, 3, extendPacket14 0x25f3⟩,
      ⟨2, 5, extendPacket14 0x2a2090⟩,
      ⟨2, 6, extendPacket14 0xf1b2090⟩,
      ⟨3, 5, extendPacket14 0x602b002a⟩,
      ⟨3, 6, extendPacket14 0x511002a⟩,
      ⟨5, 6, extendPacket14 0x5630000⟩]⟩,
    ⟨16, [
      ⟨extendPacket14 0x2a0008, extendPacket14 0x60004, extendPacket14 0x8a26180⟩,
      ⟨extendPacket14 0x1b0011, extendPacket14 0xf0021, extendPacket14 0x4c804141⟩,
      ⟨extendPacket14 0x120019, extendPacket14 0x120025, extendPacket14 0x442220c1⟩], [
      ⟨0, 2, extendPacket14 0x2c8c64cd⟩,
      ⟨0, 3, extendPacket14 0x65100000⟩,
      ⟨0, 4, extendPacket14 0x240445d8⟩,
      ⟨0, 5, extendPacket14 0x4114⟩,
      ⟨1, 2, extendPacket14 0x2a1143⟩,
      ⟨1, 4, extendPacket14 0x2a0dc1⟩,
      ⟨1, 5, extendPacket14 0x1c82⟩,
      ⟨2, 3, extendPacket14 0x68890000⟩,
      ⟨2, 4, extendPacket14 0x4d50⟩,
      ⟨2, 5, extendPacket14 0x2cd4⟩,
      ⟨3, 4, extendPacket14 0x60010000⟩]⟩,
    ⟨16, [
      ⟨extendPacket14 0x140016, extendPacket14 0x28000a, extendPacket14 0x78001e00⟩,
      ⟨extendPacket14 0x60094, extendPacket14 0x3a0022, extendPacket14 0x1e001860⟩,
      ⟨extendPacket14 0x80082, extendPacket14 0x440028, extendPacket14 0x66000660⟩], [
      ⟨0, 1, extendPacket14 0x14200000⟩,
      ⟨0, 2, extendPacket14 0x140a0000⟩,
      ⟨0, 3, extendPacket14 0x140a0000⟩,
      ⟨0, 4, extendPacket14 0x140a0000⟩,
      ⟨0, 5, extendPacket14 0x14200000⟩,
      ⟨0, 6, extendPacket14 0x140a0000⟩,
      ⟨1, 2, extendPacket14 0x1b111420⟩,
      ⟨1, 3, extendPacket14 0x13990a20⟩,
      ⟨1, 4, extendPacket14 0x5490000⟩,
      ⟨1, 5, extendPacket14 0x13c110c6⟩,
      ⟨1, 6, extendPacket14 0x16880000⟩,
      ⟨2, 3, extendPacket14 0x60011420⟩,
      ⟨2, 4, extendPacket14 0xa0a0000⟩,
      ⟨2, 5, extendPacket14 0x1e00⟩,
      ⟨3, 5, extendPacket14 0x600104cc⟩,
      ⟨3, 6, extendPacket14 0x60010000⟩]⟩,
    ⟨16, [
      ⟨extendPacket14 0x130007, extendPacket14 0x4b002b, extendPacket14 0x1122004b⟩,
      ⟨extendPacket14 0x1a000f, extendPacket14 0x56002f, extendPacket14 0x1122004b⟩], [
      ⟨0, 1, extendPacket14 0x140a0000⟩,
      ⟨0, 2, extendPacket14 0x140a0549⟩,
      ⟨0, 3, extendPacket14 0x140a0000⟩,
      ⟨0, 4, extendPacket14 0x554645d8⟩,
      ⟨0, 5, extendPacket14 0x720000⟩,
      ⟨0, 6, extendPacket14 0x551e0000⟩,
      ⟨1, 2, extendPacket14 0x2a1169⟩,
      ⟨1, 3, extendPacket14 0x2a0000⟩,
      ⟨1, 4, extendPacket14 0x2a0dc1⟩,
      ⟨1, 5, extendPacket14 0x1c82⟩,
      ⟨1, 6, extendPacket14 0x14200000⟩,
      ⟨2, 3, extendPacket14 0x2a⟩,
      ⟨2, 4, extendPacket14 0x4d50⟩,
      ⟨2, 5, extendPacket14 0xc44⟩,
      ⟨2, 6, extendPacket14 0x5110000⟩,
      ⟨3, 6, extendPacket14 0x5110000⟩,
      ⟨4, 6, extendPacket14 0x5490000⟩,
      ⟨5, 6, extendPacket14 0x720000⟩]⟩,
    ⟨16, [
      ⟨extendPacket14 0xe10003, extendPacket14 0x190049, extendPacket14 0x550033⟩,
      ⟨extendPacket14 0x1000b, extendPacket14 0x59004d, extendPacket14 0x550033⟩], [
      ⟨0, 2, extendPacket14 0x6001⟩,
      ⟨0, 3, extendPacket14 0x65100000⟩,
      ⟨0, 6, extendPacket14 0x60016184⟩,
      ⟨2, 3, extendPacket14 0x2a⟩,
      ⟨2, 6, extendPacket14 0x4114⟩,
      ⟨3, 6, extendPacket14 0x24040000⟩,
      ⟨4, 6, extendPacket14 0x580000⟩]⟩,
    ⟨8, [
      ⟨extendPacket14 0x150031, extendPacket14 0x710011, extendPacket14 0x24095005⟩,
      ⟨extendPacket14 0xe0093, extendPacket14 0x7e0009, extendPacket14 0x208a1122⟩,
      ⟨extendPacket14 0x9b0047, extendPacket14 0x7000b, extendPacket14 0x4834803⟩,
      ⟨extendPacket14 0x1500b4, extendPacket14 0x710012, extendPacket14 0x924⟩], [
      ⟨0, 1, extendPacket14 0x23974833⟩,
      ⟨0, 2, extendPacket14 0x379d0000⟩,
      ⟨0, 3, extendPacket14 0x711a4091⟩,
      ⟨0, 4, extendPacket14 0x5490185⟩,
      ⟨0, 5, extendPacket14 0x5490000⟩,
      ⟨0, 6, extendPacket14 0x44050000⟩,
      ⟨1, 2, extendPacket14 0x11310563⟩,
      ⟨1, 3, extendPacket14 0x13b308a2⟩,
      ⟨1, 4, extendPacket14 0x7cb04e6⟩,
      ⟨1, 5, extendPacket14 0x2da0000⟩,
      ⟨1, 6, extendPacket14 0x2820000⟩,
      ⟨2, 3, extendPacket14 0x2821169⟩,
      ⟨2, 4, extendPacket14 0x2825c13⟩,
      ⟨2, 5, extendPacket14 0x2a80000⟩,
      ⟨2, 6, extendPacket14 0x2820000⟩,
      ⟨3, 5, extendPacket14 0x2a0000⟩]⟩,
    ⟨8, [
      ⟨extendPacket14 0x730059, extendPacket14 0x30005, extendPacket14 0x22221e00⟩,
      ⟨extendPacket14 0x42009b, extendPacket14 0xa000d, extendPacket14 0x22220c21⟩,
      ⟨extendPacket14 0x7300e5, extendPacket14 0x30013, extendPacket14 0x5005⟩,
      ⟨extendPacket14 0x7300bc, extendPacket14 0x30016, extendPacket14 0x4224⟩], [
      ⟨0, 1, extendPacket14 0x2820563⟩,
      ⟨0, 2, extendPacket14 0x4213⟩,
      ⟨0, 3, extendPacket14 0x711a0185⟩,
      ⟨0, 4, extendPacket14 0x414c445d⟩,
      ⟨0, 5, extendPacket14 0x720000⟩,
      ⟨1, 2, extendPacket14 0x1143⟩,
      ⟨1, 3, extendPacket14 0x13b30a20⟩,
      ⟨1, 4, extendPacket14 0x8a2⟩,
      ⟨2, 3, extendPacket14 0x549⟩,
      ⟨2, 4, extendPacket14 0x5a5d⟩]⟩,
    ⟨8, [
      ⟨extendPacket14 0x59008e, extendPacket14 0x5004e, extendPacket14 0x2a800198⟩,
      ⟨extendPacket14 0x6800f8, extendPacket14 0xc0054, extendPacket14 0x2a800a14⟩,
      ⟨extendPacket14 0x590068, extendPacket14 0x50014, extendPacket14 0x2a80⟩,
      ⟨extendPacket14 0x5900ed, extendPacket14 0x50017, extendPacket14 0x210c⟩], [
      ⟨0, 1, extendPacket14 0x2a804cc⟩,
      ⟨0, 2, extendPacket14 0x888245c⟩,
      ⟨0, 3, extendPacket14 0x711a0000⟩,
      ⟨0, 4, extendPacket14 0x414c4114⟩,
      ⟨0, 5, extendPacket14 0x720000⟩,
      ⟨1, 2, extendPacket14 0x185⟩,
      ⟨1, 3, extendPacket14 0x139904cc⟩,
      ⟨1, 4, extendPacket14 0x90d⟩,
      ⟨1, 6, extendPacket14 0x2818⟩,
      ⟨2, 3, extendPacket14 0x88825d9⟩,
      ⟨2, 4, extendPacket14 0x6889⟩,
      ⟨2, 6, extendPacket14 0x282⟩,
      ⟨3, 6, extendPacket14 0x2090⟩,
      ⟨4, 6, extendPacket14 0x2115⟩]⟩,
    ⟨8, [
      ⟨extendPacket14 0xd9001a, extendPacket14 0xd006c, extendPacket14 0x52801980⟩,
      ⟨extendPacket14 0x380085, extendPacket14 0x140003, extendPacket14 0x52800909⟩,
      ⟨extendPacket14 0xd9008d, extendPacket14 0xd0007, extendPacket14 0x1089⟩], [
      ⟨0, 1, extendPacket14 0xc44⟩,
      ⟨0, 2, extendPacket14 0x282158f⟩,
      ⟨0, 3, extendPacket14 0x711a0000⟩,
      ⟨0, 4, extendPacket14 0x300e0000⟩,
      ⟨1, 2, extendPacket14 0xdeb⟩,
      ⟨1, 3, extendPacket14 0xc44⟩,
      ⟨1, 5, extendPacket14 0x1c82⟩,
      ⟨1, 6, extendPacket14 0xc44⟩,
      ⟨2, 3, extendPacket14 0x28215a5⟩,
      ⟨2, 4, extendPacket14 0x2820000⟩,
      ⟨2, 5, extendPacket14 0x158f⟩,
      ⟨2, 6, extendPacket14 0x158f⟩,
      ⟨3, 4, extendPacket14 0x60010000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5280

namespace Levine.ChartWalshPrice.SignedPivot4_5280

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet14_ok : packet14.valid 4 5280 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5280 ledger0.rates packet14 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5280

namespace Levine.ChartWalshPrice.SignedPivot4_5280

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block14 : Section.Block 4 5280 := ⟨ledger0, packet14, ⟨packet14_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5280
