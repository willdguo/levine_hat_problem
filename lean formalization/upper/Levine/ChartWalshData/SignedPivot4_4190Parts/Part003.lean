import Levine.ChartWalshData.SignedPivot4_4190Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_4190

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 4190 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4190 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4190


namespace Levine.ChartWalshPrice.SignedPivot4_4190

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 4190 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4190


namespace Levine.ChartWalshPrice.SignedPivot4_4190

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

end Levine.ChartWalshPrice.SignedPivot4_4190


namespace Levine.ChartWalshPrice.SignedPivot4_4190

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 8 0 [0xd1], 7, ![
    ⟨extendPacket1 0xe2, extendPacket1 0x4106⟩,
    ⟨extendPacket1 0x94, extendPacket1 0x5c08⟩,
    ⟨extendPacket1 0x8, extendPacket1 0x7f80⟩,
    ⟨extendPacket1 0x31, extendPacket1 0x5401⟩,
    ⟨extendPacket1 0x20, extendPacket1 0x140⟩,
    ⟨extendPacket1 0x70, extendPacket1 0x310⟩,
    ⟨extendPacket1 0xc0, extendPacket1 0x2620⟩], [
    ⟨16, [
      ⟨extendPacket1 0x8, extendPacket1 0x4, extendPacket1 0x5500⟩,
      ⟨extendPacket1 0x11, extendPacket1 0x18, extendPacket1 0x5500⟩,
      ⟨extendPacket1 0x67, extendPacket1 0x1b, extendPacket1 0x4b⟩,
      ⟨extendPacket1 0x6f, extendPacket1 0x1f, extendPacket1 0x4b⟩], [
      ⟨0, 1, extendPacket1 0x45f0⟩,
      ⟨0, 2, extendPacket1 0x4422⟩,
      ⟨1, 2, extendPacket1 0x115b⟩,
      ⟨1, 3, extendPacket1 0x5002⟩,
      ⟨1, 4, extendPacket1 0x5002⟩,
      ⟨2, 3, extendPacket1 0x57b⟩,
      ⟨2, 4, extendPacket1 0x57b⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x28, extendPacket1 0x14, extendPacket1 0x6600⟩,
      ⟨extendPacket1 0x6, extendPacket1 0x23, extendPacket1 0x606⟩,
      ⟨extendPacket1 0xe, extendPacket1 0x27, extendPacket1 0x6006⟩], [
      ⟨0, 2, extendPacket1 0x6556⟩,
      ⟨0, 5, extendPacket1 0x43e9⟩,
      ⟨1, 2, extendPacket1 0x6632⟩,
      ⟨1, 4, extendPacket1 0x4422⟩,
      ⟨2, 4, extendPacket1 0x2210⟩,
      ⟨2, 5, extendPacket1 0x276b⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x19, extendPacket1 0x1c, extendPacket1 0x2a80⟩,
      ⟨extendPacket1 0x26, extendPacket1 0x33, extendPacket1 0xa0a⟩,
      ⟨extendPacket1 0x2e, extendPacket1 0x37, extendPacket1 0x208a⟩], [
      ⟨0, 1, extendPacket1 0xc21⟩,
      ⟨0, 2, extendPacket1 0x25db⟩,
      ⟨0, 5, extendPacket1 0x43e9⟩,
      ⟨1, 2, extendPacket1 0x2a98⟩,
      ⟨1, 5, extendPacket1 0x4803⟩,
      ⟨2, 3, extendPacket1 0x2a98⟩,
      ⟨2, 5, extendPacket1 0x23c2⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x85, extendPacket1 0x1a, extendPacket1 0x909⟩,
      ⟨extendPacket1 0x17, extendPacket1 0x3b, extendPacket1 0x909⟩], [
      ⟨0, 1, extendPacket1 0x888⟩,
      ⟨0, 2, extendPacket1 0x619⟩,
      ⟨0, 3, extendPacket1 0x4a9⟩,
      ⟨0, 5, extendPacket1 0x43e9⟩,
      ⟨1, 5, extendPacket1 0x4caa⟩,
      ⟨3, 5, extendPacket1 0x4a9⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4190
