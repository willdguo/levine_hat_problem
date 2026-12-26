import Levine.ChartWalshData.SignedPivot4_1180Parts.Part020

namespace Levine.ChartWalshPrice.SignedPivot4_1180

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 3 0

def packet1 : Section.Packet :=
  ⟨3, masks 8 3 [0xd600a700f200d600f2002500570025, 0xa900d80024002b00d800d8002b0059], 3, ![
    ⟨extendPacket1 0x60003000100070001000200030002, extendPacket1 0x1e1e333355554b4b5555666633336666⟩,
    ⟨extendPacket1 0x900050008000900040005000d000d, extendPacket1 0x2ad52d2d7f802ad578782d2d52ad52ad⟩,
    ⟨extendPacket1 0x12001800120013001a001800140015, extendPacket1 0x66627f846662333719e27f84787c2d29⟩], [
    ⟨16, [
      ⟨extendPacket1 0x600030001000e0005001a00170017, extendPacket1 0x10001000100030003000500050005, extendPacket1 0x1806300355006180282810c209420942⟩,
      ⟨extendPacket1 0x9000500090013001a001f001a001a, extendPacket1 0x20002000300040004000700070007, extendPacket1 0x280505052a80212108a210c209420942⟩,
      ⟨extendPacket1 0xf00060012001d001e001a00170017, extendPacket1 0x30003000400070006000500050005, extendPacket1 0x4b1806660040a1208a000000000000⟩,
      ⟨extendPacket1 0x140018001a000e0005001a00170017, extendPacket1 0x50004000600030003000500050005, extendPacket1 0x30482d00198000000000000000000000⟩], [
      ⟨0, 1, extendPacket1 0x6b4d524779c20131390a61d205762173⟩,
      ⟨0, 2, extendPacket1 0x12cc2828168861301038213104a540a1⟩,
      ⟨1, 2, extendPacket1 0x234e0f226bd520a03dbf70b209716932⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x12001b00130014001b0007000e000f, extendPacket1 0x40005000500050005000300030003, extendPacket1 0x44220033003318600483420960182409⟩,
      ⟨extendPacket1 0x1b001d001b001a001f001d00140015, extendPacket1 0x60006000700060007000600040004, extendPacket1 0x48340a1003318600483420960182409⟩,
      ⟨extendPacket1 0x1d001e00130014001b0007000e000f, extendPacket1 0x70007000500050005000300030003, extendPacket1 0x40a14092000000000000000000000000⟩], [
      ⟨0, 1, extendPacket1 0x6e1593306533a560763130d646c2828⟩,
      ⟨0, 2, extendPacket1 0x436549e8078032f44068433522b424a5⟩,
      ⟨1, 2, extendPacket1 0x422e11220566166a45c7022f463a042f⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1180
