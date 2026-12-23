import Levine.ChartWalshData.SignedPivot4_4296Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot4_4296

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 4 4296 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4296 ledger0.rates packet4 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4296


namespace Levine.ChartWalshPrice.SignedPivot4_4296

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block4 : Section.Block 4 4296 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4296


namespace Levine.ChartWalshPrice.SignedPivot4_4296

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

end Levine.ChartWalshPrice.SignedPivot4_4296


namespace Levine.ChartWalshPrice.SignedPivot4_4296

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket5 := widen 8 0 0

def packet5 : Section.Packet :=
  ⟨0, masks 8 0 [0x8e], 7, ![
    ⟨extendPacket5 0x31, extendPacket5 0x5401⟩,
    ⟨extendPacket5 0x82, extendPacket5 0x7602⟩,
    ⟨extendPacket5 0x94, extendPacket5 0x6808⟩,
    ⟨extendPacket5 0x60, extendPacket5 0x504⟩,
    ⟨extendPacket5 0x20, extendPacket5 0x140⟩,
    ⟨extendPacket5 0x70, extendPacket5 0x510⟩,
    ⟨extendPacket5 0xc8, extendPacket5 0x6ba0⟩], [
    ⟨16, [
      ⟨extendPacket5 0x16, extendPacket5 0x6, extendPacket5 0x140a⟩,
      ⟨extendPacket5 0x11, extendPacket5 0x11, extendPacket5 0x1441⟩,
      ⟨extendPacket5 0x7, extendPacket5 0x17, extendPacket5 0x4b⟩], [
      ⟨0, 1, extendPacket5 0x320b⟩,
      ⟨0, 2, extendPacket5 0x3029⟩,
      ⟨0, 3, extendPacket5 0x1560⟩,
      ⟨0, 4, extendPacket5 0x1414⟩,
      ⟨0, 6, extendPacket5 0x356⟩,
      ⟨1, 3, extendPacket5 0x1560⟩,
      ⟨1, 4, extendPacket5 0x215e⟩,
      ⟨2, 3, extendPacket5 0x563⟩,
      ⟨2, 4, extendPacket5 0x215e⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x27, extendPacket5 0x7, extendPacket5 0x4803⟩,
      ⟨extendPacket5 0xc5, extendPacket5 0xd, extendPacket5 0x2805⟩,
      ⟨extendPacket5 0xc2, extendPacket5 0x1a, extendPacket5 0x6006⟩], [
      ⟨0, 1, extendPacket5 0x417⟩,
      ⟨0, 2, extendPacket5 0x6416⟩,
      ⟨0, 3, extendPacket5 0x543f⟩,
      ⟨0, 4, extendPacket5 0x443c⟩,
      ⟨1, 2, extendPacket5 0x2802⟩,
      ⟨1, 3, extendPacket5 0x343e⟩,
      ⟨1, 4, extendPacket5 0x202a⟩,
      ⟨2, 3, extendPacket5 0x2c15⟩,
      ⟨3, 4, extendPacket5 0x417⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4296
