import Levine.ChartWalshData.SignedPivot4_5591Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_5591

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 4 0

def blocks := masks 8 4 [
  0x8e002e001e008b0088008600130051001100350057000600d6,
  0x7b001900b80098]

def casesByBlock : System 5 :=
  ⟨![
  ⟨fill 0x62006200620011009100d9003400110011009100a200620091006200910091, fill 0x6902690269025541414130c17908554155414141730269024141690241414141⟩,
  ⟨fill 0x340034003400e20062002a00e2006200e200040088000400d4009100a00062, fill 0x7908790879087d02690218827d0269027d0278786b807878626c414115646902⟩,
  ⟨fill 0x48004800480040003400340040003400480048009100480030002000c80020, fill 0x7180718071800e00790879080e00790871807180414171800170016465800164⟩,
  ⟨fill 0xc000c000c000c80068000000c800c800b400000020000000000078000000b0, fill 0x1a001a001a00658070e40000658065806d08000001640000000070f000001570⟩,
  ⟨fill 0xf0000000000000000000c8, fill 0x1b7000000000000000006580⟩], [
  ⟨0, 1, fill 0xb950b950b952a804a403c080b952a802a8057861d1d378501f0214047922140⟩,
  ⟨0, 2, fill 0x1d1d1d1d1d1d0d1e1c161c820d170d14271e564c03503c0840e4414107464120⟩,
  ⟨0, 3, fill 0x1d1d1d1d1d1d3602570800000d17311c1b1600000061000000000000000004a4⟩,
  ⟨0, 4, fill 0x8a40000000000000000241a⟩,
  ⟨1, 2, fill 0x1717171717170000000036910c8800000000414103502b074141412041414141⟩,
  ⟨1, 3, fill 0x1c821c821c821a0941410000071d000000000000006100000000202600000000⟩,
  ⟨1, 4, fill 0x142600000000000000000000⟩,
  ⟨2, 3, fill 0x1d1d1d1d1d1d0d1e000000000d17171717170000000000000000000000000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5591


namespace Levine.ChartWalshPrice.SignedPivot4_5591

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 5591 4 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5591


namespace Levine.ChartWalshPrice.SignedPivot4_5591

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def blockGate (a b : ℕ) := decide (a < 16) && (lane 8 a blocks == b)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5591


namespace Levine.ChartWalshPrice.SignedPivot4_5591

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem blockGate_ok : Pivot.Spaces.Safe 4 5591 blockGate :=
  LocalDoubleCut.Polar.Batch.safe patterns4 casesByBlock noGraph




end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5591
