import Levine.ChartWalshData.SignedPivot5_4229Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot5_4229

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 4229 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 9 2 [0x91008100510012], 8, ![
    ⟨extendPacket0 0x22002200a20161, extendPacket0 0x6602660244020031⟩,
    ⟨extendPacket0 0x1b4013401740104, extendPacket0 0xa0828082d082878⟩,
    ⟨extendPacket0 0x1480148018801c8, extendPacket0 0x2a802a800d800880⟩,
    ⟨extendPacket0 0x151002001110092, extendPacket0 0x41006405414472⟩,
    ⟨extendPacket0 0x20003000200020, extendPacket0 0x64007000640064⟩,
    ⟨extendPacket0 0x40004000700040, extendPacket0 0x500050005700500⟩,
    ⟨extendPacket0 0xb001d100800080, extendPacket0 0x2270224122002200⟩,
    ⟨extendPacket0 0x100010001000100, extendPacket0 0x5000500050005000⟩], [
    ⟨16, [
      ⟨extendPacket0 0x22002201740104, extendPacket0 0x1000100020002, extendPacket0 0x660066002d000078⟩,
      ⟨extendPacket0 0x148014801540141, extendPacket0 0x4000400120011, extendPacket0 0x2a802a8028280055⟩,
      ⟨extendPacket0 0xe50002010a0045, extendPacket0 0xa000900150013, extendPacket0 0xa4124420186002d⟩,
      ⟨extendPacket0 0x108010400450104, extendPacket0 0x240012001a0002, extendPacket0 0x7802850002d0000⟩,
      ⟨extendPacket0 0x87015a001b0104, extendPacket0 0x2b0015001d0002, extendPacket0 0x4141409204830000⟩], [
      ⟨0, 1, extendPacket0 0x55002a800000001b⟩,
      ⟨0, 2, extendPacket0 0x2208588a00000000⟩,
      ⟨0, 3, extendPacket0 0x5555276b05570000⟩,
      ⟨0, 4, extendPacket0 0x50360055007a⟩,
      ⟨0, 5, extendPacket0 0x5500000000000000⟩,
      ⟨0, 6, extendPacket0 0x220800000000⟩,
      ⟨1, 2, extendPacket0 0xa12280305020000⟩,
      ⟨1, 3, extendPacket0 0xa12006108dd0000⟩,
      ⟨1, 4, extendPacket0 0x28372fd7004e⟩,
      ⟨1, 5, extendPacket0 0x502000000000000⟩,
      ⟨1, 6, extendPacket0 0x2a8000000000⟩,
      ⟨2, 3, extendPacket0 0x6108dd0000⟩,
      ⟨2, 4, extendPacket0 0x2b700550000⟩,
      ⟨2, 5, extendPacket0 0x798000000000000⟩,
      ⟨2, 6, extendPacket0 0xa5e00000000⟩,
      ⟨3, 4, extendPacket0 0x340000⟩,
      ⟨3, 5, extendPacket0 0x557000000000000⟩,
      ⟨3, 6, extendPacket0 0x2e200000000⟩,
      ⟨4, 6, extendPacket0 0x2e200000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_4229
