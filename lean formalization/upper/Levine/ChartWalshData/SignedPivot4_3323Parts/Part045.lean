import Levine.ChartWalshData.SignedPivot4_3323Parts.Part044

namespace Levine.ChartWalshPrice.SignedPivot4_3323

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket7 := widen 8 0 0

def packet7 : Section.Packet :=
  ⟨0, masks 8 0 [0x42], 7, ![
    ⟨extendPacket7 0x91, extendPacket7 0x641⟩,
    ⟨extendPacket7 0x24, extendPacket7 0x7818⟩,
    ⟨extendPacket7 0x88, extendPacket7 0x2c80⟩,
    ⟨extendPacket7 0x10, extendPacket7 0x14⟩,
    ⟨extendPacket7 0x20, extendPacket7 0x60⟩,
    ⟨extendPacket7 0x62, extendPacket7 0x6002⟩,
    ⟨extendPacket7 0x80, extendPacket7 0x5300⟩], [
    ⟨16, [
      ⟨extendPacket7 0x24, extendPacket7 0x2, extendPacket7 0x7800⟩,
      ⟨extendPacket7 0x9, extendPacket7 0xd, extendPacket7 0x285⟩,
      ⟨extendPacket7 0x2d, extendPacket7 0xf, extendPacket7 0x285⟩,
      ⟨extendPacket7 0x72, extendPacket7 0x28, extendPacket7 0x6006⟩,
      ⟨extendPacket7 0x56, extendPacket7 0x2a, extendPacket7 0x1806⟩], [
      ⟨0, 1, extendPacket7 0x301⟩,
      ⟨1, 2, extendPacket7 0x6180⟩,
      ⟨1, 3, extendPacket7 0x7800⟩,
      ⟨1, 5, extendPacket7 0x5002⟩,
      ⟨2, 5, extendPacket7 0x6908⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x4, extendPacket7 0x12, extendPacket7 0x7800⟩,
      ⟨extendPacket7 0x1d, extendPacket7 0x17, extendPacket7 0x5280⟩,
      ⟨extendPacket7 0x18, extendPacket7 0x4c, extendPacket7 0x2a80⟩], [
      ⟨0, 1, extendPacket7 0x4e02⟩,
      ⟨0, 2, extendPacket7 0x888⟩,
      ⟨0, 3, extendPacket7 0x780⟩,
      ⟨0, 4, extendPacket7 0x780⟩,
      ⟨0, 6, extendPacket7 0x1688⟩,
      ⟨1, 2, extendPacket7 0x7c81⟩,
      ⟨1, 3, extendPacket7 0x2802⟩,
      ⟨1, 4, extendPacket7 0x2802⟩,
      ⟨1, 6, extendPacket7 0x2802⟩,
      ⟨2, 3, extendPacket7 0x481⟩,
      ⟨2, 4, extendPacket7 0x481⟩,
      ⟨2, 6, extendPacket7 0x481⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x14, extendPacket7 0x1a, extendPacket7 0x5028⟩,
      ⟨extendPacket7 0xd, extendPacket7 0x1f, extendPacket7 0x5280⟩,
      ⟨extendPacket7 0xc, extendPacket7 0x56, extendPacket7 0x2a8⟩], [
      ⟨0, 1, extendPacket7 0x4982⟩,
      ⟨0, 2, extendPacket7 0xbe8⟩,
      ⟨0, 3, extendPacket7 0x360⟩,
      ⟨0, 6, extendPacket7 0x1268⟩,
      ⟨1, 2, extendPacket7 0x410a⟩,
      ⟨1, 3, extendPacket7 0x888⟩,
      ⟨1, 6, extendPacket7 0x888⟩,
      ⟨2, 3, extendPacket7 0x888⟩,
      ⟨2, 4, extendPacket7 0x61⟩,
      ⟨2, 6, extendPacket7 0x1a81⟩,
      ⟨3, 4, extendPacket7 0x61⟩,
      ⟨4, 6, extendPacket7 0x61⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x19, extendPacket7 0x5, extendPacket7 0x2a80⟩,
      ⟨extendPacket7 0x8, extendPacket7 0x44, extendPacket7 0x2a80⟩], [
      ⟨0, 1, extendPacket7 0x3182⟩,
      ⟨0, 2, extendPacket7 0x888⟩,
      ⟨0, 6, extendPacket7 0x1688⟩,
      ⟨1, 6, extendPacket7 0x2802⟩,
      ⟨2, 6, extendPacket7 0x481⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x29, extendPacket7 0x1d, extendPacket7 0x2a80⟩,
      ⟨extendPacket7 0x28, extendPacket7 0x54, extendPacket7 0x2a80⟩], [
      ⟨0, 1, extendPacket7 0x3182⟩,
      ⟨0, 2, extendPacket7 0x888⟩,
      ⟨0, 3, extendPacket7 0x780⟩,
      ⟨0, 6, extendPacket7 0x1688⟩,
      ⟨1, 3, extendPacket7 0x2802⟩,
      ⟨1, 6, extendPacket7 0x2802⟩,
      ⟨2, 3, extendPacket7 0x481⟩,
      ⟨2, 6, extendPacket7 0x481⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0x46, extendPacket7 0x22, extendPacket7 0x1818⟩,
      ⟨extendPacket7 0x11, extendPacket7 0x41, extendPacket7 0x5500⟩,
      ⟨extendPacket7 0x1, extendPacket7 0x49, extendPacket7 0x55⟩,
      ⟨extendPacket7 0x25, extendPacket7 0x4b, extendPacket7 0x505⟩,
      ⟨extendPacket7 0xb5, extendPacket7 0x3, extendPacket7 0x4848⟩], [
      ⟨0, 1, extendPacket7 0x1e7d⟩,
      ⟨0, 3, extendPacket7 0x360⟩,
      ⟨0, 6, extendPacket7 0x4e0⟩,
      ⟨1, 3, extendPacket7 0x894⟩,
      ⟨1, 5, extendPacket7 0x199c⟩,
      ⟨1, 6, extendPacket7 0x5b97⟩,
      ⟨2, 3, extendPacket7 0xc09⟩,
      ⟨2, 6, extendPacket7 0xc09⟩,
      ⟨3, 6, extendPacket7 0x301⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0x2c, extendPacket7 0x46, extendPacket7 0x618⟩,
      ⟨extendPacket7 0x21, extendPacket7 0x59, extendPacket7 0x1414⟩,
      ⟨extendPacket7 0x1c, extendPacket7 0x5e, extendPacket7 0x2a8⟩,
      ⟨extendPacket7 0x9c, extendPacket7 0x1e, extendPacket7 0x10a4⟩], [
      ⟨0, 1, extendPacket7 0x1e00⟩,
      ⟨0, 2, extendPacket7 0xf08⟩,
      ⟨0, 3, extendPacket7 0x79c⟩,
      ⟨0, 4, extendPacket7 0x780⟩,
      ⟨0, 6, extendPacket7 0x4e0⟩,
      ⟨1, 3, extendPacket7 0x1c⟩,
      ⟨1, 4, extendPacket7 0x1c⟩,
      ⟨1, 6, extendPacket7 0x1215⟩,
      ⟨2, 3, extendPacket7 0x1c⟩,
      ⟨2, 6, extendPacket7 0x1688⟩,
      ⟨3, 6, extendPacket7 0x1c⟩,
      ⟨4, 6, extendPacket7 0x61⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3323
