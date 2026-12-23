import Levine.ChartWalshData.SignedPivot5_1268Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot5_1268

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 1268 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1268


namespace Levine.ChartWalshPrice.SignedPivot5_1268

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 1268 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 9 1 [0xb10137, 0x16c005b], 7, ![
    ⟨extendPacket0 0x720059, extendPacket0 0x66022a81⟩,
    ⟨extendPacket0 0x1e401b2, extendPacket0 0x3e082042⟩,
    ⟨extendPacket0 0x5901d0, extendPacket0 0x2a814644⟩,
    ⟨extendPacket0 0x900024, extendPacket0 0x7047848⟩,
    ⟨extendPacket0 0x10800c8, extendPacket0 0x3e9078d0⟩,
    ⟨extendPacket0 0x1a00080, extendPacket0 0x46200700⟩,
    ⟨extendPacket0 0x14001a0, extendPacket0 0x41404620⟩], [
    ⟨16, [
      ⟨extendPacket0 0x590059, extendPacket0 0x40001, extendPacket0 0x2a802a80⟩,
      ⟨extendPacket0 0x1bd0024, extendPacket0 0x60008, extendPacket0 0x10897800⟩,
      ⟨extendPacket0 0x1230123, extendPacket0 0x150013, extendPacket0 0x12123003⟩,
      ⟨extendPacket0 0xe00e2, extendPacket0 0x1b0026, extendPacket0 0x1e6006⟩,
      ⟨extendPacket0 0x25012d, extendPacket0 0x1e002d, extendPacket0 0x28050285⟩], [
      ⟨0, 1, extendPacket0 0x725e0bf3⟩,
      ⟨0, 2, extendPacket0 0x43e26d5⟩,
      ⟨0, 3, extendPacket0 0x23f38d5⟩,
      ⟨0, 4, extendPacket0 0x22242045⟩,
      ⟨0, 5, extendPacket0 0x268b⟩,
      ⟨1, 2, extendPacket0 0x2ae4347⟩,
      ⟨1, 3, extendPacket0 0x2b791801⟩,
      ⟨1, 4, extendPacket0 0x1a3e00cf⟩,
      ⟨1, 5, extendPacket0 0x5e⟩,
      ⟨1, 6, extendPacket0 0x41260000⟩,
      ⟨2, 3, extendPacket0 0x4af4347⟩,
      ⟨2, 4, extendPacket0 0x23f0000⟩,
      ⟨2, 5, extendPacket0 0x4062⟩,
      ⟨3, 4, extendPacket0 0x911046⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x720062, extendPacket0 0x10006, extendPacket0 0x66000606⟩,
      ⟨extendPacket0 0x2b0046, extendPacket0 0x5000e, extendPacket0 0x4830606⟩,
      ⟨extendPacket0 0xe20062, extendPacket0 0x90006, extendPacket0 0x60060000⟩,
      ⟨extendPacket0 0x12d0062, extendPacket0 0xe0006, extendPacket0 0x2850000⟩], [
      ⟨0, 1, extendPacket0 0x4a44285c⟩,
      ⟨0, 2, extendPacket0 0xab70000⟩,
      ⟨0, 3, extendPacket0 0x62462360⟩,
      ⟨1, 2, extendPacket0 0x910000⟩,
      ⟨1, 3, extendPacket0 0x1442802⟩,
      ⟨1, 6, extendPacket0 0x41260000⟩,
      ⟨2, 3, extendPacket0 0x4af0524⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x36003b, extendPacket0 0x230007, extendPacket0 0x1e000483⟩,
      ⟨extendPacket0 0x38001f, extendPacket0 0x38000f, extendPacket0 0x7800483⟩,
      ⟨extendPacket0 0x4a003b, extendPacket0 0x390007, extendPacket0 0x19800000⟩], [
      ⟨0, 1, extendPacket0 0x4c45285c⟩,
      ⟨0, 2, extendPacket0 0x8880000⟩,
      ⟨0, 3, extendPacket0 0x256123f1⟩,
      ⟨0, 4, extendPacket0 0x6010000⟩,
      ⟨1, 3, extendPacket0 0x3b612802⟩,
      ⟨1, 4, extendPacket0 0x18010000⟩,
      ⟨1, 6, extendPacket0 0x41260000⟩,
      ⟨2, 3, extendPacket0 0x601⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1268


namespace Levine.ChartWalshPrice.SignedPivot5_1268

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 1268 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 1268 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1268


namespace Levine.ChartWalshPrice.SignedPivot5_1268

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 1268 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1268
