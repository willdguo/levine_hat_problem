import Levine.ChartWalshData.SignedPivot4_3051Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot4_3051

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 4 3051 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3051 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3051


namespace Levine.ChartWalshPrice.SignedPivot4_3051

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 4 3051 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3051


namespace Levine.ChartWalshPrice.SignedPivot4_3051

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid2 : Section.Scores.paid block2 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3051


namespace Levine.ChartWalshPrice.SignedPivot4_3051

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 8 0 0

def packet3 : Section.Packet :=
  ⟨0, masks 8 0 [], 8, ![
    ⟨extendPacket3 0x71, extendPacket3 0x5601⟩,
    ⟨extendPacket3 0xe2, extendPacket3 0x6002⟩,
    ⟨extendPacket3 0xf4, extendPacket3 0x7e08⟩,
    ⟨extendPacket3 0x8, extendPacket3 0x7f80⟩,
    ⟨extendPacket3 0xc0, extendPacket3 0x604⟩,
    ⟨extendPacket3 0x40, extendPacket3 0x320⟩,
    ⟨extendPacket3 0x60, extendPacket3 0x340⟩,
    ⟨extendPacket3 0xd0, extendPacket3 0x610⟩], [
    ⟨16, [
      ⟨extendPacket3 0x16, extendPacket3 0x6, extendPacket3 0x1e00⟩,
      ⟨extendPacket3 0x67, extendPacket3 0x7, extendPacket3 0x4803⟩,
      ⟨extendPacket3 0xb1, extendPacket3 0x11, extendPacket3 0x5005⟩,
      ⟨extendPacket3 0x22, extendPacket3 0x12, extendPacket3 0x606⟩], [
      ⟨0, 1, extendPacket3 0x3003⟩,
      ⟨0, 2, extendPacket3 0x3663⟩,
      ⟨0, 3, extendPacket3 0x968⟩,
      ⟨0, 4, extendPacket3 0x49d⟩,
      ⟨0, 5, extendPacket3 0x780⟩,
      ⟨1, 2, extendPacket3 0x4276⟩,
      ⟨1, 4, extendPacket3 0x4276⟩,
      ⟨2, 4, extendPacket3 0x1801⟩,
      ⟨3, 4, extendPacket3 0x968⟩,
      ⟨4, 5, extendPacket3 0x780⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x1e, extendPacket3 0xe, extendPacket3 0x6180⟩,
      ⟨extendPacket3 0x13, extendPacket3 0x33, extendPacket3 0x3003⟩,
      ⟨extendPacket3 0x1b, extendPacket3 0x3b, extendPacket3 0x483⟩,
      ⟨extendPacket3 0x11, extendPacket3 0x41, extendPacket3 0x5500⟩], [
      ⟨0, 1, extendPacket3 0x1414⟩,
      ⟨0, 2, extendPacket3 0x2802⟩,
      ⟨0, 3, extendPacket3 0x4f83⟩,
      ⟨0, 4, extendPacket3 0x5662⟩,
      ⟨0, 5, extendPacket3 0x5782⟩,
      ⟨0, 6, extendPacket3 0x5782⟩,
      ⟨1, 2, extendPacket3 0x6001⟩,
      ⟨1, 3, extendPacket3 0x216a⟩,
      ⟨1, 4, extendPacket3 0x6001⟩,
      ⟨1, 5, extendPacket3 0x6001⟩,
      ⟨2, 3, extendPacket3 0x1e0⟩,
      ⟨3, 4, extendPacket3 0x1e0⟩,
      ⟨3, 5, extendPacket3 0x49d⟩,
      ⟨3, 6, extendPacket3 0x31d⟩,
      ⟨4, 5, extendPacket3 0x780⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0xd6, extendPacket3 0x16, extendPacket3 0x1806⟩,
      ⟨extendPacket3 0xbc, extendPacket3 0x2c, extendPacket3 0x2a8⟩,
      ⟨extendPacket3 0xd, extendPacket3 0x3d, extendPacket3 0x10a4⟩,
      ⟨extendPacket3 0x7, extendPacket3 0x47, extendPacket3 0xa0a⟩], [
      ⟨0, 1, extendPacket3 0x32fe⟩,
      ⟨0, 2, extendPacket3 0x208a⟩,
      ⟨0, 3, extendPacket3 0x1afc⟩,
      ⟨0, 4, extendPacket3 0x4276⟩,
      ⟨0, 5, extendPacket3 0x15f4⟩,
      ⟨0, 6, extendPacket3 0x4396⟩,
      ⟨1, 2, extendPacket3 0x2fd⟩,
      ⟨1, 4, extendPacket3 0x4276⟩,
      ⟨1, 6, extendPacket3 0x408b⟩,
      ⟨2, 3, extendPacket3 0x31d⟩,
      ⟨2, 5, extendPacket3 0x31d⟩,
      ⟨2, 6, extendPacket3 0x888⟩,
      ⟨3, 4, extendPacket3 0xb95⟩,
      ⟨4, 5, extendPacket3 0x57d⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0xc2, extendPacket3 0x62, extendPacket3 0x6060⟩,
      ⟨extendPacket3 0xe0, extendPacket3 0x70, extendPacket3 0x660⟩,
      ⟨extendPacket3 0xf2, extendPacket3 0x92, extendPacket3 0x6006⟩,
      ⟨extendPacket3 0x6, extendPacket3 0x96, extendPacket3 0x606⟩], [
      ⟨0, 1, extendPacket3 0x649c⟩,
      ⟨0, 2, extendPacket3 0x6c14⟩,
      ⟨0, 3, extendPacket3 0x968⟩,
      ⟨0, 6, extendPacket3 0x780⟩,
      ⟨0, 7, extendPacket3 0x660⟩,
      ⟨1, 2, extendPacket3 0x4276⟩,
      ⟨1, 4, extendPacket3 0x6001⟩,
      ⟨1, 5, extendPacket3 0x61e1⟩,
      ⟨1, 6, extendPacket3 0x61e1⟩,
      ⟨1, 7, extendPacket3 0x6001⟩,
      ⟨2, 4, extendPacket3 0xa75⟩,
      ⟨3, 4, extendPacket3 0x968⟩,
      ⟨4, 5, extendPacket3 0x660⟩,
      ⟨4, 6, extendPacket3 0x1e0⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x2a, extendPacket3 0x1a, extendPacket3 0x186⟩,
      ⟨extendPacket3 0x2f, extendPacket3 0x2f, extendPacket3 0x483⟩,
      ⟨extendPacket3 0x5, extendPacket3 0x35, extendPacket3 0x505⟩], [
      ⟨0, 1, extendPacket3 0x46eb⟩,
      ⟨0, 2, extendPacket3 0x4276⟩,
      ⟨0, 3, extendPacket3 0x49d⟩,
      ⟨0, 4, extendPacket3 0x549f⟩,
      ⟨0, 5, extendPacket3 0x4396⟩,
      ⟨1, 2, extendPacket3 0x4276⟩,
      ⟨1, 3, extendPacket3 0x31d⟩,
      ⟨1, 4, extendPacket3 0x4276⟩,
      ⟨1, 5, extendPacket3 0x408b⟩,
      ⟨2, 3, extendPacket3 0x1e0⟩,
      ⟨2, 4, extendPacket3 0x1274⟩,
      ⟨3, 4, extendPacket3 0x2fd⟩,
      ⟨3, 5, extendPacket3 0x780⟩,
      ⟨4, 5, extendPacket3 0x49d⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x19, extendPacket3 0x49, extendPacket3 0x20c1⟩,
      ⟨extendPacket3 0xf, extendPacket3 0x4f, extendPacket3 0x4c8⟩,
      ⟨extendPacket3 0x25, extendPacket3 0x55, extendPacket3 0x2409⟩], [
      ⟨0, 1, extendPacket3 0x660⟩,
      ⟨0, 2, extendPacket3 0x4803⟩,
      ⟨0, 3, extendPacket3 0x4e63⟩,
      ⟨0, 4, extendPacket3 0x46eb⟩,
      ⟨1, 2, extendPacket3 0x62fc⟩,
      ⟨1, 3, extendPacket3 0x61e1⟩,
      ⟨1, 4, extendPacket3 0x6001⟩,
      ⟨1, 6, extendPacket3 0x1e0⟩,
      ⟨2, 3, extendPacket3 0x2fd⟩,
      ⟨2, 4, extendPacket3 0x888⟩,
      ⟨2, 5, extendPacket3 0x780⟩,
      ⟨2, 6, extendPacket3 0x1e0⟩,
      ⟨3, 4, extendPacket3 0x968⟩,
      ⟨4, 5, extendPacket3 0x780⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x8, extendPacket3 0x8, extendPacket3 0x4b00⟩,
      ⟨extendPacket3 0x27, extendPacket3 0x27, extendPacket3 0x4b00⟩], [
      ⟨0, 1, extendPacket3 0x62fc⟩,
      ⟨0, 2, extendPacket3 0x6a74⟩,
      ⟨0, 3, extendPacket3 0x4276⟩,
      ⟨0, 5, extendPacket3 0x4396⟩,
      ⟨1, 2, extendPacket3 0xa75⟩,
      ⟨1, 3, extendPacket3 0x31d⟩,
      ⟨2, 3, extendPacket3 0xa75⟩,
      ⟨2, 5, extendPacket3 0xb95⟩,
      ⟨3, 5, extendPacket3 0x31d⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x2d, extendPacket3 0x5d, extendPacket3 0x5280⟩,
      ⟨extendPacket3 0x28, extendPacket3 0x68, extendPacket3 0x5280⟩], [
      ⟨0, 2, extendPacket3 0x5002⟩,
      ⟨0, 3, extendPacket3 0x1e0⟩,
      ⟨0, 4, extendPacket3 0x5002⟩,
      ⟨0, 5, extendPacket3 0x5782⟩,
      ⟨2, 3, extendPacket3 0x1e0⟩,
      ⟨2, 5, extendPacket3 0x780⟩,
      ⟨3, 4, extendPacket3 0x1e0⟩,
      ⟨3, 5, extendPacket3 0x49d⟩,
      ⟨4, 5, extendPacket3 0x780⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x2, extendPacket3 0x72, extendPacket3 0x66⟩,
      ⟨extendPacket3 0xa, extendPacket3 0x7a, extendPacket3 0x66⟩], [
      ⟨0, 1, extendPacket3 0x62fc⟩,
      ⟨0, 2, extendPacket3 0x2802⟩,
      ⟨0, 3, extendPacket3 0x4b1e⟩,
      ⟨0, 6, extendPacket3 0x780⟩,
      ⟨1, 3, extendPacket3 0x4276⟩,
      ⟨3, 4, extendPacket3 0x31d⟩,
      ⟨3, 5, extendPacket3 0x660⟩,
      ⟨3, 6, extendPacket3 0x660⟩,
      ⟨4, 5, extendPacket3 0x780⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3051
