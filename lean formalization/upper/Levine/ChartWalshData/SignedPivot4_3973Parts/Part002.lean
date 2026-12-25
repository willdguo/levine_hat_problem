import Levine.ChartWalshData.SignedPivot4_3973Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_3973

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 4 3973 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_3973


namespace Levine.ChartWalshPrice.SignedPivot4_3973

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 4 3973 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_3973


namespace Levine.ChartWalshPrice.SignedPivot4_3973

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 4 0

def blocks := masks 8 4 [
  0xef00ef00ef00ef00ef00ef00ef006e00ed00bd003d00ec006c00c800a700c4]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x5100510051005100510051005100110062006a006a00110011001100810011, fill 0x5241524152415241524152415241554161021e821e8255415541554114515541⟩,
  ⟨fill 0x22002200220022002200220022002200510051005100620062002200220022, fill 0x6602660266026602660266026602660252415241524161026102660266026602⟩,
  ⟨fill 0x340034003400340034003400340034003400d000c000340034003400480008, fill 0x7808780878087808780878087808780878084610460478087808780878807f80⟩,
  ⟨fill 0xa00000000000000000000000e000e0, fill 0x41600000000000000000000046604660⟩], [
  ⟨0, 1, fill 0x70bc70bc70bc70bc70bc70bc70bc70bc70bc4630460470bc70bc70bc06600000⟩,
  ⟨0, 2, fill 0x6222622262226222622262226222641651145301530161166122640200000660⟩,
  ⟨0, 3, fill 0x16880788⟩,
  ⟨1, 2, fill 0x5221522152215221522152215221541560541606163251155121540100000601⟩,
  ⟨1, 3, fill 0x25c80601⟩,
  ⟨2, 3, fill 0x1430000000000000000000030030356⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3973


namespace Levine.ChartWalshPrice.SignedPivot4_3973

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 3973 4 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3973
