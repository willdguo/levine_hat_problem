import Levine.ChartWalshData.SignedPivot4_855Parts.Part044

namespace Levine.ChartWalshPrice.SignedPivot4_855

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
    ⟨extendPacket7 0xf1, extendPacket7 0x3801⟩,
    ⟨extendPacket7 0xb2, extendPacket7 0xa02⟩,
    ⟨extendPacket7 0x84, extendPacket7 0x1448⟩,
    ⟨extendPacket7 0xc8, extendPacket7 0x1280⟩,
    ⟨extendPacket7 0x10, extendPacket7 0x4⟩,
    ⟨extendPacket7 0x20, extendPacket7 0x50⟩,
    ⟨extendPacket7 0xa0, extendPacket7 0x6c60⟩,
    ⟨extendPacket7 0xc0, extendPacket7 0x6d00⟩], [
    ⟨16, [
      ⟨extendPacket7 0x43, extendPacket7 0x3, extendPacket7 0x3003⟩,
      ⟨extendPacket7 0x39, extendPacket7 0x9, extendPacket7 0x2a80⟩,
      ⟨extendPacket7 0x26, extendPacket7 0x16, extendPacket7 0x1e00⟩,
      ⟨extendPacket7 0x1f, extendPacket7 0x1f, extendPacket7 0x483⟩], [
      ⟨0, 1, extendPacket7 0x2a80⟩,
      ⟨0, 2, extendPacket7 0x15a1⟩,
      ⟨0, 3, extendPacket7 0x2121⟩,
      ⟨0, 4, extendPacket7 0x1089⟩,
      ⟨1, 2, extendPacket7 0x923⟩,
      ⟨1, 3, extendPacket7 0x282⟩,
      ⟨1, 4, extendPacket7 0x923⟩,
      ⟨2, 3, extendPacket7 0x7d2⟩,
      ⟨3, 4, extendPacket7 0x282⟩,
      ⟨3, 6, extendPacket7 0x95b⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x24, extendPacket7 0x44, extendPacket7 0x5028⟩,
      ⟨extendPacket7 0x1d, extendPacket7 0x4d, extendPacket7 0x1089⟩,
      ⟨extendPacket7 0x2, extendPacket7 0x52, extendPacket7 0x4422⟩,
      ⟨extendPacket7 0xb, extendPacket7 0x6b, extendPacket7 0x483⟩], [
      ⟨0, 1, extendPacket7 0x120b⟩,
      ⟨0, 2, extendPacket7 0xc0b⟩,
      ⟨0, 3, extendPacket7 0x1b28⟩,
      ⟨0, 4, extendPacket7 0x19aa⟩,
      ⟨0, 5, extendPacket7 0x1089⟩,
      ⟨1, 2, extendPacket7 0xba1⟩,
      ⟨1, 3, extendPacket7 0x19aa⟩,
      ⟨1, 4, extendPacket7 0x923⟩,
      ⟨1, 5, extendPacket7 0x282⟩,
      ⟨1, 6, extendPacket7 0x4120⟩,
      ⟨2, 3, extendPacket7 0x7aa⟩,
      ⟨2, 4, extendPacket7 0x15a1⟩,
      ⟨2, 5, extendPacket7 0x15a1⟩,
      ⟨2, 6, extendPacket7 0x4120⟩,
      ⟨3, 5, extendPacket7 0x282⟩,
      ⟨4, 6, extendPacket7 0x4120⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x29, extendPacket7 0x19, extendPacket7 0x2a80⟩,
      ⟨extendPacket7 0x2f, extendPacket7 0x2f, extendPacket7 0x208a⟩,
      ⟨extendPacket7 0x6, extendPacket7 0x36, extendPacket7 0xa0a⟩], [
      ⟨0, 1, extendPacket7 0x2802⟩,
      ⟨0, 2, extendPacket7 0x31a8⟩,
      ⟨0, 3, extendPacket7 0x1b28⟩,
      ⟨0, 4, extendPacket7 0x31a8⟩,
      ⟨0, 5, extendPacket7 0x2802⟩,
      ⟨1, 2, extendPacket7 0xba1⟩,
      ⟨1, 3, extendPacket7 0x282⟩,
      ⟨1, 4, extendPacket7 0x282⟩,
      ⟨2, 3, extendPacket7 0x1089⟩,
      ⟨2, 4, extendPacket7 0x1089⟩,
      ⟨3, 4, extendPacket7 0x282⟩,
      ⟨3, 5, extendPacket7 0x282⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0xd, extendPacket7 0x5d, extendPacket7 0x40a1⟩,
      ⟨extendPacket7 0x22, extendPacket7 0x72, extendPacket7 0x4422⟩,
      ⟨extendPacket7 0x1b, extendPacket7 0x7b, extendPacket7 0x483⟩], [
      ⟨0, 1, extendPacket7 0x120b⟩,
      ⟨0, 2, extendPacket7 0x15a1⟩,
      ⟨0, 3, extendPacket7 0x1b28⟩,
      ⟨0, 5, extendPacket7 0x923⟩,
      ⟨0, 6, extendPacket7 0x4120⟩,
      ⟨1, 3, extendPacket7 0x19aa⟩,
      ⟨1, 5, extendPacket7 0xba1⟩,
      ⟨1, 6, extendPacket7 0x4120⟩,
      ⟨2, 3, extendPacket7 0x15a1⟩,
      ⟨2, 6, extendPacket7 0x4120⟩,
      ⟨3, 5, extendPacket7 0x282⟩,
      ⟨3, 6, extendPacket7 0x4120⟩,
      ⟨5, 6, extendPacket7 0x4120⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x4, extendPacket7 0x64, extendPacket7 0x7800⟩,
      ⟨extendPacket7 0xc0, extendPacket7 0x80, extendPacket7 0x2d00⟩,
      ⟨extendPacket7 0x31, extendPacket7 0x81, extendPacket7 0x5500⟩], [
      ⟨0, 2, extendPacket7 0x31d0⟩,
      ⟨0, 5, extendPacket7 0x2802⟩,
      ⟨0, 6, extendPacket7 0x695a⟩,
      ⟨0, 7, extendPacket7 0x2d2a⟩,
      ⟨2, 5, extendPacket7 0x15a1⟩,
      ⟨2, 6, extendPacket7 0x5481⟩,
      ⟨2, 7, extendPacket7 0x1c82⟩,
      ⟨5, 6, extendPacket7 0x4408⟩,
      ⟨6, 7, extendPacket7 0x4408⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x4c, extendPacket7 0xc, extendPacket7 0x4c8⟩,
      ⟨extendPacket7 0xf, extendPacket7 0xf, extendPacket7 0x4c8⟩], [
      ⟨0, 2, extendPacket7 0x1cfa⟩,
      ⟨0, 3, extendPacket7 0x19aa⟩,
      ⟨1, 2, extendPacket7 0x1e78⟩,
      ⟨1, 3, extendPacket7 0x1089⟩,
      ⟨2, 3, extendPacket7 0x1273⟩,
      ⟨3, 6, extendPacket7 0x95b⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x16, extendPacket7 0x26, extendPacket7 0x618⟩,
      ⟨extendPacket7 0x6c, extendPacket7 0x2c, extendPacket7 0x618⟩], [
      ⟨1, 2, extendPacket7 0x15d9⟩,
      ⟨1, 3, extendPacket7 0x1b28⟩,
      ⟨1, 5, extendPacket7 0x78⟩,
      ⟨2, 3, extendPacket7 0x528⟩,
      ⟨3, 5, extendPacket7 0x78⟩,
      ⟨3, 6, extendPacket7 0x95b⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x12, extendPacket7 0x42, extendPacket7 0x4422⟩,
      ⟨extendPacket7 0x2b, extendPacket7 0x4b, extendPacket7 0x4422⟩], [
      ⟨0, 1, extendPacket7 0x282⟩,
      ⟨0, 2, extendPacket7 0x1c82⟩,
      ⟨0, 3, extendPacket7 0x1b28⟩,
      ⟨0, 6, extendPacket7 0x4120⟩,
      ⟨1, 2, extendPacket7 0xba1⟩,
      ⟨1, 3, extendPacket7 0x923⟩,
      ⟨2, 3, extendPacket7 0x1723⟩,
      ⟨3, 6, extendPacket7 0x4120⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_855
