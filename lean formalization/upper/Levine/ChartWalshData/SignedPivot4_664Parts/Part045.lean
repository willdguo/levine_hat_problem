import Levine.ChartWalshData.SignedPivot4_664Parts.Part044

namespace Levine.ChartWalshPrice.SignedPivot4_664

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket7 := widen 8 0 0

def packet7 : Section.Packet :=
  ⟨0, masks 8 0 [], 8, ![
    ⟨extendPacket7 0x31, extendPacket7 0x5501⟩,
    ⟨extendPacket7 0xd2, extendPacket7 0x4142⟩,
    ⟨extendPacket7 0x64, extendPacket7 0x7908⟩,
    ⟨extendPacket7 0x88, extendPacket7 0x5980⟩,
    ⟨extendPacket7 0x10, extendPacket7 0x4⟩,
    ⟨extendPacket7 0x20, extendPacket7 0x50⟩,
    ⟨extendPacket7 0x40, extendPacket7 0x120⟩,
    ⟨extendPacket7 0x80, extendPacket7 0x2600⟩], [
    ⟨16, [
      ⟨extendPacket7 0x55, extendPacket7 0x5, extendPacket7 0x2409⟩,
      ⟨extendPacket7 0x5a, extendPacket7 0xa, extendPacket7 0x10c2⟩,
      ⟨extendPacket7 0xf, extendPacket7 0xf, extendPacket7 0x4b⟩,
      ⟨extendPacket7 0x21, extendPacket7 0x11, extendPacket7 0x505⟩,
      ⟨extendPacket7 0x45, extendPacket7 0x15, extendPacket7 0x2805⟩,
      ⟨extendPacket7 0x4a, extendPacket7 0x1a, extendPacket7 0x1806⟩,
      ⟨extendPacket7 0x2e, extendPacket7 0x1e, extendPacket7 0x186⟩], [
      ⟨0, 1, extendPacket7 0x10db⟩,
      ⟨0, 2, extendPacket7 0x601⟩,
      ⟨0, 3, extendPacket7 0x923⟩,
      ⟨0, 4, extendPacket7 0x1688⟩,
      ⟨1, 2, extendPacket7 0x19f8⟩,
      ⟨2, 3, extendPacket7 0x888⟩,
      ⟨2, 4, extendPacket7 0x23a3⟩,
      ⟨3, 4, extendPacket7 0x1ab⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0xe3, extendPacket7 0x3, extendPacket7 0x1441⟩,
      ⟨extendPacket7 0x88, extendPacket7 0x8, extendPacket7 0x1980⟩,
      ⟨extendPacket7 0x1f, extendPacket7 0x1f, extendPacket7 0x4c8⟩,
      ⟨extendPacket7 0x11, extendPacket7 0x21, extendPacket7 0x1111⟩,
      ⟨extendPacket7 0x44, extendPacket7 0x24, extendPacket7 0x1818⟩], [
      ⟨0, 1, extendPacket7 0x1f9⟩,
      ⟨0, 2, extendPacket7 0x1688⟩,
      ⟨0, 3, extendPacket7 0x1688⟩,
      ⟨0, 4, extendPacket7 0x7aa⟩,
      ⟨0, 5, extendPacket7 0x1f9⟩,
      ⟨1, 2, extendPacket7 0x1089⟩,
      ⟨1, 3, extendPacket7 0x1f9⟩,
      ⟨1, 4, extendPacket7 0x1f9⟩,
      ⟨2, 3, extendPacket7 0x888⟩,
      ⟨2, 4, extendPacket7 0x1ab⟩,
      ⟨2, 5, extendPacket7 0x8da⟩,
      ⟨3, 4, extendPacket7 0x1ab⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x31, extendPacket7 0x1, extendPacket7 0x5500⟩,
      ⟨extendPacket7 0x4b, extendPacket7 0x2b, extendPacket7 0x4803⟩,
      ⟨extendPacket7 0x1e, extendPacket7 0x2e, extendPacket7 0x6180⟩,
      ⟨extendPacket7 0x2f, extendPacket7 0x2f, extendPacket7 0x483⟩,
      ⟨extendPacket7 0x24, extendPacket7 0x44, extendPacket7 0x7800⟩], [
      ⟨0, 1, extendPacket7 0x1688⟩,
      ⟨0, 2, extendPacket7 0x1723⟩,
      ⟨0, 3, extendPacket7 0x888⟩,
      ⟨0, 5, extendPacket7 0x7aa⟩,
      ⟨0, 6, extendPacket7 0x5002⟩,
      ⟨1, 2, extendPacket7 0x3ba2⟩,
      ⟨2, 3, extendPacket7 0x923⟩,
      ⟨2, 5, extendPacket7 0x2a80⟩,
      ⟨2, 6, extendPacket7 0x2a80⟩,
      ⟨3, 7, extendPacket7 0x2409⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x1, extendPacket7 0x31, extendPacket7 0x4411⟩,
      ⟨extendPacket7 0x4, extendPacket7 0x64, extendPacket7 0x6018⟩,
      ⟨extendPacket7 0xb, extendPacket7 0x6b, extendPacket7 0x483⟩,
      ⟨extendPacket7 0x25, extendPacket7 0x75, extendPacket7 0x2828⟩,
      ⟨extendPacket7 0x2a, extendPacket7 0x7a, extendPacket7 0x8a2⟩], [
      ⟨0, 1, extendPacket7 0x653⟩,
      ⟨0, 2, extendPacket7 0x6328⟩,
      ⟨0, 3, extendPacket7 0xe89⟩,
      ⟨0, 4, extendPacket7 0x4721⟩,
      ⟨0, 5, extendPacket7 0x52⟩,
      ⟨0, 6, extendPacket7 0x4721⟩,
      ⟨1, 2, extendPacket7 0x971⟩,
      ⟨1, 4, extendPacket7 0x52⟩,
      ⟨1, 6, extendPacket7 0x1f9⟩,
      ⟨2, 3, extendPacket7 0x923⟩,
      ⟨2, 4, extendPacket7 0x2208⟩,
      ⟨2, 5, extendPacket7 0x52⟩,
      ⟨2, 6, extendPacket7 0x923⟩,
      ⟨3, 4, extendPacket7 0x1ab⟩,
      ⟨3, 6, extendPacket7 0x923⟩,
      ⟨4, 5, extendPacket7 0x52⟩,
      ⟨5, 6, extendPacket7 0x52⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x2b, extendPacket7 0x4b, extendPacket7 0x483⟩,
      ⟨extendPacket7 0x4f, extendPacket7 0x4f, extendPacket7 0x34cb⟩,
      ⟨extendPacket7 0x5, extendPacket7 0x55, extendPacket7 0x2828⟩,
      ⟨extendPacket7 0xa, extendPacket7 0x5a, extendPacket7 0x1860⟩], [
      ⟨0, 1, extendPacket7 0x1170⟩,
      ⟨0, 2, extendPacket7 0x1723⟩,
      ⟨0, 3, extendPacket7 0xf22⟩,
      ⟨0, 4, extendPacket7 0x1122⟩,
      ⟨0, 6, extendPacket7 0x4120⟩,
      ⟨1, 2, extendPacket7 0x3a5b⟩,
      ⟨1, 4, extendPacket7 0x1f9⟩,
      ⟨1, 6, extendPacket7 0x4120⟩,
      ⟨2, 3, extendPacket7 0x888⟩,
      ⟨2, 4, extendPacket7 0x2208⟩,
      ⟨2, 6, extendPacket7 0x923⟩,
      ⟨3, 6, extendPacket7 0x923⟩,
      ⟨3, 7, extendPacket7 0x2409⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x41, extendPacket7 0x71, extendPacket7 0x1441⟩,
      ⟨extendPacket7 0x14, extendPacket7 0x74, extendPacket7 0x1818⟩,
      ⟨extendPacket7 0x1b, extendPacket7 0x7b, extendPacket7 0xc12⟩,
      ⟨extendPacket7 0x7, extendPacket7 0x87, extendPacket7 0x4b⟩], [
      ⟨0, 1, extendPacket7 0x1771⟩,
      ⟨0, 2, extendPacket7 0x1089⟩,
      ⟨0, 3, extendPacket7 0xf22⟩,
      ⟨0, 4, extendPacket7 0x1ab⟩,
      ⟨0, 5, extendPacket7 0x1f9⟩,
      ⟨0, 6, extendPacket7 0x1089⟩,
      ⟨0, 7, extendPacket7 0x1ab⟩,
      ⟨1, 2, extendPacket7 0x19aa⟩,
      ⟨1, 3, extendPacket7 0x52⟩,
      ⟨1, 4, extendPacket7 0x52⟩,
      ⟨1, 5, extendPacket7 0x52⟩,
      ⟨1, 6, extendPacket7 0x52⟩,
      ⟨1, 7, extendPacket7 0x52⟩,
      ⟨2, 3, extendPacket7 0x923⟩,
      ⟨2, 4, extendPacket7 0x1ab⟩,
      ⟨2, 5, extendPacket7 0x1f9⟩,
      ⟨2, 6, extendPacket7 0x1089⟩,
      ⟨2, 7, extendPacket7 0x1ab⟩,
      ⟨3, 5, extendPacket7 0x52⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x4e, extendPacket7 0x7e, extendPacket7 0x208a⟩,
      ⟨extendPacket7 0x8, extendPacket7 0x88, extendPacket7 0x4c80⟩,
      ⟨extendPacket7 0x42, extendPacket7 0x92, extendPacket7 0x6600⟩,
      ⟨extendPacket7 0x26, extendPacket7 0x96, extendPacket7 0xa0a⟩], [
      ⟨0, 1, extendPacket7 0x57a8⟩,
      ⟨0, 3, extendPacket7 0x4120⟩,
      ⟨0, 4, extendPacket7 0x468a⟩,
      ⟨0, 6, extendPacket7 0x5002⟩,
      ⟨1, 2, extendPacket7 0x1801⟩,
      ⟨1, 3, extendPacket7 0x1ab⟩,
      ⟨1, 5, extendPacket7 0x1ab⟩,
      ⟨1, 6, extendPacket7 0x408b⟩,
      ⟨1, 7, extendPacket7 0x1ab⟩,
      ⟨2, 3, extendPacket7 0x888⟩,
      ⟨2, 4, extendPacket7 0x923⟩,
      ⟨2, 5, extendPacket7 0x2208⟩,
      ⟨2, 6, extendPacket7 0x3a09⟩,
      ⟨2, 7, extendPacket7 0x2208⟩,
      ⟨3, 4, extendPacket7 0x1ab⟩,
      ⟨3, 5, extendPacket7 0x1ab⟩,
      ⟨3, 6, extendPacket7 0x888⟩,
      ⟨3, 7, extendPacket7 0x25a2⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0xe, extendPacket7 0x3e, extendPacket7 0x208a⟩,
      ⟨extendPacket7 0x15, extendPacket7 0x45, extendPacket7 0x2828⟩,
      ⟨extendPacket7 0x1a, extendPacket7 0x4a, extendPacket7 0x8a2⟩], [
      ⟨0, 2, extendPacket7 0x2208⟩,
      ⟨0, 3, extendPacket7 0xf22⟩,
      ⟨0, 6, extendPacket7 0x1122⟩,
      ⟨1, 2, extendPacket7 0x2b2b⟩,
      ⟨1, 4, extendPacket7 0x1ab⟩,
      ⟨1, 5, extendPacket7 0x1ab⟩,
      ⟨1, 6, extendPacket7 0x1ab⟩,
      ⟨2, 3, extendPacket7 0x888⟩,
      ⟨2, 4, extendPacket7 0x2208⟩,
      ⟨2, 5, extendPacket7 0x2208⟩,
      ⟨2, 6, extendPacket7 0x332a⟩,
      ⟨3, 4, extendPacket7 0x1ab⟩,
      ⟨3, 5, extendPacket7 0x1ab⟩,
      ⟨3, 6, extendPacket7 0x1ab⟩,
      ⟨3, 7, extendPacket7 0x2409⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x17, extendPacket7 0x97, extendPacket7 0x4b00⟩,
      ⟨extendPacket7 0x18, extendPacket7 0x98, extendPacket7 0x1980⟩,
      ⟨extendPacket7 0x4d, extendPacket7 0x9d, extendPacket7 0x5280⟩], [
      ⟨0, 1, extendPacket7 0x57a8⟩,
      ⟨0, 2, extendPacket7 0x1122⟩,
      ⟨0, 3, extendPacket7 0x49a8⟩,
      ⟨1, 2, extendPacket7 0x1801⟩,
      ⟨1, 7, extendPacket7 0x601⟩,
      ⟨2, 3, extendPacket7 0x2a80⟩,
      ⟨3, 7, extendPacket7 0x2208⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_664
