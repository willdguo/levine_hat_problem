import Levine.ChartWalshData.SignedPivot5_973Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot5_973

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 973 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 9 0 [0x35], 8, ![
    ⟨extendPacket0 0x1b2, extendPacket0 0x832⟩,
    ⟨extendPacket0 0x51, extendPacket0 0x5411⟩,
    ⟨extendPacket0 0x1c8, extendPacket0 0x1080⟩,
    ⟨extendPacket0 0x30, extendPacket0 0x14⟩,
    ⟨extendPacket0 0xa4, extendPacket0 0x5c28⟩,
    ⟨extendPacket0 0x80, extendPacket0 0x2440⟩,
    ⟨extendPacket0 0xc0, extendPacket0 0x2500⟩,
    ⟨extendPacket0 0x100, extendPacket0 0x4a00⟩], [
    ⟨16, [
      ⟨extendPacket0 0x2b, extendPacket0 0x7, extendPacket0 0x483⟩,
      ⟨extendPacket0 0x61, extendPacket0 0xa, extendPacket0 0x5005⟩,
      ⟨extendPacket0 0x4a, extendPacket0 0xd, extendPacket0 0x1806⟩,
      ⟨extendPacket0 0x24, extendPacket0 0x30, extendPacket0 0x4848⟩,
      ⟨extendPacket0 0x1c7, extendPacket0 0x33, extendPacket0 0x4b⟩,
      ⟨extendPacket0 0xf, extendPacket0 0x37, extendPacket0 0x483⟩], [
      ⟨0, 1, extendPacket0 0x15d7⟩,
      ⟨0, 2, extendPacket0 0xa37⟩,
      ⟨0, 3, extendPacket0 0xa37⟩,
      ⟨0, 4, extendPacket0 0xa1d⟩,
      ⟨0, 5, extendPacket0 0xf54⟩,
      ⟨1, 3, extendPacket0 0x4757⟩,
      ⟨1, 4, extendPacket0 0x57de⟩,
      ⟨1, 5, extendPacket0 0x57de⟩,
      ⟨2, 3, extendPacket0 0x17⟩,
      ⟨2, 4, extendPacket0 0x10a3⟩,
      ⟨2, 5, extendPacket0 0x1089⟩,
      ⟨3, 4, extendPacket0 0x563⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_973
