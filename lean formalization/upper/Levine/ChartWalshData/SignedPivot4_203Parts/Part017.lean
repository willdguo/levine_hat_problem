import Levine.ChartWalshData.SignedPivot4_203Parts.Part016

namespace Levine.ChartWalshPrice.SignedPivot4_203

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 203 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 8 3 [0x37001100f400340041003300110041, 0x28003c00c800c8007a002800280032], 3, ![
    ⟨extendPacket0 0x43004e0098004b001600aa00420016, extendPacket0 0x325360fe1b844dd31e1a7df667061e1a⟩,
    ⟨extendPacket0 0xef00260017002500eb00ee00ee00eb, extendPacket0 0x51bb1e0e4b4f2d3d29c304ee04ee29c3⟩,
    ⟨extendPacket0 0x8600c2005b00c100df003c008600df, extendPacket0 0x7a1e03064dd7303551af07ec7a1e51af⟩], [
    ⟨8, [
      ⟨extendPacket0 0xac008c0017008a00df00aa00ac00df, extendPacket0 0x30005000200050004000100030004, extendPacket0 0x2a801e0004b10c240a101e001e040a1⟩,
      ⟨extendPacket0 0x8600aa008f00af00c9003c002a00c9, extendPacket0 0x40007000300070005000400070005, extendPacket0 0xa0a01e0004b10c240a101e001e040a1⟩,
      ⟨extendPacket0 0x2a008c0017008a00df00aa00ac00df, extendPacket0 0x70005000200050004000100030004, extendPacket0 0x8a20000000000000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x20e02e301ca02e3002b0329021b002b⟩,
      ⟨0, 2, extendPacket0 0xba10a0a0329032968a201ca01ab68a2⟩,
      ⟨1, 2, extendPacket0 0x8e9013b13a011430a0a013202e30a0a⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_203
