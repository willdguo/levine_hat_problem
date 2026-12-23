import Levine.ChartWalshData.SignedPivot4_2334Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_2334

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 2334 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 2334 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2334


namespace Levine.ChartWalshPrice.SignedPivot4_2334

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2334


namespace Levine.ChartWalshPrice.SignedPivot4_2334

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 2334 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2334


namespace Levine.ChartWalshPrice.SignedPivot4_2334

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 2334 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 8 1 [0xc400e7, 0xeb00c8], 6, ![
    ⟨extendPacket0 0x190099, extendPacket0 0x2ac15cc1⟩,
    ⟨extendPacket0 0xca004a, extendPacket0 0x6ec218c2⟩,
    ⟨extendPacket0 0x2800a8, extendPacket0 0x7fc409c4⟩,
    ⟨extendPacket0 0x38005c, extendPacket0 0x7fd006c8⟩,
    ⟨extendPacket0 0x5c0068, extendPacket0 0x6c87ee0⟩,
    ⟨extendPacket0 0xe800b8, extendPacket0 0x8e009d0⟩], [
    ⟨16, [
      ⟨extendPacket0 0x1900a8, extendPacket0 0x10004, extendPacket0 0xa4108c4⟩,
      ⟨extendPacket0 0x280031, extendPacket0 0x40005, extendPacket0 0x1e000505⟩,
      ⟨extendPacket0 0x31005c, extendPacket0 0x50008, extendPacket0 0x50504c8⟩,
      ⟨extendPacket0 0x210027, extendPacket0 0x9000f, extendPacket0 0x11110909⟩,
      ⟨extendPacket0 0x900a8, extendPacket0 0xd0004, extendPacket0 0x550000⟩], [
      ⟨0, 1, extendPacket0 0xc61⟩,
      ⟨0, 2, extendPacket0 0x1e22109c⟩,
      ⟨0, 3, extendPacket0 0x4e9⟩,
      ⟨1, 2, extendPacket0 0x1148⟩,
      ⟨1, 3, extendPacket0 0x429⟩,
      ⟨2, 3, extendPacket0 0x117f0d0a⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2334
