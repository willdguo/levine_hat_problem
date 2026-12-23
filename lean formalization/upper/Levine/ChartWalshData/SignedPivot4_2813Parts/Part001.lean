import Levine.ChartWalshData.SignedPivot4_2813Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_2813

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 4 2813 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_2813


namespace Levine.ChartWalshPrice.SignedPivot4_2813

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 4 2813 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_2813


namespace Levine.ChartWalshPrice.SignedPivot4_2813

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 4 0

def blocks := masks 8 4 [
  0x9e009d006d00fc00ac005c00db00b500a30092]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0xb100b100b100b100b100b100b100ea00e200b900b100b900b900e2003100b1, fill 0x53015301530153015301530153011e8261022c8153012c812c81610255215301⟩,
  ⟨fill 0xe200e200e200e200e200e200e200b900b100ea00e200ea00ea00b100f400f4, fill 0x61026102610261026102610261022c8153011e8261021e821e8253017f087f08⟩,
  ⟨fill 0xf400f400f400f400f400f400c800c800c800c000c800c800c00008006200e2, fill 0x7f087f087f087f087f087f0878847884788407047884788407047f8067226102⟩,
  ⟨fill 0xc000c000c000c000c000c0000000000000008800000000008800d0000000d0, fill 0x7040704070407040704070400000000000079a00000000079a0071000000710⟩], [
  ⟨0, 1, fill 0x23e823e823e823e823e823e8706430ec705426307034308c267023cc03622412⟩,
  ⟨0, 2, fill 0x24762476247624762476247661722499514106ba612214fa06fa000013dc238c⟩,
  ⟨0, 3, fill 0x45e845e845e845e845e845e8000000000000000000000000000043cd0000158e⟩,
  ⟨1, 2, fill 0x5171149a614205d8512124f90598245211210000⟩,
  ⟨1, 3, fill 0x43e943e943e943e943e943e9000000000000211500000000211545cc00003003⟩,
  ⟨2, 3, fill 0x238c⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2813


namespace Levine.ChartWalshPrice.SignedPivot4_2813

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 2813 4 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2813
