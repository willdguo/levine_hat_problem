import Levine.ChartWalshData.SignedPivot3_440Parts.Part008

namespace Levine.ChartWalshPrice.SignedPivot3_440

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 3 440 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 440 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_440


namespace Levine.ChartWalshPrice.SignedPivot3_440

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 3 440 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_440


namespace Levine.ChartWalshPrice.SignedPivot3_440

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

end Levine.ChartWalshPrice.SignedPivot3_440


namespace Levine.ChartWalshPrice.SignedPivot3_440

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 7 1 0

def packet4 : Section.Packet :=
  ⟨1, masks 7 1 [0x210011], 6, ![
    ⟨extendPacket4 0x520042, extendPacket4 0x60126006⟩,
    ⟨extendPacket4 0x440044, extendPacket4 0x7e187e18⟩,
    ⟨extendPacket4 0x80008, extendPacket4 0x7f807f80⟩,
    ⟨extendPacket4 0x100031, extendPacket4 0x145401⟩,
    ⟨extendPacket4 0x310020, extendPacket4 0x54010140⟩,
    ⟨extendPacket4 0x400060, extendPacket4 0x6600720⟩], [
    ⟨16, [
      ⟨extendPacket4 0x16004c, extendPacket4 0x30006, extendPacket4 0x140a0198⟩,
      ⟨extendPacket4 0x1e000e, extendPacket4 0x70007, extendPacket4 0x410a2094⟩,
      ⟨extendPacket4 0x180026, extendPacket4 0xc0013, extendPacket4 0x780120c⟩,
      ⟨extendPacket4 0x210013, extendPacket4 0x180029, extendPacket4 0x50053300⟩,
      ⟨extendPacket4 0x29004c, extendPacket4 0x1c0006, extendPacket4 0x2850000⟩], [
      ⟨0, 1, extendPacket4 0x72206618⟩,
      ⟨0, 2, extendPacket4 0x633723c4⟩,
      ⟨0, 3, extendPacket4 0x600164a8⟩,
      ⟨0, 4, extendPacket4 0x443c208c⟩,
      ⟨1, 2, extendPacket4 0x210a0348⟩,
      ⟨1, 3, extendPacket4 0x36025002⟩,
      ⟨1, 4, extendPacket4 0x169632ab⟩,
      ⟨1, 5, extendPacket4 0x3003⟩,
      ⟨2, 3, extendPacket4 0x3360348⟩,
      ⟨2, 4, extendPacket4 0x4a90000⟩,
      ⟨2, 5, extendPacket4 0x348⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x80006, extendPacket4 0x40003, extendPacket4 0x4c80140a⟩,
      ⟨extendPacket4 0x270011, extendPacket4 0x130018, extendPacket4 0x48031441⟩,
      ⟨extendPacket4 0x2f0017, extendPacket4 0x17001b, extendPacket4 0x483004b⟩], [
      ⟨0, 1, extendPacket4 0x6a211221⟩,
      ⟨0, 2, extendPacket4 0x62b70348⟩,
      ⟨0, 3, extendPacket4 0x2423⟩,
      ⟨0, 4, extendPacket4 0x443c216a⟩,
      ⟨1, 2, extendPacket4 0x2cb50000⟩,
      ⟨1, 3, extendPacket4 0x32ab⟩,
      ⟨1, 4, extendPacket4 0x896354a⟩,
      ⟨1, 5, extendPacket4 0x15c0⟩,
      ⟨2, 3, extendPacket4 0x348⟩,
      ⟨2, 4, extendPacket4 0x4a90000⟩,
      ⟨3, 5, extendPacket4 0x15c0⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x230028, extendPacket4 0x310014, extendPacket4 0x333480⟩,
      ⟨extendPacket4 0x2b0015, extendPacket4 0x35002a, extendPacket4 0x332409⟩,
      ⟨extendPacket4 0x23001d, extendPacket4 0x31002e, extendPacket4 0x1089⟩], [
      ⟨0, 2, extendPacket4 0x1e0000⟩,
      ⟨1, 2, extendPacket4 0x601208a⟩,
      ⟨1, 3, extendPacket4 0x3602⟩,
      ⟨1, 4, extendPacket4 0x3602⟩,
      ⟨1, 5, extendPacket4 0x1e002802⟩,
      ⟨2, 3, extendPacket4 0x7e1⟩,
      ⟨2, 4, extendPacket4 0x60102a8⟩,
      ⟨2, 5, extendPacket4 0xa200888⟩,
      ⟨3, 5, extendPacket4 0x15c0⟩,
      ⟨4, 5, extendPacket4 0x16880000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x250008, extendPacket4 0x3a0004, extendPacket4 0x2d3480⟩,
      ⟨extendPacket4 0x2d001f, extendPacket4 0x3e001f, extendPacket4 0x2d3480⟩], [
      ⟨0, 1, extendPacket4 0x7220⟩,
      ⟨0, 2, extendPacket4 0x2a8⟩,
      ⟨0, 3, extendPacket4 0x64a8⟩,
      ⟨1, 2, extendPacket4 0x61f01e0⟩,
      ⟨1, 3, extendPacket4 0x5002⟩,
      ⟨1, 4, extendPacket4 0x3602⟩,
      ⟨1, 5, extendPacket4 0x1e0015c0⟩,
      ⟨2, 3, extendPacket4 0x1e01e0⟩,
      ⟨2, 4, extendPacket4 0x60102a8⟩,
      ⟨2, 5, extendPacket4 0xa200000⟩,
      ⟨3, 5, extendPacket4 0x15c0⟩,
      ⟨4, 5, extendPacket4 0x16880000⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x4c0042, extendPacket4 0x60001, extendPacket4 0x1986006⟩,
      ⟨extendPacket4 0x42002a, extendPacket4 0x90025, extendPacket4 0x600608a2⟩,
      ⟨extendPacket4 0x6002c, extendPacket4 0xb0026, extendPacket4 0x181804b0⟩,
      ⟨extendPacket4 0xe0040, extendPacket4 0xf0030, extendPacket4 0x1860660⟩,
      ⟨extendPacket4 0x630002, extendPacket4 0x110031, extendPacket4 0x30030066⟩,
      ⟨extendPacket4 0x6b0075, extendPacket4 0x15000a, extendPacket4 0x48032211⟩,
      ⟨extendPacket4 0x4c007b, extendPacket4 0x6000d, extendPacket4 0x4803⟩], [
      ⟨0, 1, extendPacket4 0x61f0000⟩,
      ⟨0, 2, extendPacket4 0x43bd61e1⟩,
      ⟨0, 3, extendPacket4 0x6001408b⟩,
      ⟨0, 4, extendPacket4 0x64a801e6⟩,
      ⟨0, 5, extendPacket4 0x208c⟩,
      ⟨1, 2, extendPacket4 0xc3f2092⟩,
      ⟨1, 3, extendPacket4 0x181f2cb3⟩,
      ⟨1, 4, extendPacket4 0x1e000601⟩,
      ⟨1, 5, extendPacket4 0x2ab2⟩,
      ⟨2, 3, extendPacket4 0x19e0601⟩,
      ⟨2, 4, extendPacket4 0x6010000⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x12002e, extendPacket4 0x210017, extendPacket4 0x6600001e⟩,
      ⟨extendPacket4 0x750019, extendPacket4 0x12001c, extendPacket4 0x22112a80⟩,
      ⟨extendPacket4 0x7d0022, extendPacket4 0x160021, extendPacket4 0x44110606⟩,
      ⟨extendPacket4 0x120024, extendPacket4 0x210022, extendPacket4 0x1818⟩,
      ⟨extendPacket4 0x12001b, extendPacket4 0x21002d, extendPacket4 0x483⟩,
      ⟨extendPacket4 0x120073, extendPacket4 0x210009, extendPacket4 0x3003⟩], [
      ⟨0, 1, extendPacket4 0x6001123f⟩,
      ⟨0, 2, extendPacket4 0x423d208c⟩,
      ⟨0, 4, extendPacket4 0x64a80006⟩,
      ⟨0, 5, extendPacket4 0x6001208c⟩,
      ⟨1, 2, extendPacket4 0xa38⟩,
      ⟨1, 3, extendPacket4 0x1e00⟩,
      ⟨1, 4, extendPacket4 0x281a⟩,
      ⟨1, 5, extendPacket4 0x601361a⟩,
      ⟨2, 3, extendPacket4 0x549⟩,
      ⟨2, 4, extendPacket4 0x60102a8⟩,
      ⟨2, 5, extendPacket4 0x888⟩,
      ⟨3, 5, extendPacket4 0x549⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_440
