import Levine.ChartWalshData.SignedPivot5_2269Batched.Batch001

namespace Levine.ChartWalshPrice.SignedPivot5_2269

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2269

namespace Levine.ChartWalshPrice.SignedPivot5_2269

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 2269 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2269

namespace Levine.ChartWalshPrice.SignedPivot5_2269

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 2269 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 9 2 [0x1530153013300d3], 3, ![
    ⟨extendPacket0 0x3000300030003, extendPacket0 0x3333333333333333⟩,
    ⟨extendPacket0 0xd800d800080004, extendPacket0 0x7a847a847f807878⟩,
    ⟨extendPacket0 0x16001600110008, extendPacket0 0x1e1a1e1a55517f80⟩], [
    ⟨16, [
      ⟨extendPacket0 0x3000300120007, extendPacket0 0x1000100050003, extendPacket0 0x2222222222224803⟩,
      ⟨extendPacket0 0x1600160019000b, extendPacket0 0x4000400060005, extendPacket0 0x140a140a2a804803⟩,
      ⟨extendPacket0 0x150015001a0007, extendPacket0 0x5000500070003, extendPacket0 0x2409240908a20000⟩,
      ⟨extendPacket0 0xcd00cd00120007, extendPacket0 0x7000700050003, extendPacket0 0x1221122100000000⟩], [
      ⟨0, 1, extendPacket0 0x187918797afa1a83⟩,
      ⟨0, 2, extendPacket0 0x4cae4cae5a08182f⟩,
      ⟨1, 2, extendPacket0 0x22702270123c5a26⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2269

namespace Levine.ChartWalshPrice.SignedPivot5_2269

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 2269 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 2269 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2269

namespace Levine.ChartWalshPrice.SignedPivot5_2269

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 2269 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2269

namespace Levine.ChartWalshPrice.SignedPivot5_2269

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

end Levine.ChartWalshPrice.SignedPivot5_2269
