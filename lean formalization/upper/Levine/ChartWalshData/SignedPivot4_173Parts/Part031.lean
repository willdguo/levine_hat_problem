import Levine.ChartWalshData.SignedPivot4_173Parts.Part030

namespace Levine.ChartWalshPrice.SignedPivot4_173

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 8 0 0

def packet4 : Section.Packet :=
  ⟨0, masks 8 0 [0x8e], 7, ![
    ⟨extendPacket4 0x31, extendPacket4 0x5541⟩,
    ⟨extendPacket4 0xd2, extendPacket4 0x6902⟩,
    ⟨extendPacket4 0xe4, extendPacket4 0x7708⟩,
    ⟨extendPacket4 0x10, extendPacket4 0x4⟩,
    ⟨extendPacket4 0x20, extendPacket4 0x10⟩,
    ⟨extendPacket4 0x40, extendPacket4 0x160⟩,
    ⟨extendPacket4 0x88, extendPacket4 0x7180⟩], [
    ⟨16, [
      ⟨extendPacket4 0x31, extendPacket4 0x1, extendPacket4 0x4141⟩,
      ⟨extendPacket4 0x6, extendPacket4 0x1e, extendPacket4 0x1e00⟩,
      ⟨extendPacket4 0x37, extendPacket4 0x1f, extendPacket4 0x303⟩,
      ⟨extendPacket4 0x88, extendPacket4 0x40, extendPacket4 0x6180⟩,
      ⟨extendPacket4 0xe9, extendPacket4 0x69, extendPacket4 0x2121⟩,
      ⟨extendPacket4 0xa, extendPacket4 0x6a, extendPacket4 0x1860⟩,
      ⟨extendPacket4 0x3b, extendPacket4 0x6b, extendPacket4 0x483⟩], [
      ⟨0, 1, extendPacket4 0x31a8⟩,
      ⟨0, 2, extendPacket4 0x1723⟩,
      ⟨0, 3, extendPacket4 0x61⟩,
      ⟨0, 4, extendPacket4 0x152b⟩,
      ⟨0, 5, extendPacket4 0x546a⟩,
      ⟨0, 6, extendPacket4 0x55a0⟩,
      ⟨1, 2, extendPacket4 0x802⟩,
      ⟨1, 3, extendPacket4 0x2121⟩,
      ⟨1, 4, extendPacket4 0x802⟩,
      ⟨1, 5, extendPacket4 0x6862⟩,
      ⟨1, 6, extendPacket4 0x188b⟩,
      ⟨3, 6, extendPacket4 0x1ab⟩,
      ⟨5, 6, extendPacket4 0x1ca⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x11, extendPacket4 0x11, extendPacket4 0x1111⟩,
      ⟨extendPacket4 0x16, extendPacket4 0x16, extendPacket4 0x1212⟩,
      ⟨extendPacket4 0xe2, extendPacket4 0x1a, extendPacket4 0x2112⟩,
      ⟨extendPacket4 0xe5, extendPacket4 0x1d, extendPacket4 0x2211⟩], [
      ⟨0, 1, extendPacket4 0x31a8⟩,
      ⟨0, 2, extendPacket4 0x1281⟩,
      ⟨0, 3, extendPacket4 0x1ab⟩,
      ⟨1, 2, extendPacket4 0x2282⟩,
      ⟨1, 3, extendPacket4 0x1ab⟩,
      ⟨2, 3, extendPacket4 0x3a3⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x36, extendPacket4 0x6, extendPacket4 0x1e00⟩,
      ⟨extendPacket4 0x17, extendPacket4 0xf, extendPacket4 0x303⟩,
      ⟨extendPacket4 0x1a, extendPacket4 0x62, extendPacket4 0x1980⟩,
      ⟨extendPacket4 0x2b, extendPacket4 0x63, extendPacket4 0x483⟩], [
      ⟨0, 1, extendPacket4 0x2140⟩,
      ⟨0, 2, extendPacket4 0x1723⟩,
      ⟨0, 3, extendPacket4 0x1ab⟩,
      ⟨0, 5, extendPacket4 0x540b⟩,
      ⟨0, 6, extendPacket4 0x35a1⟩,
      ⟨1, 2, extendPacket4 0x802⟩,
      ⟨1, 3, extendPacket4 0x1ab⟩,
      ⟨1, 5, extendPacket4 0x4943⟩,
      ⟨1, 6, extendPacket4 0x802⟩,
      ⟨2, 3, extendPacket4 0x3a3⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x26, extendPacket4 0xe, extendPacket4 0x140a⟩,
      ⟨extendPacket4 0x27, extendPacket4 0x17, extendPacket4 0x303⟩,
      ⟨extendPacket4 0x2c, extendPacket4 0x64, extendPacket4 0x780⟩,
      ⟨extendPacket4 0x1d, extendPacket4 0x65, extendPacket4 0x1089⟩], [
      ⟨0, 1, extendPacket4 0x346b⟩,
      ⟨0, 2, extendPacket4 0x208⟩,
      ⟨0, 3, extendPacket4 0x1480⟩,
      ⟨0, 4, extendPacket4 0x1ab⟩,
      ⟨0, 5, extendPacket4 0x540b⟩,
      ⟨0, 6, extendPacket4 0x35a1⟩,
      ⟨1, 2, extendPacket4 0x208⟩,
      ⟨1, 3, extendPacket4 0x1ab⟩,
      ⟨1, 4, extendPacket4 0x1ab⟩,
      ⟨1, 5, extendPacket4 0x4141⟩,
      ⟨2, 3, extendPacket4 0x1ab⟩,
      ⟨2, 4, extendPacket4 0x3a3⟩,
      ⟨2, 5, extendPacket4 0x208⟩,
      ⟨2, 6, extendPacket4 0x208⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0xe3, extendPacket4 0x3, extendPacket4 0x3003⟩,
      ⟨extendPacket4 0xe4, extendPacket4 0x4, extendPacket4 0x3300⟩,
      ⟨extendPacket4 0x7, extendPacket4 0x7, extendPacket4 0x303⟩], [
      ⟨0, 1, extendPacket4 0x31a8⟩,
      ⟨0, 2, extendPacket4 0x1281⟩,
      ⟨1, 2, extendPacket4 0x2282⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x3c, extendPacket4 0x6c, extendPacket4 0x2a8⟩,
      ⟨extendPacket4 0xd, extendPacket4 0x6d, extendPacket4 0x2a8⟩], [
      ⟨0, 1, extendPacket4 0x2140⟩,
      ⟨0, 2, extendPacket4 0x208⟩,
      ⟨0, 5, extendPacket4 0x4120⟩,
      ⟨0, 6, extendPacket4 0x208a⟩,
      ⟨1, 5, extendPacket4 0x4141⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_173
