import Levine.ChartWalshData.SignedPivot4_484Parts.Part043

namespace Levine.ChartWalshPrice.SignedPivot4_484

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
    ⟨extendPacket7 0x91, extendPacket7 0x5001⟩,
    ⟨extendPacket7 0xf2, extendPacket7 0x6002⟩,
    ⟨extendPacket7 0x24, extendPacket7 0x7848⟩,
    ⟨extendPacket7 0x48, extendPacket7 0x7c80⟩,
    ⟨extendPacket7 0x10, extendPacket7 0x4⟩,
    ⟨extendPacket7 0xc0, extendPacket7 0x650⟩,
    ⟨extendPacket7 0x40, extendPacket7 0x300⟩,
    ⟨extendPacket7 0xe0, extendPacket7 0x660⟩], [
    ⟨16, [
      ⟨extendPacket7 0x63, extendPacket7 0x3, extendPacket7 0x3003⟩,
      ⟨extendPacket7 0x24, extendPacket7 0x4, extendPacket7 0x7800⟩,
      ⟨extendPacket7 0x47, extendPacket7 0x7, extendPacket7 0x4803⟩], [
      ⟨0, 1, extendPacket7 0x7088⟩,
      ⟨0, 2, extendPacket7 0x1801⟩,
      ⟨1, 2, extendPacket7 0x2802⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x6c, extendPacket7 0xc, extendPacket7 0x4c8⟩,
      ⟨extendPacket7 0x57, extendPacket7 0x17, extendPacket7 0x4848⟩,
      ⟨extendPacket7 0x58, extendPacket7 0x18, extendPacket7 0x4c80⟩], [
      ⟨0, 1, extendPacket7 0x7088⟩,
      ⟨0, 2, extendPacket7 0x7878⟩,
      ⟨0, 3, extendPacket7 0x5002⟩,
      ⟨1, 2, extendPacket7 0x1879⟩,
      ⟨2, 3, extendPacket7 0x1cc9⟩,
      ⟨2, 4, extendPacket7 0x78⟩,
      ⟨3, 4, extendPacket7 0x4b0⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x51, extendPacket7 0x21, extendPacket7 0x5050⟩,
      ⟨extendPacket7 0x32, extendPacket7 0x22, extendPacket7 0x4242⟩,
      ⟨extendPacket7 0x16, extendPacket7 0x26, extendPacket7 0x1212⟩], [
      ⟨0, 2, extendPacket7 0x5002⟩,
      ⟨0, 5, extendPacket7 0x78⟩,
      ⟨1, 2, extendPacket7 0x5002⟩,
      ⟨1, 5, extendPacket7 0x78⟩,
      ⟨2, 5, extendPacket7 0x330⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x19, extendPacket7 0x29, extendPacket7 0x2211⟩,
      ⟨extendPacket7 0x3d, extendPacket7 0x2d, extendPacket7 0x4209⟩,
      ⟨extendPacket7 0x5e, extendPacket7 0x2e, extendPacket7 0x6018⟩], [
      ⟨0, 2, extendPacket7 0x6079⟩,
      ⟨0, 5, extendPacket7 0x78⟩,
      ⟨1, 2, extendPacket7 0x6079⟩,
      ⟨1, 5, extendPacket7 0x78⟩,
      ⟨2, 5, extendPacket7 0x330⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x41, extendPacket7 0x31, extendPacket7 0x5050⟩,
      ⟨extendPacket7 0x22, extendPacket7 0x32, extendPacket7 0x4242⟩,
      ⟨extendPacket7 0x6, extendPacket7 0x36, extendPacket7 0x1212⟩], [
      ⟨0, 2, extendPacket7 0x5002⟩,
      ⟨0, 5, extendPacket7 0x78⟩,
      ⟨1, 2, extendPacket7 0x5002⟩,
      ⟨1, 5, extendPacket7 0x78⟩,
      ⟨2, 5, extendPacket7 0x330⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x48, extendPacket7 0x8, extendPacket7 0x4c80⟩,
      ⟨extendPacket7 0x2b, extendPacket7 0xb, extendPacket7 0x4c80⟩], [
      ⟨0, 1, extendPacket7 0x7088⟩,
      ⟨0, 2, extendPacket7 0x2802⟩,
      ⟨0, 3, extendPacket7 0x4b0⟩,
      ⟨1, 2, extendPacket7 0x1801⟩,
      ⟨1, 3, extendPacket7 0x4b0⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0xf, extendPacket7 0xf, extendPacket7 0x3048⟩,
      ⟨extendPacket7 0x34, extendPacket7 0x14, extendPacket7 0x3048⟩], [
      ⟨0, 1, extendPacket7 0x7088⟩,
      ⟨0, 2, extendPacket7 0x78⟩,
      ⟨0, 3, extendPacket7 0x5002⟩,
      ⟨0, 4, extendPacket7 0x5002⟩,
      ⟨1, 2, extendPacket7 0x78⟩,
      ⟨1, 3, extendPacket7 0x6001⟩,
      ⟨1, 4, extendPacket7 0x6001⟩,
      ⟨2, 3, extendPacket7 0x78⟩,
      ⟨2, 4, extendPacket7 0x78⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x3b, extendPacket7 0x1b, extendPacket7 0x483⟩,
      ⟨extendPacket7 0x1f, extendPacket7 0x1f, extendPacket7 0x483⟩], [
      ⟨0, 1, extendPacket7 0x7088⟩,
      ⟨0, 2, extendPacket7 0x6001⟩,
      ⟨1, 2, extendPacket7 0x5002⟩,
      ⟨2, 3, extendPacket7 0x4b0⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_484
