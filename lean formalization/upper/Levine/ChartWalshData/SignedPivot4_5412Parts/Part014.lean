import Levine.ChartWalshData.SignedPivot4_5412Parts.Part013

namespace Levine.ChartWalshPrice.SignedPivot4_5412

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 5412 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0x9d], 7, ![
    ⟨extendPacket0 0x62, extendPacket0 0x4342⟩,
    ⟨extendPacket0 0x11, extendPacket0 0x5541⟩,
    ⟨extendPacket0 0x74, extendPacket0 0x5d48⟩,
    ⟨extendPacket0 0x20, extendPacket0 0x144⟩,
    ⟨extendPacket0 0xb0, extendPacket0 0x5f50⟩,
    ⟨extendPacket0 0x40, extendPacket0 0x2460⟩,
    ⟨extendPacket0 0x88, extendPacket0 0x2180⟩], [
    ⟨16, [
      ⟨extendPacket0 0xd2, extendPacket0 0x11, extendPacket0 0xc12⟩,
      ⟨extendPacket0 0x86, extendPacket0 0x1d, extendPacket0 0x1e⟩,
      ⟨extendPacket0 0x60, extendPacket0 0x28, extendPacket0 0x2424⟩,
      ⟨extendPacket0 0x5, extendPacket0 0x2e, extendPacket0 0x2d⟩,
      ⟨extendPacket0 0x9, extendPacket0 0x5a, extendPacket0 0x2805⟩], [
      ⟨0, 2, extendPacket0 0xc5e⟩,
      ⟨0, 3, extendPacket0 0x4276⟩,
      ⟨1, 2, extendPacket0 0x7f⟩,
      ⟨1, 3, extendPacket0 0x4422⟩,
      ⟨1, 4, extendPacket0 0xc21⟩,
      ⟨1, 5, extendPacket0 0x2579⟩,
      ⟨1, 6, extendPacket0 0x7f⟩,
      ⟨2, 3, extendPacket0 0xc21⟩,
      ⟨2, 4, extendPacket0 0x7f⟩,
      ⟨2, 5, extendPacket0 0x7f⟩,
      ⟨2, 6, extendPacket0 0x867⟩,
      ⟨3, 4, extendPacket0 0x212⟩,
      ⟨3, 5, extendPacket0 0x5d9⟩,
      ⟨3, 6, extendPacket0 0x7f⟩,
      ⟨4, 5, extendPacket0 0x2140⟩,
      ⟨5, 6, extendPacket0 0x2140⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x62, extendPacket0 0x1, extendPacket0 0x4242⟩,
      ⟨extendPacket0 0x11, extendPacket0 0x2, extendPacket0 0x1441⟩,
      ⟨extendPacket0 0x31, extendPacket0 0xa, extendPacket0 0x5005⟩,
      ⟨extendPacket0 0x2, extendPacket0 0x29, extendPacket0 0x606⟩], [
      ⟨0, 1, extendPacket0 0x4064⟩,
      ⟨0, 3, extendPacket0 0x4276⟩,
      ⟨0, 5, extendPacket0 0x7cb⟩,
      ⟨1, 3, extendPacket0 0x145f⟩,
      ⟨1, 5, extendPacket0 0x446⟩,
      ⟨3, 5, extendPacket0 0x19f⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x7, extendPacket0 0x7, extendPacket0 0x4848⟩,
      ⟨extendPacket0 0x14, extendPacket0 0x2c, extendPacket0 0x4848⟩], [
      ⟨0, 1, extendPacket0 0x4064⟩,
      ⟨0, 2, extendPacket0 0x818⟩,
      ⟨0, 5, extendPacket0 0x4184⟩,
      ⟨1, 2, extendPacket0 0x818⟩,
      ⟨1, 3, extendPacket0 0x4422⟩,
      ⟨2, 3, extendPacket0 0x818⟩,
      ⟨2, 5, extendPacket0 0x818⟩,
      ⟨3, 5, extendPacket0 0x5d9⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x16, extendPacket0 0x5, extendPacket0 0x1e00⟩,
      ⟨extendPacket0 0x18, extendPacket0 0x58, extendPacket0 0x1e00⟩], [
      ⟨0, 1, extendPacket0 0x1420⟩,
      ⟨0, 2, extendPacket0 0xa75⟩,
      ⟨0, 3, extendPacket0 0x4209⟩,
      ⟨0, 4, extendPacket0 0x26d⟩,
      ⟨0, 6, extendPacket0 0x26d⟩,
      ⟨1, 2, extendPacket0 0x1420⟩,
      ⟨1, 3, extendPacket0 0x5002⟩,
      ⟨1, 4, extendPacket0 0x1420⟩,
      ⟨1, 6, extendPacket0 0x1420⟩,
      ⟨2, 3, extendPacket0 0xc21⟩,
      ⟨2, 4, extendPacket0 0x867⟩,
      ⟨2, 6, extendPacket0 0x867⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5412
