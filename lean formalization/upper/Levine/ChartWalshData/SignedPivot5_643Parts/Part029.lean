import Levine.ChartWalshData.SignedPivot5_643Parts.Part028

namespace Levine.ChartWalshPrice.SignedPivot5_643

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 9 3 0

def packet3 : Section.Packet :=
  ⟨3, masks 9 3 [0x7f007f00de00fb007b00e800e500d3], 3, ![
    ⟨extendPacket3 0x30003000100030003000100020003, extendPacket3 0x33333333555533333333555566663333⟩,
    ⟨extendPacket3 0x90009000600090004000200050004, extendPacket3 0x2ad52ad51e1e2ad5787866662d2d7878⟩,
    ⟨extendPacket3 0x110011000a00110009000400080008, extendPacket3 0x5551555119e655512ad578787f807f80⟩], [
    ⟨16, [
      ⟨extendPacket3 0x3000300060003000700030008000c, extendPacket3 0x10001000200010003000300040006, extendPacket3 0x300330031e00300303482222660004c8⟩,
      ⟨extendPacket3 0x90009000b000900090004000d000f, extendPacket3 0x20002000500020004000400060007, extendPacket3 0xa410a410c210a4122442828528004c8⟩,
      ⟨extendPacket3 0x120012000c0012000e0006000f000c, extendPacket3 0x50005000600050007000600070006, extendPacket3 0x4242424202a84242210c0a0a34800000⟩,
      ⟨extendPacket3 0x180018000d0018000700030008000c, extendPacket3 0x60006000700060003000300040006, extendPacket3 0x78007800108978000000000000000000⟩], [
      ⟨0, 1, extendPacket3 0x27412741054927410455720a2a801d48⟩,
      ⟨0, 2, extendPacket3 0x720a720a1ca8720a231444221ca81ca8⟩,
      ⟨1, 2, extendPacket3 0x596a596a2b60596a265d7e2b44221126⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0xa000a0001000a000a000500050008, extendPacket3 0x30003000100030005000500020004, extendPacket3 0x186018605005186010a4090909094c80⟩,
      ⟨extendPacket3 0x11001100070011000d00070007000b, extendPacket3 0x40004000300040006000700030005, extendPacket3 0x144114414141144110a4090909094c80⟩,
      ⟨extendPacket3 0x1b001b000a001b000a000500050008, extendPacket3 0x70007000400070005000500020004, extendPacket3 0xc210c2111440c210000000000000000⟩], [
      ⟨0, 1, extendPacket3 0x549054948c50549107541b945995504⟩,
      ⟨0, 2, extendPacket3 0x142014201d48142000fc44220c211ca8⟩,
      ⟨1, 2, extendPacket3 0x1d481d4845041d4805b54d9844221126⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_643
