import Levine.ChartWalshData.SignedPivot4_2825Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_2825

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 4 2825 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_2825


namespace Levine.ChartWalshPrice.SignedPivot4_2825

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 4 2825 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_2825


namespace Levine.ChartWalshPrice.SignedPivot4_2825

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 4 0

def blocks := masks 8 4 [
  0x1e001e001e001e001e001e001e001e001a0068005800670056002600520061]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x19001900190019001900190019001900190091001900c200c500e2005400e2, fill 0x2ac12ac12ac12ac12ac12ac12ac12ac12ac141412ac173423809732279487322⟩,
  ⟨fill 0x4a004a004a004a004a004a004a004a00dc004a004a008800c2008800880074, fill 0x18c218c218c218c218c218c218c218c212c818c218c26b8073426b806b807928⟩,
  ⟨fill 0x540054005400540054005400540054004a00dc005400540088007400c20088, fill 0x7948794879487948794879487948794818c212c8794879486b80792873426b80⟩,
  ⟨fill 0xa8000000000000000000000000, fill 0x6be0000000000000000000000000⟩], [
  ⟨0, 1, fill 0x346c346c346c346c346c346c346c346c1c6601e0347809492990092903620b95⟩,
  ⟨0, 2, fill 0x14e614e614e614e614e614e614e614e6166c01e014f20b9535120b950b90093c⟩,
  ⟨1, 2, fill 0x20f520f520f520f520f520f520f520f50a750a7520f503433c05032309680336⟩,
  ⟨1, 3, fill 0x31d000000000000000000000000⟩,
  ⟨2, 3, fill 0x917000000000000000000000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2825


namespace Levine.ChartWalshPrice.SignedPivot4_2825

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 2825 4 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2825
