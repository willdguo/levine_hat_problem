import Levine.ChartWalshData.SignedPivot4_4477Parts.Part013

namespace Levine.ChartWalshPrice.SignedPivot4_4477

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 8 0 [0x3c], 7, ![
    ⟨extendPacket1 0x31, extendPacket1 0x5401⟩,
    ⟨extendPacket1 0x82, extendPacket1 0x7e02⟩,
    ⟨extendPacket1 0x94, extendPacket1 0x6008⟩,
    ⟨extendPacket1 0xe8, extendPacket1 0x6084⟩,
    ⟨extendPacket1 0x28, extendPacket1 0x7ec0⟩,
    ⟨extendPacket1 0x40, extendPacket1 0x620⟩,
    ⟨extendPacket1 0xf0, extendPacket1 0x1f10⟩], [
    ⟨16, [
      ⟨extendPacket1 0xa5, extendPacket1 0x5, extendPacket1 0x2409⟩,
      ⟨extendPacket1 0x16, extendPacket1 0x6, extendPacket1 0x140a⟩,
      ⟨extendPacket1 0x27, extendPacket1 0x7, extendPacket1 0x4803⟩,
      ⟨extendPacket1 0x28, extendPacket1 0x10, extendPacket1 0x7800⟩], [
      ⟨0, 1, extendPacket1 0x7c73⟩,
      ⟨0, 2, extendPacket1 0x501c⟩,
      ⟨0, 4, extendPacket1 0x501c⟩,
      ⟨1, 2, extendPacket1 0x281c⟩,
      ⟨1, 4, extendPacket1 0x281c⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0xf, extendPacket1 0x17, extendPacket1 0x3003⟩,
      ⟨extendPacket1 0x42, extendPacket1 0x1a, extendPacket1 0x6006⟩,
      ⟨extendPacket1 0x2a, extendPacket1 0x2a, extendPacket1 0x1806⟩,
      ⟨extendPacket1 0x1b, extendPacket1 0x2b, extendPacket1 0x4803⟩], [
      ⟨0, 1, extendPacket1 0x6c20⟩,
      ⟨0, 2, extendPacket1 0x7421⟩,
      ⟨0, 3, extendPacket1 0x30d9⟩,
      ⟨0, 4, extendPacket1 0x54ab⟩,
      ⟨0, 5, extendPacket1 0x404f⟩,
      ⟨1, 2, extendPacket1 0x6472⟩,
      ⟨1, 3, extendPacket1 0x272⟩,
      ⟨1, 4, extendPacket1 0x243d⟩,
      ⟨1, 5, extendPacket1 0x301d⟩,
      ⟨3, 4, extendPacket1 0x223c⟩,
      ⟨3, 5, extendPacket1 0x204e⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x71, extendPacket1 0x21, extendPacket1 0x1221⟩,
      ⟨extendPacket1 0x14, extendPacket1 0x3c, extendPacket1 0x2828⟩,
      ⟨extendPacket1 0x25, extendPacket1 0x3d, extendPacket1 0x2409⟩,
      ⟨extendPacket1 0x18, extendPacket1 0x48, extendPacket1 0x1e00⟩], [
      ⟨0, 1, extendPacket1 0x223c⟩,
      ⟨0, 2, extendPacket1 0x243d⟩,
      ⟨0, 3, extendPacket1 0x30d9⟩,
      ⟨0, 4, extendPacket1 0x4b7⟩,
      ⟨0, 5, extendPacket1 0x1420⟩,
      ⟨0, 6, extendPacket1 0x1420⟩,
      ⟨1, 2, extendPacket1 0xa20⟩,
      ⟨1, 4, extendPacket1 0xa20⟩,
      ⟨1, 5, extendPacket1 0x281c⟩,
      ⟨1, 6, extendPacket1 0xa20⟩,
      ⟨2, 5, extendPacket1 0x272⟩,
      ⟨3, 5, extendPacket1 0x22f8⟩,
      ⟨4, 5, extendPacket1 0x2b6⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x19, extendPacket1 0x11, extendPacket1 0x20c1⟩,
      ⟨extendPacket1 0xd, extendPacket1 0x2d, extendPacket1 0x285⟩,
      ⟨extendPacket1 0x2, extendPacket1 0x3a, extendPacket1 0x2244⟩], [
      ⟨0, 1, extendPacket1 0x6600⟩,
      ⟨0, 2, extendPacket1 0x473⟩,
      ⟨0, 3, extendPacket1 0x404f⟩,
      ⟨0, 4, extendPacket1 0x473⟩,
      ⟨0, 5, extendPacket1 0x1053⟩,
      ⟨1, 2, extendPacket1 0x601⟩,
      ⟨1, 3, extendPacket1 0x60c5⟩,
      ⟨1, 4, extendPacket1 0x6c5⟩,
      ⟨1, 5, extendPacket1 0x301d⟩,
      ⟨2, 3, extendPacket1 0xc4⟩,
      ⟨3, 4, extendPacket1 0xc4⟩,
      ⟨4, 5, extendPacket1 0xc4⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4477
