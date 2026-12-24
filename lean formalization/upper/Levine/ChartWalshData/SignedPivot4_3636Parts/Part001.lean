import Levine.ChartWalshData.SignedPivot4_3636Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_3636

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 4 3636 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_3636


namespace Levine.ChartWalshPrice.SignedPivot4_3636

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 4 3636 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_3636


namespace Levine.ChartWalshPrice.SignedPivot4_3636

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 4 0

def blocks := masks 8 4 [
  0x5f005f005f004f003f006d003d004c005b0069005900680065005500640043]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x91009100910019002200aa00aa002200bc00aa002200910041002200910071, fill 0x1041104110412ac166025c825c82660242885c82660210415651660210415621⟩,
  ⟨fill 0xaa00aa00aa00aa00bc001900bc00bc00aa00bc00bc00aa0088008800880034, fill 0x5c825c825c825c8242882ac1428842885c82428842885c823a803a803a807808⟩,
  ⟨fill 0x340034003400bc0058003400c0004800d00019004800bc0034003400340088, fill 0x78087808780842887c90780846047c8446102ac17c8442887808780878083a80⟩,
  ⟨fill 0x68006800680000000000000000000000000000000000e00000000000e00000, fill 0x7ce07ce07ce00000000000000000000000000000000046600000000046600000⟩], [
  ⟨0, 1, fill 0x186018601860438844b0381c460444b446100aa144a400005928691818601a80⟩,
  ⟨0, 2, fill 0x18601860186049b6438828954388438844a64388438810761aa02a9018605908⟩,
  ⟨1, 2, fill 0x30a530a530a50a814606189644b24602438849b6461253015301630253015301⟩,
  ⟨1, 3, fill 0x204d204d204d0000000000000000000000000000000043880000000041490000⟩,
  ⟨2, 3, fill 0xc700c700c70000000000000000000000000000000041c10000000002c10000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3636


namespace Levine.ChartWalshPrice.SignedPivot4_3636

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 3636 4 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3636
