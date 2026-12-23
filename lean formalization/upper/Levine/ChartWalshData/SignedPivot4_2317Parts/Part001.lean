import Levine.ChartWalshData.SignedPivot4_2317Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_2317

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 5 0

def blocks := masks 8 5 [
  0xaf00af00af00af00af00af00af00af00af00af00af00af00af00af00af00ae009b007b005b009a007a001a00c9006900680028005700760056006300620051]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0xd100d100d100d100d100d100d100d100d100d100d100d100d100d100d1001100110011001100d100d10019004a0082001100d1001100d100d100d100110082, fill 0x3441344134413441344134413441344134413441344134413441344134415541554155415541344134412ac118c2064255413441554134413441344155410642⟩,
  ⟨fill 0x8200820082008200820082008200820082008200820082008200820082008200940054005400940054005c005c009400820082004200420042009400940054, fill 0x6420642064206420642064206420642064206420642064206420642064206421848794879481848794806c806c8184806420642674267426742184818487948⟩,
  ⟨fill 0x9400940094009400940094009400940094009400940094009400940094009400820042004200820042004a001900d100940094000800080008000800080008, fill 0x18481848184818481848184818481848184818481848184818481848184818480642674267420642674218c22ac13441184818487f807f807f807f807f807f80⟩,
  ⟨fill 0xc800c800c800c800c800c800c800c800c800c800c800c800c800c800c800c800c80000000000c8000000f8006800e000c800e8000000000000000000000011, fill 0x1e801e801e801e801e801e801e801e801e801e801e801e801e801e801e801e801e80000000001e8000001ed07ee061441e801ec4000000000000000000005541⟩], [
  ⟨0, 1, fill 0x12741274127412741274127412741274127412741274127412741274127412740c7424f224c60c7405d20c740a75147512741274139815ac15981c8219b60364⟩,
  ⟨0, 2, fill 0xc740c740c740c740c740c740c740c740c740c740c740c740c740c740c740c74127430f830cc127411d812741274309c0c740c74036e055a056e187e187e0565⟩,
  ⟨0, 3, fill 0xa0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a000000000a0a0000140a000024e90a0a0a0a0000000000000000000004fc⟩,
  ⟨1, 2, fill 0x1475147514751475147514751475147514751475147514751475147514751475147514751475147514750a750c74249614751475116514751475147511410364⟩,
  ⟨1, 3, fill 0x30e3000000000000000000000000000001e6⟩,
  ⟨2, 3, fill 0x140a140a0000000000000000000000000000051a⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2317


namespace Levine.ChartWalshPrice.SignedPivot4_2317

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 2317 5 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2317


namespace Levine.ChartWalshPrice.SignedPivot4_2317

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def blockGate (a b : ℕ) := decide (a < 32) && (lane 8 a blocks == b)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2317


namespace Levine.ChartWalshPrice.SignedPivot4_2317

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem blockGate_ok : Pivot.Spaces.Safe 4 2317 blockGate :=
  LocalDoubleCut.Polar.Batch.safe patterns4 casesByBlock noGraph




end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2317
