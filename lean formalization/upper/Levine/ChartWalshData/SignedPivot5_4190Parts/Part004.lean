import Levine.ChartWalshData.SignedPivot5_4190Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot5_4190

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 3 0

def blocks := masks 9 3 [
  0x1dc01dc013c006c006a005600650165,
  0x3a016900e9]

def casesByBlock : System 5 :=
  ⟨![
  ⟨fill 0x111011101110111011100d900d1012a, fill 0x144114411441144114412cc153415882⟩,
  ⟨fill 0xe200e201e200e200f400e2008000d9, fill 0x60026002210260027e08600205042cc1⟩,
  ⟨fill 0x340034013400340022018001340088, fill 0x78087808390878086602440439087a84⟩,
  ⟨fill 0x18001800080018001c80058010801a0, fill 0x440444040504440438807c903e804460⟩,
  ⟨fill 0x1c801c801c8016000000000000001c0, fill 0x38803880388042600000000000004700⟩], [
  ⟨0, 1, fill 0x16bc16bc16bc04741e34651015205128⟩,
  ⟨0, 2, fill 0x1e341e341e34000016bc65100b140000⟩,
  ⟨0, 3, fill 0x10e81c1e242e0c1c0000⟩,
  ⟨0, 4, fill 0x1e341e341e34149c0000000000000000⟩,
  ⟨1, 2, fill 0x78a578a5398500003c94651015201302⟩,
  ⟨1, 3, fill 0x6691669127b165a13636610500004480⟩,
  ⟨1, 4, fill 0x682c682c290c61d50000000000000654⟩,
  ⟨2, 3, fill 0x6691669127b130032a28452b0635038b⟩,
  ⟨2, 4, fill 0x30033003300330030000000000000000⟩,
  ⟨3, 4, fill 0x461b461b073b454a0000000000000654⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_4190
