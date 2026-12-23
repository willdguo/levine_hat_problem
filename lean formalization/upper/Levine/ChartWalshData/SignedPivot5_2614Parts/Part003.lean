import Levine.ChartWalshData.SignedPivot5_2614Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot5_2614

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 3 0

def blocks := masks 9 3 [
  0x1f601f601f601f601f4019401640062,
  0x134]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x310031003100310031011200710071, fill 0x550155015501550155014e4250015001⟩,
  ⟨fill 0x1f201f201f201f20050004801b20008, fill 0x5a025a025a025a0205047a805f027f80⟩,
  ⟨fill 0x800080008000800c001e0008000f0, fill 0x7f807f807f807f8014103c6011101444⟩,
  ⟨fill 0x14001400140014000a0000000e00080, fill 0x2d202d202d202d201140000014401110⟩], [
  ⟨0, 1, fill 0x1994199419941994055018790550053e⟩,
  ⟨0, 2, fill 0x113611361136113614641a8c51ea549a⟩,
  ⟨0, 3, fill 0x19941994199419941134000054ba51a4⟩,
  ⟨1, 2, fill 0x1879187918791879158b0a5744614111⟩,
  ⟨1, 3, fill 0x1994199419941994158b00004131442f⟩,
  ⟨2, 3, fill 0x94f094f094f094f158b0000158b158b⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2614
