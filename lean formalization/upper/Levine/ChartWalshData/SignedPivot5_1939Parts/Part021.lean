import Levine.ChartWalshData.SignedPivot5_1939Parts.Part020

namespace Levine.ChartWalshPrice.SignedPivot5_1939

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 9 3 0

def packet1 : Section.Packet :=
  ⟨3, masks 9 3 [0xdf00df00df00d9005d00b6007a0074], 3, ![
    ⟨extendPacket1 0x30003000301b401a001b4004c0069, extendPacket1 0x333333333333443c3c40443c06e82b95⟩,
    ⟨extendPacket1 0x410041004101610136016200a201f4, extendPacket1 0x5445544554457c15364a4f267226452c⟩,
    ⟨extendPacket1 0x810081008100aa01cf00a90034011e, extendPacket1 0x4145414541450da609cb3e95782c499a⟩], [
    ⟨8, [
      ⟨extendPacket1 0x300030003016101cf011d004c0069, extendPacket1 0x10001000100020004000500010001, extendPacket1 0x30033003300350050909108904c80891⟩,
      ⟨extendPacket1 0x410041004100aa006f01cb00ee019d, extendPacket1 0x20002000200040005000600030003, extendPacket1 0x50055005500501862409300304c80891⟩,
      ⟨extendPacket1 0x4200420042011e00f9007f004c0069, extendPacket1 0x30003000300050006000700010001, extendPacket1 0x6600660066410a2d00208a00000000⟩,
      ⟨extendPacket1 0x8200820082007f01cf011d004c0069, extendPacket1 0x50005000500070004000500010001, extendPacket1 0x60606060606010890000000000000000⟩], [
      ⟨0, 1, extendPacket1 0x11ae11ae11ae54ab2c773a4f45f151d1⟩,
      ⟨0, 2, extendPacket1 0x7ca97ca97ca907d2045f3a6542234164⟩,
      ⟨1, 2, extendPacket1 0x51d151d151d156fd055010e502a82b45⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1939
