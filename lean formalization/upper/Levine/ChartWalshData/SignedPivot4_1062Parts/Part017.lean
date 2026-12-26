import Levine.ChartWalshData.SignedPivot4_1062Parts.Part016

namespace Levine.ChartWalshPrice.SignedPivot4_1062

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 1062 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 8 2 [0x46004600720072, 0x38003800840034], 3, ![
    ⟨extendPacket0 0x10001004b004b, extendPacket0 0x5555555549a349a3⟩,
    ⟨extendPacket0 0x43004300230027, extendPacket0 0x3623362333634b1b⟩,
    ⟨extendPacket0 0xf400f400c700c3, extendPacket0 0x772c772c444b3c33⟩], [
    ⟨8, [
      ⟨extendPacket0 0x100010023004b, extendPacket0 0x1000100020001, extendPacket0 0x5005500533004803⟩,
      ⟨extendPacket0 0x43004300e40027, extendPacket0 0x2000200060002, extendPacket0 0x3003300333004803⟩,
      ⟨extendPacket0 0x4200420023004b, extendPacket0 0x3000300020001, extendPacket0 0x6006600600000000⟩], [
      ⟨0, 1, extendPacket0 0x742b742b44466c36⟩,
      ⟨0, 2, extendPacket0 0x4a304a311460315⟩,
      ⟨1, 2, extendPacket0 0x4450445720201a1⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1062
