import Levine.ChartWalshData.SignedPivot5_862Parts.Part020

namespace Levine.ChartWalshPrice.SignedPivot5_862

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 9 2 0

def packet1 : Section.Packet :=
  ⟨2, masks 9 2 [0x1370076006b0063], 3, ![
    ⟨extendPacket1 0x3000100030003, extendPacket1 0x3333555533333333⟩,
    ⟨extendPacket1 0x187012c01b201b2, extendPacket1 0x150b57a838323832⟩,
    ⟨extendPacket1 0x1c901cb00c600c6, extendPacket1 0x75d513b3115e115e⟩], [
    ⟨8, [
      ⟨extendPacket1 0x184000100030003, extendPacket1 0x3000100010001, extendPacket1 0x618550012121212⟩,
      ⟨extendPacket1 0x1c901ca01770177, extendPacket1 0x4000500070007, extendPacket1 0x4411444412121212⟩,
      ⟨extendPacket1 0x4e00e600030003, extendPacket1 0x6000700010001, extendPacket1 0x408c114400000000⟩,
      ⟨extendPacket1 0x4d000100030003, extendPacket1 0x7000100010001, extendPacket1 0x285000000000000⟩], [
      ⟨0, 1, extendPacket1 0x109c307617421742⟩,
      ⟨0, 2, extendPacket1 0x169d50285a225a22⟩,
      ⟨1, 2, extendPacket1 0x56292d14013101b1⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_862
