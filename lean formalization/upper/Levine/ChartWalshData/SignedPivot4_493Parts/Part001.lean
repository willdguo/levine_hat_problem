import Levine.ChartWalshData.SignedPivot4_493Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_493

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 4 0

def blocks := masks 8 4 [
  0xa90049002500a4002400a30022006100e300e30093008200c100b1002400d2,
  0xfc001c001c001c001c001c00380068]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0xa400fa0092005100d100d100d100e4005100590059005900fa007a00d90059, fill 0x7d081f82632256415301530153017e18564129c129c129c11f821ac22c8129c1⟩,
  ⟨fill 0xd100a400b10008009200a400c4000800ac00ac002c002c002c00ac009a002c, fill 0x53017d0850217f8063227d087e287f800288028807c807c807c802881ca207c8⟩,
  ⟨fill 0x6800d10008002400080072000800d100180018007a00180059005900180090, fill 0x7ca053017f8078487f8065427f8053017f847f841ac27f8429c129c17f840544⟩,
  ⟨fill 0x8800000000000000a400e0008000800060006000000000000000e000ac00e0, fill 0x7ac00000000000007d0806600540054003200320000000000000066002880660⟩], [
  ⟨0, 1, fill 0x1610437151d8186831d807800780066106a403960a760ab608f102b1308c0604⟩,
  ⟨0, 2, fill 0x1190450850211ab0244215b80348078001a801a8034802f802c800e8121a04c8⟩,
  ⟨0, 3, fill 0x2b10000000000000780000007800780070c0396000000000000025906d40348⟩,
  ⟨1, 2, fill 0x15580732417212511441117006510348053102b1097108c10ab602d6221902b1⟩,
  ⟨1, 3, fill 0x78002d3078005290395039600000000000002d606d40000⟩,
  ⟨2, 3, fill 0x51907800499031900000000000002d600000348⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_493


namespace Levine.ChartWalshPrice.SignedPivot4_493

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 493 4 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_493


namespace Levine.ChartWalshPrice.SignedPivot4_493

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def blockGate (a b : ℕ) := decide (a < 16) && (lane 8 a blocks == b)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_493


namespace Levine.ChartWalshPrice.SignedPivot4_493

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem blockGate_ok : Pivot.Spaces.Safe 4 493 blockGate :=
  LocalDoubleCut.Polar.Batch.safe patterns4 casesByBlock noGraph




end Representatives

end Levine.ChartWalshPrice.SignedPivot4_493
