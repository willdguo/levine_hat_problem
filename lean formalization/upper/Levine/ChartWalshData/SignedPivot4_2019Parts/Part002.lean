import Levine.ChartWalshData.SignedPivot4_2019Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_2019

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 4 2019 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_2019


namespace Levine.ChartWalshPrice.SignedPivot4_2019

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 4 2019 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_2019


namespace Levine.ChartWalshPrice.SignedPivot4_2019

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 4 0

def blocks := masks 8 4 [
  0x8e00cd005500c200f3007200440071,
  0x7d00ac00390016]

def casesByBlock : System 5 :=
  ⟨![
  ⟨fill 0x910091009100910091009100910091009900aa009100110011005100aa00b2, fill 0x530153015301530153015301530153012c811f8253015541554154051f826016⟩,
  ⟨fill 0xb400b400b400b400b400b400b400b400b4009100080034003c00bc00910008, fill 0x7e087e087e087e087e087e087e087e087e0853017f80784807c8018853017f80⟩,
  ⟨fill 0xc000c000c000c000c000c000c000c000c800b400b40008002a00d800280041, fill 0x704070407040704070407040704070478847e087e087f8019c278907fa45411⟩,
  ⟨fill 0xd00000000000e0005c0000, fill 0x71000000000072006a80000⟩,
  ⟨fill 0x8800000000, fill 0x79c000000000⟩], [
  ⟨0, 1, fill 0x7b407b407b407b407b407b407b407b418f44648000019b410f2147042c44471⟩,
  ⟨0, 2, fill 0x168816881688168816881688168816881c0843010790184804fc14a8403964e8⟩,
  ⟨0, 3, fill 0x168800000000000003740000⟩,
  ⟨0, 4, fill 0x14a800000000⟩,
  ⟨1, 2, fill 0x13c113c113c113c113c113c113c113c10c81077600001175147511e100b26012⟩,
  ⟨1, 3, fill 0x180100000000059103740000⟩,
  ⟨1, 4, fill 0x1b000000000⟩,
  ⟨2, 3, fill 0xbc000000000054900000000⟩,
  ⟨2, 4, fill 0x108900000000⟩,
  ⟨3, 4, fill 0x59100000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2019


namespace Levine.ChartWalshPrice.SignedPivot4_2019

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 2019 4 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2019
