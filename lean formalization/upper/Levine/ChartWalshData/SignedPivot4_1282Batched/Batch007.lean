import Levine.ChartWalshData.SignedPivot4_1282Batched.Batch006

namespace Levine.ChartWalshPrice.SignedPivot4_1282

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet6_ok : packet6.valid 4 1282 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1282 ledger0.rates packet6 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1282

namespace Levine.ChartWalshPrice.SignedPivot4_1282

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block6 : Section.Block 4 1282 := ⟨ledger0, packet6, ⟨packet6_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1282

namespace Levine.ChartWalshPrice.SignedPivot4_1282

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid6 : Section.Scores.paid block6 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1282

namespace Levine.ChartWalshPrice.SignedPivot4_1282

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
    ⟨extendPacket7 0x31, extendPacket7 0x5501⟩,
    ⟨extendPacket7 0x52, extendPacket7 0x6042⟩,
    ⟨extendPacket7 0xe4, extendPacket7 0x4608⟩,
    ⟨extendPacket7 0x88, extendPacket7 0x4780⟩,
    ⟨extendPacket7 0x10, extendPacket7 0x4⟩,
    ⟨extendPacket7 0x20, extendPacket7 0x50⟩,
    ⟨extendPacket7 0x40, extendPacket7 0x620⟩,
    ⟨extendPacket7 0x80, extendPacket7 0x3800⟩], [
    ⟨16, [
      ⟨extendPacket7 0x31, extendPacket7 0x1, extendPacket7 0x5500⟩,
      ⟨extendPacket7 0x4c, extendPacket7 0x2c, extendPacket7 0x198⟩,
      ⟨extendPacket7 0x2f, extendPacket7 0x2f, extendPacket7 0x1089⟩,
      ⟨extendPacket7 0x12, extendPacket7 0x42, extendPacket7 0x4242⟩,
      ⟨extendPacket7 0x60, extendPacket7 0x60, extendPacket7 0x660⟩,
      ⟨extendPacket7 0x3, extendPacket7 0x63, extendPacket7 0x33⟩], [
      ⟨0, 1, extendPacket7 0x1cfa⟩,
      ⟨0, 2, extendPacket7 0x329⟩,
      ⟨0, 3, extendPacket7 0x5ba3⟩,
      ⟨0, 5, extendPacket7 0x19d2⟩,
      ⟨0, 6, extendPacket7 0x4a9⟩,
      ⟨1, 2, extendPacket7 0x2cf9⟩,
      ⟨1, 3, extendPacket7 0x40d9⟩,
      ⟨1, 5, extendPacket7 0x52⟩,
      ⟨1, 6, extendPacket7 0x4271⟩,
      ⟨2, 5, extendPacket7 0x653⟩,
      ⟨2, 7, extendPacket7 0x3003⟩,
      ⟨3, 5, extendPacket7 0x52⟩,
      ⟨5, 6, extendPacket7 0x52⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x88, extendPacket7 0x8, extendPacket7 0x780⟩,
      ⟨extendPacket7 0x23, extendPacket7 0x43, extendPacket7 0x303⟩,
      ⟨extendPacket7 0x2c, extendPacket7 0x4c, extendPacket7 0x2a8⟩,
      ⟨extendPacket7 0x2, extendPacket7 0x52, extendPacket7 0x660⟩,
      ⟨extendPacket7 0x84, extendPacket7 0x64, extendPacket7 0x78⟩,
      ⟨extendPacket7 0x13, extendPacket7 0x73, extendPacket7 0x33⟩], [
      ⟨0, 1, extendPacket7 0x4158⟩,
      ⟨0, 2, extendPacket7 0x5a22⟩,
      ⟨0, 3, extendPacket7 0x528⟩,
      ⟨0, 4, extendPacket7 0x408b⟩,
      ⟨0, 5, extendPacket7 0x4fb⟩,
      ⟨0, 6, extendPacket7 0x528⟩,
      ⟨1, 2, extendPacket7 0x6c20⟩,
      ⟨1, 4, extendPacket7 0x408b⟩,
      ⟨1, 5, extendPacket7 0x52⟩,
      ⟨2, 3, extendPacket7 0x2a8⟩,
      ⟨2, 4, extendPacket7 0x601⟩,
      ⟨2, 5, extendPacket7 0x4fb⟩,
      ⟨2, 7, extendPacket7 0x3003⟩,
      ⟨3, 6, extendPacket7 0x2a8⟩,
      ⟨4, 5, extendPacket7 0x52⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x21, extendPacket7 0x11, extendPacket7 0x505⟩,
      ⟨extendPacket7 0x2e, extendPacket7 0x1e, extendPacket7 0x186⟩,
      ⟨extendPacket7 0x1f, extendPacket7 0x1f, extendPacket7 0x4c8⟩,
      ⟨extendPacket7 0x1, extendPacket7 0x31, extendPacket7 0x55⟩,
      ⟨extendPacket7 0xe, extendPacket7 0x3e, extendPacket7 0x1e⟩], [
      ⟨0, 1, extendPacket7 0x4158⟩,
      ⟨0, 2, extendPacket7 0x5f0a⟩,
      ⟨0, 3, extendPacket7 0x780⟩,
      ⟨0, 5, extendPacket7 0x4fb⟩,
      ⟨1, 2, extendPacket7 0x6c20⟩,
      ⟨1, 5, extendPacket7 0x52⟩,
      ⟨2, 5, extendPacket7 0x4fb⟩,
      ⟨2, 7, extendPacket7 0x3003⟩,
      ⟨3, 5, extendPacket7 0x52⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x1d, extendPacket7 0x4d, extendPacket7 0x1221⟩,
      ⟨extendPacket7 0xc, extendPacket7 0x6c, extendPacket7 0x780⟩,
      ⟨extendPacket7 0x22, extendPacket7 0x72, extendPacket7 0x4422⟩,
      ⟨extendPacket7 0x7, extendPacket7 0x87, extendPacket7 0x4803⟩,
      ⟨extendPacket7 0x8, extendPacket7 0x88, extendPacket7 0x1980⟩], [
      ⟨0, 1, extendPacket7 0x5c23⟩,
      ⟨0, 3, extendPacket7 0x1801⟩,
      ⟨0, 6, extendPacket7 0x5ba3⟩,
      ⟨0, 7, extendPacket7 0x1801⟩,
      ⟨1, 2, extendPacket7 0x4223⟩,
      ⟨1, 4, extendPacket7 0x408b⟩,
      ⟨1, 5, extendPacket7 0x408b⟩,
      ⟨1, 6, extendPacket7 0x4223⟩,
      ⟨1, 7, extendPacket7 0x588a⟩,
      ⟨2, 3, extendPacket7 0x780⟩,
      ⟨2, 4, extendPacket7 0x601⟩,
      ⟨2, 6, extendPacket7 0x4223⟩,
      ⟨2, 7, extendPacket7 0x1801⟩,
      ⟨3, 5, extendPacket7 0x181⟩,
      ⟨3, 6, extendPacket7 0x2a8⟩,
      ⟨3, 7, extendPacket7 0x1980⟩,
      ⟨4, 6, extendPacket7 0x2a8⟩,
      ⟨5, 6, extendPacket7 0x2a8⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0xd, extendPacket7 0x5d, extendPacket7 0x1089⟩,
      ⟨extendPacket7 0x1c, extendPacket7 0x7c, extendPacket7 0x780⟩,
      ⟨extendPacket7 0x26, extendPacket7 0x96, extendPacket7 0x140a⟩,
      ⟨extendPacket7 0x17, extendPacket7 0x97, extendPacket7 0x303⟩], [
      ⟨0, 1, extendPacket7 0x352b⟩,
      ⟨0, 2, extendPacket7 0x528⟩,
      ⟨0, 3, extendPacket7 0x1f81⟩,
      ⟨0, 6, extendPacket7 0x590b⟩,
      ⟨0, 7, extendPacket7 0x352b⟩,
      ⟨1, 2, extendPacket7 0x2a8⟩,
      ⟨2, 3, extendPacket7 0x329⟩,
      ⟨2, 5, extendPacket7 0x601⟩,
      ⟨2, 6, extendPacket7 0x468a⟩,
      ⟨2, 7, extendPacket7 0x2a8⟩,
      ⟨3, 5, extendPacket7 0x181⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x29, extendPacket7 0x99, extendPacket7 0x2a80⟩,
      ⟨extendPacket7 0xa0, extendPacket7 0xa0, extendPacket7 0x2850⟩,
      ⟨extendPacket7 0x16, extendPacket7 0xa6, extendPacket7 0x1212⟩,
      ⟨extendPacket7 0x1a, extendPacket7 0xca, extendPacket7 0x10c2⟩], [
      ⟨0, 2, extendPacket7 0x4422⟩,
      ⟨0, 3, extendPacket7 0x468a⟩,
      ⟨0, 4, extendPacket7 0x5da2⟩,
      ⟨0, 5, extendPacket7 0x4422⟩,
      ⟨0, 6, extendPacket7 0x1980⟩,
      ⟨0, 7, extendPacket7 0x2802⟩,
      ⟨1, 2, extendPacket7 0x6a73⟩,
      ⟨1, 3, extendPacket7 0x68db⟩,
      ⟨1, 4, extendPacket7 0x6889⟩,
      ⟨1, 5, extendPacket7 0x68db⟩,
      ⟨1, 6, extendPacket7 0x52⟩,
      ⟨2, 3, extendPacket7 0x601⟩,
      ⟨2, 4, extendPacket7 0x601⟩,
      ⟨2, 5, extendPacket7 0x653⟩,
      ⟨2, 7, extendPacket7 0x3003⟩,
      ⟨3, 4, extendPacket7 0x181⟩,
      ⟨3, 6, extendPacket7 0x181⟩,
      ⟨3, 7, extendPacket7 0x1801⟩,
      ⟨4, 7, extendPacket7 0x1801⟩,
      ⟨5, 7, extendPacket7 0x1801⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0xf, extendPacket7 0xf, extendPacket7 0x10c2⟩,
      ⟨extendPacket7 0x11, extendPacket7 0x21, extendPacket7 0x5050⟩,
      ⟨extendPacket7 0x1e, extendPacket7 0x2e, extendPacket7 0x4092⟩], [
      ⟨0, 1, extendPacket7 0x1cfa⟩,
      ⟨0, 3, extendPacket7 0x588a⟩,
      ⟨0, 5, extendPacket7 0x19d2⟩,
      ⟨1, 2, extendPacket7 0x6c20⟩,
      ⟨1, 5, extendPacket7 0x52⟩,
      ⟨2, 5, extendPacket7 0x52⟩,
      ⟨2, 7, extendPacket7 0x3003⟩,
      ⟨3, 5, extendPacket7 0x1d3⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x2d, extendPacket7 0x7d, extendPacket7 0x5280⟩,
      ⟨extendPacket7 0x39, extendPacket7 0x89, extendPacket7 0x2a80⟩,
      ⟨extendPacket7 0x18, extendPacket7 0x98, extendPacket7 0x7800⟩], [
      ⟨0, 1, extendPacket7 0x6c20⟩,
      ⟨0, 2, extendPacket7 0x780⟩,
      ⟨0, 4, extendPacket7 0x5da2⟩,
      ⟨0, 5, extendPacket7 0x5da2⟩,
      ⟨0, 6, extendPacket7 0x5f0a⟩,
      ⟨0, 7, extendPacket7 0x5da2⟩,
      ⟨1, 2, extendPacket7 0x6c20⟩,
      ⟨1, 4, extendPacket7 0x6889⟩,
      ⟨2, 3, extendPacket7 0x181⟩,
      ⟨2, 4, extendPacket7 0x601⟩,
      ⟨2, 5, extendPacket7 0x601⟩,
      ⟨2, 6, extendPacket7 0x601⟩,
      ⟨2, 7, extendPacket7 0x3602⟩,
      ⟨3, 4, extendPacket7 0x181⟩,
      ⟨3, 5, extendPacket7 0x181⟩,
      ⟨3, 6, extendPacket7 0x181⟩,
      ⟨3, 7, extendPacket7 0x181⟩,
      ⟨4, 7, extendPacket7 0x1801⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1282

namespace Levine.ChartWalshPrice.SignedPivot4_1282

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet7_ok : packet7.valid 4 1282 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1282 ledger0.rates packet7 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1282

namespace Levine.ChartWalshPrice.SignedPivot4_1282

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block7 : Section.Block 4 1282 := ⟨ledger0, packet7, ⟨packet7_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1282
