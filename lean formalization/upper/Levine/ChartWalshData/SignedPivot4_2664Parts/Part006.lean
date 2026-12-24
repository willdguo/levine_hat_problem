import Levine.ChartWalshData.SignedPivot4_2664Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot4_2664

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 4 2664 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2664


namespace Levine.ChartWalshPrice.SignedPivot4_2664

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid2 : Section.Scores.paid block2 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2664


namespace Levine.ChartWalshPrice.SignedPivot4_2664

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 8 0 0

def packet3 : Section.Packet :=
  ⟨0, masks 8 0 [0x32], 7, ![
    ⟨extendPacket3 0xb1, extendPacket3 0x7c01⟩,
    ⟨extendPacket3 0x34, extendPacket3 0x7828⟩,
    ⟨extendPacket3 0x48, extendPacket3 0x7980⟩,
    ⟨extendPacket3 0x62, extendPacket3 0x6022⟩,
    ⟨extendPacket3 0x30, extendPacket3 0x50⟩,
    ⟨extendPacket3 0x40, extendPacket3 0x600⟩,
    ⟨extendPacket3 0x80, extendPacket3 0x2904⟩], [
    ⟨16, [
      ⟨extendPacket3 0x8, extendPacket3 0x24, extendPacket3 0x2a80⟩,
      ⟨extendPacket3 0x3c, extendPacket3 0x26, extendPacket3 0x2a8⟩,
      ⟨extendPacket3 0x22, extendPacket3 0x28, extendPacket3 0x2222⟩,
      ⟨extendPacket3 0x16, extendPacket3 0x2a, extendPacket3 0xa0a⟩], [
      ⟨1, 2, extendPacket3 0x88d⟩,
      ⟨1, 3, extendPacket3 0x2a⟩,
      ⟨2, 3, extendPacket3 0x2828⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x34, extendPacket3 0x2, extendPacket3 0x2828⟩,
      ⟨extendPacket3 0x2a, extendPacket3 0xc, extendPacket3 0x8a2⟩,
      ⟨extendPacket3 0x1e, extendPacket3 0xe, extendPacket3 0x208a⟩], [
      ⟨1, 2, extendPacket3 0x88d⟩,
      ⟨1, 3, extendPacket3 0x2a⟩,
      ⟨2, 3, extendPacket3 0x2828⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x4, extendPacket3 0x12, extendPacket3 0x2828⟩,
      ⟨extendPacket3 0x1a, extendPacket3 0x1c, extendPacket3 0x8a2⟩,
      ⟨extendPacket3 0x2e, extendPacket3 0x1e, extendPacket3 0x208a⟩], [
      ⟨1, 2, extendPacket3 0x88d⟩,
      ⟨1, 3, extendPacket3 0x2a⟩,
      ⟨2, 3, extendPacket3 0x2828⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2664


namespace Levine.ChartWalshPrice.SignedPivot4_2664

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 4 2664 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2664 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2664
