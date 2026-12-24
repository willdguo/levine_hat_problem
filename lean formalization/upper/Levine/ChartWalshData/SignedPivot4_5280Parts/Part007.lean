import Levine.ChartWalshData.SignedPivot4_5280Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot4_5280

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 5280 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  refine Pivot.valid_cons rate0_1_ok ?_
  rfl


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
def ledger0 : Section.Ledger 4 5280 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 8 1 [0x520061, 0xd400f2], 6, ![
    ⟨extendPacket0 0x510094, extendPacket0 0x41011868⟩,
    ⟨extendPacket0 0x80008, extendPacket0 0x7f807f80⟩,
    ⟨extendPacket0 0xc20082, extendPacket0 0x12220662⟩,
    ⟨extendPacket0 0x200051, extendPacket0 0x1444101⟩,
    ⟨extendPacket0 0x700060, extendPacket0 0x15101504⟩,
    ⟨extendPacket0 0xd40090, extendPacket0 0xc286010⟩], [
    ⟨16, [
      ⟨extendPacket0 0x80008, extendPacket0 0x20002, extendPacket0 0x4b002a80⟩,
      ⟨extendPacket0 0x170012, extendPacket0 0x3d0024, extendPacket0 0x4b4b2222⟩,
      ⟨extendPacket0 0x1f001a, extendPacket0 0x3f0026, extendPacket0 0x4b08a2⟩], [
      ⟨0, 1, extendPacket0 0x4e131123⟩,
      ⟨0, 2, extendPacket0 0x41140000⟩,
      ⟨0, 4, extendPacket0 0x458c1981⟩,
      ⟨0, 5, extendPacket0 0x41140000⟩,
      ⟨1, 2, extendPacket0 0xa0a2a9a⟩,
      ⟨1, 3, extendPacket0 0x4b5a6502⟩,
      ⟨1, 4, extendPacket0 0xa0a5910⟩,
      ⟨1, 5, extendPacket0 0xa0a6b8e⟩,
      ⟨3, 4, extendPacket0 0x4592⟩,
      ⟨3, 5, extendPacket0 0x6184⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x10004, extendPacket0 0x190021, extendPacket0 0x550078⟩,
      ⟨extendPacket0 0x9000c, extendPacket0 0x1b0023, extendPacket0 0x550078⟩], [
      ⟨0, 1, extendPacket0 0x50d1169⟩,
      ⟨0, 4, extendPacket0 0x458c1981⟩,
      ⟨1, 3, extendPacket0 0x446502⟩,
      ⟨1, 4, extendPacket0 0x41145910⟩,
      ⟨1, 5, extendPacket0 0x4114⟩,
      ⟨3, 4, extendPacket0 0x4592⟩,
      ⟨3, 5, extendPacket0 0x6184⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x21001e, extendPacket0 0x110007, extendPacket0 0x4411208a⟩,
      ⟨extendPacket0 0x5000c5, extendPacket0 0x180009, extendPacket0 0x14144848⟩,
      ⟨extendPacket0 0x160059, extendPacket0 0x24000a, extendPacket0 0x1e002a80⟩,
      ⟨extendPacket0 0x1e00d3, extendPacket0 0x26000c, extendPacket0 0x61804242⟩,
      ⟨extendPacket0 0x93001e, extendPacket0 0x50007, extendPacket0 0x3030000⟩,
      ⟨extendPacket0 0xca001e, extendPacket0 0x60007, extendPacket0 0x4c800000⟩,
      ⟨extendPacket0 0xea001e, extendPacket0 0xe0007, extendPacket0 0x60060000⟩], [
      ⟨0, 1, extendPacket0 0x41146889⟩,
      ⟨0, 2, extendPacket0 0x4203004a⟩,
      ⟨0, 3, extendPacket0 0x2a⟩,
      ⟨0, 4, extendPacket0 0x44190000⟩,
      ⟨0, 5, extendPacket0 0x41140000⟩,
      ⟨1, 2, extendPacket0 0x11076283⟩,
      ⟨1, 3, extendPacket0 0x771c2090⟩,
      ⟨1, 4, extendPacket0 0x11070000⟩,
      ⟨1, 5, extendPacket0 0x3e800000⟩,
      ⟨2, 3, extendPacket0 0x317002a⟩,
      ⟨3, 4, extendPacket0 0x1950000⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x9b0016, extendPacket0 0x70005, extendPacket0 0x8a20a0a⟩,
      ⟨extendPacket0 0x29009c, extendPacket0 0x130003, extendPacket0 0x89102a8⟩,
      ⟨extendPacket0 0xe3008a, extendPacket0 0x150006, extendPacket0 0x3308a2⟩], [
      ⟨0, 1, extendPacket0 0x50d0888⟩,
      ⟨0, 2, extendPacket0 0x195002a⟩,
      ⟨0, 4, extendPacket0 0x458c0000⟩,
      ⟨1, 2, extendPacket0 0x8a20282⟩,
      ⟨1, 4, extendPacket0 0x499c0000⟩,
      ⟨2, 4, extendPacket0 0x1bf0000⟩]⟩]⟩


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
theorem packet0_ok : packet0.valid 4 5280 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5280 ledger0.rates packet0 = true)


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
def block0 : Section.Block 4 5280 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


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
theorem paid0 : Section.Scores.paid block0 = true :=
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
def extendPacket1 := widen 8 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 8 0 [0x52, 0x14], 6, ![
    ⟨extendPacket1 0x21, extendPacket1 0x5411⟩,
    ⟨extendPacket1 0x8, extendPacket1 0x7f80⟩,
    ⟨extendPacket1 0xc2, extendPacket1 0x1222⟩,
    ⟨extendPacket1 0x80, extendPacket1 0x6004⟩,
    ⟨extendPacket1 0xd4, extendPacket1 0xc28⟩,
    ⟨extendPacket1 0xa0, extendPacket1 0x6140⟩], [
    ⟨16, [
      ⟨extendPacket1 0x16, extendPacket1 0x14, extendPacket1 0xa0a⟩,
      ⟨extendPacket1 0x9, extendPacket1 0x2b, extendPacket1 0xa41⟩,
      ⟨extendPacket1 0x17, extendPacket1 0x3d, extendPacket1 0x4b⟩], [
      ⟨0, 1, extendPacket1 0x5f05⟩,
      ⟨0, 2, extendPacket1 0x1083⟩,
      ⟨0, 4, extendPacket1 0x489⟩,
      ⟨0, 5, extendPacket1 0x458c⟩,
      ⟨1, 2, extendPacket1 0x1b49⟩,
      ⟨1, 3, extendPacket1 0xa0a⟩,
      ⟨1, 4, extendPacket1 0xf43⟩,
      ⟨1, 5, extendPacket1 0x4e46⟩,
      ⟨2, 3, extendPacket1 0x2a⟩,
      ⟨2, 5, extendPacket1 0x1ea⟩,
      ⟨3, 4, extendPacket1 0x2a⟩,
      ⟨4, 5, extendPacket1 0x1ea⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x8, extendPacket1 0x2, extendPacket1 0x5500⟩,
      ⟨extendPacket1 0x1, extendPacket1 0x29, extendPacket1 0x5500⟩], [
      ⟨0, 1, extendPacket1 0x350e⟩,
      ⟨0, 3, extendPacket1 0x7082⟩,
      ⟨0, 5, extendPacket1 0x140a⟩,
      ⟨1, 3, extendPacket1 0x549⟩,
      ⟨1, 5, extendPacket1 0x4105⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x21, extendPacket1 0x1, extendPacket1 0x4411⟩,
      ⟨extendPacket1 0x1e, extendPacket1 0x16, extendPacket1 0x6180⟩,
      ⟨extendPacket1 0x1f, extendPacket1 0x3f, extendPacket1 0x3480⟩,
      ⟨extendPacket1 0xeb, extendPacket1 0x7, extendPacket1 0x1111⟩], [
      ⟨0, 1, extendPacket1 0x52d5⟩,
      ⟨0, 2, extendPacket1 0x52d5⟩,
      ⟨0, 3, extendPacket1 0x7082⟩,
      ⟨0, 4, extendPacket1 0x5046⟩,
      ⟨0, 5, extendPacket1 0x5186⟩,
      ⟨1, 2, extendPacket1 0x1420⟩,
      ⟨1, 3, extendPacket1 0x6488⟩,
      ⟨1, 4, extendPacket1 0x563⟩,
      ⟨1, 5, extendPacket1 0x6488⟩]⟩]⟩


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
theorem packet1_ok : packet1.valid 4 5280 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5280 ledger0.rates packet1 = true)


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
def block1 : Section.Block 4 5280 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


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
theorem paid1 : Section.Scores.paid block1 = true :=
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
def extendPacket2 := widen 8 1 0

def packet2 : Section.Packet :=
  ⟨1, masks 8 1 [0x520073, 0x340035], 6, ![
    ⟨extendPacket2 0xf10011, extendPacket2 0x20415541⟩,
    ⟨extendPacket2 0x80008, extendPacket2 0x7f807f80⟩,
    ⟨extendPacket2 0xc200c2, extendPacket2 0x12221222⟩,
    ⟨extendPacket2 0x800030, extendPacket2 0x60040150⟩,
    ⟨extendPacket2 0x700080, extendPacket2 0x15106004⟩,
    ⟨extendPacket2 0xd400d4, extendPacket2 0xc280c28⟩], [
    ⟨16, [
      ⟨extendPacket2 0x80008, extendPacket2 0x20002, extendPacket2 0x7800780⟩,
      ⟨extendPacket2 0x90007, extendPacket2 0x1b0025, extendPacket2 0x2850303⟩,
      ⟨extendPacket2 0x9e000f, extendPacket2 0x2e0027, extendPacket2 0x1860483⟩,
      ⟨extendPacket2 0x1f0008, extendPacket2 0x3f0002, extendPacket2 0x4830000⟩], [
      ⟨0, 1, extendPacket2 0x441c0191⟩,
      ⟨0, 2, extendPacket2 0x220707b0⟩,
      ⟨0, 3, extendPacket2 0x40840000⟩,
      ⟨0, 5, extendPacket2 0x20850532⟩,
      ⟨1, 2, extendPacket2 0x14200282⟩,
      ⟨1, 3, extendPacket2 0x78a0000⟩,
      ⟨1, 4, extendPacket2 0x360d0000⟩,
      ⟨1, 5, extendPacket2 0x5220282⟩,
      ⟨2, 3, extendPacket2 0x20850000⟩,
      ⟨2, 4, extendPacket2 0x11020000⟩,
      ⟨3, 4, extendPacket2 0x20850000⟩,
      ⟨3, 5, extendPacket2 0x20850000⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x10011, extendPacket2 0x190001, extendPacket2 0x14141441⟩,
      ⟨extendPacket2 0xf80019, extendPacket2 0x1a0003, extendPacket2 0xa140a41⟩,
      ⟨extendPacket2 0x1600d3, extendPacket2 0x240005, extendPacket2 0xa0a4242⟩,
      ⟨extendPacket2 0x1e00ca, extendPacket2 0x260006, extendPacket2 0x208a4c80⟩,
      ⟨extendPacket2 0x1700db, extendPacket2 0x3d0007, extendPacket2 0x30310c2⟩,
      ⟨extendPacket2 0xf90011, extendPacket2 0x30001, extendPacket2 0x7800000⟩,
      ⟨extendPacket2 0x330011, extendPacket2 0x50001, extendPacket2 0x30030000⟩], [
      ⟨0, 1, extendPacket2 0x1905e85⟩,
      ⟨0, 2, extendPacket2 0x1688⟩,
      ⟨0, 3, extendPacket2 0x20850000⟩,
      ⟨0, 4, extendPacket2 0x21150000⟩,
      ⟨0, 5, extendPacket2 0x20850000⟩,
      ⟨1, 2, extendPacket2 0x198a0a0a⟩,
      ⟨1, 3, extendPacket2 0x3f150000⟩,
      ⟨1, 4, extendPacket2 0x3f150000⟩,
      ⟨1, 5, extendPacket2 0xb9a0000⟩,
      ⟨2, 3, extendPacket2 0x2820000⟩,
      ⟨2, 4, extendPacket2 0x2820000⟩,
      ⟨2, 5, extendPacket2 0x2820000⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0xca0021, extendPacket2 0x60009, extendPacket2 0x4c804411⟩,
      ⟨extendPacket2 0x3b0016, extendPacket2 0x70024, extendPacket2 0x4422140a⟩,
      ⟨extendPacket2 0x88001e, extendPacket2 0xa0026, extendPacket2 0x1980410a⟩,
      ⟨extendPacket2 0x7900f2, extendPacket2 0xb000c, extendPacket2 0x2a801122⟩,
      ⟨extendPacket2 0x4200e3, extendPacket2 0xc000d, extendPacket2 0x22220033⟩,
      ⟨extendPacket2 0x810021, extendPacket2 0x110009, extendPacket2 0x11110000⟩,
      ⟨extendPacket2 0x890021, extendPacket2 0x130009, extendPacket2 0x8910000⟩], [
      ⟨0, 1, extendPacket2 0x77194256⟩,
      ⟨0, 2, extendPacket2 0x2a46df⟩,
      ⟨0, 3, extendPacket2 0x5006⟩,
      ⟨0, 5, extendPacket2 0x5534⟩,
      ⟨1, 2, extendPacket2 0x3ba7002a⟩,
      ⟨1, 3, extendPacket2 0x11020549⟩,
      ⟨1, 4, extendPacket2 0xb9a0000⟩,
      ⟨1, 5, extendPacket2 0x2a⟩,
      ⟨2, 3, extendPacket2 0x2a0051⟩,
      ⟨2, 4, extendPacket2 0x13800000⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0xbb009e, extendPacket2 0xf0036, extendPacket2 0x9240186⟩,
      ⟨extendPacket2 0xb200fa, extendPacket2 0x14000e, extendPacket2 0x3304422⟩,
      ⟨extendPacket2 0xf00091, extendPacket2 0x180011, extendPacket2 0x14140505⟩,
      ⟨extendPacket2 0x320099, extendPacket2 0x1c0013, extendPacket2 0x6060285⟩,
      ⟨extendPacket2 0x3a0042, extendPacket2 0x1e0014, extendPacket2 0x18064224⟩], [
      ⟨0, 1, extendPacket2 0x4b1e679b⟩,
      ⟨0, 2, extendPacket2 0x2a80518⟩,
      ⟨0, 3, extendPacket2 0x4084440c⟩,
      ⟨0, 4, extendPacket2 0x6488⟩,
      ⟨1, 2, extendPacket2 0x243702a8⟩,
      ⟨1, 4, extendPacket2 0x390f0000⟩,
      ⟨1, 5, extendPacket2 0x2397⟩,
      ⟨2, 3, extendPacket2 0x222d002a⟩,
      ⟨2, 4, extendPacket2 0x10b8002a⟩,
      ⟨2, 5, extendPacket2 0x282⟩,
      ⟨3, 4, extendPacket2 0x21150000⟩,
      ⟨4, 5, extendPacket2 0x2084⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x4a0038, extendPacket2 0xe000a, extendPacket2 0x8a21e00⟩,
      ⟨extendPacket2 0x780029, extendPacket2 0x12000b, extendPacket2 0x2a800891⟩,
      ⟨extendPacket2 0x4300eb, extendPacket2 0x15000f, extendPacket2 0x22111111⟩,
      ⟨extendPacket2 0x4b0088, extendPacket2 0x170012, extendPacket2 0x330780⟩], [
      ⟨0, 1, extendPacket2 0x22070bca⟩,
      ⟨0, 2, extendPacket2 0x2a13c1⟩,
      ⟨0, 4, extendPacket2 0x518⟩,
      ⟨1, 2, extendPacket2 0x3b8d0000⟩,
      ⟨1, 3, extendPacket2 0x88807cb⟩,
      ⟨1, 4, extendPacket2 0x1a980282⟩,
      ⟨2, 3, extendPacket2 0x2a0051⟩,
      ⟨2, 4, extendPacket2 0x13aa0000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5280
