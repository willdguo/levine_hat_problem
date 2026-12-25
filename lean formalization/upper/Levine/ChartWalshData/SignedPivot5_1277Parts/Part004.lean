import Levine.ChartWalshData.SignedPivot5_1277Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot5_1277

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 3 0

def blocks := masks 9 3 [
  0xe800e801e701a601a601e701e701e3,
  0x1e901e801fa015b0144]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0xd100d1005100720059005100590171, fill 0x52015201550166022a8155012a810d21⟩,
  ⟨fill 0x72007200f20051007200fa00fa0008, fill 0x660266026102550166021e821e827f80⟩,
  ⟨fill 0x1000100000801e401e40120001801d2, fill 0x581058107f802708270858207f843922⟩,
  ⟨fill 0x1a001a0012000000180000001280000, fill 0x5f205f20582000005f10000027a00000⟩], [
  ⟨0, 1, fill 0x5460546064e807180e30587c24ac116a⟩,
  ⟨0, 2, fill 0x4a604a60287a453105021c1e050215c8⟩,
  ⟨0, 3, fill 0xc920c92499000002348000009d40000⟩,
  ⟨1, 2, fill 0x526152610c6146320000541d21190539⟩,
  ⟨1, 3, fill 0x499000002a61000009d40000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1277
