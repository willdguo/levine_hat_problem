import Levine.ChartWalshData.SignedPivot4_5624Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_5624

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 3 0

def blocks := masks 8 3 [
  0xa900a900a900a9006900a700a30073,
  0x3c]

def casesByBlock : System 5 :=
  ⟨![
  ⟨fill 0xca00ca00ca00ca007400c100c100f1, fill 0x15a215a215a215a27e28591159115a01⟩,
  ⟨fill 0xf900f900f900f900800062004400d4, fill 0x2581258125812581090460227d387428⟩,
  ⟨fill 0x2800280028002800e000a800a800c2, fill 0x7c847c847c847c840f40758075806a22⟩,
  ⟨fill 0xa800d400620000, fill 0x7580742860220000⟩,
  ⟨fill 0x4000000000, fill 0x54000000000⟩], [
  ⟨0, 1, fill 0x309c309c309c309c0d4061c045a04272⟩,
  ⟨0, 2, fill 0x21c121c121c121c10c946508051c5028⟩,
  ⟨0, 3, fill 0xd40000041680000⟩,
  ⟨0, 4, fill 0x458200000000⟩,
  ⟨1, 2, fill 0x11c211c211c211c20988416021745211⟩,
  ⟨1, 3, fill 0xd40000060010000⟩,
  ⟨1, 4, fill 0x40a100000000⟩,
  ⟨2, 3, fill 0x51c052321690000⟩,
  ⟨2, 4, fill 0x50900000000⟩,
  ⟨3, 4, fill 0x52300000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5624
