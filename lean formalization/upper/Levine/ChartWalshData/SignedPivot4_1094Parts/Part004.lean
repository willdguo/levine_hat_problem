import Levine.ChartWalshData.SignedPivot4_1094Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_1094

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_1_ok : Section.Common.valid 4 1094 exterior0 rate0_1 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 1094 exterior0 rate0_1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1094


namespace Levine.ChartWalshPrice.SignedPivot4_1094

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0, rate0_1]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1094


namespace Levine.ChartWalshPrice.SignedPivot4_1094

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 1094 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  refine Pivot.valid_cons rate0_1_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1094


namespace Levine.ChartWalshPrice.SignedPivot4_1094

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 1094 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0x22], 7, ![
    ⟨extendPacket0 0x51, extendPacket0 0x5041⟩,
    ⟨extendPacket0 0x84, extendPacket0 0x5268⟩,
    ⟨extendPacket0 0xc8, extendPacket0 0x5080⟩,
    ⟨extendPacket0 0x10, extendPacket0 0x4⟩,
    ⟨extendPacket0 0xb2, extendPacket0 0x4c22⟩,
    ⟨extendPacket0 0x80, extendPacket0 0x2a10⟩,
    ⟨extendPacket0 0xc0, extendPacket0 0x2f00⟩], [
    ⟨16, [
      ⟨extendPacket0 0xd, extendPacket0 0xf, extendPacket0 0x5005⟩,
      ⟨extendPacket0 0x26, extendPacket0 0x1a, extendPacket0 0x1806⟩,
      ⟨extendPacket0 0x19, extendPacket0 0x25, extendPacket0 0x2850⟩,
      ⟨extendPacket0 0x9, extendPacket0 0x2d, extendPacket0 0x55⟩,
      ⟨extendPacket0 0x22, extendPacket0 0x38, extendPacket0 0x6006⟩], [
      ⟨0, 1, extendPacket0 0x4393⟩,
      ⟨0, 2, extendPacket0 0x5002⟩,
      ⟨0, 4, extendPacket0 0x5910⟩,
      ⟨0, 5, extendPacket0 0x6283⟩,
      ⟨1, 2, extendPacket0 0x332⟩,
      ⟨1, 3, extendPacket0 0x63⟩,
      ⟨1, 4, extendPacket0 0x912⟩,
      ⟨2, 4, extendPacket0 0x938⟩,
      ⟨2, 5, extendPacket0 0x2208⟩,
      ⟨3, 4, extendPacket0 0x938⟩,
      ⟨3, 5, extendPacket0 0x2110⟩,
      ⟨4, 5, extendPacket0 0x2802⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x2b, extendPacket0 0x15, extendPacket0 0x4803⟩,
      ⟨extendPacket0 0x4, extendPacket0 0x22, extendPacket0 0x7800⟩,
      ⟨extendPacket0 0x2f, extendPacket0 0x37, extendPacket0 0x3003⟩], [
      ⟨0, 1, extendPacket0 0x4393⟩,
      ⟨0, 2, extendPacket0 0x5002⟩,
      ⟨0, 4, extendPacket0 0x5910⟩,
      ⟨0, 5, extendPacket0 0x6283⟩,
      ⟨1, 2, extendPacket0 0x332⟩,
      ⟨1, 4, extendPacket0 0x912⟩,
      ⟨2, 4, extendPacket0 0x938⟩,
      ⟨2, 5, extendPacket0 0x2208⟩,
      ⟨4, 5, extendPacket0 0x2802⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x14, extendPacket0 0x2a, extendPacket0 0x4848⟩,
      ⟨extendPacket0 0x15, extendPacket0 0x43, extendPacket0 0x909⟩,
      ⟨extendPacket0 0x11, extendPacket0 0x61, extendPacket0 0x4141⟩], [
      ⟨0, 1, extendPacket0 0x49⟩,
      ⟨0, 3, extendPacket0 0x40c2⟩,
      ⟨0, 4, extendPacket0 0x49d0⟩,
      ⟨0, 5, extendPacket0 0x49⟩,
      ⟨0, 6, extendPacket0 0x40c2⟩,
      ⟨1, 3, extendPacket0 0x2a⟩,
      ⟨1, 4, extendPacket0 0x45c0⟩,
      ⟨1, 5, extendPacket0 0x49⟩,
      ⟨1, 6, extendPacket0 0x528⟩,
      ⟨3, 4, extendPacket0 0x938⟩,
      ⟨4, 5, extendPacket0 0xf08⟩,
      ⟨4, 6, extendPacket0 0xa20⟩,
      ⟨5, 6, extendPacket0 0x502⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xb2, extendPacket0 0x10, extendPacket0 0x4422⟩,
      ⟨extendPacket0 0x5, extendPacket0 0x4b, extendPacket0 0xc21⟩,
      ⟨extendPacket0 0x27, extendPacket0 0x73, extendPacket0 0x4803⟩], [
      ⟨0, 3, extendPacket0 0x49⟩,
      ⟨0, 4, extendPacket0 0x45a3⟩,
      ⟨0, 5, extendPacket0 0x408b⟩,
      ⟨0, 6, extendPacket0 0x40c2⟩,
      ⟨1, 3, extendPacket0 0x63⟩,
      ⟨1, 4, extendPacket0 0x45a3⟩,
      ⟨1, 6, extendPacket0 0x63⟩,
      ⟨3, 4, extendPacket0 0xc10⟩,
      ⟨4, 5, extendPacket0 0xa0a⟩,
      ⟨4, 6, extendPacket0 0x61a⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x4c, extendPacket0 0x6, extendPacket0 0x2a8⟩,
      ⟨extendPacket0 0x1d, extendPacket0 0x7, extendPacket0 0x2a8⟩], [
      ⟨0, 1, extendPacket0 0x318⟩,
      ⟨0, 2, extendPacket0 0x40c2⟩,
      ⟨0, 4, extendPacket0 0x5028⟩,
      ⟨1, 2, extendPacket0 0x63⟩,
      ⟨2, 4, extendPacket0 0x5028⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x8, extendPacket0 0x44, extendPacket0 0x1980⟩,
      ⟨extendPacket0 0x2a, extendPacket0 0x7c, extendPacket0 0x1980⟩], [
      ⟨1, 3, extendPacket0 0x332⟩,
      ⟨2, 3, extendPacket0 0x1089⟩,
      ⟨2, 4, extendPacket0 0x1089⟩,
      ⟨2, 5, extendPacket0 0x1089⟩,
      ⟨3, 4, extendPacket0 0x938⟩,
      ⟨3, 6, extendPacket0 0x318⟩,
      ⟨4, 5, extendPacket0 0xf08⟩,
      ⟨4, 6, extendPacket0 0x318⟩,
      ⟨5, 6, extendPacket0 0x502⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0xc0, extendPacket0 0x40, extendPacket0 0x2d00⟩,
      ⟨extendPacket0 0x18, extendPacket0 0x4c, extendPacket0 0x780⟩,
      ⟨extendPacket0 0x2e, extendPacket0 0x5e, extendPacket0 0x208a⟩,
      ⟨extendPacket0 0x36, extendPacket0 0x12, extendPacket0 0xa0a⟩], [
      ⟨0, 1, extendPacket0 0x5002⟩,
      ⟨0, 2, extendPacket0 0x5002⟩,
      ⟨1, 2, extendPacket0 0x13bb⟩,
      ⟨1, 3, extendPacket0 0x318⟩,
      ⟨1, 4, extendPacket0 0x4691⟩,
      ⟨1, 5, extendPacket0 0x2802⟩,
      ⟨1, 6, extendPacket0 0x61a⟩,
      ⟨2, 4, extendPacket0 0x45a3⟩,
      ⟨2, 5, extendPacket0 0x2208⟩,
      ⟨2, 6, extendPacket0 0x318⟩,
      ⟨3, 4, extendPacket0 0x502⟩,
      ⟨3, 5, extendPacket0 0x2208⟩,
      ⟨3, 6, extendPacket0 0x318⟩,
      ⟨4, 5, extendPacket0 0x2208⟩,
      ⟨4, 6, extendPacket0 0xa0a⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x67, extendPacket0 0x13, extendPacket0 0x4803⟩,
      ⟨extendPacket0 0x3b, extendPacket0 0x1d, extendPacket0 0x4803⟩], [
      ⟨0, 1, extendPacket0 0x40a1⟩,
      ⟨0, 2, extendPacket0 0x49⟩,
      ⟨0, 3, extendPacket0 0x408b⟩,
      ⟨0, 4, extendPacket0 0x5028⟩,
      ⟨1, 2, extendPacket0 0x63⟩,
      ⟨1, 4, extendPacket0 0x912⟩,
      ⟨2, 4, extendPacket0 0x593a⟩,
      ⟨3, 4, extendPacket0 0x912⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1094
