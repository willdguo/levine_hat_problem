import Levine.ChartWalshData.SignedPivot5_1679Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot5_1679

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 5 1679 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_1679


namespace Levine.ChartWalshPrice.SignedPivot5_1679

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 5 1679 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_1679


namespace Levine.ChartWalshPrice.SignedPivot5_1679

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 4 0

def blocks := masks 9 4 [
  0x1c701c701c701b7012700d701e501c501750125011500b401a300d301c701a3,
  0x9901e5]

def casesByBlock : System 5 :=
  ⟨![
  ⟨fill 0x1310131013101310031003101f200f201f201f201f200310031003101f20031, fill 0x7f017f017f017f01550155014b0261024b024b024b025501550155014b025501⟩,
  ⟨fill 0x1f201f201f200f200f200f200310131013100310031009200a401c401310008, fill 0x4b024b024b0261026102610255017f017f015501550160427e0855487f017f80⟩,
  ⟨fill 0x1400140014001100008007000080140011000a40008007001f200f2001801f2, fill 0x2b102b102b102a047f8001447f802b102a047e087f8001444b0261027f844b02⟩,
  ⟨fill 0xa400a400a4018000a401e0014000a400800000008001c40000007001400180, fill 0x7e087e087e082c207e082d602b107e080620000006205548000001442b102c20⟩,
  ⟨fill 0x1e000ac0000, fill 0x2d6001880000⟩], [
  ⟨0, 1, fill 0x275827582758066c64e8272c07e82128243446c807dc41584392000024500f02⟩,
  ⟨0, 2, fill 0x472a472a472a2d78222241582419438123f145f10375415846e8272404a907b0⟩,
  ⟨0, 3, fill 0x2b1443b0225661e823f10e89000007dc413600004158610d0d90⟩,
  ⟨0, 4, fill 0x225e03a40000⟩,
  ⟨1, 2, fill 0x61a161a161a123f10641415800004728057a43b2057a415845f104d500000939⟩,
  ⟨1, 3, fill 0x7a107a107a1259d43b004dd43ca22220000000007dc40e50000000044220c1b⟩,
  ⟨2, 3, fill 0x7a107a107a10e8900000000000007a30e890000060f01d30000415804a90d90⟩,
  ⟨3, 4, fill 0x3a40000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1679


namespace Levine.ChartWalshPrice.SignedPivot5_1679

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 5 1679 4 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1679
