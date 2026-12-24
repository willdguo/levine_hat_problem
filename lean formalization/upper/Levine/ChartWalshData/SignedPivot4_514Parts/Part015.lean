import Levine.ChartWalshData.SignedPivot4_514Parts.Part014

namespace Levine.ChartWalshPrice.SignedPivot4_514

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet9_ok : packet9.valid 4 514 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 514 ledger0.rates packet9 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_514


namespace Levine.ChartWalshPrice.SignedPivot4_514

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block9 : Section.Block 4 514 := ⟨ledger0, packet9, ⟨packet9_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_514


namespace Levine.ChartWalshPrice.SignedPivot4_514

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid9 : Section.Scores.paid block9 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_514


namespace Levine.ChartWalshPrice.SignedPivot4_514

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket10 := widen 8 0 0

def packet10 : Section.Packet :=
  ⟨0, masks 8 0 [0x1d], 7, ![
    ⟨extendPacket10 0xba, extendPacket10 0x482⟩,
    ⟨extendPacket10 0x91, extendPacket10 0x4801⟩,
    ⟨extendPacket10 0x6c, extendPacket10 0x488⟩,
    ⟨extendPacket10 0x18, extendPacket10 0x7f84⟩,
    ⟨extendPacket10 0xc0, extendPacket10 0x1e10⟩,
    ⟨extendPacket10 0x40, extendPacket10 0x340⟩,
    ⟨extendPacket10 0xe0, extendPacket10 0x1e20⟩], [
    ⟨16, [
      ⟨extendPacket10 0x7, extendPacket10 0x27, extendPacket10 0x303⟩,
      ⟨extendPacket10 0x1f, extendPacket10 0x2f, extendPacket10 0x483⟩,
      ⟨extendPacket10 0x3a, extendPacket10 0x31, extendPacket10 0x10c2⟩,
      ⟨extendPacket10 0x11, extendPacket10 0x32, extendPacket10 0x1111⟩,
      ⟨extendPacket10 0x22, extendPacket10 0x39, extendPacket10 0x606⟩,
      ⟨extendPacket10 0x9, extendPacket10 0x3a, extendPacket10 0x55⟩], [
      ⟨0, 1, extendPacket10 0x4b0⟩,
      ⟨0, 2, extendPacket10 0x4b0⟩,
      ⟨0, 3, extendPacket10 0x1484⟩,
      ⟨0, 5, extendPacket10 0x5f4⟩,
      ⟨1, 3, extendPacket10 0x1304⟩,
      ⟨1, 5, extendPacket10 0x144⟩,
      ⟨2, 3, extendPacket10 0x330⟩,
      ⟨3, 4, extendPacket10 0x4b0⟩,
      ⟨3, 5, extendPacket10 0x2fa⟩,
      ⟨4, 5, extendPacket10 0x70e⟩]⟩,
    ⟨16, [
      ⟨extendPacket10 0xb1, extendPacket10 0x52, extendPacket10 0x4830⟩,
      ⟨extendPacket10 0xdd, extendPacket10 0x56, extendPacket10 0x891⟩,
      ⟨extendPacket10 0x2, extendPacket10 0x69, extendPacket10 0x2244⟩,
      ⟨extendPacket10 0x29, extendPacket10 0x6a, extendPacket10 0x285⟩,
      ⟨extendPacket10 0xc, extendPacket10 0x74, extendPacket10 0x78⟩,
      ⟨extendPacket10 0x14, extendPacket10 0x7c, extendPacket10 0x6018⟩], [
      ⟨0, 3, extendPacket10 0x2334⟩,
      ⟨0, 4, extendPacket10 0x6c4⟩,
      ⟨0, 5, extendPacket10 0x144⟩,
      ⟨0, 6, extendPacket10 0x6c4⟩,
      ⟨1, 2, extendPacket10 0x4005⟩,
      ⟨1, 3, extendPacket10 0x4005⟩,
      ⟨1, 4, extendPacket10 0x4005⟩,
      ⟨1, 5, extendPacket10 0x4005⟩,
      ⟨1, 6, extendPacket10 0x274⟩,
      ⟨2, 3, extendPacket10 0x29fb⟩,
      ⟨2, 4, extendPacket10 0x274⟩,
      ⟨2, 5, extendPacket10 0x144⟩,
      ⟨2, 6, extendPacket10 0x274⟩,
      ⟨3, 4, extendPacket10 0x657b⟩,
      ⟨3, 5, extendPacket10 0x2fa⟩,
      ⟨3, 6, extendPacket10 0x780⟩,
      ⟨4, 5, extendPacket10 0x144⟩,
      ⟨5, 6, extendPacket10 0x330⟩]⟩,
    ⟨16, [
      ⟨extendPacket10 0x2b, extendPacket10 0x3, extendPacket10 0x4c80⟩,
      ⟨extendPacket10 0x18, extendPacket10 0x8, extendPacket10 0x7f80⟩,
      ⟨extendPacket10 0x16, extendPacket10 0x15, extendPacket10 0x1212⟩,
      ⟨extendPacket10 0xd8, extendPacket10 0x18, extendPacket10 0x2094⟩,
      ⟨extendPacket10 0xe, extendPacket10 0x1d, extendPacket10 0x186⟩], [
      ⟨0, 1, extendPacket10 0x4c80⟩,
      ⟨0, 2, extendPacket10 0x4b0⟩,
      ⟨0, 3, extendPacket10 0x11fe⟩,
      ⟨0, 4, extendPacket10 0x274⟩,
      ⟨1, 3, extendPacket10 0x4830⟩,
      ⟨2, 3, extendPacket10 0x1304⟩,
      ⟨2, 4, extendPacket10 0x4b0⟩,
      ⟨3, 4, extendPacket10 0x37b0⟩]⟩,
    ⟨16, [
      ⟨extendPacket10 0xc0, extendPacket10 0x10, extendPacket10 0x1e00⟩,
      ⟨extendPacket10 0x3d, extendPacket10 0x16, extendPacket10 0x5280⟩,
      ⟨extendPacket10 0x25, extendPacket10 0x1e, extendPacket10 0x909⟩,
      ⟨extendPacket10 0xd1, extendPacket10 0x22, extendPacket10 0x4141⟩,
      ⟨extendPacket10 0x2c, extendPacket10 0x24, extendPacket10 0x4c8⟩], [
      ⟨0, 2, extendPacket10 0x4b0⟩,
      ⟨0, 3, extendPacket10 0x4b0⟩,
      ⟨1, 2, extendPacket10 0x408b⟩,
      ⟨1, 3, extendPacket10 0x1b31⟩,
      ⟨1, 4, extendPacket10 0x4005⟩,
      ⟨1, 5, extendPacket10 0x4141⟩,
      ⟨2, 3, extendPacket10 0x1afb⟩,
      ⟨2, 4, extendPacket10 0x8e⟩,
      ⟨2, 5, extendPacket10 0x1ca⟩,
      ⟨3, 4, extendPacket10 0x64a⟩,
      ⟨3, 5, extendPacket10 0x330⟩,
      ⟨4, 5, extendPacket10 0x70e⟩]⟩,
    ⟨16, [
      ⟨extendPacket10 0x47, extendPacket10 0x7, extendPacket10 0x4803⟩,
      ⟨extendPacket10 0x33, extendPacket10 0xb, extendPacket10 0x303⟩,
      ⟨extendPacket10 0x96, extendPacket10 0x25, extendPacket10 0x348⟩,
      ⟨extendPacket10 0x34, extendPacket10 0x2c, extendPacket10 0x4848⟩], [
      ⟨0, 1, extendPacket10 0x4830⟩,
      ⟨0, 2, extendPacket10 0x8e⟩,
      ⟨0, 3, extendPacket10 0x1ca⟩,
      ⟨0, 5, extendPacket10 0x5f4⟩,
      ⟨1, 2, extendPacket10 0x835⟩,
      ⟨1, 3, extendPacket10 0x4141⟩,
      ⟨1, 4, extendPacket10 0x4a44⟩,
      ⟨1, 5, extendPacket10 0x4830⟩,
      ⟨2, 3, extendPacket10 0xb8b⟩,
      ⟨3, 4, extendPacket10 0x4b00⟩,
      ⟨3, 5, extendPacket10 0x1ca⟩,
      ⟨4, 5, extendPacket10 0x70e⟩]⟩,
    ⟨16, [
      ⟨extendPacket10 0xdf, extendPacket10 0x3f, extendPacket10 0x2805⟩,
      ⟨extendPacket10 0x36, extendPacket10 0x45, extendPacket10 0x1e00⟩,
      ⟨extendPacket10 0x1d, extendPacket10 0x46, extendPacket10 0x1221⟩,
      ⟨extendPacket10 0xd3, extendPacket10 0x4b, extendPacket10 0x2424⟩], [
      ⟨0, 1, extendPacket10 0xc85⟩,
      ⟨0, 3, extendPacket10 0x1801⟩,
      ⟨0, 4, extendPacket10 0x6c4⟩,
      ⟨0, 6, extendPacket10 0x4b0⟩,
      ⟨1, 3, extendPacket10 0x1afb⟩,
      ⟨1, 4, extendPacket10 0xa41⟩,
      ⟨1, 5, extendPacket10 0x835⟩,
      ⟨1, 6, extendPacket10 0xa41⟩,
      ⟨2, 3, extendPacket10 0x2004⟩,
      ⟨2, 4, extendPacket10 0x6c4⟩,
      ⟨2, 6, extendPacket10 0x274⟩,
      ⟨3, 4, extendPacket10 0x2004⟩,
      ⟨3, 5, extendPacket10 0x2004⟩,
      ⟨3, 6, extendPacket10 0x24b4⟩]⟩,
    ⟨16, [
      ⟨extendPacket10 0x2e, extendPacket10 0x4d, extendPacket10 0x6180⟩,
      ⟨extendPacket10 0x5, extendPacket10 0x4e, extendPacket10 0x2121⟩,
      ⟨extendPacket10 0x1a, extendPacket10 0x61, extendPacket10 0x1e0⟩,
      ⟨extendPacket10 0x31, extendPacket10 0x62, extendPacket10 0x4141⟩], [
      ⟨0, 1, extendPacket10 0x4830⟩,
      ⟨0, 2, extendPacket10 0x4b0⟩,
      ⟨0, 3, extendPacket10 0x2fb1⟩,
      ⟨0, 5, extendPacket10 0x5f4⟩,
      ⟨0, 6, extendPacket10 0x274⟩,
      ⟨1, 2, extendPacket10 0x4005⟩,
      ⟨1, 3, extendPacket10 0x6331⟩,
      ⟨1, 5, extendPacket10 0x4141⟩,
      ⟨1, 6, extendPacket10 0x274⟩,
      ⟨2, 4, extendPacket10 0x6c4⟩,
      ⟨2, 6, extendPacket10 0x274⟩,
      ⟨3, 4, extendPacket10 0x780⟩,
      ⟨3, 6, extendPacket10 0x330⟩,
      ⟨4, 5, extendPacket10 0x70e⟩,
      ⟨5, 6, extendPacket10 0x330⟩]⟩,
    ⟨16, [
      ⟨extendPacket10 0xb, extendPacket10 0x53, extendPacket10 0x891⟩,
      ⟨extendPacket10 0x38, extendPacket10 0x58, extendPacket10 0x1980⟩,
      ⟨extendPacket10 0x13, extendPacket10 0x5b, extendPacket10 0x1111⟩], [
      ⟨0, 3, extendPacket10 0x1f81⟩,
      ⟨0, 4, extendPacket10 0x6c4⟩,
      ⟨1, 3, extendPacket10 0x19cb⟩,
      ⟨3, 4, extendPacket10 0x4b0⟩]⟩,
    ⟨8, [
      ⟨extendPacket10 0x9a, extendPacket10 0x51, extendPacket10 0x4b0⟩,
      ⟨extendPacket10 0xda, extendPacket10 0x71, extendPacket10 0x330⟩,
      ⟨extendPacket10 0x3f, extendPacket10 0x7f, extendPacket10 0x140a⟩,
      ⟨extendPacket10 0xce, extendPacket10 0xd, extendPacket10 0x1980⟩,
      ⟨extendPacket10 0x7a, extendPacket10 0x11, extendPacket10 0x1212⟩,
      ⟨extendPacket10 0xac, extendPacket10 0x14, extendPacket10 0x1818⟩], [
      ⟨0, 1, extendPacket10 0x43e⟩,
      ⟨0, 2, extendPacket10 0x43e⟩,
      ⟨0, 3, extendPacket10 0x1e4b⟩,
      ⟨0, 4, extendPacket10 0x4b0⟩,
      ⟨0, 5, extendPacket10 0x43e⟩,
      ⟨0, 6, extendPacket10 0x64a⟩,
      ⟨1, 2, extendPacket10 0x8e⟩,
      ⟨1, 3, extendPacket10 0x10ba⟩,
      ⟨2, 3, extendPacket10 0x138a⟩,
      ⟨2, 4, extendPacket10 0x274⟩,
      ⟨2, 5, extendPacket10 0x8e⟩,
      ⟨2, 6, extendPacket10 0x8e⟩,
      ⟨3, 4, extendPacket10 0x1e4b⟩,
      ⟨3, 5, extendPacket10 0x138a⟩,
      ⟨3, 6, extendPacket10 0x140a⟩,
      ⟨4, 5, extendPacket10 0x330⟩,
      ⟨5, 6, extendPacket10 0x330⟩]⟩,
    ⟨8, [
      ⟨extendPacket10 0xa2, extendPacket10 0x9, extendPacket10 0x4b00⟩,
      ⟨extendPacket10 0x5f, extendPacket10 0xf, extendPacket10 0x1089⟩,
      ⟨extendPacket10 0x87, extendPacket10 0x17, extendPacket10 0x1212⟩,
      ⟨extendPacket10 0x62, extendPacket10 0x19, extendPacket10 0x6006⟩,
      ⟨extendPacket10 0x49, extendPacket10 0x1a, extendPacket10 0x891⟩,
      ⟨extendPacket10 0xb4, extendPacket10 0x1c, extendPacket10 0x210c⟩], [
      ⟨0, 1, extendPacket10 0x8bb⟩,
      ⟨0, 2, extendPacket10 0x8e⟩,
      ⟨0, 3, extendPacket10 0x257e⟩,
      ⟨0, 4, extendPacket10 0x4b0⟩,
      ⟨1, 2, extendPacket10 0x8bb⟩,
      ⟨1, 4, extendPacket10 0xa41⟩,
      ⟨2, 3, extendPacket10 0x2975⟩,
      ⟨2, 4, extendPacket10 0x2fa⟩,
      ⟨3, 4, extendPacket10 0x57b1⟩]⟩,
    ⟨8, [
      ⟨extendPacket10 0xd4, extendPacket10 0x6c, extendPacket10 0x660⟩,
      ⟨extendPacket10 0x60, extendPacket10 0x70, extendPacket10 0x330⟩,
      ⟨extendPacket10 0x27, extendPacket10 0x77, extendPacket10 0x4141⟩,
      ⟨extendPacket10 0x51, extendPacket10 0x12, extendPacket10 0x4411⟩], [
      ⟨0, 1, extendPacket10 0x44b5⟩,
      ⟨0, 4, extendPacket10 0x6c4⟩,
      ⟨0, 5, extendPacket10 0x5f4⟩,
      ⟨0, 6, extendPacket10 0x6c4⟩,
      ⟨1, 2, extendPacket10 0x4005⟩,
      ⟨1, 3, extendPacket10 0x2fa⟩,
      ⟨1, 4, extendPacket10 0x274⟩,
      ⟨1, 5, extendPacket10 0x4141⟩,
      ⟨1, 6, extendPacket10 0x4005⟩,
      ⟨2, 3, extendPacket10 0x330⟩,
      ⟨2, 4, extendPacket10 0x6c4⟩,
      ⟨2, 6, extendPacket10 0x274⟩,
      ⟨3, 4, extendPacket10 0x64a⟩,
      ⟨3, 5, extendPacket10 0x2fa⟩,
      ⟨3, 6, extendPacket10 0x2fa⟩,
      ⟨4, 5, extendPacket10 0x274⟩,
      ⟨4, 6, extendPacket10 0x274⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_514
