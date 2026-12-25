import Levine.ChartWalshData.SignedPivot4_195Parts.Part044

namespace Levine.ChartWalshPrice.SignedPivot4_195

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket7 := widen 8 0 0

def packet7 : Section.Packet :=
  ⟨0, masks 8 0 [0xb8], 7, ![
    ⟨extendPacket7 0xb9, extendPacket7 0x6e81⟩,
    ⟨extendPacket7 0x5a, extendPacket7 0x1882⟩,
    ⟨extendPacket7 0x6c, extendPacket7 0x688⟩,
    ⟨extendPacket7 0x18, extendPacket7 0x7f84⟩,
    ⟨extendPacket7 0x28, extendPacket7 0x7f90⟩,
    ⟨extendPacket7 0xc8, extendPacket7 0x3aa0⟩,
    ⟨extendPacket7 0x88, extendPacket7 0x3bc0⟩], [
    ⟨16, [
      ⟨extendPacket7 0x91, extendPacket7 0x11, extendPacket7 0x1111⟩,
      ⟨extendPacket7 0x92, extendPacket7 0x22, extendPacket7 0x2222⟩,
      ⟨extendPacket7 0x33, extendPacket7 0x2b, extendPacket7 0x3003⟩,
      ⟨extendPacket7 0x5, extendPacket7 0x2d, extendPacket7 0x505⟩,
      ⟨extendPacket7 0x1b, extendPacket7 0x3b, extendPacket7 0x4b0⟩,
      ⟨extendPacket7 0x2d, extendPacket7 0x3d, extendPacket7 0x285⟩], [
      ⟨0, 1, extendPacket7 0x146b⟩,
      ⟨0, 2, extendPacket7 0x660⟩,
      ⟨0, 3, extendPacket7 0x3281⟩,
      ⟨0, 4, extendPacket7 0x660⟩,
      ⟨0, 5, extendPacket7 0xff⟩,
      ⟨1, 2, extendPacket7 0xaf5⟩,
      ⟨1, 3, extendPacket7 0x1122⟩,
      ⟨1, 4, extendPacket7 0x11dd⟩,
      ⟨1, 5, extendPacket7 0x1089⟩,
      ⟨2, 3, extendPacket7 0x923⟩,
      ⟨3, 4, extendPacket7 0x154⟩,
      ⟨3, 5, extendPacket7 0x1ab⟩,
      ⟨4, 5, extendPacket7 0xff⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x3, extendPacket7 0x33, extendPacket7 0x303⟩,
      ⟨extendPacket7 0x31, extendPacket7 0x41, extendPacket7 0x4141⟩,
      ⟨extendPacket7 0x90, extendPacket7 0x48, extendPacket7 0x4444⟩,
      ⟨extendPacket7 0x29, extendPacket7 0x49, extendPacket7 0x285⟩,
      ⟨extendPacket7 0x1f, extendPacket7 0x4f, extendPacket7 0x483⟩], [
      ⟨0, 1, extendPacket7 0x1494⟩,
      ⟨0, 2, extendPacket7 0xc95⟩,
      ⟨0, 3, extendPacket7 0x521e⟩,
      ⟨0, 4, extendPacket7 0x329⟩,
      ⟨0, 5, extendPacket7 0x69f⟩,
      ⟨0, 6, extendPacket7 0x7cb⟩,
      ⟨1, 2, extendPacket7 0x877⟩,
      ⟨1, 3, extendPacket7 0x1ab⟩,
      ⟨1, 4, extendPacket7 0x1ab⟩,
      ⟨1, 5, extendPacket7 0x282⟩,
      ⟨1, 6, extendPacket7 0x1ab⟩,
      ⟨3, 4, extendPacket7 0x1ab⟩,
      ⟨3, 5, extendPacket7 0x549⟩,
      ⟨3, 6, extendPacket7 0x549⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x36, extendPacket7 0x6, extendPacket7 0xa0a⟩,
      ⟨extendPacket7 0x28, extendPacket7 0x10, extendPacket7 0x2a80⟩,
      ⟨extendPacket7 0x1e, extendPacket7 0x16, extendPacket7 0x208a⟩], [
      ⟨0, 1, extendPacket7 0x2a80⟩,
      ⟨0, 2, extendPacket7 0x2a80⟩,
      ⟨0, 4, extendPacket7 0xa0a⟩,
      ⟨1, 2, extendPacket7 0xaf5⟩,
      ⟨1, 3, extendPacket7 0x329⟩,
      ⟨1, 4, extendPacket7 0x1ab⟩,
      ⟨2, 3, extendPacket7 0x923⟩,
      ⟨2, 4, extendPacket7 0x1ab⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x6, extendPacket7 0x1e, extendPacket7 0x140a⟩,
      ⟨extendPacket7 0x2b, extendPacket7 0x23, extendPacket7 0x483⟩,
      ⟨extendPacket7 0x1d, extendPacket7 0x25, extendPacket7 0x1089⟩], [
      ⟨0, 1, extendPacket7 0x120b⟩,
      ⟨0, 2, extendPacket7 0x41d⟩,
      ⟨0, 3, extendPacket7 0x4e2⟩,
      ⟨0, 4, extendPacket7 0x4e2⟩,
      ⟨1, 2, extendPacket7 0xff⟩,
      ⟨1, 3, extendPacket7 0x1122⟩,
      ⟨1, 4, extendPacket7 0x1122⟩,
      ⟨1, 5, extendPacket7 0x120b⟩,
      ⟨2, 3, extendPacket7 0x1ab⟩,
      ⟨2, 4, extendPacket7 0x1ab⟩,
      ⟨2, 5, extendPacket7 0x41d⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x18, extendPacket7 0x8, extendPacket7 0x6180⟩,
      ⟨extendPacket7 0x2e, extendPacket7 0xe, extendPacket7 0x6180⟩], [
      ⟨0, 1, extendPacket7 0x6060⟩,
      ⟨0, 2, extendPacket7 0x6060⟩,
      ⟨1, 2, extendPacket7 0xaf5⟩,
      ⟨1, 3, extendPacket7 0x329⟩,
      ⟨2, 3, extendPacket7 0x923⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_195
