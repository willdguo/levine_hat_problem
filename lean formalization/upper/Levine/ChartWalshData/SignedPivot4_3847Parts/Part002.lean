import Levine.ChartWalshData.SignedPivot4_3847Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_3847

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 4 3847 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_3847


namespace Levine.ChartWalshPrice.SignedPivot4_3847

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 4 3847 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_3847


namespace Levine.ChartWalshPrice.SignedPivot4_3847

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 4 0

def blocks := masks 8 4 [
  0x1d001d001d001d001d001d001d001d009c00f900780037008600a300c20083,
  0xd5,
  0x79]

def casesByBlock : System 5 :=
  ⟨![
  ⟨fill 0x1100110011001100110011001100110059003400510011001100c1001100f1, fill 0x554155415541554155415541554155412cc17808534155415541595155415921⟩,
  ⟨fill 0x3400340034003400340034003400340034001100340048008200e400340028, fill 0x7808780878087808780878087808780878085541780879806c62741878087fe4⟩,
  ⟨fill 0x980098009800980098009800980098008800c0008000300048004800080034, fill 0x7590759075907590759075907590759075840c040a040070798079807f807808⟩,
  ⟨fill 0xe000e000e000e000e000e000e000e00000009000d000d40000000000c000ca, fill 0xc600c600c600c600c600c600c600c6000000a100c107468000000000c0415e2⟩,
  ⟨fill 0xa000e000000000000000000000, fill 0xa600c6000000000000000000000⟩], [
  ⟨0, 1, fill 0x2836283628362836283628362836283630a604640264305a498831821c80204a⟩,
  ⟨0, 2, fill 0x264e264e264e264e264e264e264e264e381a1c3010e800004856301e143c3034⟩,
  ⟨0, 3, fill 0xf080f080f080f080f080f080f080f0800001a05128c3182000000001c801854⟩,
  ⟨0, 4, fill 0x251000000000000000000000000⟩,
  ⟨1, 2, fill 0x289310e81a3000614155111518350000⟩,
  ⟨1, 3, fill 0x148c1c051130000000001c800000⟩,
  ⟨1, 4, fill 0x45100000000000000000000⟩,
  ⟨2, 3, fill 0x745074507450745074507450745074500000e890e890000000000000c091835⟩,
  ⟨2, 4, fill 0x251045100000000000000000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3847


namespace Levine.ChartWalshPrice.SignedPivot4_3847

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 3847 4 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3847
