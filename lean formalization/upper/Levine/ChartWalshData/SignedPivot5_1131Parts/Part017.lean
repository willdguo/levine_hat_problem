import Levine.ChartWalshData.SignedPivot5_1131Parts.Part016

namespace Levine.ChartWalshPrice.SignedPivot5_1131

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 1131 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 9 3 [0x75007500750075006501d4005301b1, 0x1d4], 3, ![
    ⟨extendPacket0 0x20002000200020002000100030002, extendPacket0 0x66666666666666666666555533336666⟩,
    ⟨extendPacket0 0x80008000800080005000201b20021, extendPacket0 0x7f807f807f807f802d2d666671525565⟩,
    ⟨extendPacket0 0x110011001100110008000800c60044, extendPacket0 0x55515551555155517f807f801f5e7828⟩], [
    ⟨16, [
      ⟨extendPacket0 0x80008000800080007000300c60065, extendPacket0 0x20002000200020003000300040006, extendPacket0 0x7800780078007800004b30030c0c0909⟩,
      ⟨extendPacket0 0x13001300130013000d000800c50067, extendPacket0 0x50005000500050006000400050007, extendPacket0 0x3003300330033003108978000c0c0909⟩,
      ⟨extendPacket0 0x1b001b001b001b000f000b00c60065, extendPacket0 0x70007000700070007000700040006, extendPacket0 0x480348034803480310c2480300000000⟩], [
      ⟨0, 1, extendPacket0 0x28022802280228020e89528012447119⟩,
      ⟨0, 2, extendPacket0 0x52805280528052801cea3a097ccc5c09⟩,
      ⟨1, 2, extendPacket0 0x3a093a093a093a090669280232816600⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1131
