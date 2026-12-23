import Levine.ChartWalshData.SignedPivot3_672Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot3_672

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 7 5 0

def blocks := masks 7 5 [
  0x2f002f002f002f002f002f002f002f002f002f002f002f002f001f002d00050024001200420042003300250025001400210047007500420012001200520042,
  0x5d001d001c003a001b001a001c005b001900590025005400140014]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x590059005900590059005900590059005900590059005900590051003a00320051004100110011004c00310031007d005a007a003a00240021000100750035, fill 0x881088108810881088108810881088108810881088108810881770118926712770177155541554125b85421542171993bb23ad218927918543555550e192c59⟩,
  ⟨fill 0x3200320032003200320032003200320032003200320032003200320024007500520024002c002c005a005200520016004c0018001100110008000800080008, fill 0x6712671267126712671267126712671267126712671267126712671279180e1944327918069806983bb2443244321e0a25b87f94554155417f807f807f807f80⟩,
  ⟨fill 0x24002400240024002400240024002400240024002400240024002c006800080024000800180018007800180018003c0018006c005800720024006400200034, fill 0x791879187918791879187918791879187918791879187918791806985ca07f8079187f807f947f945cb47f947f94068c7f9424d85dd4455279185b580160790c⟩,
  ⟨fill 0x68006800680068006800680068006800680068006800680068001800000000000000000072007a000000000000000000000000002400000000000000740000, fill 0x5ca05ca05ca05ca05ca05ca05ca05ca05ca05ca05ca05ca05ca07f94000000000000000045523ad200000000000000000000000079180000000000005b4c0000⟩], [
  ⟨0, 1, fill 0x888088808880888088808880888088808880888088808880888127448a00bc0411c0bc0000004700c151414141402ec06550478113c0152111a0338032c092c⟩,
  ⟨0, 2, fill 0x356481d0a75441609380472140a09130432043a126a0439061400001141158207a001c00da0⟩,
  ⟨0, 3, fill 0x1414141400000000000000000000000011a400000000000006600000⟩,
  ⟨1, 2, fill 0x4c214c214c214c214c214c214c214c214c214c214c214c214c2103c40896035645810353041104130518142914291089027202720000113c1411053300000c0b⟩,
  ⟨1, 3, fill 0x409540954095409540954095409540954095409540954095409510890000000000000000041104700000000000000000000000001054000000000000060b0000⟩,
  ⟨2, 3, fill 0x4416441644164416441644164416441644164416441644164416000000000000000000001078101900000000000000000000000000c300000000000000000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_672


namespace Levine.ChartWalshPrice.SignedPivot3_672

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 3 672 5 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_672


namespace Levine.ChartWalshPrice.SignedPivot3_672

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def blockGate (a b : ℕ) := decide (a < 32) && (lane 7 a blocks == b)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_672


namespace Levine.ChartWalshPrice.SignedPivot3_672

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem blockGate_ok : Pivot.Spaces.Safe 3 672 blockGate :=
  LocalDoubleCut.Polar.Batch.safe patterns3 casesByBlock noGraph




end Representatives

end Levine.ChartWalshPrice.SignedPivot3_672
