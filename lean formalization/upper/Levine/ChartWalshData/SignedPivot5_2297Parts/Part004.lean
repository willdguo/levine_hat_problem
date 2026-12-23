import Levine.ChartWalshData.SignedPivot5_2297Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot5_2297

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 3 0

def blocks := masks 9 3 [
  0xd500d500d500c500a300a201510011,
  0x1d4]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x720072007200b1003100b100f200e2, fill 0x67026702670253015501530161026106⟩,
  ⟨fill 0x3100310031000801a401a400240008, fill 0x5501550155017f801e081e0878287f80⟩,
  ⟨fill 0x80008000801c000720072003100b1, fill 0x7f807f807f8067106702670255015301⟩,
  ⟨fill 0x1a401a401a401a40000000000000180, fill 0x1e081e081e081e080000000000006620⟩], [
  ⟨0, 1, fill 0x168816881688000007d207d251852121⟩,
  ⟨0, 2, fill 0x18011801180116881688168870882380⟩,
  ⟨0, 3, fill 0xd840d840d8407d20000000000002380⟩,
  ⟨1, 2, fill 0x18011591139161d22720⟩,
  ⟨1, 3, fill 0x7d207d207d200000000000000002253⟩,
  ⟨2, 3, fill 0xb8200000000000007d2⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2297
