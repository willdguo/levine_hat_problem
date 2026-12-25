import Levine.ChartWalshData.SignedPivot5_409Parts.Part036

namespace Levine.ChartWalshPrice.SignedPivot5_409

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket5 := widen 9 3 0

def packet5 : Section.Packet :=
  ⟨3, masks 9 3 [0x19b019b019b00f501b401f301d60157], 3, ![
    ⟨extendPacket5 0x30003000300020001000300010003, extendPacket5 0x33333333333366665555333355553333⟩,
    ⟨extendPacket5 0x90009000900080002000800060008, extendPacket5 0x2ad52ad52ad57f8066667f801e1e7f80⟩,
    ⟨extendPacket5 0x110011001100110008001100080011, extendPacket5 0x55515551555155517f8055517f805551⟩], [
    ⟨16, [
      ⟨extendPacket5 0x3000300030011000300110008000b, extendPacket5 0x10001000100040003000400040003, extendPacket5 0x30033003300350503030505078004803⟩,
      ⟨extendPacket5 0x90009000900130008001200090012, extendPacket5 0x20002000200050004000500050005, extendPacket5 0x20c120c120c130032d00424228054242⟩,
      ⟨extendPacket5 0x11001100110019000a0019000e0019, extendPacket5 0x40004000400060006000600060006, extendPacket5 0x1441144114412850198002d060060a41⟩,
      ⟨extendPacket5 0x1b001b001b001b000b001a000f000b, extendPacket5 0x70007000700070007000700070003, extendPacket5 0x48304830483480304b010c230030000⟩], [
      ⟨0, 1, extendPacket5 0x208a208a208a7d02258802822aa75f0a⟩,
      ⟨0, 2, extendPacket5 0x148e148e148e078010fe5a08122c5547⟩,
      ⟨1, 2, extendPacket5 0x4e204e204e2065d2875123c5025596a⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0xa000a000a00020001000300060008, extendPacket5 0x30003000300010001000100020002, extendPacket5 0x942094209426006444400330a0a5500⟩,
      ⟨extendPacket5 0x120012001200080002000800070011, extendPacket5 0x50005000500020002000200030004, extendPacket5 0x424242424242618066004c800a0a5500⟩,
      ⟨extendPacket5 0x1800180018000a0009000b00060008, extendPacket5 0x60006000600030005000300020002, extendPacket5 0x4b004b004b00018622444cb300000000⟩], [
      ⟨0, 1, extendPacket5 0x5f0a5f0a5f0a64de78001ce3588a5045⟩,
      ⟨0, 2, extendPacket5 0x490649064906078006605a08122c5a08⟩,
      ⟨1, 2, extendPacket5 0x596a596a596a06603614123c5025470b⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_409
