import Levine.ChartWalshData.SignedPivot4_5804Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot4_5804

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket5 := widen 8 0 0

def packet5 : Section.Packet :=
  ⟨0, masks 8 0 [0x9b], 7, ![
    ⟨extendPacket5 0xe1, extendPacket5 0x2201⟩,
    ⟨extendPacket5 0xb4, extendPacket5 0x908⟩,
    ⟨extendPacket5 0x52, extendPacket5 0x6042⟩,
    ⟨extendPacket5 0x20, extendPacket5 0x144⟩,
    ⟨extendPacket5 0x40, extendPacket5 0x610⟩,
    ⟨extendPacket5 0xf0, extendPacket5 0x7760⟩,
    ⟨extendPacket5 0x88, extendPacket5 0xf80⟩], [
    ⟨16, [
      ⟨extendPacket5 0xb3, extendPacket5 0x5, extendPacket5 0x4242⟩,
      ⟨extendPacket5 0x12, extendPacket5 0x14, extendPacket5 0x4242⟩], [
      ⟨0, 2, extendPacket5 0x4022⟩,
      ⟨0, 4, extendPacket5 0x2622⟩,
      ⟨0, 5, extendPacket5 0x4d6⟩,
      ⟨2, 4, extendPacket5 0x6067⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x7, extendPacket5 0x7, extendPacket5 0x303⟩,
      ⟨extendPacket5 0x3, extendPacket5 0x35, extendPacket5 0x303⟩], [
      ⟨0, 1, extendPacket5 0x2b1⟩,
      ⟨0, 3, extendPacket5 0x2292⟩,
      ⟨0, 4, extendPacket5 0x601⟩,
      ⟨0, 5, extendPacket5 0x601⟩,
      ⟨1, 2, extendPacket5 0x66⟩,
      ⟨1, 3, extendPacket5 0x942⟩,
      ⟨2, 3, extendPacket5 0x21e9⟩,
      ⟨2, 4, extendPacket5 0x66⟩,
      ⟨2, 5, extendPacket5 0x1ca⟩,
      ⟨3, 4, extendPacket5 0x1ca⟩,
      ⟨3, 5, extendPacket5 0x1ca⟩,
      ⟨3, 6, extendPacket5 0xa39⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5804


namespace Levine.ChartWalshPrice.SignedPivot4_5804

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet5_ok : packet5.valid 4 5804 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5804 ledger0.rates packet5 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5804


namespace Levine.ChartWalshPrice.SignedPivot4_5804

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block5 : Section.Block 4 5804 := ⟨ledger0, packet5, ⟨packet5_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5804


namespace Levine.ChartWalshPrice.SignedPivot4_5804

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

end Levine.ChartWalshPrice.SignedPivot4_5804
