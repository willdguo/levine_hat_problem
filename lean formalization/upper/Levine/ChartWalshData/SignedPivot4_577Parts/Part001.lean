import Levine.ChartWalshData.SignedPivot4_577Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_577

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 5 0

def blocks := masks 8 5 [
  0xae00cd00eb00cb002b00a8006800a700a6006500c400a400a30063002300c20082006200a10061004100210082,
  0x5c]

def casesByBlock : System 5 :=
  ⟨![
  ⟨fill 0x3100310031003100310031003100310031003900ba00310039003100390039003100510072003100510031003100310031003100f100b2007200b200d20039, fill 0x5501550155015501550155015501550155012a810d8255012a8155012a812a815501544167225501544155015501550155015501402172026722720273422a81⟩,
  ⟨fill 0xb200b200b200b200b200b200b200b200b200ba003900ec00e400ec00b200ba00d200d2003100d200b200e400e4008400e4002400e400e400e400840084002c, fill 0x7202720272027202720272027202720272020d822a8112886d08128872020d82734273425501734272026d086d086c486d0878286d086d086d086c486c4807a8⟩,
  ⟨fill 0xe400e400e400e400e400e400e400e400e400ec00ec00ba00b200b200e400e400840008000800840008000800080008000800080008003100080051000800ba, fill 0x6d086d086d086d086d086d086d086d086d08128812880d82720272026d086d086c487f807f806c487f807f807f807f807f807f807f8055017f8054417f800d82⟩,
  ⟨fill 0x680048004800000068000000000000000000240000008400d200b200b200b200b200b200000031000000000000, fill 0x7ec07e907e9000007ec00000000000000000782800006c4873427202720272027202720200005501000000000000⟩,
  ⟨fill 0x8000000000000000000000, fill 0x143000000000000000000000⟩], [
  ⟨0, 1, fill 0x61f861f861f861f861f861f861f861f861f806c006f011c062525262686829484448159850284478426019b0589049b258a019d2417251b10bc1505125900986⟩,
  ⟨0, 2, fill 0x70a270a270a270a270a270a270a270a270a218c00ad1149068581640626209c24172115a181141720a0a0a0a0a0a0a0a0a0a0a0a034a6198181960782469038c⟩,
  ⟨0, 3, fill 0x140a0000140a00000000000000000000000049c0000058a007b043c046a043a013d84238000031d0000000000000⟩,
  ⟨1, 2, fill 0x51d151d151d151d151d151d151d151d151d10ae118f011c02a5150e02a6128b145b1146100004581000012211211033312210353121070a2121370a221730ad5⟩,
  ⟨1, 3, fill 0x140a10a300000000000000000000000041720000504107b043c046a043a01a814691000031d0000000000000⟩,
  ⟨1, 4, fill 0x10a300000000000000000000⟩,
  ⟨2, 3, fill 0x4a9000004a9000000000000000000000000000000000000000000000959000000000000000000000000⟩,
  ⟨3, 4, fill 0x4a900000000000000000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_577


namespace Levine.ChartWalshPrice.SignedPivot4_577

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 577 5 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_577


namespace Levine.ChartWalshPrice.SignedPivot4_577

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def guard (a b : ℕ) := decide (a < 32) && (lane 8 a blocks == b)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_577


namespace Levine.ChartWalshPrice.SignedPivot4_577

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem guard_ok : Pivot.Spaces.Safe 4 577 guard :=
  LocalDoubleCut.Polar.Batch.safe patterns4 casesByBlock noGraph


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_577
