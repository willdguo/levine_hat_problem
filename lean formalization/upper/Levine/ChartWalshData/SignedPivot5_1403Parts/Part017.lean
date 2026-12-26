import Levine.ChartWalshData.SignedPivot5_1403Parts.Part016

namespace Levine.ChartWalshPrice.SignedPivot5_1403

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 1403 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 9 3 [0x1a101a100d300f10122002100f10021, 0xd400d4017d00d2007c01fa002800f2], 3, ![
    ⟨extendPacket0 0x20002000700040001000400020004, extendPacket0 0x666666664b4b78785555787866667878⟩,
    ⟨extendPacket0 0x14001400110008000c019600040012, extendPacket0 0x787c787c55517f8007f8385a78786662⟩,
    ⟨extendPacket0 0x21002100230013001401ad00110023, extendPacket0 0x5565556533033337787c74dd55513303⟩], [
    ⟨16, [
      ⟨extendPacket0 0x210021001100130018003b00130027, extendPacket0 0x40004000200040006000600050005, extendPacket0 0x55005500505033002a80048303034141⟩,
      ⟨extendPacket0 0x230023001600170019003f00170031, extendPacket0 0x50005000300050007000700070006, extendPacket0 0x30033003181803482a80048303034141⟩,
      ⟨extendPacket0 0x3500350024001f0018003b00130027, extendPacket0 0x60006000500070006000600050005, extendPacket0 0x24092409484830480000000000000000⟩,
      ⟨extendPacket0 0x370037001100130018003b00130027, extendPacket0 0x70007000200040006000600050005, extendPacket0 0x410a410a000000000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x61cb61cb487f216932b2408b56037245⟩,
      ⟨0, 2, extendPacket0 0x31c931c958191e002cb20e8950a82741⟩,
      ⟨1, 2, extendPacket0 0x2741274100ef18281411482845a531c9⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1403
