import Levine.ChartWalshData.SignedPivot4_811Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_811

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 4 811 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_811


namespace Levine.ChartWalshPrice.SignedPivot4_811

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 4 811 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_811


namespace Levine.ChartWalshPrice.SignedPivot4_811

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 3 0

def blocks := masks 8 3 [
  0xac004c00ab006b00c700a700650044]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x39003100e400310091003100720031, fill 0x2a815501290855010541550167025501⟩,
  ⟨fill 0x7a007a007200e400720072003100b2, fill 0x18821882670229086702670255013622⟩,
  ⟨fill 0xec00e40088007a0008000800080008, fill 0x568829082f9018827f807f807f807f80⟩,
  ⟨fill 0xc800c800c800440024004400e4, fill 0x2ea02ea02ea07948782879482908⟩], [
  ⟨0, 1, fill 0x12c805282a3000000370528013b00788⟩,
  ⟨0, 2, fill 0x18c20000028205280a0a0a0a18110f00⟩,
  ⟨0, 3, fill 0x115a2191115a0da049d00da00d82⟩,
  ⟨1, 2, fill 0xab10981088809c1000018410a0a2409⟩,
  ⟨1, 3, fill 0x1c58219109c1057149d00da02580⟩,
  ⟨2, 3, fill 0x98100001c180000000000002103⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_811


namespace Levine.ChartWalshPrice.SignedPivot4_811

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 811 3 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_811
