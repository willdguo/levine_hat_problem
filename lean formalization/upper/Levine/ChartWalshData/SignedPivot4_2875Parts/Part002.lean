import Levine.ChartWalshData.SignedPivot4_2875Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_2875

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 4 2875 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_2875


namespace Levine.ChartWalshPrice.SignedPivot4_2875

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 4 2875 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_2875


namespace Levine.ChartWalshPrice.SignedPivot4_2875

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 4 0

def blocks := masks 8 4 [
  0xcc00cc00cc00cc00cc00cc00cc00cc001c00db005800840013001200610021]

def casesByBlock : System 5 :=
  ⟨![
  ⟨fill 0x11001100110011001100110011001100990011009900110011006100e200c2, fill 0x554155415541554155415541554155416cc155416cc155415541541121222142⟩,
  ⟨fill 0xc200c200c200c200c200c200c200c200540054004a00420024002400740054, fill 0x214221422142214221422142214221427948794818c267427818781879287948⟩,
  ⟨fill 0x54005400540054005400540054005400f80042005400080088008800880088, fill 0x7948794879487948794879487948794838d0674279487f803980398039803980⟩,
  ⟨fill 0x8800880088008800880088008800880000000000000000000000b200310040, fill 0x3980398039803980398039803980398000000000000000000000201255210124⟩,
  ⟨fill 0x31, fill 0x5521⟩], [
  ⟨0, 1, fill 0x319c319c319c319c319c319c319c319c10f624f2307c139c1984389018011801⟩,
  ⟨0, 2, fill 0x28022802280228022802280228022802526e307c10f6036a5a08181a093c095d⟩,
  ⟨0, 3, fill 0x9680968096809680968096809680968000000000000000000003018319c01e0⟩,
  ⟨0, 4, fill 0x10bc⟩,
  ⟨1, 2, fill 0x1801180118011801180118011801180142e714f120f511695305300300004243⟩,
  ⟨1, 3, fill 0x9680968096809680968096809680968000000000000000000003890280208c2⟩,
  ⟨2, 3, fill 0x2819093c0922⟩,
  ⟨2, 4, fill 0x423c⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2875


namespace Levine.ChartWalshPrice.SignedPivot4_2875

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 2875 4 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2875
