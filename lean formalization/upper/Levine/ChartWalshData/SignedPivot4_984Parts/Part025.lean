import Levine.ChartWalshData.SignedPivot4_984Parts.Part024

namespace Levine.ChartWalshPrice.SignedPivot4_984

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 2 0

def packet2 : Section.Packet :=
  ⟨2, masks 8 2 [0xb300b300330061, 0xac00ac001c001c], 6, ![
    ⟨extendPacket2 0xb100b100d9007a, extendPacket2 0x500150012ce11a82⟩,
    ⟨extendPacket2 0x4c004c004c006c, extendPacket2 0x4c804c804c80498⟩,
    ⟨extendPacket2 0xf200f2009a0098, extendPacket2 0x600260021ce27a84⟩,
    ⟨extendPacket2 0x98009800780039, extendPacket2 0x7a847a847ce42a81⟩,
    ⟨extendPacket2 0xa000a000c000e0, extendPacket2 0x550055006300660⟩,
    ⟨extendPacket2 0xe000e000800080, extendPacket2 0x660066005000500⟩], [
    ⟨8, [
      ⟨extendPacket2 0x4c004c00950016, extendPacket2 0x2000200030003, extendPacket2 0x4c804c828281212⟩,
      ⟨extendPacket2 0x4300430019008e, extendPacket2 0x5000500110007, extendPacket2 0x300330030891001e⟩,
      ⟨extendPacket2 0x290029002d00f4, extendPacket2 0x90009001b0006, extendPacket2 0x2a802a80002d120c⟩,
      ⟨extendPacket2 0x26002600b80016, extendPacket2 0xe000e00180003, extendPacket2 0xa0a0a0a20940000⟩,
      ⟨extendPacket2 0xa000a000950016, extendPacket2 0x10001000030003, extendPacket2 0x550055000000000⟩,
      ⟨extendPacket2 0x89008900950016, extendPacket2 0x19001900030003, extendPacket2 0x891089100000000⟩,
      ⟨extendPacket2 0x38003800950016, extendPacket2 0x18001800030003, extendPacket2 0x1980198000000000⟩], [
      ⟨0, 1, extendPacket2 0x50f650f62d6502a8⟩,
      ⟨0, 2, extendPacket2 0x30033003000012ae⟩,
      ⟨0, 3, extendPacket2 0x32ab32ab20c50000⟩,
      ⟨0, 4, extendPacket2 0x107d107d2d520000⟩,
      ⟨1, 2, extendPacket2 0x408b408b000002b0⟩,
      ⟨1, 3, extendPacket2 0x1aa91aa9004f0000⟩,
      ⟨1, 4, extendPacket2 0x440044005280000⟩,
      ⟨2, 3, extendPacket2 0x2aaa2aaa00000000⟩,
      ⟨3, 4, extendPacket2 0x110011000780000⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0xf000f004c002f, extendPacket2 0x700070002000b, extendPacket2 0x4b004b04c80483⟩,
      ⟨extendPacket2 0x970097000f003b, extendPacket2 0xf000f0007001d, extendPacket2 0x4b004b004b0483⟩,
      ⟨extendPacket2 0xf000f003b002f, extendPacket2 0x70007000d000b, extendPacket2 0x4830000⟩], [
      ⟨0, 1, extendPacket2 0x5df0227⟩,
      ⟨0, 2, extendPacket2 0x7004700435a4208a⟩,
      ⟨0, 3, extendPacket2 0x6001600115a1308c⟩,
      ⟨0, 4, extendPacket2 0x8f⟩,
      ⟨1, 2, extendPacket2 0x4f0780⟩,
      ⟨1, 3, extendPacket2 0x78007800000227⟩,
      ⟨1, 4, extendPacket2 0x780⟩,
      ⟨2, 3, extendPacket2 0x5002500220321089⟩,
      ⟨3, 4, extendPacket2 0x8f⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_984
