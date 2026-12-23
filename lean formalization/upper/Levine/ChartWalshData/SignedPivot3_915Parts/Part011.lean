import Levine.ChartWalshData.SignedPivot3_915Parts.Part010

namespace Levine.ChartWalshPrice.SignedPivot3_915

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket7 := widen 7 0 0

def packet7 : Section.Packet :=
  ⟨0, masks 7 0 [0x58], 6, ![
    ⟨extendPacket7 0x51, extendPacket7 0x1101⟩,
    ⟨extendPacket7 0x52, extendPacket7 0x2232⟩,
    ⟨extendPacket7 0x24, extendPacket7 0x7b38⟩,
    ⟨extendPacket7 0x70, extendPacket7 0x4714⟩,
    ⟨extendPacket7 0x20, extendPacket7 0x340⟩,
    ⟨extendPacket7 0x68, extendPacket7 0x3880⟩], [
    ⟨16, [
      ⟨extendPacket7 0x3, extendPacket7 0x3, extendPacket7 0x33⟩,
      ⟨extendPacket7 0x5, extendPacket7 0xd, extendPacket7 0x2d⟩,
      ⟨extendPacket7 0x6, extendPacket7 0xe, extendPacket7 0x1e⟩], [
      ⟨0, 1, extendPacket7 0x153⟩,
      ⟨0, 2, extendPacket7 0x14d⟩,
      ⟨0, 3, extendPacket7 0x14d⟩,
      ⟨1, 2, extendPacket7 0x2a⟩,
      ⟨1, 3, extendPacket7 0x167⟩,
      ⟨2, 3, extendPacket7 0x153⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x27, extendPacket7 0x7, extendPacket7 0x4803⟩,
      ⟨extendPacket7 0x7, extendPacket7 0x17, extendPacket7 0xa0a⟩,
      ⟨extendPacket7 0x1d, extendPacket7 0x25, extendPacket7 0x4209⟩], [
      ⟨0, 1, extendPacket7 0x14d⟩,
      ⟨0, 5, extendPacket7 0x14d⟩,
      ⟨1, 2, extendPacket7 0x400c⟩,
      ⟨1, 4, extendPacket7 0x303⟩,
      ⟨1, 5, extendPacket7 0x250⟩,
      ⟨2, 4, extendPacket7 0x888⟩,
      ⟨2, 5, extendPacket7 0x415f⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x4, extendPacket7 0x14, extendPacket7 0x5050⟩,
      ⟨extendPacket7 0x1, extendPacket7 0x19, extendPacket7 0x5050⟩], [
      ⟨0, 1, extendPacket7 0x250⟩,
      ⟨0, 2, extendPacket7 0x51d6⟩,
      ⟨0, 3, extendPacket7 0x11da⟩,
      ⟨0, 4, extendPacket7 0x24e⟩,
      ⟨2, 3, extendPacket7 0x4012⟩,
      ⟨2, 4, extendPacket7 0x153⟩,
      ⟨3, 4, extendPacket7 0x153⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0x50, extendPacket7 0x18, extendPacket7 0x4444⟩,
      ⟨extendPacket7 0x1f, extendPacket7 0x3f, extendPacket7 0x4b⟩,
      ⟨extendPacket7 0x76, extendPacket7 0x6, extendPacket7 0x410a⟩,
      ⟨extendPacket7 0x70, extendPacket7 0x8, extendPacket7 0x4114⟩,
      ⟨extendPacket7 0x21, extendPacket7 0x9, extendPacket7 0x4411⟩], [
      ⟨0, 1, extendPacket7 0x153⟩,
      ⟨0, 2, extendPacket7 0x415f⟩,
      ⟨0, 3, extendPacket7 0x41a⟩,
      ⟨0, 4, extendPacket7 0x14d⟩,
      ⟨0, 5, extendPacket7 0x14d⟩,
      ⟨1, 2, extendPacket7 0x4141⟩,
      ⟨1, 3, extendPacket7 0x2a⟩,
      ⟨1, 4, extendPacket7 0x153⟩,
      ⟨1, 5, extendPacket7 0x1e⟩,
      ⟨2, 3, extendPacket7 0x416b⟩,
      ⟨2, 4, extendPacket7 0x415f⟩,
      ⟨2, 5, extendPacket7 0x1e⟩,
      ⟨3, 4, extendPacket7 0x404⟩,
      ⟨4, 5, extendPacket7 0x14d⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0x52, extendPacket7 0x2, extendPacket7 0x2222⟩,
      ⟨extendPacket7 0x1e, extendPacket7 0x26, extendPacket7 0x208a⟩,
      ⟨extendPacket7 0x18, extendPacket7 0x28, extendPacket7 0x2a80⟩,
      ⟨extendPacket7 0x24, extendPacket7 0x4, extendPacket7 0x2828⟩], [
      ⟨1, 2, extendPacket7 0x9ef⟩,
      ⟨1, 3, extendPacket7 0x2389⟩,
      ⟨1, 5, extendPacket7 0xac6⟩,
      ⟨2, 5, extendPacket7 0x888⟩,
      ⟨3, 5, extendPacket7 0x888⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0x2, extendPacket7 0x1a, extendPacket7 0x6600⟩,
      ⟨extendPacket7 0x1b, extendPacket7 0x2b, extendPacket7 0x4c80⟩,
      ⟨extendPacket7 0x1c, extendPacket7 0x3c, extendPacket7 0x2a8⟩,
      ⟨extendPacket7 0x75, extendPacket7 0x5, extendPacket7 0x2828⟩], [
      ⟨0, 1, extendPacket7 0x20a0⟩,
      ⟨0, 2, extendPacket7 0x489a⟩,
      ⟨0, 3, extendPacket7 0x41a⟩,
      ⟨0, 5, extendPacket7 0x888⟩,
      ⟨1, 2, extendPacket7 0x22c4⟩,
      ⟨1, 3, extendPacket7 0x20a0⟩,
      ⟨1, 4, extendPacket7 0x20a0⟩,
      ⟨1, 5, extendPacket7 0xaec⟩,
      ⟨2, 3, extendPacket7 0x888⟩,
      ⟨2, 4, extendPacket7 0x489a⟩,
      ⟨2, 5, extendPacket7 0x489a⟩,
      ⟨3, 4, extendPacket7 0x41a⟩,
      ⟨3, 5, extendPacket7 0x41a⟩,
      ⟨4, 5, extendPacket7 0x888⟩]⟩]⟩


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
theorem packet7_ok : packet7.valid 3 915 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 915 ledger0.rates packet7 = true)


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
def block7 : Section.Block 3 915 := ⟨ledger0, packet7, ⟨packet7_ok⟩⟩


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
theorem paid7 : Section.Scores.paid block7 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_915
