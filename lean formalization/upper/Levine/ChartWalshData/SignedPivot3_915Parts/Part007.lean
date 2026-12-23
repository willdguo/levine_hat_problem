import Levine.ChartWalshData.SignedPivot3_915Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot3_915

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 7 1 0

def packet3 : Section.Packet :=
  ⟨1, masks 7 1 [0x2c0024], 6, ![
    ⟨extendPacket3 0x510051, extendPacket3 0x11011101⟩,
    ⟨extendPacket3 0x520052, extendPacket3 0x22322232⟩,
    ⟨extendPacket3 0x240008, extendPacket3 0x7b387f80⟩,
    ⟨extendPacket3 0x100010, extendPacket3 0x140014⟩,
    ⟨extendPacket3 0x400024, extendPacket3 0x44407b38⟩,
    ⟨extendPacket3 0x680040, extendPacket3 0x38804440⟩], [
    ⟨16, [
      ⟨extendPacket3 0x30003, extendPacket3 0x30003, extendPacket3 0x333333⟩,
      ⟨extendPacket3 0x410008, extendPacket3 0x90004, extendPacket3 0x11116600⟩,
      ⟨extendPacket3 0x110041, extendPacket3 0x110009, extendPacket3 0x55001111⟩,
      ⟨extendPacket3 0x500050, extendPacket3 0x180028, extendPacket3 0x44444444⟩,
      ⟨extendPacket3 0x20002, extendPacket3 0x1a002a, extendPacket3 0x660066⟩], [
      ⟨0, 1, extendPacket3 0x12332a3⟩,
      ⟨0, 3, extendPacket3 0x10891089⟩,
      ⟨0, 4, extendPacket3 0x55880000⟩,
      ⟨1, 2, extendPacket3 0x41412749⟩,
      ⟨1, 3, extendPacket3 0x1e02be⟩,
      ⟨1, 4, extendPacket3 0x40620000⟩,
      ⟨1, 5, extendPacket3 0x4ea⟩,
      ⟨2, 3, extendPacket3 0x123470b⟩,
      ⟨2, 5, extendPacket3 0x4408⟩,
      ⟨3, 4, extendPacket3 0x44080000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x12000b, extendPacket3 0x120007, extendPacket3 0x42420483⟩,
      ⟨extendPacket3 0x1d0013, extendPacket3 0x25000b, extendPacket3 0x42090303⟩,
      ⟨extendPacket3 0xd0001, extendPacket3 0x2d0029, extendPacket3 0x2d0505⟩,
      ⟨extendPacket3 0xe0009, extendPacket3 0x2e002d, extendPacket3 0x1e0285⟩,
      ⟨extendPacket3 0xc000b, extendPacket3 0x340007, extendPacket3 0x780000⟩], [
      ⟨0, 1, extendPacket3 0x2200000⟩,
      ⟨0, 2, extendPacket3 0x40560000⟩,
      ⟨0, 3, extendPacket3 0x1170189⟩,
      ⟨1, 2, extendPacket3 0x20a07c3⟩,
      ⟨1, 3, extendPacket3 0x1e028a⟩,
      ⟨1, 4, extendPacket3 0x42760000⟩,
      ⟨1, 5, extendPacket3 0x20a0294⟩,
      ⟨2, 3, extendPacket3 0x12307dd⟩,
      ⟨2, 4, extendPacket3 0x40484416⟩,
      ⟨2, 5, extendPacket3 0x4581⟩,
      ⟨4, 5, extendPacket3 0x40484416⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x520052, extendPacket3 0x20002, extendPacket3 0x22222222⟩,
      ⟨extendPacket3 0x270027, extendPacket3 0x70013, extendPacket3 0x48034803⟩,
      ⟨extendPacket3 0x130012, extendPacket3 0xb0022, extendPacket3 0x3034242⟩,
      ⟨extendPacket3 0x1e0019, extendPacket3 0x260025, extendPacket3 0x410a20c1⟩,
      ⟨extendPacket3 0x24001a, extendPacket3 0x40026, extendPacket3 0x28281122⟩,
      ⟨extendPacket3 0x52005a, extendPacket3 0x20006, extendPacket3 0x4092⟩,
      ⟨extendPacket3 0x520024, extendPacket3 0x20010, extendPacket3 0x1818⟩,
      ⟨extendPacket3 0x520076, extendPacket3 0x20012, extendPacket3 0x410a⟩], [
      ⟨0, 1, extendPacket3 0x2143297⟩,
      ⟨0, 2, extendPacket3 0x49d75e83⟩,
      ⟨0, 3, extendPacket3 0x1090000⟩,
      ⟨0, 4, extendPacket3 0x1097⟩,
      ⟨0, 5, extendPacket3 0x1449⟩,
      ⟨1, 2, extendPacket3 0x28282ff5⟩,
      ⟨1, 3, extendPacket3 0x20a0000⟩,
      ⟨1, 4, extendPacket3 0x31d⟩,
      ⟨1, 5, extendPacket3 0x1e2460⟩,
      ⟨2, 4, extendPacket3 0x303⟩,
      ⟨2, 5, extendPacket3 0x415f43cb⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x10018, extendPacket3 0x19000c, extendPacket3 0x55004b00⟩,
      ⟨extendPacket3 0xf001b, extendPacket3 0x37000f, extendPacket3 0x30030483⟩,
      ⟨extendPacket3 0x1c002c, extendPacket3 0x3c0014, extendPacket3 0x52804b0⟩,
      ⟨extendPacket3 0x750011, extendPacket3 0x50021, extendPacket3 0x60184141⟩,
      ⟨extendPacket3 0x43000a, extendPacket3 0x13002e, extendPacket3 0x330066⟩,
      ⟨extendPacket3 0x10049, extendPacket3 0x19000d, extendPacket3 0xa14⟩], [
      ⟨0, 1, extendPacket3 0x11b40303⟩,
      ⟨0, 2, extendPacket3 0x415f49c9⟩,
      ⟨0, 3, extendPacket3 0x11800197⟩,
      ⟨0, 4, extendPacket3 0x44080000⟩,
      ⟨0, 5, extendPacket3 0x1090549⟩,
      ⟨1, 2, extendPacket3 0x21b70189⟩,
      ⟨1, 3, extendPacket3 0x34⟩,
      ⟨1, 4, extendPacket3 0x20940034⟩,
      ⟨1, 5, extendPacket3 0x2a067e⟩,
      ⟨2, 3, extendPacket3 0x416b40c8⟩,
      ⟨2, 4, extendPacket3 0x440804c0⟩,
      ⟨2, 5, extendPacket3 0x704b4242⟩,
      ⟨3, 5, extendPacket3 0x4de⟩,
      ⟨4, 5, extendPacket3 0x44080000⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x760042, extendPacket3 0x6000a, extendPacket3 0x410a2222⟩,
      ⟨extendPacket3 0x670059, extendPacket3 0x170005, extendPacket3 0x4b2a80⟩,
      ⟨extendPacket3 0x530075, extendPacket3 0x1b0011, extendPacket3 0x60602828⟩,
      ⟨extendPacket3 0x74007e, extendPacket3 0x1c0016, extendPacket3 0x210c208a⟩,
      ⟨extendPacket3 0x250042, extendPacket3 0x1d000a, extendPacket3 0x2d0000⟩], [
      ⟨0, 1, extendPacket3 0x21830034⟩,
      ⟨0, 2, extendPacket3 0x4056028a⟩,
      ⟨0, 3, extendPacket3 0x1170000⟩,
      ⟨0, 4, extendPacket3 0x1e⟩,
      ⟨1, 2, extendPacket3 0x20a0028a⟩,
      ⟨1, 3, extendPacket3 0x222a⟩,
      ⟨1, 4, extendPacket3 0x1e002a⟩,
      ⟨2, 4, extendPacket3 0x415f0888⟩,
      ⟨3, 4, extendPacket3 0x40480000⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x1f004a, extendPacket3 0x3f000e, extendPacket3 0x4b1122⟩,
      ⟨extendPacket3 0x65007d, extendPacket3 0xd0015, extendPacket3 0x2d0528⟩,
      ⟨extendPacket3 0x66002f, extendPacket3 0xe0017, extendPacket3 0x1e140a⟩,
      ⟨extendPacket3 0x64004a, extendPacket3 0x14000e, extendPacket3 0x780000⟩], [
      ⟨0, 1, extendPacket3 0x123002a⟩,
      ⟨0, 2, extendPacket3 0x40560000⟩,
      ⟨0, 3, extendPacket3 0x1e1100⟩,
      ⟨0, 4, extendPacket3 0x41411100⟩,
      ⟨0, 5, extendPacket3 0x1090000⟩,
      ⟨1, 2, extendPacket3 0x41410549⟩,
      ⟨1, 3, extendPacket3 0x34002a⟩,
      ⟨1, 4, extendPacket3 0x4062002a⟩,
      ⟨1, 5, extendPacket3 0x1e0000⟩,
      ⟨2, 3, extendPacket3 0x40480000⟩,
      ⟨2, 4, extendPacket3 0x1170000⟩,
      ⟨2, 5, extendPacket3 0x415f0000⟩,
      ⟨3, 4, extendPacket3 0x40480000⟩,
      ⟨4, 5, extendPacket3 0x40480000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_915


namespace Levine.ChartWalshPrice.SignedPivot3_915

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 3 915 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 915 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_915


namespace Levine.ChartWalshPrice.SignedPivot3_915

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 3 915 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_915


namespace Levine.ChartWalshPrice.SignedPivot3_915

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

end Levine.ChartWalshPrice.SignedPivot3_915
