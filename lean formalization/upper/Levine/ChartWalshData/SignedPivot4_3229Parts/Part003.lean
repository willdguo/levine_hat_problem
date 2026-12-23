import Levine.ChartWalshData.SignedPivot4_3229Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_3229

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3229


namespace Levine.ChartWalshPrice.SignedPivot4_3229

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 3229 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3229


namespace Levine.ChartWalshPrice.SignedPivot4_3229

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 3229 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0x92, 0x3d], 6, ![
    ⟨extendPacket0 0xf9, extendPacket0 0x5685⟩,
    ⟨extendPacket0 0xbc, extendPacket0 0x7e88⟩,
    ⟨extendPacket0 0xaa, extendPacket0 0x6082⟩,
    ⟨extendPacket0 0x40, extendPacket0 0x520⟩,
    ⟨extendPacket0 0x68, extendPacket0 0x7ac0⟩,
    ⟨extendPacket0 0x98, extendPacket0 0x690⟩], [
    ⟨16, [
      ⟨extendPacket0 0xbc, extendPacket0 0x2, extendPacket0 0x7800⟩,
      ⟨extendPacket0 0x45, extendPacket0 0x3, extendPacket0 0x2805⟩,
      ⟨extendPacket0 0x16, extendPacket0 0x6, extendPacket0 0xa0a⟩,
      ⟨extendPacket0 0xb9, extendPacket0 0x9, extendPacket0 0x40a1⟩,
      ⟨extendPacket0 0x5, extendPacket0 0xb, extendPacket0 0x2d⟩,
      ⟨extendPacket0 0x13, extendPacket0 0xd, extendPacket0 0x303⟩,
      ⟨extendPacket0 0x28, extendPacket0 0x18, extendPacket0 0x1980⟩], [
      ⟨0, 1, extendPacket0 0x7628⟩,
      ⟨0, 2, extendPacket0 0x6bb⟩,
      ⟨0, 3, extendPacket0 0x5747⟩,
      ⟨0, 4, extendPacket0 0x1c38⟩,
      ⟨1, 2, extendPacket0 0xaca⟩,
      ⟨1, 3, extendPacket0 0xcaa⟩,
      ⟨1, 4, extendPacket0 0x893⟩,
      ⟨2, 3, extendPacket0 0x5c2⟩,
      ⟨3, 4, extendPacket0 0x519⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3229


namespace Levine.ChartWalshPrice.SignedPivot4_3229

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 3229 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3229 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3229
