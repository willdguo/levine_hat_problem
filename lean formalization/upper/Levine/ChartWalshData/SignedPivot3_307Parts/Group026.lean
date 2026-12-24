import Levine.ChartWalshData.SignedPivot3_307Parts.Group025


namespace Levine.ChartWalshPrice.SignedPivot3_307

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 7 0 0

def packet3 : Section.Packet :=
  ⟨0, masks 7 0 [0x5c], 6, ![
    ⟨extendPacket3 0x19, extendPacket3 0x2ac1⟩,
    ⟨extendPacket3 0x4a, extendPacket3 0x1cc2⟩,
    ⟨extendPacket3 0x5c, extendPacket3 0x2c8⟩,
    ⟨extendPacket3 0x68, extendPacket3 0x7ac4⟩,
    ⟨extendPacket3 0x20, extendPacket3 0x60⟩,
    ⟨extendPacket3 0x70, extendPacket3 0x550⟩], [
    ⟨16, [
      ⟨extendPacket3 0x7c, extendPacket3 0x14, extendPacket3 0x2a8⟩,
      ⟨extendPacket3 0x2f, extendPacket3 0x17, extendPacket3 0x483⟩,
      ⟨extendPacket3 0x2, extendPacket3 0x1a, extendPacket3 0x660⟩,
      ⟨extendPacket3 0x17, extendPacket3 0x2f, extendPacket3 0x4b⟩], [
      ⟨0, 1, extendPacket3 0x1284⟩,
      ⟨0, 2, extendPacket3 0xa0a⟩,
      ⟨0, 3, extendPacket3 0x120b⟩,
      ⟨0, 4, extendPacket3 0x8f⟩,
      ⟨0, 5, extendPacket3 0x46d⟩,
      ⟨1, 2, extendPacket3 0x46d⟩,
      ⟨1, 3, extendPacket3 0x412⟩,
      ⟨1, 4, extendPacket3 0x7f⟩,
      ⟨1, 5, extendPacket3 0x8f⟩,
      ⟨2, 3, extendPacket3 0x878⟩,
      ⟨2, 4, extendPacket3 0x7f⟩,
      ⟨2, 5, extendPacket3 0x8f⟩,
      ⟨3, 4, extendPacket3 0xf0⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x14, extendPacket3 0x1c, extendPacket3 0x2828⟩,
      ⟨extendPacket3 0xd, extendPacket3 0x1d, extendPacket3 0x1089⟩,
      ⟨extendPacket3 0x23, extendPacket3 0x23, extendPacket3 0x3003⟩,
      ⟨extendPacket3 0x1a, extendPacket3 0x32, extendPacket3 0x8a2⟩], [
      ⟨0, 1, extendPacket3 0x3eeb⟩,
      ⟨0, 2, extendPacket3 0x288d⟩,
      ⟨0, 3, extendPacket3 0x388b⟩,
      ⟨0, 4, extendPacket3 0x2005⟩,
      ⟨0, 5, extendPacket3 0x2c6f⟩,
      ⟨1, 2, extendPacket3 0x1274⟩,
      ⟨1, 3, extendPacket3 0x1079⟩,
      ⟨1, 4, extendPacket3 0x146b⟩,
      ⟨1, 5, extendPacket3 0x1089⟩,
      ⟨2, 4, extendPacket3 0xf0⟩,
      ⟨3, 4, extendPacket3 0xf0⟩,
      ⟨4, 5, extendPacket3 0x46d⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x19, extendPacket3 0x1, extendPacket3 0xa41⟩,
      ⟨extendPacket3 0x16, extendPacket3 0x6, extendPacket3 0xa0a⟩,
      ⟨extendPacket3 0xf, extendPacket3 0x7, extendPacket3 0x4b⟩], [
      ⟨0, 1, extendPacket3 0x807⟩,
      ⟨0, 2, extendPacket3 0x20d⟩,
      ⟨1, 2, extendPacket3 0xa75⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x22, extendPacket3 0xa, extendPacket3 0x606⟩,
      ⟨extendPacket3 0x2d, extendPacket3 0xd, extendPacket3 0x285⟩,
      ⟨extendPacket3 0x1b, extendPacket3 0x1b, extendPacket3 0x483⟩], [
      ⟨0, 1, extendPacket3 0x149b⟩,
      ⟨0, 2, extendPacket3 0xa85⟩,
      ⟨0, 3, extendPacket3 0x1006⟩,
      ⟨0, 4, extendPacket3 0x8f⟩,
      ⟨1, 3, extendPacket3 0x20d⟩,
      ⟨1, 4, extendPacket3 0x412⟩,
      ⟨2, 3, extendPacket3 0x807⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x71, extendPacket3 0x9, extendPacket3 0x5005⟩,
      ⟨extendPacket3 0x2c, extendPacket3 0x24, extendPacket3 0x618⟩,
      ⟨extendPacket3 0x18, extendPacket3 0x28, extendPacket3 0x5280⟩,
      ⟨extendPacket3 0xe, extendPacket3 0x2e, extendPacket3 0x1e⟩,
      ⟨extendPacket3 0x3b, extendPacket3 0xb, extendPacket3 0x483⟩], [
      ⟨0, 1, extendPacket3 0x12fb⟩,
      ⟨0, 2, extendPacket3 0x272⟩,
      ⟨0, 3, extendPacket3 0x4276⟩,
      ⟨0, 5, extendPacket3 0x4e2⟩,
      ⟨1, 2, extendPacket3 0x61f⟩,
      ⟨1, 3, extendPacket3 0x46d⟩,
      ⟨1, 5, extendPacket3 0x149b⟩,
      ⟨2, 3, extendPacket3 0x7f⟩,
      ⟨3, 5, extendPacket3 0x40f4⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x3, extendPacket3 0x33, extendPacket3 0x303⟩,
      ⟨extendPacket3 0x15, extendPacket3 0x35, extendPacket3 0x909⟩,
      ⟨extendPacket3 0x67, extendPacket3 0xf, extendPacket3 0xa0a⟩], [
      ⟨0, 1, extendPacket3 0xa75⟩,
      ⟨0, 2, extendPacket3 0xa75⟩,
      ⟨0, 3, extendPacket3 0xa0a⟩,
      ⟨0, 4, extendPacket3 0xa0a⟩,
      ⟨0, 5, extendPacket3 0xa0a⟩,
      ⟨1, 2, extendPacket3 0x7f⟩,
      ⟨1, 3, extendPacket3 0x272⟩,
      ⟨1, 4, extendPacket3 0x8f⟩,
      ⟨1, 5, extendPacket3 0x16f⟩,
      ⟨2, 3, extendPacket3 0x878⟩,
      ⟨2, 4, extendPacket3 0x8f⟩,
      ⟨2, 5, extendPacket3 0x16f⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_307
