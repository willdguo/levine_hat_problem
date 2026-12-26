import Levine.ChartWalshData.SignedPivot4_1131Batched.Batch004

namespace Levine.ChartWalshPrice.SignedPivot4_1131

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 4 1131 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1131 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1131

namespace Levine.ChartWalshPrice.SignedPivot4_1131

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 4 1131 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1131

namespace Levine.ChartWalshPrice.SignedPivot4_1131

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

end Levine.ChartWalshPrice.SignedPivot4_1131

namespace Levine.ChartWalshPrice.SignedPivot4_1131

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 8 0 0

def packet4 : Section.Packet :=
  ⟨0, masks 8 0 [0xf5, 0x9b], 3, ![
    ⟨extendPacket4 0x7, extendPacket4 0x4b4b⟩,
    ⟨extendPacket4 0x11, extendPacket4 0x5551⟩,
    ⟨extendPacket4 0x23, extendPacket4 0x3363⟩], [
    ⟨16, [
      ⟨extendPacket4 0x16, extendPacket4 0x3, extendPacket4 0xa0a⟩,
      ⟨extendPacket4 0x23, extendPacket4 0x4, extendPacket4 0x2222⟩,
      ⟨extendPacket4 0x24, extendPacket4 0x5, extendPacket4 0x2828⟩], [
      ⟨0, 1, extendPacket4 0x3a09⟩,
      ⟨0, 2, extendPacket4 0x7abf⟩,
      ⟨1, 2, extendPacket4 0x408b⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x7, extendPacket4 0x1, extendPacket4 0x4848⟩,
      ⟨extendPacket4 0x11, extendPacket4 0x2, extendPacket4 0x4141⟩,
      ⟨extendPacket4 0x35, extendPacket4 0x7, extendPacket4 0x909⟩], [
      ⟨0, 1, extendPacket4 0x78eb⟩,
      ⟨0, 2, extendPacket4 0x591c⟩,
      ⟨1, 2, extendPacket4 0x408b⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1131

namespace Levine.ChartWalshPrice.SignedPivot4_1131

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 4 1131 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1131 ledger0.rates packet4 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1131

namespace Levine.ChartWalshPrice.SignedPivot4_1131

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block4 : Section.Block 4 1131 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1131
