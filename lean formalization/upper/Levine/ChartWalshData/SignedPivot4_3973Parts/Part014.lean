import Levine.ChartWalshData.SignedPivot4_3973Parts.Part013

namespace Levine.ChartWalshPrice.SignedPivot4_3973

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet8_ok : packet8.valid 4 3973 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3973 ledger0.rates packet8 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3973


namespace Levine.ChartWalshPrice.SignedPivot4_3973

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block8 : Section.Block 4 3973 := ⟨ledger0, packet8, ⟨packet8_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3973


namespace Levine.ChartWalshPrice.SignedPivot4_3973

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid8 : Section.Scores.paid block8 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3973


namespace Levine.ChartWalshPrice.SignedPivot4_3973

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket9 := widen 8 0 0

def packet9 : Section.Packet :=
  ⟨0, masks 8 0 [0x6d], 7, ![
    ⟨extendPacket9 0x62, extendPacket9 0x6102⟩,
    ⟨extendPacket9 0x51, extendPacket9 0x5241⟩,
    ⟨extendPacket9 0x34, extendPacket9 0x7808⟩,
    ⟨extendPacket9 0x80, extendPacket9 0x4104⟩,
    ⟨extendPacket9 0x90, extendPacket9 0x4110⟩,
    ⟨extendPacket9 0x48, extendPacket9 0x7880⟩,
    ⟨extendPacket9 0xe0, extendPacket9 0x4660⟩], [
    ⟨16, [
      ⟨extendPacket9 0x34, extendPacket9 0x4, extendPacket9 0x7800⟩,
      ⟨extendPacket9 0x7, extendPacket9 0x7, extendPacket9 0x4141⟩,
      ⟨extendPacket9 0x2a, extendPacket9 0x21, extendPacket9 0x1980⟩,
      ⟨extendPacket9 0x19, extendPacket9 0x22, extendPacket9 0x20c1⟩], [
      ⟨0, 1, extendPacket9 0x5141⟩,
      ⟨0, 2, extendPacket9 0x2914⟩,
      ⟨0, 5, extendPacket9 0x219c⟩,
      ⟨1, 2, extendPacket9 0x2863⟩,
      ⟨1, 5, extendPacket9 0x8e9⟩,
      ⟨2, 5, extendPacket9 0x1801⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0x1e, extendPacket9 0x25, extendPacket9 0x6180⟩,
      ⟨extendPacket9 0x9, extendPacket9 0x3a, extendPacket9 0x2805⟩,
      ⟨extendPacket9 0xe, extendPacket9 0x3d, extendPacket9 0x186⟩,
      ⟨extendPacket9 0x77, extendPacket9 0x57, extendPacket9 0x4803⟩], [
      ⟨0, 1, extendPacket9 0x71cb⟩,
      ⟨0, 2, extendPacket9 0x3115⟩,
      ⟨0, 3, extendPacket9 0x116⟩,
      ⟨0, 4, extendPacket9 0x41a9⟩,
      ⟨0, 5, extendPacket9 0x4837⟩,
      ⟨0, 6, extendPacket9 0x40de⟩,
      ⟨1, 2, extendPacket9 0x1801⟩,
      ⟨1, 3, extendPacket9 0x119f⟩,
      ⟨1, 5, extendPacket9 0x1801⟩,
      ⟨1, 6, extendPacket9 0x1089⟩,
      ⟨2, 3, extendPacket9 0x3115⟩,
      ⟨2, 4, extendPacket9 0x2802⟩,
      ⟨2, 5, extendPacket9 0x1801⟩,
      ⟨2, 6, extendPacket9 0x1801⟩,
      ⟨3, 5, extendPacket9 0x888⟩,
      ⟨4, 5, extendPacket9 0x888⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0x72, extendPacket9 0x19, extendPacket9 0x4114⟩,
      ⟨extendPacket9 0xfc, extendPacket9 0x2c, extendPacket9 0x408c⟩,
      ⟨extendPacket9 0xec, extendPacket9 0x34, extendPacket9 0x198⟩], [
      ⟨0, 2, extendPacket9 0x4921⟩,
      ⟨0, 3, extendPacket9 0x6035⟩,
      ⟨0, 4, extendPacket9 0x219c⟩,
      ⟨0, 5, extendPacket9 0x4921⟩,
      ⟨1, 3, extendPacket9 0x5120⟩,
      ⟨1, 4, extendPacket9 0x5120⟩,
      ⟨2, 3, extendPacket9 0x399d⟩,
      ⟨2, 4, extendPacket9 0x399d⟩,
      ⟨3, 4, extendPacket9 0x116⟩,
      ⟨3, 5, extendPacket9 0x99e⟩,
      ⟨4, 5, extendPacket9 0x99e⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0x75, extendPacket9 0x1e, extendPacket9 0xa41⟩,
      ⟨extendPacket9 0x17, extendPacket9 0x1f, extendPacket9 0x4803⟩,
      ⟨extendPacket9 0x2, extendPacket9 0x49, extendPacket9 0x4242⟩], [
      ⟨0, 1, extendPacket9 0x337⟩,
      ⟨0, 2, extendPacket9 0x4837⟩,
      ⟨0, 4, extendPacket9 0x208a⟩,
      ⟨0, 6, extendPacket9 0x40de⟩,
      ⟨1, 2, extendPacket9 0x240⟩,
      ⟨1, 4, extendPacket9 0x5360⟩,
      ⟨1, 6, extendPacket9 0x240⟩,
      ⟨2, 4, extendPacket9 0x3003⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0x7b, extendPacket9 0x23, extendPacket9 0x4242⟩,
      ⟨extendPacket9 0xe0, extendPacket9 0x40, extendPacket9 0x660⟩,
      ⟨extendPacket9 0x12, extendPacket9 0x51, extendPacket9 0x4422⟩], [
      ⟨0, 1, extendPacket9 0x13be⟩,
      ⟨0, 2, extendPacket9 0x1801⟩,
      ⟨0, 4, extendPacket9 0x208a⟩,
      ⟨0, 5, extendPacket9 0x4837⟩,
      ⟨0, 6, extendPacket9 0x44fe⟩,
      ⟨1, 4, extendPacket9 0x5120⟩,
      ⟨1, 5, extendPacket9 0x240⟩,
      ⟨1, 6, extendPacket9 0x240⟩,
      ⟨2, 4, extendPacket9 0x3003⟩,
      ⟨4, 6, extendPacket9 0x420⟩]⟩,
    ⟨8, [
      ⟨extendPacket9 0x48, extendPacket9 0x20, extendPacket9 0x7800⟩,
      ⟨extendPacket9 0x9e, extendPacket9 0x2d, extendPacket9 0x208a⟩,
      ⟨extendPacket9 0x5, extendPacket9 0x4e, extendPacket9 0x505⟩,
      ⟨extendPacket9 0x70, extendPacket9 0x50, extendPacket9 0x660⟩,
      ⟨extendPacket9 0x1b, extendPacket9 0x6b, extendPacket9 0x4803⟩,
      ⟨extendPacket9 0x1c, extendPacket9 0x6c, extendPacket9 0x2a8⟩,
      ⟨extendPacket9 0xd1, extendPacket9 0xa, extendPacket9 0x1144⟩], [
      ⟨0, 1, extendPacket9 0x177⟩,
      ⟨0, 2, extendPacket9 0x208a⟩,
      ⟨0, 5, extendPacket9 0x888⟩,
      ⟨0, 6, extendPacket9 0x40de⟩,
      ⟨1, 2, extendPacket9 0x221⟩,
      ⟨1, 3, extendPacket9 0x5360⟩,
      ⟨1, 4, extendPacket9 0x240⟩,
      ⟨1, 5, extendPacket9 0x1a41⟩,
      ⟨1, 6, extendPacket9 0x14c8⟩,
      ⟨2, 3, extendPacket9 0x2914⟩,
      ⟨2, 6, extendPacket9 0x14a9⟩,
      ⟨3, 6, extendPacket9 0x536⟩,
      ⟨4, 6, extendPacket9 0x420⟩,
      ⟨5, 6, extendPacket9 0x8e9⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3973
