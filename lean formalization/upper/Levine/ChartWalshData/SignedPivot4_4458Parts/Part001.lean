import Levine.ChartWalshData.SignedPivot4_4458Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_4458

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 4 0

def blocks := masks 8 4 [
  0x9e009e009e009e009e009e009e009e009c00280024003200a200a200d20081,
  0x89003800b500550032]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0xf100f100f100f100f100f100f100f100f100f90011007400b4000800080074, fill 0x2201220122012201220122012201220122015d8155417f2809287f807f807f28⟩,
  ⟨fill 0xa200a200a200a200a200a200a200a2006200aa004200f1006a003200a20062, fill 0x17221722172217221722172217221722612268a2606222011ea2673217226122⟩,
  ⟨fill 0x7400740074007400740074007400740074008000800062005800b400b40070, fill 0x7f287f287f287f287f287f287f287f287f287004700461227990092809280750⟩,
  ⟨fill 0x900090009000900090009000900090009000000000007000000000000000f1, fill 0x7010701070107010701070107010701070100000000007500000000000002201⟩], [
  ⟨0, 1, fill 0x320c320c320c320c320c320c320c320c223c7214721423a60990096809682111⟩,
  ⟨0, 2, fill 0x22162216221622162216221622162216103260ca6042219108a20327037223a6⟩,
  ⟨0, 3, fill 0x320c320c320c320c320c320c320c320c320e0000000023a600000000000023a6⟩,
  ⟨1, 2, fill 0x12151215121512151215121512151215121550c95041223c09680b850bd0032d⟩,
  ⟨1, 3, fill 0x320c320c320c320c320c320c320c320c302900000000238c000000000000223c⟩,
  ⟨2, 3, fill 0x3003300330033003300330033003300302270000000003ad000000000000238c⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4458


namespace Levine.ChartWalshPrice.SignedPivot4_4458

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 4458 4 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4458


namespace Levine.ChartWalshPrice.SignedPivot4_4458

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def blockGate (a b : ℕ) := decide (a < 16) && (lane 8 a blocks == b)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4458


namespace Levine.ChartWalshPrice.SignedPivot4_4458

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem blockGate_ok : Pivot.Spaces.Safe 4 4458 blockGate :=
  LocalDoubleCut.Polar.Batch.safe patterns4 casesByBlock noGraph




end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4458
