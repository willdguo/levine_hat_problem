import Levine.ChartWalshData.SignedPivot4_1062Parts.Part024

namespace Levine.ChartWalshPrice.SignedPivot4_1062

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 1 0

def packet2 : Section.Packet :=
  ⟨1, masks 8 1 [0xa20026, 0x3d007a], 3, ![
    ⟨extendPacket2 0x50001, extendPacket2 0x2d2d5555⟩,
    ⟨extendPacket2 0x110016, extendPacket2 0x55511e1a⟩,
    ⟨extendPacket2 0x230022, extendPacket2 0x33636636⟩], [
    ⟨16, [
      ⟨extendPacket2 0x110017, extendPacket2 0x20003, extendPacket2 0x50500303⟩,
      ⟨extendPacket2 0x140023, extendPacket2 0x30005, extendPacket2 0x78780303⟩,
      ⟨extendPacket2 0x230017, extendPacket2 0x40003, extendPacket2 0x22220000⟩,
      ⟨extendPacket2 0x260017, extendPacket2 0x50003, extendPacket2 0xa0a0000⟩], [
      ⟨0, 1, extendPacket2 0x695a43b1⟩,
      ⟨0, 2, extendPacket2 0x7faa1399⟩,
      ⟨1, 2, extendPacket2 0x5285312⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x50001, extendPacket2 0x10001, extendPacket2 0x9095005⟩,
      ⟨extendPacket2 0x370016, extendPacket2 0x70002, extendPacket2 0x909140a⟩,
      ⟨extendPacket2 0x50022, extendPacket2 0x10004, extendPacket2 0x6006⟩,
      ⟨extendPacket2 0x50035, extendPacket2 0x10007, extendPacket2 0x2409⟩], [
      ⟨0, 1, extendPacket2 0x8eb1089⟩,
      ⟨0, 2, extendPacket2 0xc59640d⟩,
      ⟨1, 2, extendPacket2 0x528208a⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1062
