import Levine.ChartWalshData.SignedPivot4_797Parts.Part032

namespace Levine.ChartWalshPrice.SignedPivot4_797

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 8 1 0

def packet4 : Section.Packet :=
  ⟨1, masks 8 1 [0x640064, 0xdb00bb], 6, ![
    ⟨extendPacket4 0x110011, extendPacket4 0x55515551⟩,
    ⟨extendPacket4 0xf200f2, extendPacket4 0x23022302⟩,
    ⟨extendPacket4 0x900090, extendPacket4 0x44044404⟩,
    ⟨extendPacket4 0xc40044, extendPacket4 0x3d487948⟩,
    ⟨extendPacket4 0xe000e0, extendPacket4 0x45604560⟩,
    ⟨extendPacket4 0x880088, extendPacket4 0x3b803b80⟩], [
    ⟨16, [
      ⟨extendPacket4 0x810011, extendPacket4 0x50001, extendPacket4 0x554411⟩,
      ⟨extendPacket4 0x240081, extendPacket4 0x180005, extendPacket4 0x28280055⟩,
      ⟨extendPacket4 0x880026, extendPacket4 0x20000e, extendPacket4 0x2a800606⟩,
      ⟨extendPacket4 0x4c0012, extendPacket4 0x280012, extendPacket4 0x4c84242⟩,
      ⟨extendPacket4 0x8b0011, extendPacket4 0x330001, extendPacket4 0x330000⟩,
      ⟨extendPacket4 0x1b0011, extendPacket4 0x370001, extendPacket4 0x4830000⟩,
      ⟨extendPacket4 0x2d0011, extendPacket4 0x3d0001, extendPacket4 0x2850000⟩], [
      ⟨0, 1, extendPacket4 0x77c4044⟩,
      ⟨0, 2, extendPacket4 0x11045d⟩,
      ⟨0, 3, extendPacket4 0x45a30000⟩,
      ⟨0, 4, extendPacket4 0x10f14044⟩,
      ⟨0, 5, extendPacket4 0x4550000⟩,
      ⟨1, 2, extendPacket4 0x28206a7⟩,
      ⟨1, 3, extendPacket4 0x2a800282⟩,
      ⟨1, 4, extendPacket4 0x22610282⟩,
      ⟨1, 5, extendPacket4 0x29a90000⟩,
      ⟨2, 3, extendPacket4 0x40250425⟩,
      ⟨2, 4, extendPacket4 0x4440000⟩,
      ⟨2, 5, extendPacket4 0x42d0000⟩,
      ⟨3, 4, extendPacket4 0x18680000⟩,
      ⟨3, 5, extendPacket4 0x94a0000⟩,
      ⟨4, 5, extendPacket4 0x690000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x110025, extendPacket4 0x1001d, extendPacket4 0x44112805⟩,
      ⟨extendPacket4 0x120088, extendPacket4 0x120020, extendPacket4 0x44222a80⟩,
      ⟨extendPacket4 0x30009, extendPacket4 0x130025, extendPacket4 0x330285⟩], [
      ⟨0, 1, extendPacket4 0x45db2148⟩,
      ⟨0, 2, extendPacket4 0x45ca⟩,
      ⟨0, 3, extendPacket4 0x48a5⟩,
      ⟨0, 4, extendPacket4 0x553b1507⟩,
      ⟨0, 5, extendPacket4 0x6a7⟩,
      ⟨1, 2, extendPacket4 0x2208⟩,
      ⟨1, 3, extendPacket4 0x2121⟩,
      ⟨1, 4, extendPacket4 0x21482148⟩,
      ⟨1, 5, extendPacket4 0x2121⟩,
      ⟨2, 3, extendPacket4 0x48a5⟩,
      ⟨2, 4, extendPacket4 0x44c⟩,
      ⟨2, 5, extendPacket4 0x58e⟩,
      ⟨3, 4, extendPacket4 0x30031801⟩,
      ⟨3, 5, extendPacket4 0x923⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x270003, extendPacket4 0xb0013, extendPacket4 0x3032222⟩,
      ⟨extendPacket4 0x90082, extendPacket4 0x250016, extendPacket4 0x2852222⟩,
      ⟨extendPacket4 0x2e0003, extendPacket4 0x2e0013, extendPacket4 0x1860000⟩], [
      ⟨0, 1, extendPacket4 0x27e70282⟩,
      ⟨0, 2, extendPacket4 0x5ef01c2⟩,
      ⟨0, 3, extendPacket4 0x24a724c6⟩,
      ⟨0, 4, extendPacket4 0x10e0⟩,
      ⟨0, 5, extendPacket4 0x2eb0000⟩,
      ⟨1, 2, extendPacket4 0x6af23a3⟩,
      ⟨1, 3, extendPacket4 0x3400000⟩,
      ⟨1, 5, extendPacket4 0x2820000⟩,
      ⟨2, 3, extendPacket4 0x4440000⟩,
      ⟨2, 4, extendPacket4 0x69⟩,
      ⟨3, 4, extendPacket4 0x14c5⟩,
      ⟨3, 5, extendPacket4 0x1c20000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x820018, extendPacket4 0x160024, extendPacket4 0x661980⟩,
      ⟨extendPacket4 0xa000a, extendPacket4 0x360036, extendPacket4 0x661980⟩], [
      ⟨0, 1, extendPacket4 0x34013a0⟩,
      ⟨0, 5, extendPacket4 0x7040340⟩,
      ⟨1, 3, extendPacket4 0x8e10000⟩,
      ⟨1, 5, extendPacket4 0x9230888⟩,
      ⟨2, 5, extendPacket4 0x42d0000⟩,
      ⟨3, 4, extendPacket4 0x1801⟩,
      ⟨4, 5, extendPacket4 0x6901c2⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_797
