import Levine.ChartWalshData.SignedPivot3_1235Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot3_1235

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 7 4 0

def blocks := masks 7 4 [
  0x4d004d004d004d004d004d004d000700460003004200320045000500330031,
  0x3d007c007b003800390074]

def casesByBlock : System 6 :=
  ⟨![
  ⟨fill 0x7a007a007a007a007a007a007a002500110063001100490041007200340046, fill 0x1e821e821e821e821e821e821e822c095501340355012cc1534161027908180a⟩,
  ⟨fill 0x19001900190019001900190019004600720034003c002a0022002d00110008, fill 0x2a812a812a812a812a812a812a81180a61027908068818c26742538955017f80⟩,
  ⟨fill 0x680068006800680068006800680008000800080028003000280028002a0025, fill 0x78b078b078b078b078b078b078b07f807f807f807ea401707ea47ea418c22c09⟩,
  ⟨fill 0x200020007200780000000000300000, fill 0x1240124610278e40000000001700000⟩,
  ⟨fill 0x300060000000000000000000700000, fill 0x1700730000000000000000007640000⟩,
  ⟨fill 0x640000000000000000000000000000, fill 0x7f480000000000000000000000000000⟩], [
  ⟨0, 1, fill 0x30d830d830d830d830d830d830d81cd0259c15c400003054160c60d41c040c0d⟩,
  ⟨0, 2, fill 0x2281228122812281228122812281180a22021458611200ec065a41c111401c84⟩,
  ⟨0, 3, fill 0x412001a8640c10320000000000620000⟩,
  ⟨0, 4, fill 0x6c146c000000000000000004310000⟩,
  ⟨0, 5, fill 0x2d00000000000000000000000000000⟩,
  ⟨1, 2, fill 0x12821282128212821282128212820c5906011714000000ec12596142191c180e⟩,
  ⟨1, 3, fill 0x41200000048120310000000000000000⟩,
  ⟨1, 4, fill 0x6c13c5000000000000000000000000⟩,
  ⟨1, 5, fill 0x2d00000000000000000000000000000⟩,
  ⟨2, 3, fill 0x419800000000000000000000⟩,
  ⟨2, 4, fill 0x54d000000000000000000000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1235


namespace Levine.ChartWalshPrice.SignedPivot3_1235

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 3 1235 4 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1235


namespace Levine.ChartWalshPrice.SignedPivot3_1235

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def blockGate (a b : ℕ) := decide (a < 16) && (lane 7 a blocks == b)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1235


namespace Levine.ChartWalshPrice.SignedPivot3_1235

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem blockGate_ok : Pivot.Spaces.Safe 3 1235 blockGate :=
  LocalDoubleCut.Polar.Batch.safe patterns3 casesByBlock noGraph




end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1235
