import Levine.ChartWalshData.SignedPivot4_986Parts.Part024

namespace Levine.ChartWalshPrice.SignedPivot4_986

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 3 0

def packet2 : Section.Packet :=
  ⟨3, masks 8 3 [0x7600b600420044008200b200b10034, 0xfb004b00f400b90034003c003c00b9], 3, ![
    ⟨extendPacket2 0x70007000100020001000100020002, extendPacket2 0x4b4b4b4b555566665555555566666666⟩,
    ⟨extendPacket2 0xcd00c5006b0083006d00cf008300ca, extendPacket2 0x54bd2b3d4fd3361351cd32db36131ff6⟩,
    ⟨extendPacket2 0xd800e600090023000900d8002700dd, extendPacket2 0x7994185e2ad533632ad579944b1b54b9⟩], [
    ⟨16, [
      ⟨extendPacket2 0x70007000100020001000100270017, extendPacket2 0x10001000100010001000100040006, extendPacket2 0x48034803500560065005144109090909⟩,
      ⟨extendPacket2 0x150023000900230009001700250015, extendPacket2 0x60006000400040004000600050007, extendPacket2 0xc213003280530032805004b09090909⟩,
      ⟨extendPacket2 0x120024000800210008001600270017, extendPacket2 0x70007000500050005000700040006, extendPacket2 0x44227800780050057800140a00000000⟩], [
      ⟨0, 1, extendPacket2 0x2da36889283c112202942ccf430149a8⟩,
      ⟨0, 2, extendPacket2 0xc82588a711d641579ab24830f080aa9⟩,
      ⟨1, 2, extendPacket2 0x4301408b111c442a0514144446646220⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0xcd00c5006b0083006d00ce000200ca, extendPacket2 0x20002000200020002000300010002, extendPacket2 0x40a12805480330035005618000661980⟩,
      ⟨extendPacket2 0xca00c2006a0081006400d800a600c8, extendPacket2 0x30003000300030006000400070003, extendPacket2 0x1e06006180650057800618000661980⟩,
      ⟨extendPacket2 0xd800e6006200a2006500ce000200ca, extendPacket2 0x40004000600070007000300010002, extendPacket2 0x61801806600660062805000000000000⟩,
      ⟨extendPacket2 0xdf00e100630083006d00ce000200ca, extendPacket2 0x50005000700020002000300010002, extendPacket2 0x20c15005300300000000000000000000⟩], [
      ⟨0, 1, extendPacket2 0xe56889283c112202947800426e49a8⟩,
      ⟨0, 2, extendPacket2 0x21c4588a711d641579ab51a916661a20⟩,
      ⟨1, 2, extendPacket2 0x4301408b111c442a051435a146646220⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_986
