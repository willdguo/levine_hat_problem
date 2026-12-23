import Levine.ChartWalshData.SignedPivot3_1289Parts.Part043

namespace Levine.ChartWalshPrice.SignedPivot3_1289

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket7 := widen 7 0 0

def packet7 : Section.Packet :=
  ⟨0, masks 7 0 [0xc], 6, ![
    ⟨extendPacket7 0x11, extendPacket7 0x5501⟩,
    ⟨extendPacket7 0x62, extendPacket7 0x4942⟩,
    ⟨extendPacket7 0x7c, extendPacket7 0x2888⟩,
    ⟨extendPacket7 0x20, extendPacket7 0x124⟩,
    ⟨extendPacket7 0x30, extendPacket7 0x170⟩,
    ⟨extendPacket7 0x40, extendPacket7 0x2e00⟩], [
    ⟨16, [
      ⟨extendPacket7 0x11, extendPacket7 0x1, extendPacket7 0x5500⟩,
      ⟨extendPacket7 0x62, extendPacket7 0x2, extendPacket7 0x942⟩,
      ⟨extendPacket7 0xf, extendPacket7 0x7, extendPacket7 0x1441⟩,
      ⟨extendPacket7 0x52, extendPacket7 0x12, extendPacket7 0x4830⟩,
      ⟨extendPacket7 0x1, extendPacket7 0x19, extendPacket7 0x55⟩,
      ⟨extendPacket7 0x2, extendPacket7 0x2a, extendPacket7 0x66⟩], [
      ⟨0, 1, extendPacket7 0x5651⟩,
      ⟨0, 2, extendPacket7 0x1717⟩,
      ⟨0, 3, extendPacket7 0x117⟩,
      ⟨0, 4, extendPacket7 0x4051⟩,
      ⟨1, 2, extendPacket7 0x145⟩,
      ⟨1, 3, extendPacket7 0x117⟩,
      ⟨1, 4, extendPacket7 0xa58⟩,
      ⟨1, 5, extendPacket7 0x52⟩,
      ⟨3, 4, extendPacket7 0x34⟩,
      ⟨3, 5, extendPacket7 0x34⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0xe, extendPacket7 0x1e, extendPacket7 0x408c⟩,
      ⟨extendPacket7 0xd, extendPacket7 0x2d, extendPacket7 0x408c⟩], [
      ⟨0, 1, extendPacket7 0x4114⟩,
      ⟨0, 2, extendPacket7 0x88⟩,
      ⟨0, 3, extendPacket7 0x34⟩,
      ⟨0, 4, extendPacket7 0x4120⟩,
      ⟨0, 5, extendPacket7 0x4114⟩,
      ⟨1, 2, extendPacket7 0x88⟩,
      ⟨1, 3, extendPacket7 0x145⟩,
      ⟨2, 4, extendPacket7 0x88⟩,
      ⟨2, 5, extendPacket7 0x88⟩,
      ⟨3, 4, extendPacket7 0x145⟩,
      ⟨3, 5, extendPacket7 0x117⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x3, extendPacket7 0x33, extendPacket7 0x330⟩,
      ⟨extendPacket7 0xc, extendPacket7 0x34, extendPacket7 0x330⟩], [
      ⟨0, 1, extendPacket7 0xd1c⟩,
      ⟨0, 2, extendPacket7 0x716⟩,
      ⟨0, 4, extendPacket7 0x34⟩,
      ⟨0, 5, extendPacket7 0xa0a⟩,
      ⟨1, 4, extendPacket7 0x34⟩,
      ⟨1, 5, extendPacket7 0x601⟩,
      ⟨2, 4, extendPacket7 0x34⟩,
      ⟨2, 5, extendPacket7 0x601⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0x73, extendPacket7 0x3, extendPacket7 0x1441⟩,
      ⟨extendPacket7 0x6d, extendPacket7 0x5, extendPacket7 0x5500⟩,
      ⟨extendPacket7 0x31, extendPacket7 0x9, extendPacket7 0x5005⟩,
      ⟨extendPacket7 0x42, extendPacket7 0xa, extendPacket7 0x66⟩,
      ⟨extendPacket7 0x53, extendPacket7 0xb, extendPacket7 0x1122⟩], [
      ⟨0, 1, extendPacket7 0x653⟩,
      ⟨0, 2, extendPacket7 0x5714⟩,
      ⟨0, 3, extendPacket7 0x4037⟩,
      ⟨1, 3, extendPacket7 0x145⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0x4d, extendPacket7 0xd, extendPacket7 0x2d⟩,
      ⟨extendPacket7 0x43, extendPacket7 0x13, extendPacket7 0x33⟩,
      ⟨extendPacket7 0x5d, extendPacket7 0x15, extendPacket7 0x1818⟩,
      ⟨extendPacket7 0x63, extendPacket7 0x1b, extendPacket7 0x1806⟩], [
      ⟨0, 1, extendPacket7 0x1745⟩,
      ⟨0, 2, extendPacket7 0x1001⟩,
      ⟨0, 3, extendPacket7 0x1001⟩,
      ⟨0, 4, extendPacket7 0x145⟩,
      ⟨1, 2, extendPacket7 0x2915⟩,
      ⟨1, 3, extendPacket7 0x66⟩,
      ⟨1, 4, extendPacket7 0xb1d⟩,
      ⟨1, 5, extendPacket7 0x2409⟩,
      ⟨2, 3, extendPacket7 0xb1d⟩,
      ⟨2, 4, extendPacket7 0xa3e⟩,
      ⟨3, 4, extendPacket7 0x66⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0x1e, extendPacket7 0x6, extendPacket7 0x410a⟩,
      ⟨extendPacket7 0x5c, extendPacket7 0xc, extendPacket7 0x210c⟩,
      ⟨extendPacket7 0x3e, extendPacket7 0xe, extendPacket7 0x6006⟩], [
      ⟨1, 2, extendPacket7 0x2208⟩,
      ⟨1, 3, extendPacket7 0x4b1e⟩,
      ⟨2, 3, extendPacket7 0xa0a⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1289
