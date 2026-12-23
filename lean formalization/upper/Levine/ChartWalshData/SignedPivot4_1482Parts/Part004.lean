import Levine.ChartWalshData.SignedPivot4_1482Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_1482

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_1_ok : Section.Common.valid 4 1482 exterior0 rate0_1 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 1482 exterior0 rate0_1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1482


namespace Levine.ChartWalshPrice.SignedPivot4_1482

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0, rate0_1]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1482


namespace Levine.ChartWalshPrice.SignedPivot4_1482

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 1482 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  refine Pivot.valid_cons rate0_1_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1482


namespace Levine.ChartWalshPrice.SignedPivot4_1482

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 1482 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0x42, 0x75], 6, ![
    ⟨extendPacket0 0x91, extendPacket0 0x2451⟩,
    ⟨extendPacket0 0x88, extendPacket0 0xe80⟩,
    ⟨extendPacket0 0x30, extendPacket0 0x54⟩,
    ⟨extendPacket0 0x24, extendPacket0 0x7828⟩,
    ⟨extendPacket0 0xd2, extendPacket0 0x1e72⟩,
    ⟨extendPacket0 0x80, extendPacket0 0x7100⟩], [
    ⟨16, [
      ⟨extendPacket0 0x19, extendPacket0 0x3, extendPacket0 0x2a80⟩,
      ⟨extendPacket0 0x29, extendPacket0 0x7, extendPacket0 0x285⟩,
      ⟨extendPacket0 0x24, extendPacket0 0x8, extendPacket0 0x7800⟩,
      ⟨extendPacket0 0x43, extendPacket0 0x11, extendPacket0 0x3003⟩,
      ⟨extendPacket0 0x4e, extendPacket0 0x1e, extendPacket0 0x6006⟩], [
      ⟨0, 1, extendPacket0 0x17⟩,
      ⟨0, 2, extendPacket0 0x259d⟩,
      ⟨0, 3, extendPacket0 0x1d14⟩,
      ⟨0, 4, extendPacket0 0x17⟩,
      ⟨1, 2, extendPacket0 0xe8b⟩,
      ⟨1, 3, extendPacket0 0x4d01⟩,
      ⟨1, 4, extendPacket0 0x17⟩,
      ⟨2, 3, extendPacket0 0x4995⟩,
      ⟨2, 4, extendPacket0 0x17⟩,
      ⟨3, 4, extendPacket0 0x5002⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x14, extendPacket0 0xc, extendPacket0 0x5028⟩,
      ⟨extendPacket0 0xd, extendPacket0 0xf, extendPacket0 0x2a8⟩,
      ⟨extendPacket0 0x11, extendPacket0 0x21, extendPacket0 0x5500⟩,
      ⟨extendPacket0 0x8, extendPacket0 0x22, extendPacket0 0x780⟩], [
      ⟨0, 1, extendPacket0 0x2f82⟩,
      ⟨0, 3, extendPacket0 0x49a8⟩,
      ⟨0, 5, extendPacket0 0x110a⟩,
      ⟨1, 2, extendPacket0 0x282⟩,
      ⟨1, 3, extendPacket0 0x32ab⟩,
      ⟨1, 5, extendPacket0 0x1388⟩,
      ⟨2, 3, extendPacket0 0x5002⟩,
      ⟨3, 5, extendPacket0 0x5002⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x21, extendPacket0 0x25, extendPacket0 0x505⟩,
      ⟨extendPacket0 0x5, extendPacket0 0x2d, extendPacket0 0x505⟩], [
      ⟨0, 3, extendPacket0 0x3497⟩,
      ⟨0, 5, extendPacket0 0x3480⟩,
      ⟨1, 5, extendPacket0 0xc09⟩,
      ⟨2, 3, extendPacket0 0x17⟩,
      ⟨3, 5, extendPacket0 0x2983⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x6a, extendPacket0 0x16, extendPacket0 0x10a4⟩,
      ⟨extendPacket0 0x67, extendPacket0 0x19, extendPacket0 0x4209⟩,
      ⟨extendPacket0 0x4b, extendPacket0 0x33, extendPacket0 0x483⟩,
      ⟨extendPacket0 0x46, extendPacket0 0x3c, extendPacket0 0x606⟩,
      ⟨extendPacket0 0xb5, extendPacket0 0x9, extendPacket0 0x5028⟩], [
      ⟨0, 1, extendPacket0 0xe8b⟩,
      ⟨0, 3, extendPacket0 0x1d03⟩,
      ⟨0, 4, extendPacket0 0x2a⟩,
      ⟨0, 5, extendPacket0 0x17⟩,
      ⟨1, 2, extendPacket0 0xe9c⟩,
      ⟨1, 3, extendPacket0 0x1120⟩,
      ⟨1, 4, extendPacket0 0x17⟩,
      ⟨1, 5, extendPacket0 0x282⟩,
      ⟨2, 3, extendPacket0 0x1997⟩,
      ⟨2, 4, extendPacket0 0x2a⟩,
      ⟨2, 5, extendPacket0 0x17⟩,
      ⟨3, 4, extendPacket0 0x503f⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1482
