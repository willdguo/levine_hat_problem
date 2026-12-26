import Levine.ChartWalshData.SignedPivot4_1185Batched.Batch002

namespace Levine.ChartWalshPrice.SignedPivot4_1185

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 1185 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1185 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1185

namespace Levine.ChartWalshPrice.SignedPivot4_1185

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 1185 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1185

namespace Levine.ChartWalshPrice.SignedPivot4_1185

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

end Levine.ChartWalshPrice.SignedPivot4_1185

namespace Levine.ChartWalshPrice.SignedPivot4_1185

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 2 0

def packet1 : Section.Packet :=
  ⟨2, masks 8 2 [0xd400d400b400f3, 0xd900d900b90079], 3, ![
    ⟨extendPacket1 0x47004700020004, extendPacket1 0x4d4b4d4b66667878⟩,
    ⟨extendPacket1 0xeb00eb009900dd, extendPacket1 0x53f353f333c14db9⟩,
    ⟨extendPacket1 0x8e008e00e90064, extendPacket1 0x788e788e35957e28⟩], [
    ⟨8, [
      ⟨extendPacket1 0x8e008e00e90004, extendPacket1 0x4000400040001, extendPacket1 0x6006600611114848⟩,
      ⟨extendPacket1 0x22002200eb00bd, extendPacket1 0x7000700050007, extendPacket1 0x6006600611114848⟩], [
      ⟨0, 1, extendPacket1 0x6088608838146a44⟩,
      ⟨0, 2, extendPacket1 0x2386238621594851⟩,
      ⟨1, 2, extendPacket1 0x250e250e2846205a⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1185

namespace Levine.ChartWalshPrice.SignedPivot4_1185

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 1185 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1185 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1185

namespace Levine.ChartWalshPrice.SignedPivot4_1185

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 1185 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1185
