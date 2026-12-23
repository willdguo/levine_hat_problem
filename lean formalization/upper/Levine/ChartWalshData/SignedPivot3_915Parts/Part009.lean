import Levine.ChartWalshData.SignedPivot3_915Parts.Part008

namespace Levine.ChartWalshPrice.SignedPivot3_915

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket5 := widen 7 1 0

def packet5 : Section.Packet :=
  ⟨1, masks 7 1 [0x16003f], 6, ![
    ⟨extendPacket5 0x750051, extendPacket5 0x6a391101⟩,
    ⟨extendPacket5 0x520052, extendPacket5 0x22322232⟩,
    ⟨extendPacket5 0x680024, extendPacket5 0x38807b38⟩,
    ⟨extendPacket5 0x540070, extendPacket5 0x3c2c4714⟩,
    ⟨extendPacket5 0x400040, extendPacket5 0x44404440⟩,
    ⟨extendPacket5 0x600068, extendPacket5 0x47003880⟩], [
    ⟨16, [
      ⟨extendPacket5 0x520052, extendPacket5 0x20002, extendPacket5 0x22222222⟩,
      ⟨extendPacket5 0x1b0027, extendPacket5 0xf0007, extendPacket5 0x48034803⟩,
      ⟨extendPacket5 0x120014, extendPacket5 0x12001c, extendPacket5 0x42422828⟩,
      ⟨extendPacket5 0xf001d, extendPacket5 0x170025, extendPacket5 0x4b4209⟩,
      ⟨extendPacket5 0x140052, extendPacket5 0x180002, extendPacket5 0x28280000⟩], [
      ⟨0, 1, extendPacket5 0x28280303⟩,
      ⟨0, 2, extendPacket5 0x59400888⟩,
      ⟨0, 3, extendPacket5 0x717b0000⟩,
      ⟨0, 4, extendPacket5 0x6a670000⟩,
      ⟨0, 5, extendPacket5 0x10d⟩,
      ⟨1, 2, extendPacket5 0x6b67⟩,
      ⟨1, 3, extendPacket5 0x1320a0⟩,
      ⟨1, 4, extendPacket5 0x20a0⟩,
      ⟨1, 5, extendPacket5 0x210⟩,
      ⟨2, 3, extendPacket5 0x5490888⟩,
      ⟨2, 4, extendPacket5 0x5440888⟩,
      ⟨2, 5, extendPacket5 0x415f⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x90003, extendPacket5 0x1d0003, extendPacket5 0xa140033⟩,
      ⟨extendPacket5 0x150005, extendPacket5 0x21000d, extendPacket5 0x909002d⟩,
      ⟨extendPacket5 0x130006, extendPacket5 0x2b000e, extendPacket5 0x303001e⟩,
      ⟨extendPacket5 0xe0003, extendPacket5 0x2e0003, extendPacket5 0x1e0000⟩], [
      ⟨0, 1, extendPacket5 0x130113⟩,
      ⟨0, 2, extendPacket5 0x1b1c010d⟩,
      ⟨0, 3, extendPacket5 0x1b0f010d⟩,
      ⟨0, 4, extendPacket5 0xb980000⟩,
      ⟨0, 5, extendPacket5 0x8880000⟩,
      ⟨1, 2, extendPacket5 0x13002a⟩,
      ⟨1, 3, extendPacket5 0xd0127⟩,
      ⟨1, 5, extendPacket5 0x3100000⟩,
      ⟨2, 3, extendPacket5 0x113⟩,
      ⟨3, 4, extendPacket5 0xd0000⟩,
      ⟨3, 5, extendPacket5 0x30e0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x270011, extendPacket5 0x30011, extendPacket5 0x48034141⟩,
      ⟨extendPacket5 0x1d0017, extendPacket5 0x5001f, extendPacket5 0x4209004b⟩,
      ⟨extendPacket5 0x6001e, extendPacket5 0xa0026, extendPacket5 0xa0a410a⟩], [
      ⟨0, 1, extendPacket5 0x424f0113⟩,
      ⟨0, 2, extendPacket5 0x424f415f⟩,
      ⟨0, 3, extendPacket5 0xb981089⟩,
      ⟨1, 2, extendPacket5 0x4141⟩,
      ⟨1, 3, extendPacket5 0x130563⟩,
      ⟨1, 4, extendPacket5 0x45a⟩,
      ⟨1, 5, extendPacket5 0x1e⟩,
      ⟨2, 3, extendPacket5 0x54ab⟩,
      ⟨2, 4, extendPacket5 0x549⟩,
      ⟨2, 5, extendPacket5 0x415f⟩,
      ⟨3, 4, extendPacket5 0x4052⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x7000c, extendPacket5 0x330034, extendPacket5 0xa0a02d0⟩,
      ⟨extendPacket5 0x1a0009, extendPacket5 0x360039, extendPacket5 0x8a202d0⟩,
      ⟨extendPacket5 0x1c000c, extendPacket5 0x3c0034, extendPacket5 0x2a80000⟩], [
      ⟨0, 1, extendPacket5 0x23ae0210⟩,
      ⟨0, 2, extendPacket5 0x33001184⟩,
      ⟨0, 3, extendPacket5 0x1b2815c0⟩,
      ⟨0, 4, extendPacket5 0x444⟩,
      ⟨0, 5, extendPacket5 0x1184⟩,
      ⟨1, 2, extendPacket5 0x20870210⟩,
      ⟨1, 3, extendPacket5 0x210⟩,
      ⟨2, 3, extendPacket5 0x8885940⟩,
      ⟨2, 4, extendPacket5 0x4052⟩,
      ⟨2, 5, extendPacket5 0x1184⟩,
      ⟨3, 4, extendPacket5 0x4052⟩,
      ⟨3, 5, extendPacket5 0x888⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x80012, extendPacket5 0x240012, extendPacket5 0x78000660⟩,
      ⟨extendPacket5 0x410018, extendPacket5 0x290028, extendPacket5 0x11112a80⟩,
      ⟨extendPacket5 0x1001b, extendPacket5 0x39002b, extendPacket5 0x5050483⟩,
      ⟨extendPacket5 0x75000f, extendPacket5 0x10037, extendPacket5 0x6018004b⟩,
      ⟨extendPacket5 0x540024, extendPacket5 0x80004, extendPacket5 0xc0c2828⟩], [
      ⟨0, 2, extendPacket5 0x71421089⟩,
      ⟨0, 3, extendPacket5 0x425c1089⟩,
      ⟨0, 4, extendPacket5 0x3030549⟩,
      ⟨0, 5, extendPacket5 0x6c141184⟩,
      ⟨1, 2, extendPacket5 0x20be⟩,
      ⟨1, 3, extendPacket5 0x229a⟩,
      ⟨1, 4, extendPacket5 0x23a⟩,
      ⟨1, 5, extendPacket5 0x2284⟩,
      ⟨2, 3, extendPacket5 0x18015853⟩,
      ⟨2, 4, extendPacket5 0x415f⟩,
      ⟨2, 5, extendPacket5 0x190c⟩,
      ⟨3, 4, extendPacket5 0x44054408⟩,
      ⟨3, 5, extendPacket5 0x6470000⟩,
      ⟨4, 5, extendPacket5 0x3030444⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x21000a, extendPacket5 0x9003a, extendPacket5 0x14140924⟩,
      ⟨extendPacket5 0x490075, extendPacket5 0xd0005, extendPacket5 0x20944830⟩,
      ⟨extendPacket5 0x280070, extendPacket5 0x140008, extendPacket5 0x34804114⟩], [
      ⟨0, 1, extendPacket5 0x34⟩,
      ⟨0, 2, extendPacket5 0x109a51d6⟩,
      ⟨0, 3, extendPacket5 0x6482119a⟩,
      ⟨0, 4, extendPacket5 0x208a0000⟩,
      ⟨0, 5, extendPacket5 0x190c⟩,
      ⟨1, 2, extendPacket5 0x9b1⟩,
      ⟨1, 3, extendPacket5 0x34⟩,
      ⟨1, 4, extendPacket5 0x34⟩,
      ⟨1, 5, extendPacket5 0x34⟩,
      ⟨2, 3, extendPacket5 0x15cd5940⟩,
      ⟨2, 4, extendPacket5 0x10840985⟩,
      ⟨2, 5, extendPacket5 0x1801⟩,
      ⟨3, 4, extendPacket5 0x4408001e⟩,
      ⟨3, 5, extendPacket5 0x1e⟩]⟩]⟩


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
theorem packet5_ok : packet5.valid 3 915 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 915 ledger0.rates packet5 = true)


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
def block5 : Section.Block 3 915 := ⟨ledger0, packet5, ⟨packet5_ok⟩⟩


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
theorem paid5 : Section.Scores.paid block5 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_915
