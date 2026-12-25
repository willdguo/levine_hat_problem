import Levine.ChartWalshData.SignedPivot4_279Parts.Part047

namespace Levine.ChartWalshPrice.SignedPivot4_279

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket8 := widen 8 0 0

def packet8 : Section.Packet :=
  ⟨0, masks 8 0 [0xb8], 7, ![
    ⟨extendPacket8 0x71, extendPacket8 0x5601⟩,
    ⟨extendPacket8 0x92, extendPacket8 0x2222⟩,
    ⟨extendPacket8 0xa4, extendPacket8 0x3c28⟩,
    ⟨extendPacket8 0xd0, extendPacket8 0x4704⟩,
    ⟨extendPacket8 0xe0, extendPacket8 0x4710⟩,
    ⟨extendPacket8 0x40, extendPacket8 0x340⟩,
    ⟨extendPacket8 0xc8, extendPacket8 0x3880⟩], [
    ⟨16, [
      ⟨extendPacket8 0x31, extendPacket8 0x21, extendPacket8 0x4141⟩,
      ⟨extendPacket8 0x7, extendPacket8 0x27, extendPacket8 0x348⟩,
      ⟨extendPacket8 0x90, extendPacket8 0x28, extendPacket8 0x4444⟩,
      ⟨extendPacket8 0x2, extendPacket8 0x2a, extendPacket8 0x66⟩,
      ⟨extendPacket8 0x1b, extendPacket8 0x5b, extendPacket8 0x483⟩,
      ⟨extendPacket8 0x2c, extendPacket8 0x64, extendPacket8 0x2a8⟩], [
      ⟨0, 1, extendPacket8 0x257⟩,
      ⟨0, 2, extendPacket8 0x12de⟩,
      ⟨0, 3, extendPacket8 0x4141⟩,
      ⟨0, 4, extendPacket8 0x549⟩,
      ⟨0, 5, extendPacket8 0x41d⟩,
      ⟨0, 6, extendPacket8 0x16c3⟩,
      ⟨1, 2, extendPacket8 0xee8⟩,
      ⟨1, 3, extendPacket8 0x154⟩,
      ⟨1, 4, extendPacket8 0x2a⟩,
      ⟨1, 5, extendPacket8 0x2a⟩,
      ⟨1, 6, extendPacket8 0x8a2⟩,
      ⟨2, 3, extendPacket8 0x8a2⟩,
      ⟨2, 4, extendPacket8 0x8a2⟩,
      ⟨2, 5, extendPacket8 0x9f6⟩,
      ⟨2, 6, extendPacket8 0x1089⟩,
      ⟨3, 6, extendPacket8 0x888⟩,
      ⟨4, 6, extendPacket8 0x888⟩,
      ⟨5, 6, extendPacket8 0x888⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x92, extendPacket8 0x2, extendPacket8 0x2222⟩,
      ⟨extendPacket8 0x5, extendPacket8 0xd, extendPacket8 0x528⟩,
      ⟨extendPacket8 0x18, extendPacket8 0x48, extendPacket8 0x780⟩,
      ⟨extendPacket8 0x2e, extendPacket8 0x4e, extendPacket8 0x208a⟩], [
      ⟨0, 1, extendPacket8 0x660⟩,
      ⟨0, 2, extendPacket8 0x1c1c⟩,
      ⟨0, 3, extendPacket8 0x138a⟩,
      ⟨0, 6, extendPacket8 0x1c1c⟩,
      ⟨1, 2, extendPacket8 0x26ea⟩,
      ⟨1, 3, extendPacket8 0x208a⟩,
      ⟨1, 6, extendPacket8 0x208a⟩,
      ⟨2, 3, extendPacket8 0x13a0⟩,
      ⟨2, 6, extendPacket8 0x1089⟩,
      ⟨3, 6, extendPacket8 0x303⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x33, extendPacket8 0xb, extendPacket8 0x303⟩,
      ⟨extendPacket8 0x35, extendPacket8 0x15, extendPacket8 0x2409⟩,
      ⟨extendPacket8 0x28, extendPacket8 0x50, extendPacket8 0x780⟩,
      ⟨extendPacket8 0x1e, extendPacket8 0x56, extendPacket8 0x208a⟩], [
      ⟨0, 1, extendPacket8 0x2497⟩,
      ⟨0, 2, extendPacket8 0x1e4b⟩,
      ⟨0, 3, extendPacket8 0x1089⟩,
      ⟨0, 4, extendPacket8 0x303⟩,
      ⟨0, 6, extendPacket8 0x1c1c⟩,
      ⟨1, 2, extendPacket8 0x64a⟩,
      ⟨1, 3, extendPacket8 0x2a⟩,
      ⟨1, 4, extendPacket8 0x303⟩,
      ⟨1, 6, extendPacket8 0x208a⟩,
      ⟨2, 3, extendPacket8 0x10a3⟩,
      ⟨2, 6, extendPacket8 0x1089⟩,
      ⟨3, 4, extendPacket8 0x303⟩,
      ⟨3, 6, extendPacket8 0x303⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x91, extendPacket8 0x11, extendPacket8 0x1111⟩,
      ⟨extendPacket8 0x3, extendPacket8 0x13, extendPacket8 0x330⟩,
      ⟨extendPacket8 0x6, extendPacket8 0x1e, extendPacket8 0x120c⟩,
      ⟨extendPacket8 0x2d, extendPacket8 0x5d, extendPacket8 0x2d⟩], [
      ⟨0, 1, extendPacket8 0x1494⟩,
      ⟨0, 2, extendPacket8 0x1089⟩,
      ⟨0, 3, extendPacket8 0x257⟩,
      ⟨0, 6, extendPacket8 0x257⟩,
      ⟨1, 2, extendPacket8 0x27d⟩,
      ⟨1, 3, extendPacket8 0x41d⟩,
      ⟨1, 4, extendPacket8 0x154⟩,
      ⟨2, 3, extendPacket8 0x10a3⟩,
      ⟨2, 6, extendPacket8 0x2a⟩,
      ⟨3, 6, extendPacket8 0x257⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x36, extendPacket8 0x6, extendPacket8 0x140a⟩,
      ⟨extendPacket8 0x2b, extendPacket8 0x43, extendPacket8 0x483⟩,
      ⟨extendPacket8 0x1d, extendPacket8 0x45, extendPacket8 0x1089⟩], [
      ⟨0, 1, extendPacket8 0x10a3⟩,
      ⟨0, 2, extendPacket8 0x16e9⟩,
      ⟨0, 6, extendPacket8 0x64a⟩,
      ⟨1, 2, extendPacket8 0xadf⟩,
      ⟨1, 6, extendPacket8 0xadf⟩,
      ⟨2, 6, extendPacket8 0x1089⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_279
