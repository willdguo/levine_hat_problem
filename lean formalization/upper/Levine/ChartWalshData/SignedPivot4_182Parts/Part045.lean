import Levine.ChartWalshData.SignedPivot4_182Parts.Part044

namespace Levine.ChartWalshPrice.SignedPivot4_182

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
    ⟨extendPacket7 0xb1, extendPacket7 0x7101⟩,
    ⟨extendPacket7 0x52, extendPacket7 0x6702⟩,
    ⟨extendPacket7 0x64, extendPacket7 0x7908⟩,
    ⟨extendPacket7 0x8, extendPacket7 0x7f80⟩,
    ⟨extendPacket7 0x10, extendPacket7 0x4⟩,
    ⟨extendPacket7 0x20, extendPacket7 0x10⟩,
    ⟨extendPacket7 0xc0, extendPacket7 0x2520⟩,
    ⟨extendPacket7 0x80, extendPacket7 0x2440⟩], [
    ⟨16, [
      ⟨extendPacket7 0x23, extendPacket7 0x43, extendPacket7 0x2222⟩,
      ⟨extendPacket7 0x15, extendPacket7 0x45, extendPacket7 0x2409⟩,
      ⟨extendPacket7 0xd, extendPacket7 0x5d, extendPacket7 0x2a8⟩,
      ⟨extendPacket7 0xb, extendPacket7 0x6b, extendPacket7 0x483⟩], [
      ⟨0, 1, extendPacket7 0x31c9⟩,
      ⟨0, 2, extendPacket7 0x2863⟩,
      ⟨0, 3, extendPacket7 0x923⟩,
      ⟨0, 5, extendPacket7 0x1ab⟩,
      ⟨1, 2, extendPacket7 0x13a0⟩,
      ⟨1, 3, extendPacket7 0x7cb⟩,
      ⟨1, 4, extendPacket7 0x329⟩,
      ⟨1, 5, extendPacket7 0x4e2⟩,
      ⟨1, 6, extendPacket7 0x329⟩,
      ⟨2, 3, extendPacket7 0x1ab⟩,
      ⟨2, 4, extendPacket7 0x1ab⟩,
      ⟨2, 6, extendPacket7 0x4e2⟩,
      ⟨3, 4, extendPacket7 0x1ab⟩,
      ⟨3, 5, extendPacket7 0x1ab⟩,
      ⟨3, 6, extendPacket7 0x329⟩,
      ⟨4, 6, extendPacket7 0x1ab⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x33, extendPacket7 0x53, extendPacket7 0x1122⟩,
      ⟨extendPacket7 0x5, extendPacket7 0x55, extendPacket7 0x528⟩,
      ⟨extendPacket7 0x3d, extendPacket7 0x6d, extendPacket7 0x1089⟩,
      ⟨extendPacket7 0x1b, extendPacket7 0x7b, extendPacket7 0x483⟩], [
      ⟨0, 1, extendPacket7 0x16e9⟩,
      ⟨0, 2, extendPacket7 0x1801⟩,
      ⟨0, 3, extendPacket7 0x1b28⟩,
      ⟨0, 4, extendPacket7 0x1089⟩,
      ⟨0, 5, extendPacket7 0x1122⟩,
      ⟨0, 6, extendPacket7 0x45c2⟩,
      ⟨1, 3, extendPacket7 0x4e2⟩,
      ⟨1, 5, extendPacket7 0x4e2⟩,
      ⟨1, 6, extendPacket7 0x4120⟩,
      ⟨2, 3, extendPacket7 0x1ab⟩,
      ⟨2, 4, extendPacket7 0x1ab⟩,
      ⟨2, 5, extendPacket7 0x1ab⟩,
      ⟨2, 6, extendPacket7 0x4e2⟩,
      ⟨3, 4, extendPacket7 0x1ab⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x36, extendPacket7 0x6, extendPacket7 0xa0a⟩,
      ⟨extendPacket7 0x8, extendPacket7 0x8, extendPacket7 0x2a80⟩,
      ⟨extendPacket7 0x3e, extendPacket7 0xe, extendPacket7 0x208a⟩], [
      ⟨0, 1, extendPacket7 0x2140⟩,
      ⟨0, 2, extendPacket7 0x2140⟩,
      ⟨1, 2, extendPacket7 0xba1⟩,
      ⟨1, 3, extendPacket7 0x282⟩,
      ⟨2, 3, extendPacket7 0x888⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x26, extendPacket7 0x16, extendPacket7 0xa0a⟩,
      ⟨extendPacket7 0x28, extendPacket7 0x28, extendPacket7 0x2a80⟩,
      ⟨extendPacket7 0x1e, extendPacket7 0x2e, extendPacket7 0x208a⟩], [
      ⟨0, 1, extendPacket7 0x2140⟩,
      ⟨0, 2, extendPacket7 0x2140⟩,
      ⟨1, 2, extendPacket7 0xba1⟩,
      ⟨1, 3, extendPacket7 0x282⟩,
      ⟨1, 4, extendPacket7 0x282⟩,
      ⟨1, 5, extendPacket7 0x282⟩,
      ⟨2, 3, extendPacket7 0x888⟩,
      ⟨2, 4, extendPacket7 0x888⟩,
      ⟨2, 5, extendPacket7 0x888⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x8f, extendPacket7 0xf, extendPacket7 0x1089⟩,
      ⟨extendPacket7 0x16, extendPacket7 0x26, extendPacket7 0x140a⟩,
      ⟨extendPacket7 0x2b, extendPacket7 0x4b, extendPacket7 0x483⟩], [
      ⟨0, 1, extendPacket7 0x1122⟩,
      ⟨0, 2, extendPacket7 0x1ab⟩,
      ⟨0, 3, extendPacket7 0x1122⟩,
      ⟨0, 5, extendPacket7 0x1122⟩,
      ⟨0, 6, extendPacket7 0x549⟩,
      ⟨1, 2, extendPacket7 0x1ce3⟩,
      ⟨1, 3, extendPacket7 0xc6a⟩,
      ⟨1, 5, extendPacket7 0x4e2⟩,
      ⟨1, 6, extendPacket7 0x7cb⟩,
      ⟨2, 3, extendPacket7 0x1ab⟩,
      ⟨2, 5, extendPacket7 0x1ab⟩,
      ⟨3, 6, extendPacket7 0x282⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x6, extendPacket7 0x36, extendPacket7 0x140a⟩,
      ⟨extendPacket7 0x1d, extendPacket7 0x4d, extendPacket7 0x1089⟩,
      ⟨extendPacket7 0x3b, extendPacket7 0x5b, extendPacket7 0x483⟩], [
      ⟨0, 1, extendPacket7 0x146b⟩,
      ⟨0, 2, extendPacket7 0x1ab⟩,
      ⟨0, 3, extendPacket7 0x1122⟩,
      ⟨0, 4, extendPacket7 0x1089⟩,
      ⟨0, 5, extendPacket7 0x1122⟩,
      ⟨0, 6, extendPacket7 0x5002⟩,
      ⟨1, 2, extendPacket7 0x1ab⟩,
      ⟨1, 3, extendPacket7 0x4e2⟩,
      ⟨1, 5, extendPacket7 0x4e2⟩,
      ⟨1, 6, extendPacket7 0x45c2⟩,
      ⟨2, 3, extendPacket7 0x1ab⟩,
      ⟨2, 4, extendPacket7 0x1ab⟩,
      ⟨2, 5, extendPacket7 0x1ab⟩,
      ⟨2, 6, extendPacket7 0x549⟩,
      ⟨3, 4, extendPacket7 0x1ab⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x18, extendPacket7 0x18, extendPacket7 0x6180⟩,
      ⟨extendPacket7 0x2e, extendPacket7 0x1e, extendPacket7 0x6180⟩], [
      ⟨0, 1, extendPacket7 0x6060⟩,
      ⟨0, 2, extendPacket7 0x6060⟩,
      ⟨1, 2, extendPacket7 0xba1⟩,
      ⟨1, 3, extendPacket7 0x888⟩,
      ⟨2, 3, extendPacket7 0x282⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x38, extendPacket7 0x38, extendPacket7 0x6180⟩,
      ⟨extendPacket7 0xe, extendPacket7 0x3e, extendPacket7 0x6180⟩], [
      ⟨0, 1, extendPacket7 0x6060⟩,
      ⟨0, 2, extendPacket7 0x6060⟩,
      ⟨1, 2, extendPacket7 0xba1⟩,
      ⟨1, 3, extendPacket7 0x888⟩,
      ⟨2, 3, extendPacket7 0x282⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_182
