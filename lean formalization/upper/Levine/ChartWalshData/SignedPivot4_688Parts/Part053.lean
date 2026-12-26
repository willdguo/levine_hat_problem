import Levine.ChartWalshData.SignedPivot4_688Parts.Part052

namespace Levine.ChartWalshPrice.SignedPivot4_688

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket9 := widen 8 0 0

def packet9 : Section.Packet :=
  ⟨0, masks 8 0 [], 8, ![
    ⟨extendPacket9 0x31, extendPacket9 0x5501⟩,
    ⟨extendPacket9 0xd2, extendPacket9 0x2142⟩,
    ⟨extendPacket9 0x64, extendPacket9 0x7908⟩,
    ⟨extendPacket9 0x88, extendPacket9 0x3980⟩,
    ⟨extendPacket9 0x10, extendPacket9 0x4⟩,
    ⟨extendPacket9 0x20, extendPacket9 0x50⟩,
    ⟨extendPacket9 0x40, extendPacket9 0x120⟩,
    ⟨extendPacket9 0x80, extendPacket9 0x4600⟩], [
    ⟨16, [
      ⟨extendPacket9 0x55, extendPacket9 0x5, extendPacket9 0x2409⟩,
      ⟨extendPacket9 0x5a, extendPacket9 0xa, extendPacket9 0x10c2⟩,
      ⟨extendPacket9 0xf, extendPacket9 0xf, extendPacket9 0x4b⟩,
      ⟨extendPacket9 0x21, extendPacket9 0x11, extendPacket9 0x505⟩,
      ⟨extendPacket9 0x45, extendPacket9 0x15, extendPacket9 0x2805⟩,
      ⟨extendPacket9 0x4a, extendPacket9 0x1a, extendPacket9 0x1806⟩,
      ⟨extendPacket9 0x2e, extendPacket9 0x1e, extendPacket9 0x186⟩], [
      ⟨0, 1, extendPacket9 0x10db⟩,
      ⟨0, 2, extendPacket9 0x601⟩,
      ⟨0, 3, extendPacket9 0x923⟩,
      ⟨0, 4, extendPacket9 0x1688⟩,
      ⟨1, 2, extendPacket9 0x19f8⟩,
      ⟨1, 4, extendPacket9 0x2121⟩,
      ⟨2, 3, extendPacket9 0x888⟩,
      ⟨3, 4, extendPacket9 0x1ab⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0x2f, extendPacket9 0x2f, extendPacket9 0x140a⟩,
      ⟨extendPacket9 0x1, extendPacket9 0x31, extendPacket9 0x505⟩,
      ⟨extendPacket9 0xe2, extendPacket9 0x32, extendPacket9 0x2112⟩,
      ⟨extendPacket9 0xe, extendPacket9 0x3e, extendPacket9 0x1e⟩,
      ⟨extendPacket9 0x5, extendPacket9 0x55, extendPacket9 0x2805⟩,
      ⟨extendPacket9 0xa, extendPacket9 0x5a, extendPacket9 0x1806⟩], [
      ⟨0, 1, extendPacket9 0x7aa⟩,
      ⟨0, 2, extendPacket9 0x37a9⟩,
      ⟨0, 3, extendPacket9 0xf22⟩,
      ⟨0, 4, extendPacket9 0x1688⟩,
      ⟨0, 5, extendPacket9 0x1089⟩,
      ⟨0, 6, extendPacket9 0x1089⟩,
      ⟨1, 2, extendPacket9 0x2850⟩,
      ⟨1, 3, extendPacket9 0x52⟩,
      ⟨1, 4, extendPacket9 0x1ab⟩,
      ⟨1, 5, extendPacket9 0x208a⟩,
      ⟨1, 6, extendPacket9 0x208a⟩,
      ⟨2, 3, extendPacket9 0x923⟩,
      ⟨2, 4, extendPacket9 0x1ab⟩,
      ⟨2, 5, extendPacket9 0x52⟩,
      ⟨3, 5, extendPacket9 0x52⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0x88, extendPacket9 0x8, extendPacket9 0x1980⟩,
      ⟨extendPacket9 0x1f, extendPacket9 0x1f, extendPacket9 0x1089⟩,
      ⟨extendPacket9 0x11, extendPacket9 0x21, extendPacket9 0x1111⟩,
      ⟨extendPacket9 0x44, extendPacket9 0x24, extendPacket9 0x1818⟩], [
      ⟨0, 1, extendPacket9 0x1f9⟩,
      ⟨0, 2, extendPacket9 0x1ab⟩,
      ⟨0, 3, extendPacket9 0x1ab⟩,
      ⟨0, 4, extendPacket9 0x1089⟩,
      ⟨0, 5, extendPacket9 0x1f9⟩,
      ⟨1, 2, extendPacket9 0x19f8⟩,
      ⟨1, 3, extendPacket9 0x888⟩,
      ⟨2, 3, extendPacket9 0x888⟩,
      ⟨2, 4, extendPacket9 0x1ab⟩,
      ⟨2, 5, extendPacket9 0x8da⟩,
      ⟨3, 4, extendPacket9 0x1ab⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0x31, extendPacket9 0x1, extendPacket9 0x5500⟩,
      ⟨extendPacket9 0xf2, extendPacket9 0x22, extendPacket9 0x2112⟩,
      ⟨extendPacket9 0x4b, extendPacket9 0x2b, extendPacket9 0xc12⟩,
      ⟨extendPacket9 0x24, extendPacket9 0x44, extendPacket9 0x7800⟩], [
      ⟨0, 1, extendPacket9 0x16da⟩,
      ⟨0, 2, extendPacket9 0x5280⟩,
      ⟨0, 3, extendPacket9 0xf22⟩,
      ⟨0, 5, extendPacket9 0x7f8⟩,
      ⟨0, 6, extendPacket9 0x5280⟩,
      ⟨1, 2, extendPacket9 0x3920⟩,
      ⟨1, 3, extendPacket9 0x52⟩,
      ⟨1, 5, extendPacket9 0x2121⟩,
      ⟨2, 3, extendPacket9 0x923⟩,
      ⟨2, 5, extendPacket9 0x923⟩,
      ⟨2, 6, extendPacket9 0x2802⟩,
      ⟨3, 5, extendPacket9 0x52⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0x1e, extendPacket9 0x2e, extendPacket9 0x208a⟩,
      ⟨extendPacket9 0x15, extendPacket9 0x45, extendPacket9 0x2828⟩,
      ⟨extendPacket9 0x1a, extendPacket9 0x4a, extendPacket9 0x8a2⟩], [
      ⟨0, 1, extendPacket9 0x31a8⟩,
      ⟨0, 2, extendPacket9 0x888⟩,
      ⟨0, 6, extendPacket9 0x1122⟩,
      ⟨1, 2, extendPacket9 0x19aa⟩,
      ⟨1, 3, extendPacket9 0x2121⟩,
      ⟨1, 5, extendPacket9 0x208a⟩,
      ⟨1, 6, extendPacket9 0x1ab⟩,
      ⟨2, 3, extendPacket9 0x888⟩,
      ⟨2, 5, extendPacket9 0x1ab⟩,
      ⟨2, 6, extendPacket9 0x31a8⟩,
      ⟨3, 5, extendPacket9 0x1ab⟩,
      ⟨3, 6, extendPacket9 0x1ab⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0x2b, extendPacket9 0x4b, extendPacket9 0x4803⟩,
      ⟨extendPacket9 0x4f, extendPacket9 0x4f, extendPacket9 0x3003⟩,
      ⟨extendPacket9 0x4, extendPacket9 0x64, extendPacket9 0x7800⟩], [
      ⟨0, 1, extendPacket9 0x5280⟩,
      ⟨0, 2, extendPacket9 0x6283⟩,
      ⟨0, 3, extendPacket9 0x5a08⟩,
      ⟨0, 5, extendPacket9 0x5280⟩,
      ⟨1, 2, extendPacket9 0x923⟩,
      ⟨1, 3, extendPacket9 0x2121⟩,
      ⟨1, 5, extendPacket9 0x2121⟩,
      ⟨2, 3, extendPacket9 0x923⟩,
      ⟨2, 5, extendPacket9 0x923⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0xb, extendPacket9 0x6b, extendPacket9 0xc21⟩,
      ⟨extendPacket9 0x41, extendPacket9 0x71, extendPacket9 0x1441⟩,
      ⟨extendPacket9 0x14, extendPacket9 0x74, extendPacket9 0x1860⟩], [
      ⟨0, 1, extendPacket9 0x26d9⟩,
      ⟨0, 2, extendPacket9 0x3920⟩,
      ⟨0, 3, extendPacket9 0x601⟩,
      ⟨0, 4, extendPacket9 0x601⟩,
      ⟨0, 6, extendPacket9 0x1122⟩,
      ⟨1, 2, extendPacket9 0x971⟩,
      ⟨1, 6, extendPacket9 0x2121⟩,
      ⟨2, 3, extendPacket9 0x923⟩,
      ⟨2, 4, extendPacket9 0x923⟩,
      ⟨2, 6, extendPacket9 0x3920⟩,
      ⟨3, 6, extendPacket9 0x923⟩,
      ⟨4, 6, extendPacket9 0x1ab⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0x25, extendPacket9 0x75, extendPacket9 0xc21⟩,
      ⟨extendPacket9 0x2a, extendPacket9 0x7a, extendPacket9 0x8a2⟩,
      ⟨extendPacket9 0x1b, extendPacket9 0x7b, extendPacket9 0x483⟩], [
      ⟨0, 1, extendPacket9 0x1723⟩,
      ⟨0, 2, extendPacket9 0x601⟩,
      ⟨0, 3, extendPacket9 0xe89⟩,
      ⟨0, 6, extendPacket9 0x1122⟩,
      ⟨1, 2, extendPacket9 0x1801⟩,
      ⟨1, 6, extendPacket9 0x2121⟩,
      ⟨2, 3, extendPacket9 0x923⟩,
      ⟨2, 6, extendPacket9 0x3920⟩,
      ⟨3, 6, extendPacket9 0x923⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_688
