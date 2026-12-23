import Levine.ChartWalshData.SignedPivot4_4314Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot4_4314

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 4314 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0x82], 7, ![
    ⟨extendPacket0 0x31, extendPacket0 0x5401⟩,
    ⟨extendPacket0 0x54, extendPacket0 0x7c28⟩,
    ⟨extendPacket0 0x8, extendPacket0 0x7f80⟩,
    ⟨extendPacket0 0x60, extendPacket0 0x504⟩,
    ⟨extendPacket0 0x20, extendPacket0 0x140⟩,
    ⟨extendPacket0 0x70, extendPacket0 0x510⟩,
    ⟨extendPacket0 0xa2, extendPacket0 0x4f02⟩], [
    ⟨16, [
      ⟨extendPacket0 0x5c, extendPacket0 0x6, extendPacket0 0x2a8⟩,
      ⟨extendPacket0 0xd, extendPacket0 0xf, extendPacket0 0x40a1⟩,
      ⟨extendPacket0 0x28, extendPacket0 0x14, extendPacket0 0x2a80⟩,
      ⟨extendPacket0 0x19, extendPacket0 0x15, extendPacket0 0x20c1⟩,
      ⟨extendPacket0 0x14, extendPacket0 0x1a, extendPacket0 0x4848⟩], [
      ⟨0, 1, extendPacket0 0x2cb5⟩,
      ⟨0, 2, extendPacket0 0x4d48⟩,
      ⟨0, 3, extendPacket0 0x1089⟩,
      ⟨0, 4, extendPacket0 0x415d⟩,
      ⟨1, 2, extendPacket0 0xa08⟩,
      ⟨1, 3, extendPacket0 0x15e8⟩,
      ⟨1, 4, extendPacket0 0x549⟩,
      ⟨2, 3, extendPacket0 0xdc3⟩,
      ⟨2, 4, extendPacket0 0x354⟩,
      ⟨3, 4, extendPacket0 0x549⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x65, extendPacket0 0x3, extendPacket0 0x2828⟩,
      ⟨extendPacket0 0x8, extendPacket0 0x4, extendPacket0 0x7800⟩,
      ⟨extendPacket0 0x51, extendPacket0 0x9, extendPacket0 0x5005⟩,
      ⟨extendPacket0 0x5, extendPacket0 0xb, extendPacket0 0x2d⟩], [
      ⟨0, 1, extendPacket0 0x2417⟩,
      ⟨0, 2, extendPacket0 0x595e⟩,
      ⟨0, 3, extendPacket0 0x45c2⟩,
      ⟨1, 2, extendPacket0 0x2802⟩,
      ⟨1, 3, extendPacket0 0x143e⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4314
