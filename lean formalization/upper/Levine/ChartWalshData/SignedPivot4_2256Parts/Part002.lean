import Levine.ChartWalshData.SignedPivot4_2256Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_2256

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 4 2256 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_2256


namespace Levine.ChartWalshPrice.SignedPivot4_2256

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 4 2256 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_2256


namespace Levine.ChartWalshPrice.SignedPivot4_2256

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 3 0

def blocks := masks 8 3 [
  0xaf007b00ba00c7003600e2004200c1]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0xb900b900b900b100b100b100b100e2, fill 0x3481348134814b014b014b014b017902⟩,
  ⟨fill 0xea00fc00fc004200e20064003400f4, fill 0x6821888188867427902791878286708⟩,
  ⟨fill 0xfc00ea00ea005400080008000800b1, fill 0x18880682068279487f807f807f804b01⟩,
  ⟨fill 0xa0008000900000008000c000800000, fill 0x1e401e041e1000001e041f201e040000⟩], [
  ⟨0, 1, fill 0x12b40cf00ca4095c1aa413a01ad40ba1⟩,
  ⟨0, 2, fill 0xcb412f012a40356140a140a140a2388⟩,
  ⟨0, 3, fill 0xa0a0a0a0a0a00000da045c04c800000⟩,
  ⟨1, 2, fill 0x14b514f114a50ba10000000000002982⟩,
  ⟨1, 3, fill 0xba143c14a810000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2256


namespace Levine.ChartWalshPrice.SignedPivot4_2256

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 2256 3 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2256
