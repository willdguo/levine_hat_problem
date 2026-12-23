import Levine.ChartWalshData.SignedPivot5_1726Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot5_1726

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 5 1726 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_1726


namespace Levine.ChartWalshPrice.SignedPivot5_1726

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 5 1726 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_1726


namespace Levine.ChartWalshPrice.SignedPivot5_1726

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 5 0

def blocks := masks 9 5 [
  0xea00ea00ea00ea00ea00ea00ea00ea00ea00ea00ea00ea0159014900f900690039012700f700a700670057003701c50155013500e500b300d401c7008400d6,
  0xea0149006900ea]

def casesByBlock : System 5 :=
  ⟨![
  ⟨fill 0x17101710171017101710171017101710171017101710171013200b2013201f2013200f100b201320031003100510192013200b200b200f1017100b200720171, fill 0x46014601460146014601460146014601460146014601460174226e2274227d2274225c016e2274225501550154417c6274226e226e225c0146016e2267224601⟩,
  ⟨fill 0x1a401a401a401a401a401a401a401a401a401a401a401a40024002401a400e4016c00b200c801480132013201920051017100c800f101a4007a005100310132, fill 0x622862286228622862286228622862286228622862286228782878286228712814a86e2276806c80742274227c625441460176805c01622818a2544155017422⟩,
  ⟨fill 0x13201320132013201320132013201320132013201320132017100f10171003101b900c801900024018801880148014801a4019000c801480158008400e401a4, fill 0x74227422742274227422742274227422742274227422742246015c0146015501308176801a047828658065806c806c8062281a0476806c806c84706871286228⟩,
  ⟨fill 0x19000000000014800000000000000000000000000b0008400000000000001900100000000000000, fill 0x1a04000000006c80000000000000000000000000084470680000000000001a041210000000000000⟩,
  ⟨fill 0x1a4000000000000, fill 0x6228000000000000⟩], [
  ⟨0, 1, fill 0x4422442244224422442244224422442244224422442244224c541d51461521c1328116881b45286825c8258404c40f7043ac1b151688648200ec40f81178427c⟩,
  ⟨0, 2, fill 0x42b842b842b842b842b842b842b842b842b842b842b842b8432419f842bc0f7012ec0f5a16882cc1360236020f5a2478470516881d5171144292445115d14422⟩,
  ⟨0, 3, fill 0xbd90000000025680000000000000000000000000f5a20d100000000000000000000000000000000⟩,
  ⟨0, 4, fill 0x4422000000000000⟩,
  ⟨1, 2, fill 0x46114611461146114611461146114611461146114611461144220cf2442205e232661d510f5a2423174917050f1d0f5a44220f5a0f5a47161038442205e24611⟩,
  ⟨1, 3, fill 0x24230000000000000000000000000bd904f200000000000000000000000000000000⟩,
  ⟨2, 3, fill 0xf5a0000000000000000000000000f5a2423000000000000120b120b000000000000⟩,
  ⟨2, 4, fill 0x4422000000000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1726


namespace Levine.ChartWalshPrice.SignedPivot5_1726

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 5 1726 5 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1726
