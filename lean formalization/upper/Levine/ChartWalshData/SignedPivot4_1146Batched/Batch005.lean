import Levine.ChartWalshData.SignedPivot4_1146Batched.Batch004

namespace Levine.ChartWalshPrice.SignedPivot4_1146

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 4 1146 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1146 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1146

namespace Levine.ChartWalshPrice.SignedPivot4_1146

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 4 1146 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1146

namespace Levine.ChartWalshPrice.SignedPivot4_1146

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

end Levine.ChartWalshPrice.SignedPivot4_1146

namespace Levine.ChartWalshPrice.SignedPivot4_1146

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 8 1 0

def packet4 : Section.Packet :=
  ⟨1, masks 8 1 [0xe20035, 0xfc003b], 3, ![
    ⟨extendPacket4 0x10007, extendPacket4 0x55554b4b⟩,
    ⟨extendPacket4 0x4600ec, extendPacket4 0x1b3e2898⟩,
    ⟨extendPacket4 0x86003a, extendPacket4 0x340e19b2⟩], [
    ⟨8, [
      ⟨extendPacket4 0x10007, extendPacket4 0x10001, extendPacket4 0x41414848⟩,
      ⟨extendPacket4 0x47003d, extendPacket4 0x30005, extendPacket4 0x4b5028⟩,
      ⟨extendPacket4 0x8700d1, extendPacket4 0x50007, extendPacket4 0x410a1860⟩], [
      ⟨0, 1, extendPacket4 0x24cd0164⟩,
      ⟨0, 2, extendPacket4 0x4a0c4044⟩,
      ⟨1, 2, extendPacket4 0x58f1b28⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1146

namespace Levine.ChartWalshPrice.SignedPivot4_1146

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 4 1146 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1146 ledger0.rates packet4 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1146

namespace Levine.ChartWalshPrice.SignedPivot4_1146

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block4 : Section.Block 4 1146 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1146
