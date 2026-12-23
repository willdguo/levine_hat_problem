import Levine.ChartWalshData.SignedPivot3_159Parts.Part008

namespace Levine.ChartWalshPrice.SignedPivot3_159

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket5 := widen 7 0 0

def packet5 : Section.Packet :=
  ⟨0, masks 7 0 [0x63], 6, ![
    ⟨extendPacket5 0x31, extendPacket5 0x5401⟩,
    ⟨extendPacket5 0x64, extendPacket5 0x7d48⟩,
    ⟨extendPacket5 0x8, extendPacket5 0x7f80⟩,
    ⟨extendPacket5 0x10, extendPacket5 0x4⟩,
    ⟨extendPacket5 0x52, extendPacket5 0x6202⟩,
    ⟨extendPacket5 0x60, extendPacket5 0x530⟩], [
    ⟨16, [
      ⟨extendPacket5 0x8, extendPacket5 0x4, extendPacket5 0x2a80⟩,
      ⟨extendPacket5 0x4, extendPacket5 0x22, extendPacket5 0x2828⟩,
      ⟨extendPacket5 0xc, extendPacket5 0x26, extendPacket5 0x2a8⟩], [
      ⟨0, 1, extendPacket5 0x4412⟩,
      ⟨0, 2, extendPacket5 0x31a⟩,
      ⟨0, 4, extendPacket5 0x4690⟩,
      ⟨0, 5, extendPacket5 0x1588⟩,
      ⟨1, 2, extendPacket5 0x299a⟩,
      ⟨1, 4, extendPacket5 0x4690⟩,
      ⟨1, 5, extendPacket5 0x3502⟩,
      ⟨2, 5, extendPacket5 0xba2⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x18, extendPacket5 0xc, extendPacket5 0x2a80⟩,
      ⟨extendPacket5 0x14, extendPacket5 0x2a, extendPacket5 0x2828⟩,
      ⟨extendPacket5 0x1c, extendPacket5 0x2e, extendPacket5 0x2a8⟩], [
      ⟨0, 1, extendPacket5 0x4412⟩,
      ⟨0, 2, extendPacket5 0x31a⟩,
      ⟨0, 4, extendPacket5 0x4690⟩,
      ⟨0, 5, extendPacket5 0x1588⟩,
      ⟨1, 2, extendPacket5 0x299a⟩,
      ⟨1, 4, extendPacket5 0x4690⟩,
      ⟨1, 5, extendPacket5 0x3502⟩,
      ⟨2, 5, extendPacket5 0xba2⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x7, extendPacket5 0x13, extendPacket5 0x4b⟩,
      ⟨extendPacket5 0xf, extendPacket5 0x17, extendPacket5 0x4b⟩], [
      ⟨0, 1, extendPacket5 0x4412⟩,
      ⟨0, 2, extendPacket5 0x61b⟩,
      ⟨0, 4, extendPacket5 0x4690⟩,
      ⟨1, 2, extendPacket5 0x245b⟩,
      ⟨1, 4, extendPacket5 0x6500⟩,
      ⟨2, 4, extendPacket5 0x2112⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x17, extendPacket5 0x1b, extendPacket5 0x4b⟩,
      ⟨extendPacket5 0x1f, extendPacket5 0x1f, extendPacket5 0x4b⟩], [
      ⟨0, 1, extendPacket5 0x4412⟩,
      ⟨0, 2, extendPacket5 0x61b⟩,
      ⟨0, 4, extendPacket5 0x4690⟩,
      ⟨1, 2, extendPacket5 0x245b⟩,
      ⟨1, 4, extendPacket5 0x6500⟩,
      ⟨2, 4, extendPacket5 0x2112⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x3, extendPacket5 0x31, extendPacket5 0x33⟩,
      ⟨extendPacket5 0xb, extendPacket5 0x35, extendPacket5 0x33⟩], [
      ⟨0, 1, extendPacket5 0x4412⟩,
      ⟨0, 2, extendPacket5 0x61b⟩,
      ⟨0, 4, extendPacket5 0x4690⟩,
      ⟨1, 2, extendPacket5 0x2413⟩,
      ⟨1, 4, extendPacket5 0x6500⟩,
      ⟨2, 4, extendPacket5 0x2112⟩,
      ⟨2, 5, extendPacket5 0x30⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_159


namespace Levine.ChartWalshPrice.SignedPivot3_159

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet5_ok : packet5.valid 3 159 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 159 ledger0.rates packet5 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_159


namespace Levine.ChartWalshPrice.SignedPivot3_159

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block5 : Section.Block 3 159 := ⟨ledger0, packet5, ⟨packet5_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_159


namespace Levine.ChartWalshPrice.SignedPivot3_159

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

end Levine.ChartWalshPrice.SignedPivot3_159
