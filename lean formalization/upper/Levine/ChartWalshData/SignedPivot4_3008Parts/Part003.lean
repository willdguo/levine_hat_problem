import Levine.ChartWalshData.SignedPivot4_3008Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_3008

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3008


namespace Levine.ChartWalshPrice.SignedPivot4_3008

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 3008 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3008


namespace Levine.ChartWalshPrice.SignedPivot4_3008

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 3008 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 8 2 [0x54005c005d00d1], 7, ![
    ⟨extendPacket0 0xd100d100a20022, extendPacket0 0x4e414e417e026606⟩,
    ⟨extendPacket0 0xa200a2001100b4, extendPacket0 0x7e027e0255416008⟩,
    ⟨extendPacket0 0x800b400b400c8, extendPacket0 0x7f80600860086480⟩,
    ⟨extendPacket0 0x800080008000d1, extendPacket0 0x1804180418044e41⟩,
    ⟨extendPacket0 0x20002000200020, extendPacket0 0x60006000600060⟩,
    ⟨extendPacket0 0x50005000500090, extendPacket0 0x310031003101810⟩,
    ⟨extendPacket0 0xb400c800c800c0, extendPacket0 0x6008648064801b00⟩], [
    ⟨16, [
      ⟨extendPacket0 0x8a001600110022, extendPacket0 0x16000600020001, extendPacket0 0x1e00a0a14410606⟩,
      ⟨extendPacket0 0xa0002200220019, extendPacket0 0x18000a0009000c, extendPacket0 0x1860660060060a41⟩,
      ⟨extendPacket0 0x16004700940002, extendPacket0 0x42000f00140011, extendPacket0 0x140a004b60600066⟩,
      ⟨extendPacket0 0x1e009400050045, extendPacket0 0x460014001e001a, extendPacket0 0x410a6060002d0c21⟩,
      ⟨extendPacket0 0x45004500460022, extendPacket0 0x51001500250001, extendPacket0 0xc210c21140a0000⟩,
      ⟨extendPacket0 0x4d001600110022, extendPacket0 0x55000600020001, extendPacket0 0x40a1000000000000⟩], [
      ⟨0, 1, extendPacket0 0x3c082c6f44080780⟩,
      ⟨0, 2, extendPacket0 0x10e7261a388b0000⟩,
      ⟨0, 3, extendPacket0 0x4469540f0780⟩,
      ⟨0, 4, extendPacket0 0x44084e7d488d07e7⟩,
      ⟨0, 5, extendPacket0 0x340e0000⟩,
      ⟨0, 6, extendPacket0 0x6886000000000000⟩,
      ⟨1, 2, extendPacket0 0x208a600144690000⟩,
      ⟨1, 3, extendPacket0 0x1801021314e50a73⟩,
      ⟨1, 4, extendPacket0 0x1274229900610061⟩,
      ⟨1, 6, extendPacket0 0x7214000000000000⟩,
      ⟨2, 3, extendPacket0 0x208a288c0a73⟩,
      ⟨2, 4, extendPacket0 0x3030000208a0000⟩,
      ⟨2, 5, extendPacket0 0x208a0000⟩,
      ⟨2, 6, extendPacket0 0x2389000000000000⟩,
      ⟨3, 4, extendPacket0 0x61000008670a73⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x2300960041001b, extendPacket0 0x23000e0022001d, extendPacket0 0x303060614410c21⟩,
      ⟨extendPacket0 0x2b00a0004a0041, extendPacket0 0x27001800510028, extendPacket0 0x483186008a21441⟩,
      ⟨extendPacket0 0x210002005c0004, extendPacket0 0x39001a00540032, extendPacket0 0x505224404c80078⟩,
      ⟨extendPacket0 0x290014004d0026, extendPacket0 0x3d001c00560033, extendPacket0 0x285282850281818⟩,
      ⟨extendPacket0 0x230046002b001b, extendPacket0 0x2300260063001d, extendPacket0 0x140a48030000⟩], [
      ⟨0, 1, extendPacket0 0x61018604c6f4388⟩,
      ⟨0, 2, extendPacket0 0x1d12027214840000⟩,
      ⟨0, 3, extendPacket0 0x1c821c8200004469⟩,
      ⟨0, 4, extendPacket0 0x6100a1458eb07e1⟩,
      ⟨0, 5, extendPacket0 0x7800000588a1690⟩,
      ⟨0, 6, extendPacket0 0x14840000⟩,
      ⟨1, 2, extendPacket0 0x293308c44080000⟩,
      ⟨1, 3, extendPacket0 0x388b00006302⟩,
      ⟨1, 4, extendPacket0 0x308c04e20061⟩,
      ⟨1, 5, extendPacket0 0x780340f04e21801⟩,
      ⟨1, 6, extendPacket0 0x610000⟩,
      ⟨2, 3, extendPacket0 0xb84288d00002d79⟩,
      ⟨2, 4, extendPacket0 0x19020eb00610061⟩,
      ⟨2, 5, extendPacket0 0x208a00000000⟩,
      ⟨2, 6, extendPacket0 0x4830000⟩,
      ⟨3, 4, extendPacket0 0x80700000a73⟩,
      ⟨3, 5, extendPacket0 0x1b63⟩,
      ⟨4, 5, extendPacket0 0x1860⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x8007300a00094, extendPacket0 0x4000300180012, extendPacket0 0x780300318606060⟩,
      ⟨extendPacket0 0x22000300130043, extendPacket0 0xa0033001b0039, extendPacket0 0x606003333003003⟩,
      ⟨extendPacket0 0x2a00440070001d, extendPacket0 0xe003c0030003e, extendPacket0 0x186007803305028⟩,
      ⟨extendPacket0 0x800190044004f, extendPacket0 0x40041003c004f, extendPacket0 0x20c12850004b⟩,
      ⟨extendPacket0 0x8000f00a00094, extendPacket0 0x4004700180012, extendPacket0 0x108900000000⟩], [
      ⟨0, 1, extendPacket0 0x61006f1508c208a⟩,
      ⟨0, 2, extendPacket0 0x1d1222996c84470b⟩,
      ⟨0, 3, extendPacket0 0x1c82000006914d78⟩,
      ⟨0, 4, extendPacket0 0x610000208a⟩,
      ⟨0, 5, extendPacket0 0x78006f12f0c588a⟩,
      ⟨0, 6, extendPacket0 0x24680000208a⟩,
      ⟨1, 2, extendPacket0 0x293308c65f20000⟩,
      ⟨1, 3, extendPacket0 0x229904e20911⟩,
      ⟨1, 4, extendPacket0 0x20eb0000208a⟩,
      ⟨1, 5, extendPacket0 0x780261a0780388b⟩,
      ⟨1, 6, extendPacket0 0x14850000208a⟩,
      ⟨2, 3, extendPacket0 0xb84208a00002e1b⟩,
      ⟨2, 4, extendPacket0 0x20eb00000061⟩,
      ⟨2, 5, extendPacket0 0x229901111801⟩,
      ⟨2, 6, extendPacket0 0x208a00000000⟩,
      ⟨3, 4, extendPacket0 0x6100610061⟩,
      ⟨3, 5, extendPacket0 0x21301110061⟩,
      ⟨3, 6, extendPacket0 0x61⟩,
      ⟨4, 5, extendPacket0 0x610061⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x28005300960096, extendPacket0 0x140013000d0003, extendPacket0 0x780300306060606⟩,
      ⟨extendPacket0 0x10048002c0008, extendPacket0 0x29004800640044, extendPacket0 0x505348007801e00⟩,
      ⟨extendPacket0 0x9002d0018002a, extendPacket0 0x2d004d00680045, extendPacket0 0x285108961801806⟩,
      ⟨extendPacket0 0x28004a000e0096, extendPacket0 0x140052006d0003, extendPacket0 0x10c260060000⟩,
      ⟨extendPacket0 0x28005c00960096, extendPacket0 0x140054000d0003, extendPacket0 0x4c800000000⟩], [
      ⟨0, 1, extendPacket0 0x20eb25180786⟩,
      ⟨0, 2, extendPacket0 0x1f81267b60010006⟩,
      ⟨0, 3, extendPacket0 0x1c82048306912d18⟩,
      ⟨0, 4, extendPacket0 0x610048300000000⟩,
      ⟨0, 5, extendPacket0 0xf861801⟩,
      ⟨0, 6, extendPacket0 0x22991a130e97⟩,
      ⟨1, 2, extendPacket0 0x121505920000⟩,
      ⟨1, 3, extendPacket0 0x5920000⟩,
      ⟨1, 6, extendPacket0 0x329f340e0000⟩,
      ⟨2, 3, extendPacket0 0xb84208a0000270a⟩,
      ⟨2, 4, extendPacket0 0x190208a00000000⟩,
      ⟨2, 5, extendPacket0 0x780000000000000⟩,
      ⟨2, 6, extendPacket0 0x4830000⟩,
      ⟨3, 5, extendPacket0 0x8060000⟩,
      ⟨3, 6, extendPacket0 0xc850000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x20070001600b0, extendPacket0 0x1a003000050030, extendPacket0 0x6603300a0a1860⟩,
      ⟨extendPacket0 0xa002c00070028, extendPacket0 0x1e006400070054, extendPacket0 0x66019803031980⟩,
      ⟨extendPacket0 0x200180025000a, extendPacket0 0x1a0068000e0055, extendPacket0 0x2a80090901e0⟩,
      ⟨extendPacket0 0x2000e001600b0, extendPacket0 0x1a006e00050030, extendPacket0 0x208a00000000⟩,
      ⟨extendPacket0 0x2001a001600b0, extendPacket0 0x1a007200050030, extendPacket0 0x8a200000000⟩], [
      ⟨0, 1, extendPacket0 0x1860538f0000⟩,
      ⟨0, 2, extendPacket0 0x1b02000044080780⟩,
      ⟨0, 3, extendPacket0 0x1a921a123c082d18⟩,
      ⟨0, 4, extendPacket0 0xc8400000061⟩,
      ⟨0, 5, extendPacket0 0x780000000000000⟩,
      ⟨0, 6, extendPacket0 0x27200000911⟩,
      ⟨1, 2, extendPacket0 0x303208a44080000⟩,
      ⟨1, 3, extendPacket0 0x208a1d930000⟩,
      ⟨1, 4, extendPacket0 0x27200000000⟩,
      ⟨1, 5, extendPacket0 0x780000000000000⟩,
      ⟨2, 3, extendPacket0 0xa14208a208a270a⟩,
      ⟨2, 4, extendPacket0 0x61000000000061⟩,
      ⟨2, 5, extendPacket0 0x11000001801⟩,
      ⟨4, 5, extendPacket0 0x11000000061⟩,
      ⟨4, 6, extendPacket0 0x4e200000061⟩,
      ⟨5, 6, extendPacket0 0x11000001801⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x3002300270024, extendPacket0 0x33002300170022, extendPacket0 0x3311110a0a1818⟩,
      ⟨extendPacket0 0xb000100020006, extendPacket0 0x37002900190023, extendPacket0 0x33505022221818⟩,
      ⟨extendPacket0 0x3001700140024, extendPacket0 0x33002f001c0022, extendPacket0 0x484828280000⟩,
      ⟨extendPacket0 0x3001500270024, extendPacket0 0x33003500170022, extendPacket0 0x90900000000⟩], [
      ⟨0, 1, extendPacket0 0x6132fe4388⟩,
      ⟨0, 2, extendPacket0 0x610061261b0000⟩,
      ⟨0, 3, extendPacket0 0x3e1a6910⟩,
      ⟨0, 4, extendPacket0 0x80700610000⟩,
      ⟨0, 5, extendPacket0 0x1110⟩,
      ⟨1, 2, extendPacket0 0x303429824680000⟩,
      ⟨1, 3, extendPacket0 0x3a981c826302⟩,
      ⟨1, 4, extendPacket0 0x229900000000⟩,
      ⟨1, 5, extendPacket0 0x780011000000000⟩,
      ⟨2, 3, extendPacket0 0x208a208a0000⟩,
      ⟨2, 4, extendPacket0 0x61208a00610000⟩,
      ⟨2, 5, extendPacket0 0x610030300000000⟩,
      ⟨3, 5, extendPacket0 0x21300000000⟩,
      ⟨4, 5, extendPacket0 0x30300000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x47002100430047, extendPacket0 0x4b0039003b000b, extendPacket0 0x4b50053003004b⟩,
      ⟨extendPacket0 0x4f002f0048001f, extendPacket0 0x4f00570048002f, extendPacket0 0x4b10893480004b⟩,
      ⟨extendPacket0 0x47001b004f0047, extendPacket0 0x4b005b004f000b, extendPacket0 0x40a104830000⟩,
      ⟨extendPacket0 0x47000d00430047, extendPacket0 0x4b005d003b000b, extendPacket0 0x2d00000000⟩], [
      ⟨0, 1, extendPacket0 0x7214186014846781⟩,
      ⟨0, 2, extendPacket0 0x11776ce40483270a⟩,
      ⟨0, 3, extendPacket0 0x1e9100004408⟩,
      ⟨0, 4, extendPacket0 0x340e0000⟩,
      ⟨0, 5, extendPacket0 0x7804c0f340e208a⟩,
      ⟨0, 6, extendPacket0 0x62926a15208a0000⟩,
      ⟨1, 2, extendPacket0 0x211a508d04832409⟩,
      ⟨1, 3, extendPacket0 0x3a9800006302⟩,
      ⟨1, 4, extendPacket0 0x6104830000⟩,
      ⟨1, 5, extendPacket0 0x78014850483208a⟩,
      ⟨1, 6, extendPacket0 0x60011215308d0000⟩,
      ⟨2, 3, extendPacket0 0x288d0000276b⟩,
      ⟨2, 4, extendPacket0 0x6100000000⟩,
      ⟨2, 6, extendPacket0 0x2219048304830000⟩,
      ⟨3, 5, extendPacket0 0x80700000061⟩,
      ⟨3, 6, extendPacket0 0xc8400000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3008


namespace Levine.ChartWalshPrice.SignedPivot4_3008

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 3008 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3008 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3008
