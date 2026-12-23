import Levine.ChartWalshData.SignedPivot4_408Parts.Part014

namespace Levine.ChartWalshPrice.SignedPivot4_408

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 408 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 8 2 [0x91009100440091, 0x48004800d90044], 6, ![
    ⟨extendPacket0 0xfa00fa00b200b2, extendPacket0 0x3a823a8244424442⟩,
    ⟨extendPacket0 0x6c006c00990008, extendPacket0 0x688068808c17f80⟩,
    ⟨extendPacket0 0x79007900180031, extendPacket0 0x2ba12ba17f845561⟩,
    ⟨extendPacket0 0x20002000880020, extendPacket0 0x3000305d900030⟩,
    ⟨extendPacket0 0x480048006c0064, extendPacket0 0x7ec07ec006887908⟩,
    ⟨extendPacket0 0xb000b000a800b0, extendPacket0 0x222422245da02224⟩], [
    ⟨16, [
      ⟨extendPacket0 0x150015002b0008, extendPacket0 0x6000600030002, extendPacket0 0x2121212148031e00⟩,
      ⟨extendPacket0 0x4c004c00180044, extendPacket0 0xa000a00040018, extendPacket0 0x2a802a819801818⟩,
      ⟨extendPacket0 0xa300a3003a004c, extendPacket0 0xd000d0009001a, extendPacket0 0x1111111110c20618⟩,
      ⟨extendPacket0 0x48004800110008, extendPacket0 0x100010000a0002, extendPacket0 0x2a802a8041410000⟩,
      ⟨extendPacket0 0x40004002b0008, extendPacket0 0x1a001a00030002, extendPacket0 0x1818181800000000⟩], [
      ⟨0, 1, extendPacket0 0x3281328108cb4141⟩,
      ⟨0, 2, extendPacket0 0x3131313110890000⟩,
      ⟨0, 3, extendPacket0 0xa390a39408b0000⟩,
      ⟨0, 4, extendPacket0 0x3281328100004581⟩,
      ⟨1, 2, extendPacket0 0x5b705b708880076⟩,
      ⟨1, 3, extendPacket0 0x35003501891e33⟩,
      ⟨1, 4, extendPacket0 0x888088800005a0e⟩,
      ⟨2, 3, extendPacket0 0x1ff01ff11000000⟩,
      ⟨2, 4, extendPacket0 0x4b604b600000000⟩,
      ⟨3, 4, extendPacket0 0x35003500000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_408
