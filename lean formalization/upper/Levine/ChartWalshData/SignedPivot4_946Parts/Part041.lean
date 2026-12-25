import Levine.ChartWalshData.SignedPivot4_946Parts.Part040

namespace Levine.ChartWalshPrice.SignedPivot4_946

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket6 := widen 8 0 0

def packet6 : Section.Packet :=
  ⟨0, masks 8 0 [0x42], 7, ![
    ⟨extendPacket6 0xb1, extendPacket6 0x4001⟩,
    ⟨extendPacket6 0x24, extendPacket6 0x7828⟩,
    ⟨extendPacket6 0x88, extendPacket6 0x6a80⟩,
    ⟨extendPacket6 0x10, extendPacket6 0x4⟩,
    ⟨extendPacket6 0x20, extendPacket6 0x50⟩,
    ⟨extendPacket6 0xd2, extendPacket6 0x7042⟩,
    ⟨extendPacket6 0x80, extendPacket6 0x1500⟩], [
    ⟨16, [
      ⟨extendPacket6 0xac, extendPacket6 0x6, extendPacket6 0x2a8⟩,
      ⟨extendPacket6 0x29, extendPacket6 0xd, extendPacket6 0x285⟩,
      ⟨extendPacket6 0xbc, extendPacket6 0xe, extendPacket6 0x120c⟩,
      ⟨extendPacket6 0xd, extendPacket6 0xf, extendPacket6 0x5028⟩,
      ⟨extendPacket6 0x4, extendPacket6 0x12, extendPacket6 0x7800⟩,
      ⟨extendPacket6 0xb9, extendPacket6 0x45, extendPacket6 0x1e00⟩,
      ⟨extendPacket6 0x21, extendPacket6 0x49, extendPacket6 0x505⟩,
      ⟨extendPacket6 0xb4, extendPacket6 0x4a, extendPacket6 0x210c⟩], [
      ⟨0, 1, extendPacket6 0x19aa⟩,
      ⟨0, 2, extendPacket6 0x408b⟩,
      ⟨0, 6, extendPacket6 0x5181⟩,
      ⟨1, 2, extendPacket6 0x888⟩,
      ⟨1, 3, extendPacket6 0x79ab⟩,
      ⟨1, 4, extendPacket6 0x7983⟩,
      ⟨1, 6, extendPacket6 0x710b⟩,
      ⟨2, 3, extendPacket6 0x888⟩,
      ⟨2, 6, extendPacket6 0x1e02⟩,
      ⟨3, 6, extendPacket6 0x140a⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x24, extendPacket6 0x2, extendPacket6 0x7800⟩,
      ⟨extendPacket6 0x88, extendPacket6 0x4, extendPacket6 0x2a80⟩,
      ⟨extendPacket6 0x1d, extendPacket6 0x7, extendPacket6 0x4209⟩,
      ⟨extendPacket6 0x15, extendPacket6 0x43, extendPacket6 0x909⟩,
      ⟨extendPacket6 0x8, extendPacket6 0x44, extendPacket6 0x1980⟩], [
      ⟨0, 1, extendPacket6 0x1982⟩,
      ⟨0, 2, extendPacket6 0x420b⟩,
      ⟨0, 6, extendPacket6 0x5181⟩,
      ⟨1, 2, extendPacket6 0x220a⟩,
      ⟨1, 6, extendPacket6 0x5909⟩,
      ⟨2, 6, extendPacket6 0x1982⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x14, extendPacket6 0x1a, extendPacket6 0x5028⟩,
      ⟨extendPacket6 0x9, extendPacket6 0x1d, extendPacket6 0x891⟩,
      ⟨extendPacket6 0x2d, extendPacket6 0x1f, extendPacket6 0x5028⟩,
      ⟨extendPacket6 0x11, extendPacket6 0x51, extendPacket6 0x1111⟩,
      ⟨extendPacket6 0x28, extendPacket6 0x54, extendPacket6 0x1980⟩], [
      ⟨0, 1, extendPacket6 0x19aa⟩,
      ⟨0, 2, extendPacket6 0x408b⟩,
      ⟨0, 3, extendPacket6 0x408b⟩,
      ⟨0, 6, extendPacket6 0x5181⟩,
      ⟨1, 2, extendPacket6 0x28⟩,
      ⟨1, 3, extendPacket6 0x5181⟩,
      ⟨1, 6, extendPacket6 0x6001⟩,
      ⟨2, 3, extendPacket6 0x888⟩,
      ⟨2, 4, extendPacket6 0x52⟩,
      ⟨2, 5, extendPacket6 0x1158⟩,
      ⟨2, 6, extendPacket6 0x1982⟩,
      ⟨3, 4, extendPacket6 0x52⟩,
      ⟨3, 5, extendPacket6 0x1158⟩,
      ⟨4, 6, extendPacket6 0x52⟩,
      ⟨5, 6, extendPacket6 0x20d8⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0xb5, extendPacket6 0x13, extendPacket6 0x1818⟩,
      ⟨extendPacket6 0x19, extendPacket6 0x15, extendPacket6 0x891⟩,
      ⟨extendPacket6 0x5, extendPacket6 0x4b, extendPacket6 0x909⟩,
      ⟨extendPacket6 0x18, extendPacket6 0x4c, extendPacket6 0x1980⟩], [
      ⟨0, 1, extendPacket6 0x4803⟩,
      ⟨0, 2, extendPacket6 0x408b⟩,
      ⟨0, 3, extendPacket6 0x408b⟩,
      ⟨0, 4, extendPacket6 0x408b⟩,
      ⟨0, 6, extendPacket6 0x5181⟩,
      ⟨1, 2, extendPacket6 0x6001⟩,
      ⟨1, 3, extendPacket6 0x5909⟩,
      ⟨1, 4, extendPacket6 0x595b⟩,
      ⟨1, 5, extendPacket6 0x2850⟩,
      ⟨1, 6, extendPacket6 0x5909⟩,
      ⟨2, 3, extendPacket6 0x888⟩,
      ⟨2, 4, extendPacket6 0x8da⟩,
      ⟨2, 5, extendPacket6 0x2850⟩,
      ⟨2, 6, extendPacket6 0x1982⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x2c, extendPacket6 0x46, extendPacket6 0x2a8⟩,
      ⟨extendPacket6 0x34, extendPacket6 0xa, extendPacket6 0x5028⟩,
      ⟨extendPacket6 0x5a, extendPacket6 0x24, extendPacket6 0x10c2⟩,
      ⟨extendPacket6 0x7e, extendPacket6 0x26, extendPacket6 0x4242⟩], [
      ⟨1, 2, extendPacket6 0x51a9⟩,
      ⟨1, 3, extendPacket6 0x51a9⟩,
      ⟨1, 5, extendPacket6 0x51d3⟩,
      ⟨1, 6, extendPacket6 0x28⟩,
      ⟨2, 5, extendPacket6 0x280⟩,
      ⟨2, 6, extendPacket6 0x280⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0xc, extendPacket6 0x56, extendPacket6 0x198⟩,
      ⟨extendPacket6 0x1, extendPacket6 0x59, extendPacket6 0x1111⟩,
      ⟨extendPacket6 0x3d, extendPacket6 0x17, extendPacket6 0x1089⟩], [
      ⟨0, 1, extendPacket6 0x408b⟩,
      ⟨0, 2, extendPacket6 0x408b⟩,
      ⟨0, 3, extendPacket6 0x408b⟩,
      ⟨0, 4, extendPacket6 0x52⟩,
      ⟨0, 5, extendPacket6 0x1158⟩,
      ⟨0, 6, extendPacket6 0x5181⟩,
      ⟨1, 2, extendPacket6 0x6001⟩,
      ⟨1, 3, extendPacket6 0x5181⟩,
      ⟨1, 4, extendPacket6 0x52⟩,
      ⟨1, 5, extendPacket6 0x2850⟩,
      ⟨1, 6, extendPacket6 0x5909⟩,
      ⟨2, 4, extendPacket6 0x52⟩,
      ⟨2, 5, extendPacket6 0x2850⟩,
      ⟨2, 6, extendPacket6 0x1982⟩,
      ⟨3, 4, extendPacket6 0x52⟩,
      ⟨3, 5, extendPacket6 0x1158⟩,
      ⟨3, 6, extendPacket6 0x110a⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_946
