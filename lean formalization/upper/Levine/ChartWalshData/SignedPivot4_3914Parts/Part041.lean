import Levine.ChartWalshData.SignedPivot4_3914Parts.Part040

namespace Levine.ChartWalshPrice.SignedPivot4_3914

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket6 := widen 8 0 0

def packet6 : Section.Packet :=
  ⟨0, masks 8 0 [0x5c], 7, ![
    ⟨extendPacket6 0x99, extendPacket6 0x48c1⟩,
    ⟨extendPacket6 0xa2, extendPacket6 0x402⟩,
    ⟨extendPacket6 0x34, extendPacket6 0x7808⟩,
    ⟨extendPacket6 0x48, extendPacket6 0x7984⟩,
    ⟨extendPacket6 0xd0, extendPacket6 0x6410⟩,
    ⟨extendPacket6 0x68, extendPacket6 0x79e0⟩,
    ⟨extendPacket6 0x80, extendPacket6 0x6200⟩], [
    ⟨16, [
      ⟨extendPacket6 0xe, extendPacket6 0x1e, extendPacket6 0x210c⟩,
      ⟨extendPacket6 0x5c, extendPacket6 0x24, extendPacket6 0x1e0⟩,
      ⟨extendPacket6 0x82, extendPacket6 0x2a, extendPacket6 0x66⟩,
      ⟨extendPacket6 0x1b, extendPacket6 0x2b, extendPacket6 0x4c80⟩,
      ⟨extendPacket6 0x22, extendPacket6 0x42, extendPacket6 0x6600⟩,
      ⟨extendPacket6 0x16, extendPacket6 0x46, extendPacket6 0xa0a⟩], [
      ⟨0, 2, extendPacket6 0x18a4⟩,
      ⟨0, 3, extendPacket6 0x5af8⟩,
      ⟨0, 4, extendPacket6 0x262e⟩,
      ⟨0, 5, extendPacket6 0x4a10⟩,
      ⟨0, 6, extendPacket6 0x682c⟩,
      ⟨1, 2, extendPacket6 0x412⟩,
      ⟨1, 3, extendPacket6 0x593⟩,
      ⟨1, 5, extendPacket6 0x473⟩,
      ⟨1, 6, extendPacket6 0x412⟩,
      ⟨2, 3, extendPacket6 0x223c⟩,
      ⟨2, 4, extendPacket6 0x262e⟩,
      ⟨2, 5, extendPacket6 0x61⟩,
      ⟨2, 6, extendPacket6 0x223c⟩,
      ⟨3, 4, extendPacket6 0x124⟩,
      ⟨3, 5, extendPacket6 0x124⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x46, extendPacket6 0x16, extendPacket6 0x1818⟩,
      ⟨extendPacket6 0xf1, extendPacket6 0x21, extendPacket6 0x2121⟩,
      ⟨extendPacket6 0x15, extendPacket6 0x35, extendPacket6 0x909⟩,
      ⟨extendPacket6 0xa0, extendPacket6 0x68, extendPacket6 0x4224⟩,
      ⟨extendPacket6 0xd, extendPacket6 0x6d, extendPacket6 0x5005⟩,
      ⟨extendPacket6 0xa1, extendPacket6 0x71, extendPacket6 0x2211⟩], [
      ⟨0, 2, extendPacket6 0x3a5c⟩,
      ⟨0, 3, extendPacket6 0x145⟩,
      ⟨0, 4, extendPacket6 0x22f8⟩,
      ⟨0, 5, extendPacket6 0x124⟩,
      ⟨0, 6, extendPacket6 0x4ad4⟩,
      ⟨1, 2, extendPacket6 0x3a3d⟩,
      ⟨1, 4, extendPacket6 0x223c⟩,
      ⟨2, 3, extendPacket6 0x3334⟩,
      ⟨2, 4, extendPacket6 0x3210⟩,
      ⟨2, 5, extendPacket6 0x3a5c⟩,
      ⟨2, 6, extendPacket6 0x7800⟩,
      ⟨3, 4, extendPacket6 0x181⟩,
      ⟨3, 5, extendPacket6 0x61⟩,
      ⟨3, 6, extendPacket6 0x2299⟩,
      ⟨4, 5, extendPacket6 0x225d⟩,
      ⟨4, 6, extendPacket6 0x223c⟩,
      ⟨5, 6, extendPacket6 0x61⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x14, extendPacket6 0x2c, extendPacket6 0x2828⟩,
      ⟨extendPacket6 0x1a, extendPacket6 0x32, extendPacket6 0x8a2⟩,
      ⟨extendPacket6 0x19, extendPacket6 0x41, extendPacket6 0xa41⟩,
      ⟨extendPacket6 0x18, extendPacket6 0x58, extendPacket6 0x2a80⟩,
      ⟨extendPacket6 0x17, extendPacket6 0x5f, extendPacket6 0x4b⟩], [
      ⟨0, 1, extendPacket6 0x4b7⟩,
      ⟨0, 2, extendPacket6 0x104d⟩,
      ⟨0, 3, extendPacket6 0x1089⟩,
      ⟨0, 4, extendPacket6 0x46eb⟩,
      ⟨0, 5, extendPacket6 0x888⟩,
      ⟨0, 6, extendPacket6 0x4a10⟩,
      ⟨1, 2, extendPacket6 0xc3f⟩,
      ⟨1, 3, extendPacket6 0x412⟩,
      ⟨1, 5, extendPacket6 0x473⟩,
      ⟨1, 6, extendPacket6 0x412⟩,
      ⟨2, 4, extendPacket6 0x462f⟩,
      ⟨2, 5, extendPacket6 0x82d⟩,
      ⟨2, 6, extendPacket6 0x682c⟩,
      ⟨3, 4, extendPacket6 0x268b⟩,
      ⟨3, 5, extendPacket6 0x61⟩,
      ⟨3, 6, extendPacket6 0x2299⟩,
      ⟨4, 5, extendPacket6 0x262e⟩,
      ⟨4, 6, extendPacket6 0x262e⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x34, extendPacket6 0x4, extendPacket6 0x7800⟩,
      ⟨extendPacket6 0xad, extendPacket6 0x5, extendPacket6 0x3048⟩,
      ⟨extendPacket6 0xe4, extendPacket6 0x14, extendPacket6 0x1818⟩,
      ⟨extendPacket6 0x1, extendPacket6 0x19, extendPacket6 0x5050⟩], [
      ⟨0, 2, extendPacket6 0x704c⟩,
      ⟨0, 3, extendPacket6 0x5270⟩,
      ⟨0, 4, extendPacket6 0x4ad4⟩,
      ⟨2, 3, extendPacket6 0x3210⟩,
      ⟨2, 4, extendPacket6 0x223c⟩,
      ⟨3, 4, extendPacket6 0x2299⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x2, extendPacket6 0x6a, extendPacket6 0x6060⟩,
      ⟨extendPacket6 0xaf, extendPacket6 0x6f, extendPacket6 0x5028⟩,
      ⟨extendPacket6 0x3, extendPacket6 0x73, extendPacket6 0x3030⟩,
      ⟨extendPacket6 0xc, extendPacket6 0x74, extendPacket6 0x78⟩], [
      ⟨0, 2, extendPacket6 0x5af8⟩,
      ⟨0, 3, extendPacket6 0x1860⟩,
      ⟨0, 4, extendPacket6 0x2a70⟩,
      ⟨1, 2, extendPacket6 0x223c⟩,
      ⟨1, 4, extendPacket6 0x223c⟩,
      ⟨1, 5, extendPacket6 0x61⟩,
      ⟨2, 3, extendPacket6 0x3a98⟩,
      ⟨2, 4, extendPacket6 0x3a3d⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0xf, extendPacket6 0x7, extendPacket6 0x1089⟩,
      ⟨extendPacket6 0xa3, extendPacket6 0x1b, extendPacket6 0x5005⟩,
      ⟨extendPacket6 0xac, extendPacket6 0x1c, extendPacket6 0x408c⟩], [
      ⟨0, 1, extendPacket6 0x4a10⟩,
      ⟨0, 2, extendPacket6 0x423d⟩,
      ⟨0, 3, extendPacket6 0xa5⟩,
      ⟨0, 4, extendPacket6 0xa5⟩,
      ⟨1, 2, extendPacket6 0x82d⟩,
      ⟨1, 3, extendPacket6 0xa5⟩,
      ⟨2, 3, extendPacket6 0x102c⟩,
      ⟨2, 4, extendPacket6 0x102c⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x3b, extendPacket6 0x3, extendPacket6 0x4c80⟩,
      ⟨extendPacket6 0x48, extendPacket6 0x8, extendPacket6 0x1980⟩,
      ⟨extendPacket6 0x73, extendPacket6 0xb, extendPacket6 0x1441⟩,
      ⟨extendPacket6 0xe5, extendPacket6 0xd, extendPacket6 0x4141⟩], [
      ⟨0, 1, extendPacket6 0x42f9⟩,
      ⟨0, 2, extendPacket6 0x2ad5⟩,
      ⟨0, 3, extendPacket6 0x5390⟩,
      ⟨0, 4, extendPacket6 0x60a4⟩,
      ⟨1, 2, extendPacket6 0x1801⟩,
      ⟨2, 3, extendPacket6 0x2b90⟩,
      ⟨2, 4, extendPacket6 0x6001⟩,
      ⟨3, 4, extendPacket6 0x268b⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3914
