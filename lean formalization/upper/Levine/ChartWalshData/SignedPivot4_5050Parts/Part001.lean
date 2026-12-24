import Levine.ChartWalshData.SignedPivot4_5050Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_5050

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 4 5050 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_5050


namespace Levine.ChartWalshPrice.SignedPivot4_5050

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 4 5050 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_5050


namespace Levine.ChartWalshPrice.SignedPivot4_5050

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 3 0

def blocks := masks 8 3 [
  0xfa00fa00fa002a0069005600250062]

def casesByBlock : System 5 :=
  ⟨![
  ⟨fill 0x7900790079007900ca000800080071, fill 0x218121812181218135827f807f805e01⟩,
  ⟨fill 0xdc00dc00dc00d400dc002000b40008, fill 0x2b882b882b8854082b8801445f487f80⟩,
  ⟨fill 0xca00ca00ca00ca00e000b400800060, fill 0x35823582358235822d205f4826600b40⟩,
  ⟨fill 0x6000600060006800000080000000e0, fill 0xb400b400b4074c00000266000002d20⟩,
  ⟨fill 0xe800e800e800e80000000000000000, fill 0x52a052a052a052a00000000000000000⟩], [
  ⟨0, 1, fill 0x14200d21035b22770662⟩,
  ⟨0, 2, fill 0x1e001e001e0000009880337035f0782⟩,
  ⟨0, 3, fill 0x3980398039805aa0000035b00000782⟩,
  ⟨0, 4, fill 0x39803980398118a0000000000000000⟩,
  ⟨1, 2, fill 0x12f112f112f150e105d601e02397032b⟩,
  ⟨1, 3, fill 0x35b00000549⟩,
  ⟨1, 4, fill 0x11c611c611c614c30000000000000000⟩,
  ⟨2, 3, fill 0x398039803984188000002d700000782⟩,
  ⟨2, 4, fill 0x15c00000000000000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5050


namespace Levine.ChartWalshPrice.SignedPivot4_5050

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 5050 3 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5050
