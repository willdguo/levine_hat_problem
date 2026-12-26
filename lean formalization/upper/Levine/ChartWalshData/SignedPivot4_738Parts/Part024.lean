import Levine.ChartWalshData.SignedPivot4_738Parts.Part023

namespace Levine.ChartWalshPrice.SignedPivot4_738

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 2 0

def packet2 : Section.Packet :=
  ⟨2, masks 8 2 [0xb700b7004100e1, 0x5a005a00380038], 3, ![
    ⟨extendPacket2 0x5000500020002, extendPacket2 0x2d2d2d2d66666666⟩,
    ⟨extendPacket2 0xb000b00040004, extendPacket2 0x4cb34cb378787878⟩,
    ⟨extendPacket2 0x12001200180018, extendPacket2 0x666266627f847f84⟩], [
    ⟨16, [
      ⟨extendPacket2 0x1200120004001c, extendPacket2 0x4000400020006, extendPacket2 0x6600660060600198⟩,
      ⟨extendPacket2 0x1700170018001e, extendPacket2 0x5000500040007, extendPacket2 0x4b004b0078000198⟩,
      ⟨extendPacket2 0x190019001a001c, extendPacket2 0x6000600050006, extendPacket2 0x2a802a8018600000⟩,
      ⟨extendPacket2 0x1c001c0004001c, extendPacket2 0x7000700020006, extendPacket2 0x780078000000000⟩], [
      ⟨0, 1, extendPacket2 0x4bc24bc250e5291d⟩,
      ⟨0, 2, extendPacket2 0x4130413482829a9⟩,
      ⟨1, 2, extendPacket2 0x2409240920462026⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xb000b001c0018, extendPacket2 0x2000200060004, extendPacket2 0x4092409201981980⟩,
      ⟨extendPacket2 0xe000e001e001a, extendPacket2 0x3000300070005, extendPacket2 0x4092409201981980⟩], [
      ⟨0, 1, extendPacket2 0x66906690289d3104⟩,
      ⟨0, 2, extendPacket2 0x413041329d129a9⟩,
      ⟨1, 2, extendPacket2 0x2409240920462026⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_738
