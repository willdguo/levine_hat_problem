import Levine.ChartWalshData.SignedPivot4_4491Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_4491

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 4491 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 4491 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4491


namespace Levine.ChartWalshPrice.SignedPivot4_4491

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4491


namespace Levine.ChartWalshPrice.SignedPivot4_4491

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 4491 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4491


namespace Levine.ChartWalshPrice.SignedPivot4_4491

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 4491 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 8 1 [0x320033, 0x390038], 6, ![
    ⟨extendPacket0 0x8400d9, extendPacket0 0x405814c1⟩,
    ⟨extendPacket0 0xf90084, extendPacket0 0x15814058⟩,
    ⟨extendPacket0 0x9a009a, extendPacket0 0x21d221d2⟩,
    ⟨extendPacket0 0x300030, extendPacket0 0x1540154⟩,
    ⟨extendPacket0 0x800080, extendPacket0 0x38203820⟩,
    ⟨extendPacket0 0xc000c0, extendPacket0 0x3e003e00⟩], [
    ⟨16, [
      ⟨extendPacket0 0x1e00d9, extendPacket0 0x50001, extendPacket0 0x61801441⟩,
      ⟨extendPacket0 0xe700e9, extendPacket0 0x70009, extendPacket0 0x30031414⟩,
      ⟨extendPacket0 0x1a0004, extendPacket0 0x140012, extendPacket0 0x19802850⟩,
      ⟨extendPacket0 0x2700ed, extendPacket0 0x27001b, extendPacket0 0x48032805⟩], [
      ⟨0, 1, extendPacket0 0x41920083⟩,
      ⟨0, 3, extendPacket0 0x6d3⟩,
      ⟨0, 4, extendPacket0 0x1801284d⟩,
      ⟨0, 5, extendPacket0 0x40160000⟩,
      ⟨1, 2, extendPacket0 0x223c0185⟩,
      ⟨1, 3, extendPacket0 0x157⟩,
      ⟨1, 4, extendPacket0 0x1840000⟩,
      ⟨1, 5, extendPacket0 0x18010000⟩,
      ⟨2, 3, extendPacket0 0x22a1⟩,
      ⟨2, 5, extendPacket0 0x1e0000⟩,
      ⟨3, 4, extendPacket0 0x181f⟩,
      ⟨4, 5, extendPacket0 0x18010000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x2e001e, extendPacket0 0xd0006, extendPacket0 0x6018208a⟩,
      ⟨extendPacket0 0x4002e, extendPacket0 0x11000e, extendPacket0 0x6018208a⟩], [
      ⟨0, 1, extendPacket0 0xd2⟩,
      ⟨0, 2, extendPacket0 0x40080000⟩,
      ⟨0, 3, extendPacket0 0x400800d2⟩,
      ⟨0, 4, extendPacket0 0x40080000⟩,
      ⟨1, 2, extendPacket0 0x13380185⟩,
      ⟨1, 3, extendPacket0 0x19a0149⟩,
      ⟨2, 3, extendPacket0 0x23b82222⟩,
      ⟨2, 4, extendPacket0 0x301d0000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4491
