import Levine.ChartWalshData.SignedPivot4_689Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_689

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 2 0

def blocks := masks 8 2 [
  0xbb006300f4,
  0x58]

def casesByBlock : System 6 :=
  ⟨![
  ⟨fill 0x31003900310039, fill 0x55012a8155012a81⟩,
  ⟨fill 0x64006c006400f2, fill 0x7908068879082102⟩,
  ⟨fill 0x800f200080050, fill 0x7f8021027f800124⟩,
  ⟨fill 0x80001800520024, fill 0x46107f8467427828⟩,
  ⟨fill 0x88000000c8, fill 0x3990000038b0⟩,
  ⟨fill 0xa0, fill 0x4640⟩], [
  ⟨0, 1, fill 0x4c8024c60d900000⟩,
  ⟨0, 2, fill 0xa5800000a3a0888⟩,
  ⟨0, 3, fill 0x43a2057a139020b6⟩,
  ⟨0, 4, fill 0x3e600002266⟩,
  ⟨1, 2, fill 0x601212106010000⟩,
  ⟨1, 3, fill 0x43a2000013902121⟩,
  ⟨1, 4, fill 0x3e600002121⟩,
  ⟨2, 3, fill 0x923⟩,
  ⟨2, 4, fill 0x1ab⟩,
  ⟨3, 4, fill 0x40e5⟩,
  ⟨4, 5, fill 0x4209⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_689
