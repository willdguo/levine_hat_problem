import Levine.ChartWalshData.SignedPivot4_974Parts.Part014

namespace Levine.ChartWalshPrice.SignedPivot4_974

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 974 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 8 3 [0x7300310033003300f600f500730041, 0x3d0042001c004d00b800b8006c0032], 3, ![
    ⟨extendPacket0 0x70004000300070001000200030004, extendPacket0 0x4b4b787833334b4b5555666633337878⟩,
    ⟨extendPacket0 0xb0008000c000b0006000500110012, extendPacket0 0x4cb37f8007f84cb31e1e2d2d55516662⟩,
    ⟨extendPacket0 0x11001100150012001a001900250022, extendPacket0 0x555155512d29666219e22ad12d7d6636⟩], [
    ⟨16, [
      ⟨extendPacket0 0x110011001600150007000700250022, extendPacket0 0x40004000500050003000300040004, extendPacket0 0x55005500121209094b004b000c0c0606⟩,
      ⟨extendPacket0 0x16001500190019001b001b00260026, extendPacket0 0x50005000600060005000500050005, extendPacket0 0x1e002d0002d008914c804c800c0c0606⟩,
      ⟨extendPacket0 0x1a0019001a001e001c001c00250022, extendPacket0 0x60006000700070006000600040004, extendPacket0 0x19802a8010c201980780078000000000⟩,
      ⟨extendPacket0 0x1d001d001600150007000700250022, extendPacket0 0x70007000500050003000300040004, extendPacket0 0x52805280000000000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x6e956e951afb29fb6e0245002c0d0637⟩,
      ⟨0, 2, extendPacket0 0x371982026800a349964280188d0065⟩,
      ⟨1, 2, extendPacket0 0x10b181e0227004f4a95598230030079⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_974
