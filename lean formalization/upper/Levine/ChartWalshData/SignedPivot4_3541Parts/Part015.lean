import Levine.ChartWalshData.SignedPivot4_3541Parts.Part014

namespace Levine.ChartWalshPrice.SignedPivot4_3541

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 3541 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 8 1 [0x840032, 0x580084], 6, ![
    ⟨extendPacket0 0x710071, extendPacket0 0x54015401⟩,
    ⟨extendPacket0 0x220008, extendPacket0 0x66027f80⟩,
    ⟨extendPacket0 0x480022, extendPacket0 0x7ea46602⟩,
    ⟨extendPacket0 0x500030, extendPacket0 0x1300070⟩,
    ⟨extendPacket0 0x680040, extendPacket0 0x7ec00124⟩,
    ⟨extendPacket0 0xf400f4, extendPacket0 0x75087508⟩], [
    ⟨16, [
      ⟨extendPacket0 0x220063, extendPacket0 0x2000d, extendPacket0 0x66000033⟩,
      ⟨extendPacket0 0x53006b, extendPacket0 0x3000f, extendPacket0 0x30030033⟩,
      ⟨extendPacket0 0x1b0063, extendPacket0 0x7000d, extendPacket0 0x4c800000⟩,
      ⟨extendPacket0 0x30063, extendPacket0 0xb000d, extendPacket0 0x3030000⟩,
      ⟨extendPacket0 0x180063, extendPacket0 0xc000d, extendPacket0 0x19800000⟩], [
      ⟨0, 1, extendPacket0 0x344c0609⟩,
      ⟨0, 2, extendPacket0 0x5af01680⟩,
      ⟨0, 3, extendPacket0 0x11610000⟩,
      ⟨1, 2, extendPacket0 0x8801402⟩,
      ⟨1, 3, extendPacket0 0x2460034⟩,
      ⟨1, 5, extendPacket0 0x7110000⟩,
      ⟨2, 3, extendPacket0 0x8800000⟩,
      ⟨2, 5, extendPacket0 0x7110000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3541
