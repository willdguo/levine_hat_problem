import Levine.ChartWalshData.SignedPivot4_195Parts.Part048

namespace Levine.ChartWalshPrice.SignedPivot4_195

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket8 := widen 8 0 0

def packet8 : Section.Packet :=
  ⟨0, masks 8 0 [], 8, ![
    ⟨extendPacket8 0xb1, extendPacket8 0x1101⟩,
    ⟨extendPacket8 0x52, extendPacket8 0x6702⟩,
    ⟨extendPacket8 0x64, extendPacket8 0x7908⟩,
    ⟨extendPacket8 0x8, extendPacket8 0x7f80⟩,
    ⟨extendPacket8 0x10, extendPacket8 0x4⟩,
    ⟨extendPacket8 0x20, extendPacket8 0x10⟩,
    ⟨extendPacket8 0xc0, extendPacket8 0x4520⟩,
    ⟨extendPacket8 0x80, extendPacket8 0x4440⟩], [
    ⟨16, [
      ⟨extendPacket8 0x6, extendPacket8 0x36, extendPacket8 0x140a⟩,
      ⟨extendPacket8 0x92, extendPacket8 0x42, extendPacket8 0x2222⟩,
      ⟨extendPacket8 0x23, extendPacket8 0x43, extendPacket8 0x3003⟩,
      ⟨extendPacket8 0x3b, extendPacket8 0x5b, extendPacket8 0x483⟩,
      ⟨extendPacket8 0xd, extendPacket8 0x5d, extendPacket8 0x2a8⟩], [
      ⟨0, 1, extendPacket8 0x15c0⟩,
      ⟨0, 2, extendPacket8 0x31a8⟩,
      ⟨0, 3, extendPacket8 0x329⟩,
      ⟨0, 4, extendPacket8 0x1089⟩,
      ⟨0, 5, extendPacket8 0x1122⟩,
      ⟨0, 6, extendPacket8 0x1122⟩,
      ⟨1, 2, extendPacket8 0x120b⟩,
      ⟨1, 3, extendPacket8 0x7cb⟩,
      ⟨1, 4, extendPacket8 0x329⟩,
      ⟨1, 5, extendPacket8 0x4e2⟩,
      ⟨1, 6, extendPacket8 0x26ea⟩,
      ⟨2, 3, extendPacket8 0x1ab⟩,
      ⟨2, 5, extendPacket8 0x1ab⟩,
      ⟨2, 6, extendPacket8 0x2468⟩,
      ⟨3, 6, extendPacket8 0x329⟩,
      ⟨4, 6, extendPacket8 0x1ab⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x15, extendPacket8 0x45, extendPacket8 0x2409⟩,
      ⟨extendPacket8 0x33, extendPacket8 0x53, extendPacket8 0x3003⟩,
      ⟨extendPacket8 0xb, extendPacket8 0x6b, extendPacket8 0x483⟩,
      ⟨extendPacket8 0x3d, extendPacket8 0x6d, extendPacket8 0x1089⟩], [
      ⟨0, 2, extendPacket8 0x1122⟩,
      ⟨0, 3, extendPacket8 0x1122⟩,
      ⟨0, 4, extendPacket8 0x1089⟩,
      ⟨0, 5, extendPacket8 0x1122⟩,
      ⟨1, 2, extendPacket8 0x34e1⟩,
      ⟨1, 3, extendPacket8 0x4e2⟩,
      ⟨1, 4, extendPacket8 0x208a⟩,
      ⟨1, 5, extendPacket8 0x4e2⟩,
      ⟨2, 3, extendPacket8 0x1ab⟩,
      ⟨2, 5, extendPacket8 0x1ab⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x82, extendPacket8 0x52, extendPacket8 0x2222⟩,
      ⟨extendPacket8 0x5, extendPacket8 0x55, extendPacket8 0x2409⟩,
      ⟨extendPacket8 0x1b, extendPacket8 0x7b, extendPacket8 0x483⟩,
      ⟨extendPacket8 0x2d, extendPacket8 0x7d, extendPacket8 0x2a8⟩], [
      ⟨0, 1, extendPacket8 0x146b⟩,
      ⟨0, 2, extendPacket8 0x2121⟩,
      ⟨0, 3, extendPacket8 0x329⟩,
      ⟨0, 5, extendPacket8 0x1ab⟩,
      ⟨0, 6, extendPacket8 0x4e2⟩,
      ⟨1, 2, extendPacket8 0x3281⟩,
      ⟨1, 3, extendPacket8 0x7cb⟩,
      ⟨1, 5, extendPacket8 0x7cb⟩,
      ⟨1, 6, extendPacket8 0x329⟩,
      ⟨2, 3, extendPacket8 0x1ab⟩,
      ⟨2, 5, extendPacket8 0x1ab⟩,
      ⟨2, 6, extendPacket8 0x4e2⟩,
      ⟨3, 6, extendPacket8 0x329⟩,
      ⟨5, 6, extendPacket8 0x1ab⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x36, extendPacket8 0x6, extendPacket8 0xa0a⟩,
      ⟨extendPacket8 0x8, extendPacket8 0x8, extendPacket8 0x2a80⟩,
      ⟨extendPacket8 0x3e, extendPacket8 0xe, extendPacket8 0x208a⟩], [
      ⟨1, 2, extendPacket8 0x2a80⟩,
      ⟨1, 3, extendPacket8 0x282⟩,
      ⟨2, 3, extendPacket8 0x888⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x26, extendPacket8 0x16, extendPacket8 0xa0a⟩,
      ⟨extendPacket8 0x28, extendPacket8 0x28, extendPacket8 0x2a80⟩,
      ⟨extendPacket8 0x1e, extendPacket8 0x2e, extendPacket8 0x208a⟩], [
      ⟨1, 2, extendPacket8 0x2a80⟩,
      ⟨1, 3, extendPacket8 0x282⟩,
      ⟨1, 4, extendPacket8 0x282⟩,
      ⟨1, 5, extendPacket8 0x282⟩,
      ⟨2, 3, extendPacket8 0x888⟩,
      ⟨2, 4, extendPacket8 0x888⟩,
      ⟨2, 5, extendPacket8 0x888⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x16, extendPacket8 0x26, extendPacket8 0x140a⟩,
      ⟨extendPacket8 0x2b, extendPacket8 0x4b, extendPacket8 0x483⟩,
      ⟨extendPacket8 0x1d, extendPacket8 0x4d, extendPacket8 0x1089⟩], [
      ⟨0, 1, extendPacket8 0x1ab⟩,
      ⟨0, 2, extendPacket8 0x1ab⟩,
      ⟨0, 3, extendPacket8 0x1122⟩,
      ⟨0, 5, extendPacket8 0x1122⟩,
      ⟨0, 6, extendPacket8 0x15c0⟩,
      ⟨1, 2, extendPacket8 0x146b⟩,
      ⟨1, 3, extendPacket8 0x4e2⟩,
      ⟨1, 5, extendPacket8 0x4e2⟩,
      ⟨1, 6, extendPacket8 0x25c3⟩,
      ⟨2, 3, extendPacket8 0x1ab⟩,
      ⟨2, 5, extendPacket8 0x1ab⟩,
      ⟨2, 6, extendPacket8 0x208a⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x18, extendPacket8 0x18, extendPacket8 0x6180⟩,
      ⟨extendPacket8 0x2e, extendPacket8 0x1e, extendPacket8 0x6180⟩], [
      ⟨1, 2, extendPacket8 0x6bc1⟩,
      ⟨1, 3, extendPacket8 0x888⟩,
      ⟨2, 3, extendPacket8 0x282⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x38, extendPacket8 0x38, extendPacket8 0x6180⟩,
      ⟨extendPacket8 0xe, extendPacket8 0x3e, extendPacket8 0x6180⟩], [
      ⟨1, 2, extendPacket8 0x6bc1⟩,
      ⟨1, 3, extendPacket8 0x888⟩,
      ⟨2, 3, extendPacket8 0x282⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_195
