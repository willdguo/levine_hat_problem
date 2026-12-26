import Levine.ChartWalshData.SignedPivot4_821Parts.Part014

namespace Levine.ChartWalshPrice.SignedPivot4_821

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 821 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0x34, 0x6b], 6, ![
    ⟨extendPacket0 0x31, extendPacket0 0x5501⟩,
    ⟨extendPacket0 0x7a, extendPacket0 0x1882⟩,
    ⟨extendPacket0 0xf0, extendPacket0 0x5744⟩,
    ⟨extendPacket0 0xac, extendPacket0 0x5188⟩,
    ⟨extendPacket0 0xc8, extendPacket0 0x2890⟩,
    ⟨extendPacket0 0x80, extendPacket0 0x5620⟩], [
    ⟨16, [
      ⟨extendPacket0 0xd6, extendPacket0 0xa, extendPacket0 0x410a⟩,
      ⟨extendPacket0 0x9, extendPacket0 0x15, extendPacket0 0x2094⟩,
      ⟨extendPacket0 0x1e, extendPacket0 0x1a, extendPacket0 0x6018⟩,
      ⟨extendPacket0 0xa, extendPacket0 0x26, extendPacket0 0x186⟩], [
      ⟨0, 1, extendPacket0 0x11b8⟩,
      ⟨0, 2, extendPacket0 0x1306⟩,
      ⟨0, 3, extendPacket0 0x1122⟩,
      ⟨0, 4, extendPacket0 0x6130⟩,
      ⟨0, 5, extendPacket0 0x1306⟩,
      ⟨1, 2, extendPacket0 0x1306⟩,
      ⟨1, 3, extendPacket0 0x18a7⟩,
      ⟨1, 4, extendPacket0 0x2010⟩,
      ⟨1, 5, extendPacket0 0x120b⟩,
      ⟨2, 4, extendPacket0 0x211d⟩,
      ⟨2, 5, extendPacket0 0x10d⟩,
      ⟨3, 4, extendPacket0 0x2898⟩,
      ⟨3, 5, extendPacket0 0x197⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x31, extendPacket0 0x1, extendPacket0 0x5500⟩,
      ⟨extendPacket0 0x26, extendPacket0 0xe, extendPacket0 0x1e00⟩,
      ⟨extendPacket0 0x17, extendPacket0 0xf, extendPacket0 0x4b00⟩], [
      ⟨0, 1, extendPacket0 0x4c80⟩,
      ⟨0, 2, extendPacket0 0x552a⟩,
      ⟨0, 3, extendPacket0 0x55b0⟩,
      ⟨0, 5, extendPacket0 0x1306⟩,
      ⟨1, 2, extendPacket0 0x329⟩,
      ⟨1, 5, extendPacket0 0x1291⟩,
      ⟨3, 5, extendPacket0 0x197⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_821
