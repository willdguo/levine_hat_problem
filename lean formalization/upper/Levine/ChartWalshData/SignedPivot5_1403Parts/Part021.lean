import Levine.ChartWalshData.SignedPivot5_1403Parts.Part020

namespace Levine.ChartWalshPrice.SignedPivot5_1403

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 9 2 0

def packet1 : Section.Packet :=
  ⟨2, masks 9 2 [0xd500d500210021, 0x178017800f40194], 3, ![
    ⟨extendPacket1 0x83008300020037, extendPacket1 0x3523352366664b7f⟩,
    ⟨extendPacket1 0x1f601f601080144, extendPacket1 0x392a392a5fd05968⟩,
    ⟨extendPacket1 0x1db01db00fb019e, extendPacket1 0x6bb76bb74bd747da⟩], [
    ⟨8, [
      ⟨extendPacket1 0x83008300020037, extendPacket1 0x1000100010001, extendPacket1 0x3003300342244141⟩,
      ⟨extendPacket1 0x2d002d010800ed, extendPacket1 0x6000600020007, extendPacket1 0x5005500552804141⟩,
      ⟨extendPacket1 0xae00ae010a0037, extendPacket1 0x7000700030001, extendPacket1 0x6006600610a40000⟩], [
      ⟨0, 1, extendPacket1 0x71347134537961cb⟩,
      ⟨0, 2, extendPacket1 0x612d612d15d87169⟩,
      ⟨1, 2, extendPacket1 0x15631563244c002b⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1403
