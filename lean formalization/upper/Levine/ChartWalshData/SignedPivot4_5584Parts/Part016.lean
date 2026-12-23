import Levine.ChartWalshData.SignedPivot4_5584Parts.Part015

namespace Levine.ChartWalshPrice.SignedPivot4_5584

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 5584 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0x45, 0x5b], 6, ![
    ⟨extendPacket0 0x59, extendPacket0 0x20c1⟩,
    ⟨extendPacket0 0x2a, extendPacket0 0x1882⟩,
    ⟨extendPacket0 0x20, extendPacket0 0x164⟩,
    ⟨extendPacket0 0xb8, extendPacket0 0x68f0⟩,
    ⟨extendPacket0 0xf4, extendPacket0 0x6508⟩,
    ⟨extendPacket0 0x80, extendPacket0 0x1600⟩], [
    ⟨16, [
      ⟨extendPacket0 0x59, extendPacket0 0x1, extendPacket0 0x20c1⟩,
      ⟨extendPacket0 0xa, extendPacket0 0x6, extendPacket0 0x1e0⟩,
      ⟨extendPacket0 0xe1, extendPacket0 0x9, extendPacket0 0x4830⟩,
      ⟨extendPacket0 0x4c, extendPacket0 0x18, extendPacket0 0x78⟩,
      ⟨extendPacket0 0x15, extendPacket0 0x19, extendPacket0 0x909⟩,
      ⟨extendPacket0 0x12, extendPacket0 0x2a, extendPacket0 0x6060⟩], [
      ⟨0, 1, extendPacket0 0x2898⟩,
      ⟨0, 2, extendPacket0 0x2078⟩,
      ⟨0, 3, extendPacket0 0x6813⟩,
      ⟨0, 4, extendPacket0 0x19f⟩,
      ⟨0, 5, extendPacket0 0x204c⟩,
      ⟨1, 2, extendPacket0 0x138⟩,
      ⟨1, 3, extendPacket0 0x402c⟩,
      ⟨1, 4, extendPacket0 0x881⟩,
      ⟨2, 3, extendPacket0 0x1ab⟩,
      ⟨2, 4, extendPacket0 0x2140⟩,
      ⟨3, 4, extendPacket0 0x34⟩,
      ⟨3, 5, extendPacket0 0x402c⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x1f, extendPacket0 0x1f, extendPacket0 0x483⟩,
      ⟨extendPacket0 0x4b, extendPacket0 0x2b, extendPacket0 0x483⟩], [
      ⟨0, 2, extendPacket0 0x2019⟩,
      ⟨0, 4, extendPacket0 0x93⟩,
      ⟨0, 5, extendPacket0 0x55⟩,
      ⟨1, 2, extendPacket0 0x93⟩,
      ⟨1, 4, extendPacket0 0x1202⟩,
      ⟨1, 5, extendPacket0 0x93⟩,
      ⟨2, 4, extendPacket0 0x2611⟩,
      ⟨2, 5, extendPacket0 0x159⟩,
      ⟨4, 5, extendPacket0 0x1506⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5584
