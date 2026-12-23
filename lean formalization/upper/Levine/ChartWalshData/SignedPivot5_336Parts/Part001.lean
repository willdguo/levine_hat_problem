import Levine.ChartWalshData.SignedPivot5_336Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot5_336

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 5 0

def blocks := masks 9 5 [
  0x530053005300530053005300530053005300730053005300530053007300730073005300730073005300530053005300530073007301a101a101b101c101f1,
  0x18800b800a800380028012901e4019400f400d400a400a40064003401f501a50195018501f201d201c201b201a2]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x1b101b101b101b101b101b101b101b101b101f1013101b101b1003900f101f100f10131017101f101b1019101b100b101b101f100f10124001200f100120124, fill 0x66416641664166416641664166416641664166216541664166412ac1562166215621654165216621664166516641564166416621562148686662562166624868⟩,
  ⟨fill 0x12401240124012401240124012401240124006401a401a400ac00ac001201500150010801080108010801880188018801880112001201880160015001500188, fill 0x48684868486848684868486848684868486878084b684b6804e804e86662306430644f804f804f804f804c804c804c804c80566266624c803070306430644c80⟩,
  ⟨fill 0x18801880188018801880188018801880188018001880188019a0012016001800180009200e000e00012001200320112001201500180001201800180018000b1, fill 0x4c804c804c804c804c804c804c804c804c8033004c804c802ae26662307033003300656203700370666266626672566266623064330066623300330033005641⟩,
  ⟨fill 0x12400000000012401240124002400240000000000000000000000000000, fill 0x486800000000486848684868786878680000000000000000000000000000⟩], [
  ⟨0, 1, fill 0x4c804c804c804c804c804c804c804c804c8033004c804c8003620362107033003300484c03340334484c484c484c484c484c2164330044263300330033004447⟩,
  ⟨0, 2, fill 0x484c484c484c484c484c484c484c484c484c7088484c484c047c00f803623034303400000780078000000000000000000000036222364c803034303430344c80⟩,
  ⟨0, 3, fill 0x4990000000004a904c804c804c804c800000000000000000000000000000⟩,
  ⟨1, 2, fill 0x444744474447444744474447444744474447620344474447075103d51325223312330061052706270061006100610061006122311235482d222712232223484c⟩,
  ⟨1, 3, fill 0x413600000000423644264426442644260000000000000000000000000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_336


namespace Levine.ChartWalshPrice.SignedPivot5_336

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 5 336 5 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_336


namespace Levine.ChartWalshPrice.SignedPivot5_336

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def blockGate (a b : ℕ) := decide (a < 32) && (lane 9 a blocks == b)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_336


namespace Levine.ChartWalshPrice.SignedPivot5_336

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem blockGate_ok : Pivot.Spaces.Safe 5 336 blockGate :=
  LocalDoubleCut.Polar.Batch.safe patterns5 casesByBlock noGraph




end Representatives

end Levine.ChartWalshPrice.SignedPivot5_336
