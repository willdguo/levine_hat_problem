import Levine.ChartWalshData.SignedPivot4_395Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot4_395

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 395 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 395 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_395

namespace Levine.ChartWalshPrice.SignedPivot4_395

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 395 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_395

namespace Levine.ChartWalshPrice.SignedPivot4_395

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid0 : Section.Scores.paid block0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_395

namespace Levine.ChartWalshPrice.SignedPivot4_395

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 1 0

def packet1 : Section.Packet :=
  ⟨1, masks 8 1 [0xd20081, 0x5500d4], 6, ![
    ⟨extendPacket1 0xb10052, extendPacket1 0x41616722⟩,
    ⟨extendPacket1 0x80008, extendPacket1 0x7f807f80⟩,
    ⟨extendPacket1 0xd20050, extendPacket1 0x73220144⟩,
    ⟨extendPacket1 0x200020, extendPacket1 0x300030⟩,
    ⟨extendPacket1 0x500064, extendPacket1 0x1447908⟩,
    ⟨extendPacket1 0xe400b1, extendPacket1 0x6d084161⟩], [
    ⟨16, [
      ⟨extendPacket1 0x4b005a, extendPacket1 0xf0003, extendPacket1 0x89108a2⟩,
      ⟨extendPacket1 0x330002, extendPacket1 0x150005, extendPacket1 0x33004422⟩,
      ⟨extendPacket1 0x130034, extendPacket1 0x1d0014, extendPacket1 0x11114848⟩,
      ⟨extendPacket1 0x8f003c, extendPacket1 0x270016, extendPacket1 0x208a04c8⟩,
      ⟨extendPacket1 0x16005a, extendPacket1 0x2c0003, extendPacket1 0xa0a0000⟩], [
      ⟨0, 1, extendPacket1 0x9070482⟩,
      ⟨0, 2, extendPacket1 0x2820033⟩,
      ⟨0, 4, extendPacket1 0x334c81⟩,
      ⟨0, 5, extendPacket1 0x1bc0000⟩,
      ⟨1, 2, extendPacket1 0x330888⟩,
      ⟨1, 3, extendPacket1 0x13bc0000⟩,
      ⟨1, 4, extendPacket1 0x22080888⟩,
      ⟨1, 5, extendPacket1 0x298d0076⟩,
      ⟨2, 3, extendPacket1 0x18f0000⟩,
      ⟨2, 5, extendPacket1 0x2b10000⟩,
      ⟨3, 4, extendPacket1 0x330000⟩,
      ⟨3, 5, extendPacket1 0x18f0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x8000a, extendPacket1 0x20007, extendPacket1 0x34801980⟩,
      ⟨extendPacket1 0xda0028, extendPacket1 0x6000a, extendPacket1 0x8a20780⟩,
      ⟨extendPacket1 0x430044, extendPacket1 0xd0018, extendPacket1 0x30301818⟩,
      ⟨extendPacket1 0xfa004c, extendPacket1 0xe001a, extendPacket1 0xc120618⟩], [
      ⟨0, 1, extendPacket1 0x30081088⟩,
      ⟨0, 3, extendPacket1 0x1bc0000⟩,
      ⟨0, 4, extendPacket1 0xd85⟩,
      ⟨1, 2, extendPacket1 0x348019ca⟩,
      ⟨1, 3, extendPacket1 0x3c3b19bc⟩,
      ⟨1, 4, extendPacket1 0x1b0d⟩,
      ⟨1, 5, extendPacket1 0x76⟩,
      ⟨2, 3, extendPacket1 0x18f0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x910022, extendPacket1 0x9000d, extendPacket1 0x41412244⟩,
      ⟨extendPacket1 0x28002a, extendPacket1 0xa000f, extendPacket1 0x4b0008c4⟩,
      ⟨extendPacket1 0x360016, extendPacket1 0x240019, extendPacket1 0xa0a0a0a⟩,
      ⟨extendPacket1 0x87001e, extendPacket1 0x25001b, extendPacket1 0x4b208a⟩], [
      ⟨0, 1, extendPacket1 0x423a2802⟩,
      ⟨0, 2, extendPacket1 0x2c72208⟩,
      ⟨0, 3, extendPacket1 0x450000⟩,
      ⟨0, 4, extendPacket1 0x2a80⟩,
      ⟨0, 5, extendPacket1 0x1f90000⟩,
      ⟨1, 2, extendPacket1 0xa3908cd⟩,
      ⟨1, 3, extendPacket1 0xa0a0000⟩,
      ⟨1, 4, extendPacket1 0x888⟩,
      ⟨1, 5, extendPacket1 0x9070000⟩,
      ⟨2, 5, extendPacket1 0x2b10000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x3b0008, extendPacket1 0x170002, extendPacket1 0x4832a80⟩,
      ⟨extendPacket1 0x1b0036, extendPacket1 0x1f0011, extendPacket1 0x330a0a⟩,
      ⟨extendPacket1 0x1e003e, extendPacket1 0x2e0013, extendPacket1 0x198208a⟩,
      ⟨extendPacket1 0x50008, extendPacket1 0x310002, extendPacket1 0x5280000⟩], [
      ⟨0, 1, extendPacket1 0x4880282⟩,
      ⟨0, 2, extendPacket1 0x1bc0000⟩,
      ⟨0, 3, extendPacket1 0x330000⟩,
      ⟨0, 4, extendPacket1 0x40b82a80⟩,
      ⟨0, 5, extendPacket1 0x4fe0000⟩,
      ⟨1, 2, extendPacket1 0x5340000⟩,
      ⟨1, 3, extendPacket1 0x18f0000⟩,
      ⟨1, 4, extendPacket1 0x408b0888⟩,
      ⟨1, 5, extendPacket1 0x4880000⟩,
      ⟨2, 3, extendPacket1 0x18f0000⟩,
      ⟨2, 5, extendPacket1 0x1bc0000⟩,
      ⟨3, 4, extendPacket1 0x330000⟩,
      ⟨3, 5, extendPacket1 0x1bc0000⟩,
      ⟨4, 5, extendPacket1 0x1ca0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x820014, extendPacket1 0x14001c, extendPacket1 0x60060078⟩,
      ⟨extendPacket1 0x8a001c, extendPacket1 0x16001e, extendPacket1 0x1860078⟩,
      ⟨extendPacket1 0x3e0014, extendPacket1 0x26001c, extendPacket1 0x61800000⟩], [
      ⟨0, 1, extendPacket1 0x44300934⟩,
      ⟨0, 4, extendPacket1 0xb85⟩,
      ⟨0, 5, extendPacket1 0x44300000⟩,
      ⟨1, 2, extendPacket1 0x330000⟩,
      ⟨1, 3, extendPacket1 0x33⟩,
      ⟨1, 4, extendPacket1 0x618e030d⟩,
      ⟨1, 5, extendPacket1 0x23870076⟩,
      ⟨2, 5, extendPacket1 0x2b10000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_395

namespace Levine.ChartWalshPrice.SignedPivot4_395

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 395 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 395 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_395

namespace Levine.ChartWalshPrice.SignedPivot4_395

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 395 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_395

namespace Levine.ChartWalshPrice.SignedPivot4_395

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid1 : Section.Scores.paid block1 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_395

namespace Levine.ChartWalshPrice.SignedPivot4_395

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 1 0

def packet2 : Section.Packet :=
  ⟨1, masks 8 1 [0x870081], 7, ![
    ⟨extendPacket2 0xf10052, extendPacket2 0x40216722⟩,
    ⟨extendPacket2 0xd20064, extendPacket2 0x73227908⟩,
    ⟨extendPacket2 0x80008, extendPacket2 0x7f807f80⟩,
    ⟨extendPacket2 0x100010, extendPacket2 0x40004⟩,
    ⟨extendPacket2 0x200020, extendPacket2 0x300030⟩,
    ⟨extendPacket2 0x400040, extendPacket2 0x1400140⟩,
    ⟨extendPacket2 0xe400f1, extendPacket2 0x6d084021⟩], [
    ⟨16, [
      ⟨extendPacket2 0xb0042, extendPacket2 0x170009, extendPacket2 0x8a20606⟩,
      ⟨extendPacket2 0x130026, extendPacket2 0x1b000b, extendPacket2 0x11111806⟩,
      ⟨extendPacket2 0x910018, extendPacket2 0x31000c, extendPacket2 0x41410780⟩,
      ⟨extendPacket2 0x89004a, extendPacket2 0x3d000d, extendPacket2 0x2d01806⟩,
      ⟨extendPacket2 0x26002e, extendPacket2 0x4a000f, extendPacket2 0xa0a0186⟩,
      ⟨extendPacket2 0xd0042, extendPacket2 0x4d0009, extendPacket2 0x50280000⟩], [
      ⟨0, 1, extendPacket2 0x43c30bc0⟩,
      ⟨0, 2, extendPacket2 0x9420e88⟩,
      ⟨0, 3, extendPacket2 0x408b0000⟩,
      ⟨0, 5, extendPacket2 0x408b0000⟩,
      ⟨0, 6, extendPacket2 0x40b80000⟩,
      ⟨1, 2, extendPacket2 0x57fa1a82⟩,
      ⟨1, 3, extendPacket2 0x330000⟩,
      ⟨1, 4, extendPacket2 0x53720000⟩,
      ⟨1, 5, extendPacket2 0x2b10000⟩,
      ⟨1, 6, extendPacket2 0x140a0000⟩,
      ⟨2, 3, extendPacket2 0x8880000⟩,
      ⟨2, 4, extendPacket2 0x9710000⟩,
      ⟨2, 5, extendPacket2 0x1ca0000⟩,
      ⟨2, 6, extendPacket2 0xa0a0000⟩,
      ⟨3, 5, extendPacket2 0x1ca0000⟩,
      ⟨4, 5, extendPacket2 0x330000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x230048, extendPacket2 0x30024, extendPacket2 0x3035280⟩,
      ⟨extendPacket2 0x80002, extendPacket2 0x40029, extendPacket2 0x7800660⟩,
      ⟨extendPacket2 0xda0034, extendPacket2 0x6002a, extendPacket2 0x8a24848⟩,
      ⟨extendPacket2 0x3000a, extendPacket2 0x13002d, extendPacket2 0x331860⟩,
      ⟨extendPacket2 0xfa003c, extendPacket2 0x16002e, extendPacket2 0xc1204c8⟩], [
      ⟨0, 1, extendPacket2 0x3485481⟩,
      ⟨0, 2, extendPacket2 0x4e30⟩,
      ⟨0, 3, extendPacket2 0x4209⟩,
      ⟨0, 4, extendPacket2 0x330000⟩,
      ⟨1, 2, extendPacket2 0x7c00888⟩,
      ⟨1, 3, extendPacket2 0x1142⟩,
      ⟨2, 3, extendPacket2 0x1ca⟩,
      ⟨2, 4, extendPacket2 0xc330000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x2b0012, extendPacket2 0x70021, extendPacket2 0x4832442⟩,
      ⟨extendPacket2 0x180024, extendPacket2 0xc0022, extendPacket2 0x1e003048⟩,
      ⟨extendPacket2 0x36001a, extendPacket2 0x420025, extendPacket2 0xa0a10c2⟩,
      ⟨extendPacket2 0x1d002c, extendPacket2 0x450026, extendPacket2 0x108904c8⟩], [
      ⟨0, 1, extendPacket2 0x51c33480⟩,
      ⟨0, 2, extendPacket2 0x44300482⟩,
      ⟨0, 6, extendPacket2 0x1f90000⟩,
      ⟨1, 2, extendPacket2 0x4ab21088⟩,
      ⟨1, 3, extendPacket2 0x12000000⟩,
      ⟨1, 6, extendPacket2 0x16bb0000⟩,
      ⟨2, 3, extendPacket2 0xc000000⟩,
      ⟨2, 6, extendPacket2 0x8880000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x1b0036, extendPacket2 0x1f0003, extendPacket2 0x4c800a0a⟩,
      ⟨extendPacket2 0x480008, extendPacket2 0x240004, extendPacket2 0x78002a80⟩,
      ⟨extendPacket2 0x35003e, extendPacket2 0x510007, extendPacket2 0x2409208a⟩,
      ⟨extendPacket2 0x3d0036, extendPacket2 0x550003, extendPacket2 0x10890000⟩], [
      ⟨0, 1, extendPacket2 0x30082a80⟩,
      ⟨0, 2, extendPacket2 0x48030282⟩,
      ⟨0, 3, extendPacket2 0x40b80000⟩,
      ⟨0, 5, extendPacket2 0x40b80000⟩,
      ⟨1, 2, extendPacket2 0x68890888⟩,
      ⟨1, 3, extendPacket2 0x1f90000⟩,
      ⟨1, 4, extendPacket2 0x71490000⟩,
      ⟨1, 5, extendPacket2 0x32b90000⟩,
      ⟨1, 6, extendPacket2 0x34800000⟩,
      ⟨2, 3, extendPacket2 0xdca0000⟩,
      ⟨2, 4, extendPacket2 0x9420000⟩,
      ⟨2, 5, extendPacket2 0xa0a0000⟩,
      ⟨2, 6, extendPacket2 0x4880000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x330044, extendPacket2 0xb0012, extendPacket2 0x3031818⟩,
      ⟨extendPacket2 0x820016, extendPacket2 0x2a0013, extendPacket2 0x22221e00⟩,
      ⟨extendPacket2 0x15004c, extendPacket2 0x410016, extendPacket2 0x21210618⟩], [
      ⟨0, 1, extendPacket2 0x223b13c0⟩,
      ⟨0, 2, extendPacket2 0xf71⟩,
      ⟨0, 3, extendPacket2 0x330000⟩,
      ⟨0, 6, extendPacket2 0x330000⟩,
      ⟨1, 2, extendPacket2 0x348⟩,
      ⟨1, 3, extendPacket2 0x21400000⟩,
      ⟨1, 5, extendPacket2 0x223b0000⟩,
      ⟨1, 6, extendPacket2 0x21400000⟩,
      ⟨2, 4, extendPacket2 0x33⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x3b0006, extendPacket2 0xf001b, extendPacket2 0x4830618⟩,
      ⟨extendPacket2 0x8a0038, extendPacket2 0x2e001c, extendPacket2 0x8a26600⟩,
      ⟨extendPacket2 0x5000e, extendPacket2 0x49001f, extendPacket2 0xc216018⟩], [
      ⟨0, 1, extendPacket2 0x336dc1⟩,
      ⟨0, 2, extendPacket2 0x8bb0f71⟩,
      ⟨0, 6, extendPacket2 0x330000⟩,
      ⟨1, 2, extendPacket2 0xc000348⟩,
      ⟨1, 5, extendPacket2 0x330000⟩,
      ⟨2, 4, extendPacket2 0x33⟩,
      ⟨2, 5, extendPacket2 0x8880000⟩,
      ⟨2, 6, extendPacket2 0xc000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x280032, extendPacket2 0x140031, extendPacket2 0x61806600⟩,
      ⟨extendPacket2 0x3e0004, extendPacket2 0x460032, extendPacket2 0x61806018⟩,
      ⟨extendPacket2 0x28000c, extendPacket2 0x140036, extendPacket2 0x618⟩], [
      ⟨0, 1, extendPacket2 0x6dc1⟩,
      ⟨0, 2, extendPacket2 0x41720f71⟩,
      ⟨0, 6, extendPacket2 0x41720000⟩,
      ⟨1, 2, extendPacket2 0x40b80348⟩,
      ⟨1, 4, extendPacket2 0x60010000⟩,
      ⟨1, 6, extendPacket2 0x23f10000⟩,
      ⟨2, 4, extendPacket2 0x1ca0033⟩,
      ⟨2, 6, extendPacket2 0x2820000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x380028, extendPacket2 0x1c0014, extendPacket2 0x61806180⟩,
      ⟨extendPacket2 0x2e001e, extendPacket2 0x4e0017, extendPacket2 0x61806180⟩], [
      ⟨0, 1, extendPacket2 0x6bc1⟩,
      ⟨0, 2, extendPacket2 0x41720888⟩,
      ⟨0, 6, extendPacket2 0x41720000⟩,
      ⟨1, 2, extendPacket2 0x40b80282⟩,
      ⟨1, 4, extendPacket2 0x60010000⟩,
      ⟨1, 6, extendPacket2 0x23f10000⟩,
      ⟨2, 4, extendPacket2 0x1ca0000⟩,
      ⟨2, 6, extendPacket2 0x2820000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_395

namespace Levine.ChartWalshPrice.SignedPivot4_395

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 4 395 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 395 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_395

namespace Levine.ChartWalshPrice.SignedPivot4_395

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 4 395 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_395
