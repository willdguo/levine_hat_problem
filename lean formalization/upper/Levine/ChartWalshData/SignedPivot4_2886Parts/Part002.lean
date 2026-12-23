import Levine.ChartWalshData.SignedPivot4_2886Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_2886

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 4 2886 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_2886


namespace Levine.ChartWalshPrice.SignedPivot4_2886

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 4 2886 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_2886


namespace Levine.ChartWalshPrice.SignedPivot4_2886

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 4 0

def blocks := masks 8 4 [
  0x9b003a00c800e7004700a600a300810041]

def casesByBlock : System 5 :=
  ⟨![
  ⟨fill 0xf100f100f100f100f100f100f100f900f100aa0042004200620031004200a2, fill 0xa010a010a010a010a010a010a0175810a014782674267426722552167423802⟩,
  ⟨fill 0xa200a200a200a200a200a200a200b400b400bc0008000800080008005400b4, fill 0x38023802380238023802380238022608260859887f807f807f807f8079482608⟩,
  ⟨fill 0xb400b400b400b400b400b400b400a200a200c0005400540074006200080008, fill 0x2608260826082608260826082608380238025f2079487948792867227f807f80⟩,
  ⟨fill 0x8000800080008000800080008009000c00000000000000000000000000080, fill 0x7f807f807f807f807f807f807f805e105f200000000000000000000000005e04⟩,
  ⟨fill 0x980000000000000000000000000000, fill 0x21900000000000000000000000000000⟩], [
  ⟨0, 1, fill 0x2a802a802a802a802a802a802a80326400000b740949097d0929032a0b942a80⟩,
  ⟨0, 2, fill 0x2a802a802a802a802a802a802a802c64000009890bb40b800bd413dc0969281d⟩,
  ⟨0, 3, fill 0xa0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a00000000000000000000000000002a80⟩,
  ⟨0, 4, fill 0xa0a0000000000000000000000000000⟩,
  ⟨1, 2, fill 0x2a802a802a802a802a802a802a8034652a500383034303770323112103632217⟩,
  ⟨1, 3, fill 0x287d287d287d287d287d287d287d000009170000000000000000000000002a80⟩,
  ⟨1, 4, fill 0x23470000000000000000000000000000⟩,
  ⟨2, 3, fill 0x22772277227722772277227722770000031d0000000000000000000000000a0a⟩,
  ⟨2, 4, fill 0x294d0000000000000000000000000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2886


namespace Levine.ChartWalshPrice.SignedPivot4_2886

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 2886 4 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2886
