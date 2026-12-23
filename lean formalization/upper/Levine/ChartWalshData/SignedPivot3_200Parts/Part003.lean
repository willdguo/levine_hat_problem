import Levine.ChartWalshData.SignedPivot3_200Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot3_200

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_200


namespace Levine.ChartWalshPrice.SignedPivot3_200

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 3 200 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_200


namespace Levine.ChartWalshPrice.SignedPivot3_200

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 3 200 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 7 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 7 0 [0x72, 0x5], 5, ![
    ⟨extendPacket0 0x35, extendPacket0 0x2c79⟩,
    ⟨extendPacket0 0x68, extendPacket0 0x5280⟩,
    ⟨extendPacket0 0x12, extendPacket0 0x6662⟩,
    ⟨extendPacket0 0x50, extendPacket0 0x2c54⟩,
    ⟨extendPacket0 0x60, extendPacket0 0x2d00⟩], [
    ⟨4, [
      ⟨extendPacket0 0x68, extendPacket0 0x2, extendPacket0 0x5280⟩,
      ⟨extendPacket0 0x12, extendPacket0 0x4, extendPacket0 0x6060⟩,
      ⟨extendPacket0 0x65, extendPacket0 0x9, extendPacket0 0x2d⟩,
      ⟨extendPacket0 0xd, extendPacket0 0xb, extendPacket0 0x1089⟩,
      ⟨extendPacket0 0x77, extendPacket0 0xd, extendPacket0 0x2244⟩], [
      ⟨0, 1, extendPacket0 0x1089⟩,
      ⟨0, 2, extendPacket0 0x2b4⟩,
      ⟨0, 3, extendPacket0 0x2140⟩,
      ⟨1, 2, extendPacket0 0x4200⟩,
      ⟨1, 3, extendPacket0 0x1080⟩,
      ⟨2, 3, extendPacket0 0x2b4⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_200


namespace Levine.ChartWalshPrice.SignedPivot3_200

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 3 200 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 200 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_200
