import Levine.ChartWalshData.SignedPivot4_2593Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_2593

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 4 2593 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_2593


namespace Levine.ChartWalshPrice.SignedPivot4_2593

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 4 2593 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_2593


namespace Levine.ChartWalshPrice.SignedPivot4_2593

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 3 0

def blocks := masks 8 3 [
  0xaf009d00fb0097003200f1]

def casesByBlock : System 5 :=
  ⟨![
  ⟨fill 0x71007100aa00aa00bc007100b400a2, fill 0x50015001308230822e88500151084f02⟩,
  ⟨fill 0xa200a200bc00bc00aa00a200080034, fill 0x4f024f022e882e8830824f027f807828⟩,
  ⟨fill 0xb400b4008800880088003400a200c0, fill 0x5108510856a056a056a078284f022c24⟩,
  ⟨fill 0x8000800000000000000d000800000, fill 0x7f807f800000000000002c3029200000⟩,
  ⟨fill 0x800080000000000000000000000000, fill 0x29202920000000000000000000000000⟩], [
  ⟨0, 1, fill 0x12e112b112a500000a200c74⟩,
  ⟨0, 2, fill 0x22c822983087000013a54829⟩,
  ⟨0, 3, fill 0x500219850000⟩,
  ⟨0, 4, fill 0x50025002000000000000000000000000⟩,
  ⟨1, 2, fill 0x19d519d530c33093228c0c7430294cd3⟩,
  ⟨1, 3, fill 0x302930290000000000004829120b0000⟩,
  ⟨1, 4, fill 0x61d561d5000000000000000000000000⟩,
  ⟨2, 3, fill 0x1cc5238c0000⟩,
  ⟨2, 4, fill 0x19d519d5000000000000000000000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2593


namespace Levine.ChartWalshPrice.SignedPivot4_2593

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 2593 3 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2593
