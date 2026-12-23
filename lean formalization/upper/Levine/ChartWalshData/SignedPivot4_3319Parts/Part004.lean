import Levine.ChartWalshData.SignedPivot4_3319Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_3319

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 3319 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 8 1 [0xab00a6], 7, ![
    ⟨extendPacket0 0xd10011, extendPacket0 0x10415541⟩,
    ⟨extendPacket0 0xb40062, extendPacket0 0x3b086002⟩,
    ⟨extendPacket0 0x620008, extendPacket0 0x60027f80⟩,
    ⟨extendPacket0 0x400040, extendPacket0 0x6040604⟩,
    ⟨extendPacket0 0xe00074, extendPacket0 0x45607e08⟩,
    ⟨extendPacket0 0x500050, extendPacket0 0x6100610⟩,
    ⟨extendPacket0 0xc800e0, extendPacket0 0x3a804560⟩], [
    ⟨16, [
      ⟨extendPacket0 0xc10019, extendPacket0 0x290005, extendPacket0 0x552a80⟩,
      ⟨extendPacket0 0x2b002a, extendPacket0 0x65000e, extendPacket0 0x48031806⟩,
      ⟨extendPacket0 0x9001e, extendPacket0 0x690016, extendPacket0 0xa14208a⟩,
      ⟨extendPacket0 0x1d002d, extendPacket0 0x73001d, extendPacket0 0x5280120c⟩,
      ⟨extendPacket0 0x1a0019, extendPacket0 0x740005, extendPacket0 0x10c20000⟩], [
      ⟨0, 1, extendPacket0 0x21a21128⟩,
      ⟨0, 2, extendPacket0 0x30032a9e⟩,
      ⟨0, 3, extendPacket0 0x614396⟩,
      ⟨0, 4, extendPacket0 0x11c01128⟩,
      ⟨0, 6, extendPacket0 0x10890000⟩,
      ⟨1, 2, extendPacket0 0xa140bb5⟩,
      ⟨1, 3, extendPacket0 0xe204237⟩,
      ⟨1, 4, extendPacket0 0x5603208a⟩,
      ⟨1, 6, extendPacket0 0x11a10000⟩,
      ⟨2, 3, extendPacket0 0x929⟩,
      ⟨2, 4, extendPacket0 0x404301a1⟩,
      ⟨2, 6, extendPacket0 0x29c0000⟩,
      ⟨3, 4, extendPacket0 0x29c⟩,
      ⟨3, 6, extendPacket0 0x4340000⟩,
      ⟨4, 6, extendPacket0 0x1490000⟩,
      ⟨5, 6, extendPacket0 0x4340000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x720008, extendPacket0 0x2c0004, extendPacket0 0x60060780⟩,
      ⟨extendPacket0 0x40007, extendPacket0 0x320013, extendPacket0 0x30300303⟩,
      ⟨extendPacket0 0x3000f, extendPacket0 0x350017, extendPacket0 0x330483⟩,
      ⟨extendPacket0 0x210008, extendPacket0 0x390004, extendPacket0 0x50050000⟩], [
      ⟨0, 1, extendPacket0 0x11c0649c⟩,
      ⟨0, 2, extendPacket0 0x50ab67a1⟩,
      ⟨0, 3, extendPacket0 0x12150000⟩,
      ⟨0, 4, extendPacket0 0x1280000⟩,
      ⟨0, 5, extendPacket0 0x29c0000⟩,
      ⟨1, 2, extendPacket0 0x70214396⟩,
      ⟨1, 4, extendPacket0 0x66610000⟩,
      ⟨1, 5, extendPacket0 0x4340000⟩,
      ⟨2, 3, extendPacket0 0x22160000⟩,
      ⟨2, 4, extendPacket0 0x40220780⟩,
      ⟨2, 5, extendPacket0 0x29c0000⟩,
      ⟨3, 4, extendPacket0 0x29c0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x190022, extendPacket0 0x41000a, extendPacket0 0x2a800606⟩,
      ⟨extendPacket0 0x1e0016, extendPacket0 0x460012, extendPacket0 0x61800a0a⟩,
      ⟨extendPacket0 0x280025, extendPacket0 0x500019, extendPacket0 0x19800c0c⟩,
      ⟨extendPacket0 0xd0022, extendPacket0 0x5b000a, extendPacket0 0x52800000⟩], [
      ⟨0, 1, extendPacket0 0x1860649c⟩,
      ⟨0, 2, extendPacket0 0x70402802⟩,
      ⟨0, 3, extendPacket0 0x4396⟩,
      ⟨0, 4, extendPacket0 0x468a⟩,
      ⟨1, 2, extendPacket0 0x73950a14⟩,
      ⟨1, 3, extendPacket0 0x3e234237⟩,
      ⟨1, 4, extendPacket0 0x6fc140ab⟩,
      ⟨2, 3, extendPacket0 0x60a80929⟩,
      ⟨2, 4, extendPacket0 0x60c90000⟩,
      ⟨2, 6, extendPacket0 0x29c0000⟩,
      ⟨3, 4, extendPacket0 0x29c⟩,
      ⟨3, 6, extendPacket0 0x8880000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x70011, extendPacket0 0x70001, extendPacket0 0x3035500⟩,
      ⟨extendPacket0 0x250023, extendPacket0 0xb0023, extendPacket0 0x5051111⟩,
      ⟨extendPacket0 0x22002b, extendPacket0 0xc0027, extendPacket0 0x6064411⟩], [
      ⟨0, 1, extendPacket0 0x221675b4⟩,
      ⟨0, 2, extendPacket0 0x30036021⟩,
      ⟨0, 3, extendPacket0 0x14bd0000⟩,
      ⟨0, 5, extendPacket0 0x5022⟩,
      ⟨1, 2, extendPacket0 0x51830000⟩,
      ⟨1, 3, extendPacket0 0x33b70000⟩,
      ⟨1, 4, extendPacket0 0x44160000⟩,
      ⟨2, 3, extendPacket0 0x24be0000⟩,
      ⟨2, 5, extendPacket0 0x51c⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x140001, extendPacket0 0x1a0029, extendPacket0 0x30480505⟩,
      ⟨extendPacket0 0x130018, extendPacket0 0x1d002c, extendPacket0 0x30030780⟩,
      ⟨extendPacket0 0x170009, extendPacket0 0x2f002d, extendPacket0 0x4b0285⟩], [
      ⟨0, 1, extendPacket0 0x312b0000⟩,
      ⟨0, 2, extendPacket0 0x10e801a1⟩,
      ⟨0, 3, extendPacket0 0x780⟩,
      ⟨0, 4, extendPacket0 0x1490000⟩,
      ⟨0, 5, extendPacket0 0x610000⟩,
      ⟨1, 2, extendPacket0 0x208a0000⟩,
      ⟨1, 4, extendPacket0 0x208a0000⟩,
      ⟨1, 5, extendPacket0 0x208a0000⟩,
      ⟨2, 3, extendPacket0 0x51c⟩,
      ⟨2, 4, extendPacket0 0x208a0000⟩,
      ⟨2, 5, extendPacket0 0x208a0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x260056, extendPacket0 0x3e001a, extendPacket0 0x1e001806⟩,
      ⟨extendPacket0 0xc80024, extendPacket0 0x400030, extendPacket0 0x2a801818⟩,
      ⟨extendPacket0 0x2f0006, extendPacket0 0x57003a, extendPacket0 0x3480001e⟩], [
      ⟨0, 1, extendPacket0 0x22161128⟩,
      ⟨0, 3, extendPacket0 0x6a816a8⟩,
      ⟨0, 5, extendPacket0 0x57a2⟩,
      ⟨0, 6, extendPacket0 0x10e80000⟩,
      ⟨1, 2, extendPacket0 0x68200929⟩,
      ⟨1, 3, extendPacket0 0x16210000⟩,
      ⟨1, 4, extendPacket0 0x6c14029c⟩,
      ⟨1, 5, extendPacket0 0x18014237⟩,
      ⟨1, 6, extendPacket0 0x9a00000⟩,
      ⟨2, 3, extendPacket0 0x621⟩,
      ⟨2, 5, extendPacket0 0xf08⟩,
      ⟨2, 6, extendPacket0 0x29c0000⟩,
      ⟨3, 4, extendPacket0 0x888⟩,
      ⟨3, 5, extendPacket0 0x6a8029c⟩,
      ⟨3, 6, extendPacket0 0xe200000⟩,
      ⟨4, 6, extendPacket0 0x3d50000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xa002c, extendPacket0 0x5c0034, extendPacket0 0x1860780⟩,
      ⟨extendPacket0 0x2c0017, extendPacket0 0x62003b, extendPacket0 0x1980303⟩,
      ⟨extendPacket0 0xe001f, extendPacket0 0x6e003f, extendPacket0 0x1e0483⟩], [
      ⟨0, 1, extendPacket0 0x1274649c⟩,
      ⟨0, 2, extendPacket0 0x67a1⟩,
      ⟨0, 6, extendPacket0 0x12740000⟩,
      ⟨1, 2, extendPacket0 0x410a4396⟩,
      ⟨1, 3, extendPacket0 0x51c0000⟩,
      ⟨1, 4, extendPacket0 0x65d50000⟩,
      ⟨1, 5, extendPacket0 0x21a20000⟩,
      ⟨1, 6, extendPacket0 0x11a10000⟩,
      ⟨2, 3, extendPacket0 0x780⟩,
      ⟨2, 4, extendPacket0 0x208a0000⟩,
      ⟨2, 5, extendPacket0 0x22160000⟩,
      ⟨2, 6, extendPacket0 0x29c0000⟩,
      ⟨3, 4, extendPacket0 0x29c0000⟩,
      ⟨3, 5, extendPacket0 0x29c0000⟩,
      ⟨3, 6, extendPacket0 0x6a80000⟩,
      ⟨4, 6, extendPacket0 0x3d50000⟩,
      ⟨5, 6, extendPacket0 0x6a80000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3319


namespace Levine.ChartWalshPrice.SignedPivot4_3319

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 3319 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3319 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3319


namespace Levine.ChartWalshPrice.SignedPivot4_3319

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 3319 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3319


namespace Levine.ChartWalshPrice.SignedPivot4_3319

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

end Levine.ChartWalshPrice.SignedPivot4_3319
