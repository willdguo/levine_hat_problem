import Levine.ChartWalshData.SignedPivot4_303Parts.Part056

namespace Levine.ChartWalshPrice.SignedPivot4_303

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket10 := widen 8 0 0

def packet10 : Section.Packet :=
  ⟨0, masks 8 0 [], 8, ![
    ⟨extendPacket10 0x31, extendPacket10 0x5541⟩,
    ⟨extendPacket10 0x92, extendPacket10 0x7502⟩,
    ⟨extendPacket10 0x64, extendPacket10 0x7d08⟩,
    ⟨extendPacket10 0xc8, extendPacket10 0x6980⟩,
    ⟨extendPacket10 0x10, extendPacket10 0x4⟩,
    ⟨extendPacket10 0x20, extendPacket10 0x10⟩,
    ⟨extendPacket10 0x40, extendPacket10 0x560⟩,
    ⟨extendPacket10 0xc0, extendPacket10 0x1600⟩], [
    ⟨16, [
      ⟨extendPacket10 0x31, extendPacket10 0x1, extendPacket10 0x5500⟩,
      ⟨extendPacket10 0x3e, extendPacket10 0xe, extendPacket10 0x208a⟩,
      ⟨extendPacket10 0xf, extendPacket10 0xf, extendPacket10 0x483⟩,
      ⟨extendPacket10 0x24, extendPacket10 0x44, extendPacket10 0x5028⟩,
      ⟨extendPacket10 0x15, extendPacket10 0x45, extendPacket10 0x2121⟩], [
      ⟨0, 1, extendPacket10 0x276b⟩,
      ⟨0, 2, extendPacket10 0x5c42⟩,
      ⟨0, 3, extendPacket10 0xea3⟩,
      ⟨0, 6, extendPacket10 0x532b⟩,
      ⟨1, 2, extendPacket10 0x888⟩,
      ⟨1, 3, extendPacket10 0x2e29⟩,
      ⟨1, 6, extendPacket10 0x2140⟩,
      ⟨2, 3, extendPacket10 0x62b⟩,
      ⟨2, 6, extendPacket10 0x1ca⟩]⟩,
    ⟨16, [
      ⟨extendPacket10 0xc8, extendPacket10 0x8, extendPacket10 0x6180⟩,
      ⟨extendPacket10 0x2e, extendPacket10 0x1e, extendPacket10 0x208a⟩,
      ⟨extendPacket10 0x2f, extendPacket10 0x2f, extendPacket10 0x4b⟩,
      ⟨extendPacket10 0xa, extendPacket10 0x5a, extendPacket10 0x1e0⟩,
      ⟨extendPacket10 0x3b, extendPacket10 0x5b, extendPacket10 0x40a1⟩], [
      ⟨0, 1, extendPacket10 0x40ea⟩,
      ⟨0, 2, extendPacket10 0x8e9⟩,
      ⟨0, 3, extendPacket10 0x888⟩,
      ⟨0, 4, extendPacket10 0x4141⟩,
      ⟨0, 5, extendPacket10 0x61⟩,
      ⟨0, 6, extendPacket10 0x52e1⟩,
      ⟨1, 2, extendPacket10 0x2121⟩,
      ⟨1, 3, extendPacket10 0x780⟩,
      ⟨1, 4, extendPacket10 0x208a⟩,
      ⟨1, 5, extendPacket10 0x1ab⟩,
      ⟨1, 6, extendPacket10 0x13c1⟩,
      ⟨2, 3, extendPacket10 0x780⟩,
      ⟨2, 4, extendPacket10 0x1ab⟩,
      ⟨2, 5, extendPacket10 0x1ab⟩,
      ⟨3, 4, extendPacket10 0x1ab⟩]⟩,
    ⟨16, [
      ⟨extendPacket10 0x21, extendPacket10 0x11, extendPacket10 0x5500⟩,
      ⟨extendPacket10 0x1f, extendPacket10 0x1f, extendPacket10 0x483⟩,
      ⟨extendPacket10 0x1a, extendPacket10 0x4a, extendPacket10 0x1122⟩,
      ⟨extendPacket10 0x2b, extendPacket10 0x4b, extendPacket10 0x40a1⟩], [
      ⟨0, 1, extendPacket10 0x54ca⟩,
      ⟨0, 2, extendPacket10 0xea3⟩,
      ⟨0, 3, extendPacket10 0x5c42⟩,
      ⟨0, 4, extendPacket10 0x532b⟩,
      ⟨0, 6, extendPacket10 0x532b⟩,
      ⟨1, 2, extendPacket10 0x923⟩,
      ⟨1, 3, extendPacket10 0xf08⟩,
      ⟨1, 4, extendPacket10 0x1ab⟩,
      ⟨1, 6, extendPacket10 0x1ca⟩,
      ⟨2, 3, extendPacket10 0x780⟩,
      ⟨3, 4, extendPacket10 0x1ab⟩,
      ⟨3, 6, extendPacket10 0x1ca⟩]⟩,
    ⟨16, [
      ⟨extendPacket10 0x1e, extendPacket10 0x2e, extendPacket10 0x6180⟩,
      ⟨extendPacket10 0x3f, extendPacket10 0x3f, extendPacket10 0x4c8⟩,
      ⟨extendPacket10 0x14, extendPacket10 0x74, extendPacket10 0x6060⟩,
      ⟨extendPacket10 0x25, extendPacket10 0x75, extendPacket10 0x528⟩], [
      ⟨0, 1, extendPacket10 0x46a0⟩,
      ⟨0, 2, extendPacket10 0x942⟩,
      ⟨0, 3, extendPacket10 0x4fe2⟩,
      ⟨0, 4, extendPacket10 0x4120⟩,
      ⟨0, 6, extendPacket10 0x476a⟩,
      ⟨1, 2, extendPacket10 0x888⟩,
      ⟨1, 3, extendPacket10 0x2e29⟩,
      ⟨1, 4, extendPacket10 0x2121⟩,
      ⟨1, 6, extendPacket10 0x2140⟩,
      ⟨2, 3, extendPacket10 0x62b⟩,
      ⟨2, 6, extendPacket10 0x1ca⟩,
      ⟨3, 4, extendPacket10 0x1ab⟩]⟩,
    ⟨16, [
      ⟨extendPacket10 0x11, extendPacket10 0x21, extendPacket10 0x5500⟩,
      ⟨extendPacket10 0x34, extendPacket10 0x54, extendPacket10 0x5028⟩,
      ⟨extendPacket10 0x5, extendPacket10 0x55, extendPacket10 0x528⟩], [
      ⟨0, 1, extendPacket10 0x2140⟩,
      ⟨0, 2, extendPacket10 0x758a⟩,
      ⟨0, 4, extendPacket10 0x5500⟩,
      ⟨0, 5, extendPacket10 0x5500⟩,
      ⟨0, 6, extendPacket10 0x46a0⟩,
      ⟨1, 6, extendPacket10 0x13c1⟩]⟩,
    ⟨16, [
      ⟨extendPacket10 0x1, extendPacket10 0x31, extendPacket10 0x4141⟩,
      ⟨extendPacket10 0x4, extendPacket10 0x64, extendPacket10 0x6060⟩,
      ⟨extendPacket10 0x35, extendPacket10 0x65, extendPacket10 0x2121⟩], [
      ⟨0, 1, extendPacket10 0x2140⟩,
      ⟨0, 2, extendPacket10 0x4141⟩,
      ⟨0, 4, extendPacket10 0x4141⟩,
      ⟨0, 6, extendPacket10 0x52e1⟩,
      ⟨1, 6, extendPacket10 0x13c1⟩]⟩,
    ⟨16, [
      ⟨extendPacket10 0x3a, extendPacket10 0x6a, extendPacket10 0x8a2⟩,
      ⟨extendPacket10 0xb, extendPacket10 0x6b, extendPacket10 0x8a2⟩], [
      ⟨0, 1, extendPacket10 0x1ca⟩,
      ⟨0, 3, extendPacket10 0x888⟩,
      ⟨0, 6, extendPacket10 0x13a0⟩,
      ⟨1, 6, extendPacket10 0x13c1⟩]⟩,
    ⟨16, [
      ⟨extendPacket10 0x2a, extendPacket10 0x7a, extendPacket10 0x8a2⟩,
      ⟨extendPacket10 0x1b, extendPacket10 0x7b, extendPacket10 0x8a2⟩], [
      ⟨0, 1, extendPacket10 0x1ca⟩,
      ⟨0, 3, extendPacket10 0x888⟩,
      ⟨0, 6, extendPacket10 0x13a0⟩,
      ⟨1, 6, extendPacket10 0x13c1⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_303
