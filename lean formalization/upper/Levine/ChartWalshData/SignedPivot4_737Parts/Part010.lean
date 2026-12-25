import Levine.ChartWalshData.SignedPivot4_737Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot4_737

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 4 737 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 737 ledger0.rates packet4 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_737


namespace Levine.ChartWalshPrice.SignedPivot4_737

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block4 : Section.Block 4 737 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_737


namespace Levine.ChartWalshPrice.SignedPivot4_737

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid4 : Section.Scores.paid block4 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_737


namespace Levine.ChartWalshPrice.SignedPivot4_737

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket5 := widen 8 1 0

def packet5 : Section.Packet :=
  ⟨1, masks 8 1 [0x41002f], 7, ![
    ⟨extendPacket5 0x920031, extendPacket5 0x7e425501⟩,
    ⟨extendPacket5 0xa40072, extendPacket5 0x60086702⟩,
    ⟨extendPacket5 0x800a4, extendPacket5 0x7f806008⟩,
    ⟨extendPacket5 0x100010, extendPacket5 0x40004⟩,
    ⟨extendPacket5 0x2000c0, extendPacket5 0x501910⟩,
    ⟨extendPacket5 0xd10080, extendPacket5 0x4c411820⟩,
    ⟨extendPacket5 0x8000e8, extendPacket5 0x182066c0⟩], [
    ⟨16, [
      ⟨extendPacket5 0x260031, extendPacket5 0xb0001, extendPacket5 0x6065500⟩,
      ⟨extendPacket5 0x180043, extendPacket5 0xc0003, extendPacket5 0x7803003⟩,
      ⟨extendPacket5 0x2e0006, extendPacket5 0xf001e, extendPacket5 0x1861e00⟩,
      ⟨extendPacket5 0x60024, extendPacket5 0x1b0024, extendPacket5 0x1e7800⟩,
      ⟨extendPacket5 0xe0003, extendPacket5 0x1f0033, extendPacket5 0x1e0303⟩], [
      ⟨0, 1, extendPacket5 0x64d16600⟩,
      ⟨0, 2, extendPacket5 0x23880550⟩,
      ⟨0, 3, extendPacket5 0x1472⟩,
      ⟨0, 4, extendPacket5 0x443⟩,
      ⟨0, 5, extendPacket5 0x6600404b⟩,
      ⟨1, 2, extendPacket5 0x23886350⟩,
      ⟨1, 3, extendPacket5 0x351⟩,
      ⟨1, 4, extendPacket5 0x923⟩,
      ⟨1, 5, extendPacket5 0x6052231b⟩,
      ⟨2, 4, extendPacket5 0x530000⟩,
      ⟨2, 5, extendPacket5 0x6520000⟩,
      ⟨3, 4, extendPacket5 0x923⟩,
      ⟨4, 5, extendPacket5 0x1801⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0xa000f1, extendPacket5 0x500011, extendPacket5 0x18604411⟩,
      ⟨extendPacket5 0x40016, extendPacket5 0x520016, extendPacket5 0x780c12⟩,
      ⟨extendPacket5 0x2a0027, extendPacket5 0x5d0017, extendPacket5 0x19804803⟩,
      ⟨extendPacket5 0x1c00f1, extendPacket5 0x5e0011, extendPacket5 0x1980000⟩], [
      ⟨0, 1, extendPacket5 0x6a207473⟩,
      ⟨0, 2, extendPacket5 0x3d886551⟩,
      ⟨0, 3, extendPacket5 0x38d80000⟩,
      ⟨0, 4, extendPacket5 0x830⟩,
      ⟨0, 5, extendPacket5 0x66000000⟩,
      ⟨1, 2, extendPacket5 0x23880000⟩,
      ⟨1, 3, extendPacket5 0x208a0000⟩,
      ⟨1, 4, extendPacket5 0x1031⟩,
      ⟨1, 5, extendPacket5 0x60520000⟩,
      ⟨1, 6, extendPacket5 0x8a30000⟩,
      ⟨2, 4, extendPacket5 0x530113⟩,
      ⟨2, 5, extendPacket5 0x6520000⟩,
      ⟨3, 4, extendPacket5 0x530000⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x80015, extendPacket5 0x40025, extendPacket5 0x52802121⟩,
      ⟨extendPacket5 0x160022, extendPacket5 0x13003a, extendPacket5 0x12122222⟩,
      ⟨extendPacket5 0x1e0013, extendPacket5 0x17003b, extendPacket5 0x40920303⟩], [
      ⟨0, 1, extendPacket5 0x10f1532b⟩,
      ⟨0, 2, extendPacket5 0x16a36001⟩,
      ⟨0, 3, extendPacket5 0x113⟩,
      ⟨0, 4, extendPacket5 0x50291561⟩,
      ⟨0, 5, extendPacket5 0x66001122⟩,
      ⟨1, 2, extendPacket5 0x2826001⟩,
      ⟨1, 3, extendPacket5 0x2159⟩,
      ⟨1, 4, extendPacket5 0x3c08⟩,
      ⟨1, 5, extendPacket5 0x60520830⟩,
      ⟨2, 4, extendPacket5 0x2d10923⟩,
      ⟨2, 5, extendPacket5 0x6520830⟩,
      ⟨3, 4, extendPacket5 0x923⟩,
      ⟨3, 5, extendPacket5 0x830⟩,
      ⟨4, 5, extendPacket5 0x1122⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x280005, extendPacket5 0x14002d, extendPacket5 0x52802d00⟩,
      ⟨extendPacket5 0x120028, extendPacket5 0x410050, extendPacket5 0x42420780⟩,
      ⟨extendPacket5 0x1a0019, extendPacket5 0x450051, extendPacket5 0x10c22a80⟩], [
      ⟨0, 1, extendPacket5 0x7560⟩,
      ⟨0, 2, extendPacket5 0x468a6442⟩,
      ⟨0, 3, extendPacket5 0x550⟩,
      ⟨0, 4, extendPacket5 0x50291c42⟩,
      ⟨0, 5, extendPacket5 0x1e001c42⟩,
      ⟨0, 6, extendPacket5 0x58d90282⟩,
      ⟨1, 2, extendPacket5 0x6001⟩,
      ⟨1, 3, extendPacket5 0x2159⟩,
      ⟨1, 4, extendPacket5 0x3168⟩,
      ⟨1, 5, extendPacket5 0x2159⟩,
      ⟨1, 6, extendPacket5 0x2409⟩,
      ⟨2, 4, extendPacket5 0x2820923⟩,
      ⟨2, 5, extendPacket5 0x6520000⟩,
      ⟨2, 6, extendPacket5 0x2820000⟩,
      ⟨3, 4, extendPacket5 0x923⟩,
      ⟨4, 5, extendPacket5 0x1801⟩,
      ⟨4, 6, extendPacket5 0x923⟩,
      ⟨5, 6, extendPacket5 0x18520000⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x2c004c, extendPacket5 0x460044, extendPacket5 0x78004c8⟩,
      ⟨extendPacket5 0x20009, extendPacket5 0x490059, extendPacket5 0x66002d0⟩,
      ⟨extendPacket5 0xa000c, extendPacket5 0x4d0074, extendPacket5 0x1e00618⟩], [
      ⟨0, 1, extendPacket5 0x6011360⟩,
      ⟨0, 2, extendPacket5 0xba10000⟩,
      ⟨0, 3, extendPacket5 0x6010000⟩,
      ⟨0, 4, extendPacket5 0x550⟩,
      ⟨0, 5, extendPacket5 0x1e000550⟩,
      ⟨0, 6, extendPacket5 0x2d100c0⟩,
      ⟨1, 2, extendPacket5 0x1800351⟩,
      ⟨1, 3, extendPacket5 0x351⟩,
      ⟨1, 4, extendPacket5 0x3168⟩,
      ⟨1, 5, extendPacket5 0x2208⟩,
      ⟨2, 3, extendPacket5 0x1800000⟩,
      ⟨2, 4, extendPacket5 0x2159⟩,
      ⟨2, 5, extendPacket5 0x652204a⟩,
      ⟨2, 6, extendPacket5 0xa2100c0⟩,
      ⟨3, 4, extendPacket5 0x113⟩,
      ⟨3, 6, extendPacket5 0xc0⟩,
      ⟨4, 5, extendPacket5 0x113⟩,
      ⟨4, 6, extendPacket5 0xc0⟩,
      ⟨5, 6, extendPacket5 0x18520000⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x84000f, extendPacket5 0x120047, extendPacket5 0x601804c8⟩,
      ⟨extendPacket5 0xc001c, extendPacket5 0x56007c, extendPacket5 0x6180660⟩,
      ⟨extendPacket5 0x22002d, extendPacket5 0x59007d, extendPacket5 0x660002a8⟩], [
      ⟨0, 1, extendPacket5 0x4d07560⟩,
      ⟨0, 2, extendPacket5 0x22086112⟩,
      ⟨0, 3, extendPacket5 0x66000550⟩,
      ⟨0, 4, extendPacket5 0xd60⟩,
      ⟨0, 5, extendPacket5 0x66000d60⟩,
      ⟨0, 6, extendPacket5 0x40d80242⟩,
      ⟨1, 2, extendPacket5 0x22084158⟩,
      ⟨1, 3, extendPacket5 0x2159⟩,
      ⟨1, 4, extendPacket5 0x3168⟩,
      ⟨1, 5, extendPacket5 0x60522159⟩,
      ⟨1, 6, extendPacket5 0x208a00c0⟩,
      ⟨2, 3, extendPacket5 0x204a⟩,
      ⟨2, 4, extendPacket5 0x53204a⟩,
      ⟨2, 5, extendPacket5 0x652204a⟩,
      ⟨3, 6, extendPacket5 0xc0⟩,
      ⟨4, 6, extendPacket5 0x5300c0⟩,
      ⟨5, 6, extendPacket5 0xc0⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_737
