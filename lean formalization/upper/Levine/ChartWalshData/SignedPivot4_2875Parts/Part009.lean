import Levine.ChartWalshData.SignedPivot4_2875Parts.Part008

namespace Levine.ChartWalshPrice.SignedPivot4_2875

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 4 2875 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2875 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2875


namespace Levine.ChartWalshPrice.SignedPivot4_2875

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 4 2875 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2875


namespace Levine.ChartWalshPrice.SignedPivot4_2875

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid3 : Section.Scores.paid block3 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2875


namespace Levine.ChartWalshPrice.SignedPivot4_2875

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 8 0 0

def packet4 : Section.Packet :=
  ⟨0, masks 8 0 [0x14], 7, ![
    ⟨extendPacket4 0x61, extendPacket4 0x5411⟩,
    ⟨extendPacket4 0xc2, extendPacket4 0x2142⟩,
    ⟨extendPacket4 0x88, extendPacket4 0x3980⟩,
    ⟨extendPacket4 0x60, extendPacket4 0x144⟩,
    ⟨extendPacket4 0x20, extendPacket4 0x60⟩,
    ⟨extendPacket4 0x54, extendPacket4 0x7948⟩,
    ⟨extendPacket4 0x80, extendPacket4 0x4600⟩], [
    ⟨16, [
      ⟨extendPacket4 0x61, extendPacket4 0x1, extendPacket4 0x4411⟩,
      ⟨extendPacket4 0x88, extendPacket4 0x4, extendPacket4 0x1980⟩,
      ⟨extendPacket4 0x4a, extendPacket4 0x6, extendPacket4 0x10c2⟩,
      ⟨extendPacket4 0x2b, extendPacket4 0x7, extendPacket4 0x4803⟩,
      ⟨extendPacket4 0x1, extendPacket4 0x9, extendPacket4 0x550⟩], [
      ⟨0, 1, extendPacket4 0x4267⟩,
      ⟨0, 2, extendPacket4 0x4b0f⟩,
      ⟨0, 3, extendPacket4 0x610⟩,
      ⟨1, 2, extendPacket4 0x19e1⟩,
      ⟨1, 3, extendPacket4 0x1e0⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x6a, extendPacket4 0x16, extendPacket4 0x8a2⟩,
      ⟨extendPacket4 0x21, extendPacket4 0x19, extendPacket4 0x505⟩,
      ⟨extendPacket4 0xa, extendPacket4 0x1e, extendPacket4 0x186⟩,
      ⟨extendPacket4 0x15, extendPacket4 0x31, extendPacket4 0xc21⟩], [
      ⟨0, 2, extendPacket4 0x906⟩,
      ⟨0, 3, extendPacket4 0x66f⟩,
      ⟨0, 4, extendPacket4 0x6e⟩,
      ⟨0, 5, extendPacket4 0x601⟩,
      ⟨1, 2, extendPacket4 0x968⟩,
      ⟨1, 3, extendPacket4 0x18e⟩,
      ⟨1, 4, extendPacket4 0x1e0⟩,
      ⟨1, 5, extendPacket4 0x1e0⟩,
      ⟨2, 3, extendPacket4 0x18e⟩,
      ⟨2, 4, extendPacket4 0x6e⟩,
      ⟨2, 5, extendPacket4 0x906⟩,
      ⟨4, 5, extendPacket4 0x1e0⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x2a, extendPacket4 0xe, extendPacket4 0x186⟩,
      ⟨extendPacket4 0x1e, extendPacket4 0x26, extendPacket4 0x410a⟩,
      ⟨extendPacket4 0xbc, extendPacket4 0x2c, extendPacket4 0x408c⟩], [
      ⟨0, 1, extendPacket4 0x5280⟩,
      ⟨0, 3, extendPacket4 0x5280⟩,
      ⟨1, 2, extendPacket4 0x1089⟩,
      ⟨1, 3, extendPacket4 0x6e⟩,
      ⟨1, 5, extendPacket4 0x6e⟩,
      ⟨2, 3, extendPacket4 0x1169⟩,
      ⟨2, 5, extendPacket4 0x1e0⟩,
      ⟨3, 5, extendPacket4 0x6e⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0xb, extendPacket4 0x17, extendPacket4 0x483⟩,
      ⟨extendPacket4 0x1f, extendPacket4 0x2f, extendPacket4 0x483⟩], [
      ⟨0, 3, extendPacket4 0x601⟩,
      ⟨0, 4, extendPacket4 0x601⟩,
      ⟨0, 5, extendPacket4 0x601⟩,
      ⟨1, 2, extendPacket4 0x968⟩,
      ⟨1, 3, extendPacket4 0x208a⟩,
      ⟨1, 4, extendPacket4 0x18e⟩,
      ⟨1, 5, extendPacket4 0x906⟩,
      ⟨2, 3, extendPacket4 0x208a⟩,
      ⟨2, 4, extendPacket4 0x18e⟩,
      ⟨2, 5, extendPacket4 0x1e0⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x14, extendPacket4 0x38, extendPacket4 0x7800⟩,
      ⟨extendPacket4 0x8, extendPacket4 0x44, extendPacket4 0x7800⟩], [
      ⟨0, 1, extendPacket4 0x1e0⟩,
      ⟨0, 2, extendPacket4 0x530e⟩,
      ⟨0, 3, extendPacket4 0x5280⟩,
      ⟨0, 4, extendPacket4 0x5280⟩,
      ⟨0, 5, extendPacket4 0x16e6⟩,
      ⟨1, 2, extendPacket4 0x2104⟩,
      ⟨1, 4, extendPacket4 0x2104⟩,
      ⟨1, 5, extendPacket4 0x2104⟩,
      ⟨1, 6, extendPacket4 0x20e4⟩,
      ⟨2, 3, extendPacket4 0x2802⟩,
      ⟨2, 4, extendPacket4 0x906⟩,
      ⟨2, 5, extendPacket4 0x906⟩,
      ⟨2, 6, extendPacket4 0x1801⟩,
      ⟨5, 6, extendPacket4 0x4466⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x23, extendPacket4 0x43, extendPacket4 0x2211⟩,
      ⟨extendPacket4 0x9, extendPacket4 0x4d, extendPacket4 0x2211⟩], [
      ⟨0, 1, extendPacket4 0x1699⟩,
      ⟨0, 2, extendPacket4 0x4419⟩,
      ⟨0, 3, extendPacket4 0x1699⟩,
      ⟨1, 2, extendPacket4 0x306d⟩,
      ⟨1, 6, extendPacket4 0x601⟩,
      ⟨2, 3, extendPacket4 0x3003⟩,
      ⟨2, 5, extendPacket4 0x4267⟩,
      ⟨2, 6, extendPacket4 0x601⟩,
      ⟨3, 6, extendPacket4 0x601⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2875
