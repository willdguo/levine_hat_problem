import Levine.ChartWalshData.SignedPivot4_1093Parts.Part016

namespace Levine.ChartWalshPrice.SignedPivot4_1093

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 1093 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 8 3 [0x820082008200820082002100e10061, 0x550055005500b400f4008200820082, 0xa800a8003900d800a800d800340034], 5, ![
    ⟨extendPacket0 0x390039003900390039004c00080008, extendPacket0 0x2a812a812a812a812a8102e87f807f80⟩,
    ⟨extendPacket0 0x780078007000700050001800700070, extendPacket0 0x7ac47ac40544054405147f8405440544⟩,
    ⟨extendPacket0 0x28002800280024002c003900310031, extendPacket0 0x7fd07fd07fd0782807a82a8155015501⟩,
    ⟨extendPacket0 0x440044004400480068004800640064, extendPacket0 0x7d687d687d687a907ac07a907d387d38⟩,
    ⟨extendPacket0 0xf200f200f2009200f2009200b200f2, extendPacket0 0x4922492249224c6249224c624c324922⟩], [
    ⟨16, [
      ⟨extendPacket0 0x41004100110024002c000400140014, extendPacket0 0x300030005000400040009000a000a, extendPacket0 0x50055005505050280528007800780078⟩,
      ⟨extendPacket0 0x110011006100010001001c001c001c, extendPacket0 0x500050007000b000b000b000b000b, extendPacket0 0x50505050500550500550007800780078⟩,
      ⟨extendPacket0 0x50005000d001c0014000400140014, extendPacket0 0xb000b000b000e000e0009000a000a, extendPacket0 0x2d002d002d00780078000000000000⟩,
      ⟨extendPacket0 0x140014001c0024002c000400140014, extendPacket0 0xe000e000e000400040009000a000a, extendPacket0 0x780078007800000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x41808ea0c410941⟩,
      ⟨0, 2, extendPacket0 0x5c005c081b48900124000000000000⟩,
      ⟨0, 3, extendPacket0 0xbf00bf086d1018404208a0002a0018⟩,
      ⟨0, 4, extendPacket0 0x28444068000005180528⟩,
      ⟨1, 2, extendPacket0 0x51185118511c50280418000000000000⟩,
      ⟨1, 3, extendPacket0 0x1460146007600000502049b089008a0⟩,
      ⟨1, 4, extendPacket0 0x16800000528000005180528⟩,
      ⟨2, 3, extendPacket0 0xbf00bf081b50b90869000000000000⟩,
      ⟨2, 4, extendPacket0 0x16828440d41000000000000⟩,
      ⟨3, 4, extendPacket0 0x42c00000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1093
