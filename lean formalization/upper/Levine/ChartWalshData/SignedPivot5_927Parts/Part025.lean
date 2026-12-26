import Levine.ChartWalshData.SignedPivot5_927Parts.Part024

namespace Levine.ChartWalshPrice.SignedPivot5_927

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 9 2 0

def packet2 : Section.Packet :=
  ⟨2, masks 9 2 [0x6a006a01b80164], 8, ![
    ⟨extendPacket2 0x71007100710071, extendPacket2 0x5401540154015401⟩,
    ⟨extendPacket2 0x12c012c01120152, extendPacket2 0x2988298848024942⟩,
    ⟨extendPacket2 0x19a019a01240088, extendPacket2 0x2182218256086980⟩,
    ⟨extendPacket2 0x10001000900010, extendPacket2 0x4000416040004⟩,
    ⟨extendPacket2 0xa800a800a001e4, extendPacket2 0x6990699016104148⟩,
    ⟨extendPacket2 0xc800c800400060, extendPacket2 0x68c068c001400150⟩,
    ⟨extendPacket2 0x80008000880080, extendPacket2 0x1600160069801600⟩,
    ⟨extendPacket2 0x148014801c001c0, extendPacket2 0x50a050a039203920⟩], [
    ⟨16, [
      ⟨extendPacket2 0x61006100360088, extendPacket2 0x9000900060004, extendPacket2 0x500550051e006180⟩,
      ⟨extendPacket2 0xe000e004701ab, extendPacket2 0x1e001e00070007, extendPacket2 0x6006600648033480⟩,
      ⟨extendPacket2 0x1f001f00410011, extendPacket2 0x2f002f00190021, extendPacket2 0x3480348050055500⟩,
      ⟨extendPacket2 0x26002600060088, extendPacket2 0x4e004e001e0004, extendPacket2 0x606060606060000⟩,
      ⟨extendPacket2 0x49004900360088, extendPacket2 0x59005900060004, extendPacket2 0x285028500000000⟩], [
      ⟨0, 1, extendPacket2 0x66d066d054ab4730⟩,
      ⟨0, 2, extendPacket2 0x1420142056b73480⟩,
      ⟨0, 3, extendPacket2 0x41d0000⟩,
      ⟨0, 4, extendPacket2 0x54ab54ab12210000⟩,
      ⟨0, 5, extendPacket2 0x1420142000001420⟩,
      ⟨0, 6, extendPacket2 0x601060109420000⟩,
      ⟨0, 7, extendPacket2 0x15c00000⟩,
      ⟨1, 2, extendPacket2 0x60140d1⟩,
      ⟨1, 3, extendPacket2 0xabe0000⟩,
      ⟨1, 4, extendPacket2 0x20a020a0408b0000⟩,
      ⟨1, 5, extendPacket2 0x20a020a000004829⟩,
      ⟨1, 6, extendPacket2 0x601060100000000⟩,
      ⟨1, 7, extendPacket2 0x13c113c100003281⟩,
      ⟨2, 3, extendPacket2 0x42970000⟩,
      ⟨2, 4, extendPacket2 0x408b408b06010000⟩,
      ⟨2, 5, extendPacket2 0x942⟩,
      ⟨2, 6, extendPacket2 0x6fb06fb00000000⟩,
      ⟨2, 7, extendPacket2 0x6010000⟩,
      ⟨3, 6, extendPacket2 0x9420000⟩,
      ⟨3, 7, extendPacket2 0x13c10000⟩,
      ⟨4, 6, extendPacket2 0x601060100000000⟩,
      ⟨4, 7, extendPacket2 0x13c113c100000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x1e001e0031003e, extendPacket2 0x16001600210016, extendPacket2 0x410a410a41416180⟩,
      ⟨extendPacket2 0xf000f0152004f, extendPacket2 0x27002700220017, extendPacket2 0x483048309423480⟩,
      ⟨extendPacket2 0x1ac01ac00070001, extendPacket2 0x42004200270029, extendPacket2 0x780078048035500⟩,
      ⟨extendPacket2 0x4700470031003e, extendPacket2 0x47004700210016, extendPacket2 0x4209420900000000⟩], [
      ⟨0, 1, extendPacket2 0x52aa52aa408b4730⟩,
      ⟨0, 2, extendPacket2 0xfa00fa42973480⟩,
      ⟨0, 3, extendPacket2 0x52aa1420⟩,
      ⟨0, 4, extendPacket2 0x52aa52aa00001420⟩,
      ⟨0, 5, extendPacket2 0x601060101e01420⟩,
      ⟨0, 6, extendPacket2 0x601060109420000⟩,
      ⟨0, 7, extendPacket2 0x15c00000⟩,
      ⟨1, 2, extendPacket2 0x1e001e008a26071⟩,
      ⟨1, 3, extendPacket2 0x48294131⟩,
      ⟨1, 4, extendPacket2 0x416b416b00004131⟩,
      ⟨1, 5, extendPacket2 0x1e04829⟩,
      ⟨1, 6, extendPacket2 0x11a011a00000000⟩,
      ⟨1, 7, extendPacket2 0x13c113c100003281⟩,
      ⟨2, 4, extendPacket2 0x8a208a200000000⟩,
      ⟨2, 5, extendPacket2 0x8a208a200000942⟩,
      ⟨2, 6, extendPacket2 0x601060100000000⟩,
      ⟨2, 7, extendPacket2 0x6010000⟩,
      ⟨3, 6, extendPacket2 0x9420000⟩,
      ⟨3, 7, extendPacket2 0x13c10000⟩,
      ⟨4, 6, extendPacket2 0x408b408b00000000⟩,
      ⟨4, 7, extendPacket2 0x13c113c100000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_927
