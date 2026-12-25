import Levine.ChartWalshData.SignedPivot4_2725Parts.Part018

namespace Levine.ChartWalshPrice.SignedPivot4_2725

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 2 0

def packet1 : Section.Packet :=
  ⟨2, masks 8 2 [0x890089004d004f], 7, ![
    ⟨extendPacket1 0x22002200a200d1, extendPacket1 0x662266223c220841⟩,
    ⟨extendPacket1 0x34003400d10062, extendPacket1 0x7828782808416122⟩,
    ⟨extendPacket1 0xd100d100f400f4, extendPacket1 0x841084125282528⟩,
    ⟨extendPacket1 0x20002000200020, extendPacket1 0x44004400440044⟩,
    ⟨extendPacket1 0x30003000300030, extendPacket1 0x50005000500050⟩,
    ⟨extendPacket1 0x40004000480048, extendPacket1 0x700070078807880⟩,
    ⟨extendPacket1 0xc800c800800080, extendPacket1 0x228022805a005a00⟩], [
    ⟨16, [
      ⟨extendPacket1 0x2200220025000f, extendPacket1 0x1000100060027, extendPacket1 0x6600660024093003⟩,
      ⟨extendPacket1 0x340034003b0033, extendPacket1 0x2000200230043, extendPacket1 0x2828282804833003⟩,
      ⟨extendPacket1 0x20002001e000f, extendPacket1 0x9000900250027, extendPacket1 0x660066208a0000⟩,
      ⟨extendPacket1 0x1400140025000f, extendPacket1 0xa000a00060027, extendPacket1 0x4848484800000000⟩,
      ⟨extendPacket1 0x3600360025000f, extendPacket1 0xb000b00060027, extendPacket1 0x606060600000000⟩], [
      ⟨0, 1, extendPacket1 0x6e236e232a230000⟩,
      ⟨0, 2, extendPacket1 0x85c085c040a0a81⟩,
      ⟨0, 3, extendPacket1 0x46a046a000000000⟩,
      ⟨0, 5, extendPacket1 0x2e291801⟩,
      ⟨0, 6, extendPacket1 0x1801⟩,
      ⟨1, 2, extendPacket1 0xaa94282⟩,
      ⟨1, 3, extendPacket1 0x85c085c00000000⟩,
      ⟨1, 5, extendPacket1 0xa83002a⟩,
      ⟨1, 6, extendPacket1 0x208a⟩,
      ⟨2, 5, extendPacket1 0xaa97a23⟩,
      ⟨5, 6, extendPacket1 0x1801⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2725
