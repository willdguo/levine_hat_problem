import Levine.ChartWalshData.SignedPivot4_1588Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_1588

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 4 1588 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_1588


namespace Levine.ChartWalshPrice.SignedPivot4_1588

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 4 1588 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_1588


namespace Levine.ChartWalshPrice.SignedPivot4_1588

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 4 0

def blocks := masks 8 4 [
  0x2b002b002b002b002b002b002b004a0048004700c400760076003600d100b2,
  0xd800780038000600b4]

def casesByBlock : System 5 :=
  ⟨![
  ⟨fill 0x31003100310031003100310031003100310051003100390031003100080008, fill 0x5501550155015501550155015501550155015f4155012a81550155017f807f80⟩,
  ⟨fill 0xf200f200f200f200f200f200f200a400fa00f200f200fa00fa009a00700070, fill 0x4b024b024b024b024b024b024b025f0834824b024b02348234823ec20a440a44⟩,
  ⟨fill 0x8000800080008000800080008000f20080000800e000880080008000e000e0, fill 0x27202720272027202720272027204b0227207f802d6058a0272027202d602d60⟩,
  ⟨fill 0x48000000c4000000000000000000000000, fill 0x759000005548000000000000000000000000⟩,
  ⟨fill 0x8000000080000000000000000000000000, fill 0x272000002720000000000000000000000000⟩], [
  ⟨0, 1, fill 0x7300730073007300730073007300000257004f00da818ac2528073409710971⟩,
  ⟨0, 2, fill 0x4312431243124312431243124312072834522152498a30c2340a16160a540a44⟩,
  ⟨0, 4, fill 0x130800002988000000000000000000000000⟩,
  ⟨1, 2, fill 0x454145414541454145414541454100001559000045892885150115010b810b81⟩,
  ⟨1, 3, fill 0x232100000351000000000000000000000000⟩,
  ⟨1, 4, fill 0x315200000d81000000000000000000000000⟩,
  ⟨2, 3, fill 0x72800000351000000000000000000000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1588


namespace Levine.ChartWalshPrice.SignedPivot4_1588

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 1588 4 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1588
