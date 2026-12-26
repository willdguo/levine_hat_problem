import Levine.ChartWalshData.SignedPivot5_2677Batched.Batch001

namespace Levine.ChartWalshPrice.SignedPivot5_2677

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 5 2677 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns5 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 5 2677 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2677

namespace Levine.ChartWalshPrice.SignedPivot5_2677

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2677

namespace Levine.ChartWalshPrice.SignedPivot5_2677

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 2677 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2677

namespace Levine.ChartWalshPrice.SignedPivot5_2677

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 2677 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 9 2 [0x5201f200520052, 0x6800a500a4], 3, ![
    ⟨extendPacket0 0x1000100050001, extendPacket0 0x555555552d2d5555⟩,
    ⟨extendPacket0 0x8000400080008, extendPacket0 0x7f8078787f807f80⟩,
    ⟨extendPacket0 0x12001200120012, extendPacket0 0x6662666266626662⟩], [
    ⟨16, [
      ⟨extendPacket0 0x1200130017001a, extendPacket0 0x4000500050006, extendPacket0 0x60600303004b08a2⟩,
      ⟨extendPacket0 0x130017001f001b, extendPacket0 0x5000700070007, extendPacket0 0x30030303004b08a2⟩,
      ⟨extendPacket0 0x1a00130017001a, extendPacket0 0x6000500050006, extendPacket0 0x1860000000000000⟩,
      ⟨extendPacket0 0x1b00130017001a, extendPacket0 0x7000500050006, extendPacket0 0x4803000000000000⟩], [
      ⟨0, 1, extendPacket0 0x18016503602b68ca⟩,
      ⟨0, 2, extendPacket0 0x780078007800782a⟩,
      ⟨1, 2, extendPacket0 0x507f5707287f5055⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2677

namespace Levine.ChartWalshPrice.SignedPivot5_2677

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 2677 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 2677 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2677

namespace Levine.ChartWalshPrice.SignedPivot5_2677

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 2677 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2677
