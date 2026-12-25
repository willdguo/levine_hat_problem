import Levine.ChartWalshData.SignedPivot5_1139Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot5_1139

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 5 1139 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_1139


namespace Levine.ChartWalshPrice.SignedPivot5_1139

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 5 1139 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_1139


namespace Levine.ChartWalshPrice.SignedPivot5_1139

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 3 0

def blocks := masks 9 3 [
  0x650065006500650113009301130061,
  0x12d0172]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x17201720172017200510151005900e4, fill 0x4202420242024202550171012a817908⟩,
  ⟨fill 0x15101510151015100e4002400e40008, fill 0x71017101710171017908784879087f80⟩,
  ⟨fill 0x10801080108010800080108007a0072, fill 0x5b805b805b805b807f805b8019826602⟩,
  ⟨fill 0x240024002400240072000000000051, fill 0x78487848784878486602000000005501⟩], [
  ⟨0, 1, fill 0x43984398439843984c84198409d62712⟩,
  ⟨0, 2, fill 0x9190919091909190a0a3c0829582395⟩,
  ⟨0, 3, fill 0x4a814a814a814a8143f0000000000d96⟩,
  ⟨1, 2, fill 0xa0a0a0a0a0a0a0a0605350528a12409⟩,
  ⟨1, 3, fill 0x499249924992499243f0000000000f14⟩,
  ⟨2, 3, fill 0x313031303130313000000000000079c⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1139


namespace Levine.ChartWalshPrice.SignedPivot5_1139

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 5 1139 3 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1139
