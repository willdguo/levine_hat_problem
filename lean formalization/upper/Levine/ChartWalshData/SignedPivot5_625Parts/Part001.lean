import Levine.ChartWalshData.SignedPivot5_625Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot5_625

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 4 0

def blocks := masks 9 4 [
  0x1de01de01de00eb00bb0149013900e9007901a7019700f7005700e5019300f3]

def casesByBlock : System 5 :=
  ⟨![
  ⟨fill 0x710071007101b900b100920192005a015200710071007100b1011200710071, fill 0x5401540154013c8151016222702218a275225401540154015101746254015401⟩,
  ⟨fill 0x1920192019200a400a400a401a400a40064009201920112019200f101a400a4, fill 0x7022702270227c287c287c286e287c287928622270227462702250416e287c28⟩,
  ⟨fill 0xa400a400a401e8015200c8017101b9007101c801c801c8010801c8019201c8, fill 0x7c287c287c28689075227a8046013c8154016880688068806d80688070226880⟩,
  ⟨fill 0x1c801c801c8000000d0000001c8000000d001a400a400900000002400000112, fill 0x6880688068800000050400006880000005046e287c2804440000786800007462⟩,
  ⟨fill 0x24000000a000000090, fill 0x78680000045000000444⟩], [
  ⟨0, 1, fill 0x45e845e845e848d217422b800a950dc11315654865486548618c654851e64d36⟩,
  ⟨0, 2, fill 0x8a208a208a24d4a135c282842bc0d3817686548714e6516720a485845e84d1c⟩,
  ⟨0, 3, fill 0x584c584c584c00001742000048290000176800000000174200000dc10000007c⟩,
  ⟨0, 4, fill 0x122100001742⟩,
  ⟨1, 2, fill 0xdc10dc10dc10dc11615232208a208a216764829594c4d14530d605a54856534⟩,
  ⟨1, 3, fill 0x584c584c584c0000174200000237000005630dc10dc117680000000000002854⟩,
  ⟨1, 4, fill 0xdc10000174200001742⟩,
  ⟨2, 3, fill 0x54900004a1e000017420563000000000000000000002828⟩,
  ⟨3, 4, fill 0x5630000056300000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_625


namespace Levine.ChartWalshPrice.SignedPivot5_625

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 5 625 4 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_625


namespace Levine.ChartWalshPrice.SignedPivot5_625

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def guard (a b : ℕ) := decide (a < 16) && (lane 9 a blocks == b)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_625


namespace Levine.ChartWalshPrice.SignedPivot5_625

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem guard_ok : Pivot.Spaces.Safe 5 625 guard :=
  LocalDoubleCut.Polar.Batch.safe patterns5 casesByBlock noGraph


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_625
