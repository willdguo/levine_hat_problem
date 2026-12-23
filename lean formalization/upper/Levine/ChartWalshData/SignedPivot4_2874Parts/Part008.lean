import Levine.ChartWalshData.SignedPivot4_2874Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot4_2874

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 4 2874 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2874 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2874


namespace Levine.ChartWalshPrice.SignedPivot4_2874

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 4 2874 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2874


namespace Levine.ChartWalshPrice.SignedPivot4_2874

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

end Levine.ChartWalshPrice.SignedPivot4_2874


namespace Levine.ChartWalshPrice.SignedPivot4_2874

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 8 0 0

def packet3 : Section.Packet :=
  ⟨0, masks 8 0 [0xb7, 0x1b], 6, ![
    ⟨extendPacket3 0x11, extendPacket3 0x5541⟩,
    ⟨extendPacket3 0x8a, extendPacket3 0x5dc2⟩,
    ⟨extendPacket3 0xa0, extendPacket3 0x4444⟩,
    ⟨extendPacket3 0x5c, extendPacket3 0x6c8⟩,
    ⟨extendPacket3 0x78, extendPacket3 0x7ed0⟩,
    ⟨extendPacket3 0xe0, extendPacket3 0x4560⟩], [
    ⟨16, [
      ⟨extendPacket3 0xa0, extendPacket3 0x4, extendPacket3 0x4444⟩,
      ⟨extendPacket3 0x5c, extendPacket3 0x8, extendPacket3 0x4c8⟩,
      ⟨extendPacket3 0x24, extendPacket3 0x18, extendPacket3 0x6018⟩,
      ⟨extendPacket3 0xe, extendPacket3 0x1e, extendPacket3 0x1e⟩,
      ⟨extendPacket3 0x1c, extendPacket3 0x2c, extendPacket3 0x2a8⟩,
      ⟨extendPacket3 0x12, extendPacket3 0x32, extendPacket3 0x2222⟩], [
      ⟨0, 2, extendPacket3 0x4408⟩,
      ⟨0, 3, extendPacket3 0x4554⟩,
      ⟨0, 4, extendPacket3 0x4048⟩,
      ⟨1, 2, extendPacket3 0x1c6⟩,
      ⟨1, 3, extendPacket3 0xa0a⟩,
      ⟨1, 4, extendPacket3 0x2010⟩,
      ⟨1, 5, extendPacket3 0x7f⟩,
      ⟨2, 3, extendPacket3 0x267⟩,
      ⟨2, 4, extendPacket3 0x7f⟩,
      ⟨2, 5, extendPacket3 0x123⟩,
      ⟨3, 4, extendPacket3 0x2a65⟩,
      ⟨3, 5, extendPacket3 0x1b9⟩,
      ⟨4, 5, extendPacket3 0x206f⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x11, extendPacket3 0x1, extendPacket3 0x4141⟩,
      ⟨extendPacket3 0xfc, extendPacket3 0xc, extendPacket3 0x408c⟩,
      ⟨extendPacket3 0x1f, extendPacket3 0x1f, extendPacket3 0x4b⟩,
      ⟨extendPacket3 0x3, extendPacket3 0x33, extendPacket3 0x303⟩,
      ⟨extendPacket3 0x29, extendPacket3 0x35, extendPacket3 0x285⟩], [
      ⟨0, 1, extendPacket3 0x15c⟩,
      ⟨0, 2, extendPacket3 0x4114⟩,
      ⟨0, 3, extendPacket3 0x40ad⟩,
      ⟨0, 4, extendPacket3 0x123⟩,
      ⟨0, 5, extendPacket3 0x15c⟩,
      ⟨1, 2, extendPacket3 0x9a⟩,
      ⟨1, 3, extendPacket3 0xaef⟩,
      ⟨1, 4, extendPacket3 0xe5⟩,
      ⟨1, 5, extendPacket3 0x9a⟩,
      ⟨2, 3, extendPacket3 0x267⟩,
      ⟨2, 4, extendPacket3 0xe5⟩,
      ⟨2, 5, extendPacket3 0x15c⟩,
      ⟨3, 4, extendPacket3 0x86d⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x2a, extendPacket3 0x6, extendPacket3 0x186⟩,
      ⟨extendPacket3 0x27, extendPacket3 0x2b, extendPacket3 0x303⟩,
      ⟨extendPacket3 0xd, extendPacket3 0x2d, extendPacket3 0x285⟩], [
      ⟨0, 1, extendPacket3 0x7f⟩,
      ⟨0, 2, extendPacket3 0x7f⟩,
      ⟨0, 3, extendPacket3 0x1c6⟩,
      ⟨0, 5, extendPacket3 0x15c⟩,
      ⟨1, 2, extendPacket3 0x7f⟩,
      ⟨1, 3, extendPacket3 0x282⟩,
      ⟨1, 5, extendPacket3 0x9a⟩,
      ⟨2, 3, extendPacket3 0x267⟩,
      ⟨2, 5, extendPacket3 0x15c⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2874
