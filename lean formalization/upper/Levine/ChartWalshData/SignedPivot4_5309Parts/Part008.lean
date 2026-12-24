import Levine.ChartWalshData.SignedPivot4_5309Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot4_5309

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 4 5309 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5309 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5309

namespace Levine.ChartWalshPrice.SignedPivot4_5309

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 4 5309 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5309

namespace Levine.ChartWalshPrice.SignedPivot4_5309

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid2 : Section.Scores.paid block2 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5309

namespace Levine.ChartWalshPrice.SignedPivot4_5309

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 8 0 0

def packet3 : Section.Packet :=
  ⟨0, masks 8 0 [0xf6, 0x18], 6, ![
    ⟨extendPacket3 0x59, extendPacket3 0x3cc1⟩,
    ⟨extendPacket3 0x82, extendPacket3 0x2422⟩,
    ⟨extendPacket3 0xc0, extendPacket3 0x5444⟩,
    ⟨extendPacket3 0x38, extendPacket3 0x7ed0⟩,
    ⟨extendPacket3 0x7c, extendPacket3 0x10a8⟩,
    ⟨extendPacket3 0xa0, extendPacket3 0x4300⟩], [
    ⟨16, [
      ⟨extendPacket3 0x1b, extendPacket3 0x7, extendPacket3 0x483⟩,
      ⟨extendPacket3 0xfe, extendPacket3 0x12, extendPacket3 0x140a⟩,
      ⟨extendPacket3 0x1d, extendPacket3 0x19, extendPacket3 0x1089⟩], [
      ⟨0, 1, extendPacket3 0x145f⟩,
      ⟨0, 2, extendPacket3 0x6589⟩,
      ⟨0, 3, extendPacket3 0x5587⟩,
      ⟨0, 4, extendPacket3 0x99⟩,
      ⟨1, 2, extendPacket3 0x2013⟩,
      ⟨1, 3, extendPacket3 0x468⟩,
      ⟨1, 4, extendPacket3 0x48e⟩,
      ⟨3, 4, extendPacket3 0x2a⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x6, extendPacket3 0x1e, extendPacket3 0x1e00⟩,
      ⟨extendPacket3 0xf9, extendPacket3 0x21, extendPacket3 0x780⟩,
      ⟨extendPacket3 0x1a, extendPacket3 0x2a, extendPacket3 0x1980⟩], [
      ⟨0, 1, extendPacket3 0x4a4⟩,
      ⟨0, 2, extendPacket3 0x1c82⟩,
      ⟨0, 3, extendPacket3 0x48e⟩,
      ⟨0, 4, extendPacket3 0x1c64⟩,
      ⟨0, 5, extendPacket3 0x1f5e⟩,
      ⟨1, 5, extendPacket3 0x310⟩,
      ⟨2, 3, extendPacket3 0x389⟩,
      ⟨3, 4, extendPacket3 0x345⟩,
      ⟨3, 5, extendPacket3 0x345⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0xf8, extendPacket3 0xc, extendPacket3 0xa14⟩,
      ⟨extendPacket3 0xa7, extendPacket3 0x13, extendPacket3 0x4b⟩,
      ⟨extendPacket3 0x1, extendPacket3 0x2d, extendPacket3 0x55⟩,
      ⟨extendPacket3 0x1c, extendPacket3 0x34, extendPacket3 0x2a8⟩,
      ⟨extendPacket3 0xdb, extendPacket3 0x3, extendPacket3 0x8a2⟩], [
      ⟨0, 1, extendPacket3 0xcb5⟩,
      ⟨0, 2, extendPacket3 0x2c15⟩,
      ⟨0, 3, extendPacket3 0x811⟩,
      ⟨0, 4, extendPacket3 0x99⟩,
      ⟨0, 5, extendPacket3 0x99⟩,
      ⟨1, 2, extendPacket3 0x2451⟩,
      ⟨1, 4, extendPacket3 0x2a⟩,
      ⟨2, 3, extendPacket3 0x42c8⟩,
      ⟨2, 4, extendPacket3 0x2a⟩,
      ⟨2, 5, extendPacket3 0x4204⟩,
      ⟨3, 4, extendPacket3 0x345⟩,
      ⟨3, 5, extendPacket3 0x4251⟩,
      ⟨4, 5, extendPacket3 0x2a⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5309

namespace Levine.ChartWalshPrice.SignedPivot4_5309

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 4 5309 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5309 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5309

namespace Levine.ChartWalshPrice.SignedPivot4_5309

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 4 5309 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5309

namespace Levine.ChartWalshPrice.SignedPivot4_5309

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid3 : Section.Scores.paid block3 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5309

namespace Levine.ChartWalshPrice.SignedPivot4_5309

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 8 1 0

def packet4 : Section.Packet :=
  ⟨1, masks 8 1 [0x5c0061], 7, ![
    ⟨extendPacket4 0xf10082, extendPacket4 0x412422⟩,
    ⟨extendPacket4 0x820094, extendPacket4 0x24223a28⟩,
    ⟨extendPacket4 0x9400e8, extendPacket4 0x3a282a80⟩,
    ⟨extendPacket4 0x800080, extendPacket4 0x42444244⟩,
    ⟨extendPacket4 0xd000b1, extendPacket4 0x54501641⟩,
    ⟨extendPacket4 0xe80090, extendPacket4 0x2a804250⟩,
    ⟨extendPacket4 0xa000e0, extendPacket4 0x43005500⟩], [
    ⟨16, [
      ⟨extendPacket4 0xd000f8, extendPacket4 0x10002c, extendPacket4 0x50502a80⟩,
      ⟨extendPacket4 0x210008, extendPacket4 0x110044, extendPacket4 0x44111980⟩,
      ⟨extendPacket4 0x50001e, extendPacket4 0x180047, extendPacket4 0x1414208a⟩,
      ⟨extendPacket4 0x46001c, extendPacket4 0x1e004e, extendPacket4 0x1e02a8⟩,
      ⟨extendPacket4 0x1900f2, extendPacket4 0x210061, extendPacket4 0x20c11122⟩,
      ⟨extendPacket4 0xfe00f8, extendPacket4 0x26002c, extendPacket4 0x208a0000⟩], [
      ⟨0, 1, extendPacket4 0x2498273e⟩,
      ⟨0, 2, extendPacket4 0x79e⟩,
      ⟨0, 3, extendPacket4 0x429820a0⟩,
      ⟨0, 4, extendPacket4 0x550000⟩,
      ⟨0, 5, extendPacket4 0x3d925a3⟩,
      ⟨0, 6, extendPacket4 0x31a9⟩,
      ⟨1, 2, extendPacket4 0x1123⟩,
      ⟨1, 3, extendPacket4 0x44702c8⟩,
      ⟨1, 4, extendPacket4 0x7f0556⟩,
      ⟨1, 5, extendPacket4 0x208a1981⟩,
      ⟨1, 6, extendPacket4 0x8a2⟩,
      ⟨2, 3, extendPacket4 0x104d0a40⟩,
      ⟨2, 4, extendPacket4 0x7f0000⟩,
      ⟨2, 5, extendPacket4 0x208a02c8⟩,
      ⟨2, 6, extendPacket4 0x79e⟩,
      ⟨5, 6, extendPacket4 0x503⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0xe800a7, extendPacket4 0x200013, extendPacket4 0x2a80004b⟩,
      ⟨extendPacket4 0x5100e0, extendPacket4 0x410040, extendPacket4 0x41415500⟩,
      ⟨extendPacket4 0x150051, extendPacket4 0x550050, extendPacket4 0x28284141⟩,
      ⟨extendPacket4 0x17001a, extendPacket4 0x5f0065, extendPacket4 0x4b4b10c2⟩,
      ⟨extendPacket4 0x1a000c, extendPacket4 0x720066, extendPacket4 0x8a204c8⟩], [
      ⟨0, 1, extendPacket4 0x24e7208a⟩,
      ⟨0, 2, extendPacket4 0x5525a3⟩,
      ⟨0, 3, extendPacket4 0x3d90529⟩,
      ⟨0, 4, extendPacket4 0x4470503⟩,
      ⟨0, 5, extendPacket4 0x503⟩,
      ⟨0, 6, extendPacket4 0x140a⟩,
      ⟨1, 2, extendPacket4 0x2a31a9⟩,
      ⟨1, 3, extendPacket4 0x468a02e2⟩,
      ⟨1, 4, extendPacket4 0x20a007cb⟩,
      ⟨1, 5, extendPacket4 0x3a61109⟩,
      ⟨1, 6, extendPacket4 0x2714029d⟩,
      ⟨2, 3, extendPacket4 0x8880000⟩,
      ⟨2, 4, extendPacket4 0x8a20000⟩,
      ⟨2, 5, extendPacket4 0x23060000⟩,
      ⟨2, 6, extendPacket4 0x41140000⟩,
      ⟨3, 4, extendPacket4 0x468a468a⟩,
      ⟨3, 6, extendPacket4 0x3d902c8⟩,
      ⟨4, 5, extendPacket4 0x38c0000⟩,
      ⟨4, 6, extendPacket4 0x7cb0503⟩,
      ⟨5, 6, extendPacket4 0x8880000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x1b00e8, extendPacket4 0x2b0004, extendPacket4 0x40a12a80⟩,
      ⟨extendPacket4 0xd00f6, extendPacket4 0x2d0043, extendPacket4 0x52800a0a⟩,
      ⟨extendPacket4 0xf200f4, extendPacket4 0x52004a, extendPacket4 0x12122828⟩,
      ⟨extendPacket4 0x3000a, extendPacket4 0x53004d, extendPacket4 0x3308a2⟩], [
      ⟨0, 1, extendPacket4 0x2a002a⟩,
      ⟨0, 2, extendPacket4 0x103202b7⟩,
      ⟨0, 3, extendPacket4 0x3d9208a⟩,
      ⟨0, 4, extendPacket4 0x550000⟩,
      ⟨0, 5, extendPacket4 0x550000⟩,
      ⟨0, 6, extendPacket4 0x5520a0⟩,
      ⟨1, 2, extendPacket4 0x34802217⟩,
      ⟨1, 3, extendPacket4 0x46a00888⟩,
      ⟨1, 5, extendPacket4 0x20a00000⟩,
      ⟨1, 6, extendPacket4 0x43808a2⟩,
      ⟨2, 3, extendPacket4 0x18900888⟩,
      ⟨2, 4, extendPacket4 0x14200000⟩,
      ⟨2, 5, extendPacket4 0x30920000⟩,
      ⟨2, 6, extendPacket4 0x5280029d⟩,
      ⟨3, 4, extendPacket4 0x7cb0000⟩,
      ⟨3, 5, extendPacket4 0xb510000⟩,
      ⟨4, 6, extendPacket4 0x4470000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x160016, extendPacket4 0x60003, extendPacket4 0xa0a0a0a⟩,
      ⟨extendPacket4 0x20002, extendPacket4 0xa0009, extendPacket4 0x22222222⟩,
      ⟨extendPacket4 0x140014, extendPacket4 0xc000a, extendPacket4 0x28282828⟩], [
      ⟨0, 1, extendPacket4 0x2d2b⟩,
      ⟨0, 3, extendPacket4 0x2a⟩,
      ⟨1, 2, extendPacket4 0x2c3a0000⟩,
      ⟨1, 3, extendPacket4 0x2a0a6a⟩,
      ⟨1, 4, extendPacket4 0x556⟩,
      ⟨2, 3, extendPacket4 0xb7b0000⟩,
      ⟨2, 4, extendPacket4 0x4470000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0xf300fe, extendPacket4 0xb0007, extendPacket4 0x2424208a⟩,
      ⟨extendPacket4 0xf00fc, extendPacket4 0x27000e, extendPacket4 0x348002a8⟩,
      ⟨extendPacket4 0xfc0012, extendPacket4 0x2c0021, extendPacket4 0x10a42222⟩], [
      ⟨0, 1, extendPacket4 0x2a⟩,
      ⟨0, 2, extendPacket4 0x103202b7⟩,
      ⟨0, 3, extendPacket4 0x38c0000⟩,
      ⟨0, 5, extendPacket4 0x38c208a⟩,
      ⟨1, 2, extendPacket4 0x14202217⟩,
      ⟨1, 3, extendPacket4 0x27140a6a⟩,
      ⟨1, 5, extendPacket4 0x7b402e2⟩,
      ⟨2, 3, extendPacket4 0x13940888⟩,
      ⟨2, 5, extendPacket4 0x23060000⟩,
      ⟨3, 5, extendPacket4 0x38c0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0xc0031, extendPacket4 0x740018, extendPacket4 0x7805005⟩,
      ⟨extendPacket4 0x180006, extendPacket4 0x78002b, extendPacket4 0x7801414⟩,
      ⟨extendPacket4 0xc0021, extendPacket4 0x740030, extendPacket4 0x4411⟩], [
      ⟨0, 1, extendPacket4 0x1394⟩,
      ⟨0, 3, extendPacket4 0x7b4⟩,
      ⟨0, 4, extendPacket4 0x57c⟩,
      ⟨0, 5, extendPacket4 0x55⟩,
      ⟨1, 2, extendPacket4 0x27140000⟩,
      ⟨1, 3, extendPacket4 0x43802b7⟩,
      ⟨1, 4, extendPacket4 0x1420⟩,
      ⟨1, 5, extendPacket4 0x232c1394⟩,
      ⟨1, 6, extendPacket4 0x4380000⟩,
      ⟨2, 3, extendPacket4 0x8a20000⟩,
      ⟨2, 5, extendPacket4 0x20a00000⟩,
      ⟨2, 6, extendPacket4 0x3a60000⟩,
      ⟨3, 4, extendPacket4 0x55⟩,
      ⟨3, 5, extendPacket4 0x88843dc⟩,
      ⟨3, 6, extendPacket4 0x3d90000⟩,
      ⟨4, 5, extendPacket4 0x55⟩,
      ⟨4, 6, extendPacket4 0x4470000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0xfd0004, extendPacket4 0x750022, extendPacket4 0x1984830⟩,
      ⟨extendPacket4 0xe00fa, extendPacket4 0x7e0025, extendPacket4 0x1984830⟩], [
      ⟨0, 1, extendPacket4 0x4382ab5⟩,
      ⟨0, 2, extendPacket4 0x2a223d⟩,
      ⟨0, 3, extendPacket4 0x4141⟩,
      ⟨0, 4, extendPacket4 0x4120000⟩,
      ⟨0, 5, extendPacket4 0x38c0055⟩,
      ⟨0, 6, extendPacket4 0x38c0000⟩,
      ⟨1, 2, extendPacket4 0x38c2802⟩,
      ⟨1, 3, extendPacket4 0x7e14141⟩,
      ⟨1, 4, extendPacket4 0x550000⟩,
      ⟨1, 5, extendPacket4 0x38c0055⟩,
      ⟨1, 6, extendPacket4 0x7b40000⟩,
      ⟨2, 3, extendPacket4 0x4a3a4141⟩,
      ⟨2, 5, extendPacket4 0x55⟩,
      ⟨2, 6, extendPacket4 0x42b20000⟩,
      ⟨3, 4, extendPacket4 0x4120000⟩,
      ⟨3, 5, extendPacket4 0x8880000⟩,
      ⟨3, 6, extendPacket4 0x3d90000⟩,
      ⟨4, 6, extendPacket4 0x4470000⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0xf000f0, extendPacket4 0x580068, extendPacket4 0x55004114⟩,
      ⟨extendPacket4 0x10018, extendPacket4 0x59006c, extendPacket4 0x5506180⟩,
      ⟨extendPacket4 0x48000e, extendPacket4 0x60006f, extendPacket4 0x6180001e⟩,
      ⟨extendPacket4 0xff0094, extendPacket4 0x7f0002, extendPacket4 0x1982828⟩,
      ⟨extendPacket4 0x65006a, extendPacket4 0x50005, extendPacket4 0x304808a2⟩], [
      ⟨0, 1, extendPacket4 0x24982d2b⟩,
      ⟨0, 2, extendPacket4 0x13942589⟩,
      ⟨0, 3, extendPacket4 0x20df⟩,
      ⟨0, 5, extendPacket4 0x38c20df⟩,
      ⟨0, 6, extendPacket4 0x208a⟩,
      ⟨1, 2, extendPacket4 0x38c0a3f⟩,
      ⟨1, 3, extendPacket4 0x3d908dd⟩,
      ⟨1, 4, extendPacket4 0x550556⟩,
      ⟨1, 5, extendPacket4 0x38c029d⟩,
      ⟨1, 6, extendPacket4 0x232c029d⟩,
      ⟨2, 3, extendPacket4 0x1b49499c⟩,
      ⟨2, 4, extendPacket4 0x10180000⟩,
      ⟨2, 5, extendPacket4 0x208a029d⟩,
      ⟨2, 6, extendPacket4 0x13be079e⟩,
      ⟨3, 4, extendPacket4 0x41410000⟩,
      ⟨3, 5, extendPacket4 0x49c90000⟩,
      ⟨3, 6, extendPacket4 0x3d90000⟩,
      ⟨4, 5, extendPacket4 0x3d90000⟩,
      ⟨4, 6, extendPacket4 0x38c0000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5309

namespace Levine.ChartWalshPrice.SignedPivot4_5309

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 4 5309 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5309 ledger0.rates packet4 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5309

namespace Levine.ChartWalshPrice.SignedPivot4_5309

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block4 : Section.Block 4 5309 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5309
