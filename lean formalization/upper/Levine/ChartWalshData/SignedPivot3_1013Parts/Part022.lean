import Levine.ChartWalshData.SignedPivot3_1013Parts.Part021

namespace Levine.ChartWalshPrice.SignedPivot3_1013

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 7 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 7 0 [0x11], 6, ![
    ⟨extendPacket2 0x62, extendPacket2 0x6902⟩,
    ⟨extendPacket2 0x24, extendPacket2 0x7d18⟩,
    ⟨extendPacket2 0x8, extendPacket2 0x7f80⟩,
    ⟨extendPacket2 0x11, extendPacket2 0x5541⟩,
    ⟨extendPacket2 0x20, extendPacket2 0x560⟩,
    ⟨extendPacket2 0x40, extendPacket2 0xa04⟩], [
    ⟨16, [
      ⟨extendPacket2 0x11, extendPacket2 0x8, extendPacket2 0x4141⟩,
      ⟨extendPacket2 0x19, extendPacket2 0xc, extendPacket2 0x20c1⟩,
      ⟨extendPacket2 0x4, extendPacket2 0x12, extendPacket2 0x6018⟩,
      ⟨extendPacket2 0xc, extendPacket2 0x16, extendPacket2 0x198⟩], [
      ⟨0, 1, extendPacket2 0x6924⟩,
      ⟨0, 2, extendPacket2 0x270c⟩,
      ⟨0, 3, extendPacket2 0x64a8⟩,
      ⟨0, 4, extendPacket2 0x6001⟩,
      ⟨0, 5, extendPacket2 0xba1⟩,
      ⟨1, 2, extendPacket2 0x29c⟩,
      ⟨1, 5, extendPacket2 0xba1⟩,
      ⟨2, 3, extendPacket2 0x1ab⟩,
      ⟨2, 4, extendPacket2 0x1ca⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x46, extendPacket2 0x3, extendPacket2 0x140a⟩,
      ⟨extendPacket2 0x15, extendPacket2 0x1a, extendPacket2 0xc21⟩,
      ⟨extendPacket2 0x77, extendPacket2 0x1b, extendPacket2 0x33⟩,
      ⟨extendPacket2 0x6, extendPacket2 0x23, extendPacket2 0x1818⟩], [
      ⟨0, 2, extendPacket2 0x62d⟩,
      ⟨0, 3, extendPacket2 0x8ef⟩,
      ⟨0, 4, extendPacket2 0x8ef⟩,
      ⟨0, 5, extendPacket2 0xba1⟩,
      ⟨1, 3, extendPacket2 0x4d0⟩,
      ⟨1, 4, extendPacket2 0x4d0⟩,
      ⟨1, 5, extendPacket2 0x113a⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x8, extendPacket2 0x4, extendPacket2 0x3300⟩,
      ⟨extendPacket2 0x73, extendPacket2 0x9, extendPacket2 0x3003⟩,
      ⟨extendPacket2 0x7b, extendPacket2 0xd, extendPacket2 0x303⟩], [
      ⟨0, 1, extendPacket2 0x1420⟩,
      ⟨0, 2, extendPacket2 0x220e⟩,
      ⟨0, 3, extendPacket2 0x2588⟩,
      ⟨1, 2, extendPacket2 0x1122⟩,
      ⟨1, 3, extendPacket2 0x1122⟩,
      ⟨2, 3, extendPacket2 0x32f⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x1d, extendPacket2 0x1e, extendPacket2 0x5028⟩,
      ⟨extendPacket2 0x7f, extendPacket2 0x1f, extendPacket2 0x3030⟩,
      ⟨extendPacket2 0xe, extendPacket2 0x27, extendPacket2 0x6018⟩], [
      ⟨0, 1, extendPacket2 0x1089⟩,
      ⟨0, 3, extendPacket2 0x6060⟩,
      ⟨0, 4, extendPacket2 0x6060⟩,
      ⟨0, 5, extendPacket2 0x6001⟩,
      ⟨1, 3, extendPacket2 0x18⟩,
      ⟨1, 4, extendPacket2 0x18⟩,
      ⟨1, 5, extendPacket2 0x18⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x75, extendPacket2 0x2a, extendPacket2 0x55⟩,
      ⟨extendPacket2 0x7d, extendPacket2 0x2e, extendPacket2 0x55⟩], [
      ⟨0, 1, extendPacket2 0x925⟩,
      ⟨0, 2, extendPacket2 0x925⟩,
      ⟨1, 2, extendPacket2 0x337⟩,
      ⟨1, 5, extendPacket2 0xba1⟩,
      ⟨2, 3, extendPacket2 0x61⟩,
      ⟨2, 5, extendPacket2 0x925⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x2, extendPacket2 0x31, extendPacket2 0x66⟩,
      ⟨extendPacket2 0xa, extendPacket2 0x35, extendPacket2 0x66⟩], [
      ⟨0, 2, extendPacket2 0xa0a⟩,
      ⟨0, 5, extendPacket2 0xba1⟩,
      ⟨2, 4, extendPacket2 0x61⟩,
      ⟨2, 5, extendPacket2 0x925⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1013
