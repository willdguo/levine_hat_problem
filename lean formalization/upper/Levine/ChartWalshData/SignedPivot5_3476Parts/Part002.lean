import Levine.ChartWalshData.SignedPivot5_3476Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot5_3476

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 5 3476 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_3476


namespace Levine.ChartWalshPrice.SignedPivot5_3476

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 5 3476 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_3476


namespace Levine.ChartWalshPrice.SignedPivot5_3476

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 4 0

def blocks := masks 9 4 [
  0xfc01da018800b80078006801c401b401a100f1004101910142019100410041,
  0x1a80078008401c400d40092]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x91011100110091019900110011011101c200c200a2004a001101a2002200a2, fill 0x53412d415541534154c1554155412d4119426142602218c25541182266226022⟩,
  ⟨fill 0xc2005401c20042014a014a00c201c2012001080120019900080011007100f1, fill 0x614279481942674260c260c26142194278440780784454c17f80554154215221⟩,
  ⟨fill 0x100018000540100010001a80054012001110011017101300042015001000100, fill 0x78007e0079487800780001c4794878442d4155412c2178506742793078007800⟩,
  ⟨fill 0x8800000000000001800000000000a0000000000000018000000000, fill 0x79800000000000007e000000000006440000000000007e0000000000⟩], [
  ⟨0, 1, fill 0x78001e0049a87800780001d46600307c23e903502829487c035e1e0078007800⟩,
  ⟨0, 2, fill 0x607e187e0000607e607e48e2280213fa307c01d46a9442e91380000050295029⟩,
  ⟨0, 3, fill 0xb5e000000000000487c000000000350000000000000142800000000⟩,
  ⟨1, 2, fill 0x507d0cc56001507d507d4949000023f913ea052e602a0aea11750000602a602a⟩,
  ⟨1, 3, fill 0x235c0000000000004455000000000551000000000000199000000000⟩,
  ⟨2, 3, fill 0x4fa00000000000001ab00000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3476


namespace Levine.ChartWalshPrice.SignedPivot5_3476

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 5 3476 4 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3476
