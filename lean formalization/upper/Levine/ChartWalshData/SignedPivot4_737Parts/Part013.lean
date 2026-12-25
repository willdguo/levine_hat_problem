import Levine.ChartWalshData.SignedPivot4_737Parts.Part012

namespace Levine.ChartWalshPrice.SignedPivot4_737

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet7_ok : packet7.valid 4 737 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 737 ledger0.rates packet7 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_737


namespace Levine.ChartWalshPrice.SignedPivot4_737

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block7 : Section.Block 4 737 := ⟨ledger0, packet7, ⟨packet7_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_737


namespace Levine.ChartWalshPrice.SignedPivot4_737

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid7 : Section.Scores.paid block7 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_737


namespace Levine.ChartWalshPrice.SignedPivot4_737

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket8 := widen 8 0 0

def packet8 : Section.Packet :=
  ⟨0, masks 8 0 [0x66], 7, ![
    ⟨extendPacket8 0xf1, extendPacket8 0x4c11⟩,
    ⟨extendPacket8 0xb2, extendPacket8 0x7e12⟩,
    ⟨extendPacket8 0x8, extendPacket8 0x7f80⟩,
    ⟨extendPacket8 0x10, extendPacket8 0x4⟩,
    ⟨extendPacket8 0xa4, extendPacket8 0x6008⟩,
    ⟨extendPacket8 0x80, extendPacket8 0x1820⟩,
    ⟨extendPacket8 0xe0, extendPacket8 0x1940⟩], [
    ⟨16, [
      ⟨extendPacket8 0xe, extendPacket8 0x1e, extendPacket8 0x410a⟩,
      ⟨extendPacket8 0x22, extendPacket8 0x2a, extendPacket8 0x4422⟩,
      ⟨extendPacket8 0x24, extendPacket8 0x30, extendPacket8 0x2828⟩,
      ⟨extendPacket8 0x1, extendPacket8 0x49, extendPacket8 0x550⟩,
      ⟨extendPacket8 0x9, extendPacket8 0x4d, extendPacket8 0x2850⟩], [
      ⟨0, 1, extendPacket8 0x6a60⟩,
      ⟨0, 2, extendPacket8 0x4e7a⟩,
      ⟨0, 5, extendPacket8 0x4408⟩,
      ⟨0, 6, extendPacket8 0xda0⟩,
      ⟨1, 2, extendPacket8 0x543⟩,
      ⟨1, 4, extendPacket8 0x408b⟩,
      ⟨1, 5, extendPacket8 0x8e3⟩,
      ⟨1, 6, extendPacket8 0x2208⟩,
      ⟨2, 4, extendPacket8 0x214a⟩,
      ⟨2, 6, extendPacket8 0x342⟩,
      ⟨3, 4, extendPacket8 0x208a⟩,
      ⟨3, 5, extendPacket8 0x8e3⟩,
      ⟨4, 5, extendPacket8 0x2869⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0xf1, extendPacket8 0x1, extendPacket8 0x4411⟩,
      ⟨extendPacket8 0x43, extendPacket8 0x3, extendPacket8 0x3003⟩,
      ⟨extendPacket8 0x8, extendPacket8 0x4, extendPacket8 0x6600⟩,
      ⟨extendPacket8 0x16, extendPacket8 0x12, extendPacket8 0x1212⟩], [
      ⟨0, 1, extendPacket8 0x307b⟩,
      ⟨0, 2, extendPacket8 0x4408⟩,
      ⟨1, 2, extendPacket8 0x2208⟩,
      ⟨1, 4, extendPacket8 0x1273⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x18, extendPacket8 0xc, extendPacket8 0x6600⟩,
      ⟨extendPacket8 0x1e, extendPacket8 0x16, extendPacket8 0x6018⟩,
      ⟨extendPacket8 0x6, extendPacket8 0x1a, extendPacket8 0x618⟩], [
      ⟨0, 1, extendPacket8 0x6600⟩,
      ⟨0, 2, extendPacket8 0x612⟩,
      ⟨0, 3, extendPacket8 0x4098⟩,
      ⟨0, 4, extendPacket8 0x6482⟩,
      ⟨1, 2, extendPacket8 0x2208⟩,
      ⟨2, 4, extendPacket8 0x2208⟩,
      ⟨3, 4, extendPacket8 0x208a⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x2a, extendPacket8 0x2e, extendPacket8 0x1980⟩,
      ⟨extendPacket8 0x11, extendPacket8 0x41, extendPacket8 0x1111⟩,
      ⟨extendPacket8 0x19, extendPacket8 0x45, extendPacket8 0x891⟩], [
      ⟨0, 1, extendPacket8 0x1260⟩,
      ⟨0, 2, extendPacket8 0xba1⟩,
      ⟨0, 3, extendPacket8 0x8f0⟩,
      ⟨1, 2, extendPacket8 0x10f1⟩,
      ⟨1, 3, extendPacket8 0x10f1⟩,
      ⟨1, 5, extendPacket8 0x1801⟩,
      ⟨1, 6, extendPacket8 0x13a0⟩,
      ⟨2, 3, extendPacket8 0x1c0⟩,
      ⟨2, 5, extendPacket8 0x1c0⟩,
      ⟨2, 6, extendPacket8 0xba1⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x2c, extendPacket8 0x34, extendPacket8 0x780⟩,
      ⟨extendPacket8 0x7, extendPacket8 0x53, extendPacket8 0x348⟩,
      ⟨extendPacket8 0x4c, extendPacket8 0x54, extendPacket8 0x4c8⟩], [
      ⟨0, 1, extendPacket8 0x2208⟩,
      ⟨0, 4, extendPacket8 0x208a⟩,
      ⟨0, 5, extendPacket8 0x490⟩,
      ⟨0, 6, extendPacket8 0x550⟩,
      ⟨1, 2, extendPacket8 0x2208⟩,
      ⟨1, 4, extendPacket8 0x2208⟩,
      ⟨1, 5, extendPacket8 0x291⟩,
      ⟨1, 6, extendPacket8 0x351⟩,
      ⟨2, 4, extendPacket8 0x2208⟩,
      ⟨2, 5, extendPacket8 0x1c0⟩,
      ⟨2, 6, extendPacket8 0x1c0⟩]⟩,
    ⟨8, [
      ⟨extendPacket8 0xaa, extendPacket8 0xe, extendPacket8 0x186⟩,
      ⟨extendPacket8 0x25, extendPacket8 0x79, extendPacket8 0x505⟩,
      ⟨extendPacket8 0x2d, extendPacket8 0x7d, extendPacket8 0x285⟩,
      ⟨extendPacket8 0xa2, extendPacket8 0xa, extendPacket8 0x606⟩], [
      ⟨0, 2, extendPacket8 0xef1⟩,
      ⟨0, 4, extendPacket8 0x490⟩,
      ⟨0, 5, extendPacket8 0x490⟩,
      ⟨0, 6, extendPacket8 0xda0⟩,
      ⟨1, 2, extendPacket8 0x7d2⟩,
      ⟨1, 4, extendPacket8 0x291⟩,
      ⟨1, 5, extendPacket8 0x291⟩,
      ⟨2, 4, extendPacket8 0x1c0⟩,
      ⟨2, 5, extendPacket8 0x1c0⟩,
      ⟨2, 6, extendPacket8 0xba1⟩]⟩,
    ⟨8, [
      ⟨extendPacket8 0xe1, extendPacket8 0x9, extendPacket8 0x4411⟩,
      ⟨extendPacket8 0xe9, extendPacket8 0xd, extendPacket8 0x2211⟩,
      ⟨extendPacket8 0x55, extendPacket8 0x11, extendPacket8 0x2409⟩,
      ⟨extendPacket8 0xe7, extendPacket8 0x13, extendPacket8 0x4209⟩], [
      ⟨0, 1, extendPacket8 0x6001⟩,
      ⟨0, 2, extendPacket8 0x13⟩,
      ⟨0, 3, extendPacket8 0x4408⟩,
      ⟨0, 4, extendPacket8 0x6482⟩,
      ⟨1, 2, extendPacket8 0x2208⟩,
      ⟨1, 3, extendPacket8 0x2208⟩,
      ⟨1, 4, extendPacket8 0x2208⟩]⟩,
    ⟨8, [
      ⟨extendPacket8 0xf, extendPacket8 0x57, extendPacket8 0x140a⟩,
      ⟨extendPacket8 0x17, extendPacket8 0x5b, extendPacket8 0xa0a⟩,
      ⟨extendPacket8 0xb2, extendPacket8 0x2, extendPacket8 0x1e00⟩], [
      ⟨0, 1, extendPacket8 0x7460⟩,
      ⟨0, 2, extendPacket8 0x342⟩,
      ⟨0, 3, extendPacket8 0x8f0⟩,
      ⟨0, 4, extendPacket8 0x6c72⟩,
      ⟨0, 6, extendPacket8 0xda0⟩,
      ⟨1, 2, extendPacket8 0x352b⟩,
      ⟨1, 3, extendPacket8 0x221b⟩,
      ⟨1, 4, extendPacket8 0x70f0⟩,
      ⟨1, 6, extendPacket8 0x13a0⟩,
      ⟨2, 4, extendPacket8 0x2208⟩,
      ⟨3, 4, extendPacket8 0x208a⟩]⟩,
    ⟨8, [
      ⟨extendPacket8 0x1f, extendPacket8 0x5f, extendPacket8 0x3003⟩,
      ⟨extendPacket8 0x23, extendPacket8 0x63, extendPacket8 0x303⟩,
      ⟨extendPacket8 0xf9, extendPacket8 0x5, extendPacket8 0x3300⟩], [
      ⟨0, 1, extendPacket8 0x6600⟩,
      ⟨0, 2, extendPacket8 0xf31⟩,
      ⟨0, 3, extendPacket8 0x13⟩,
      ⟨0, 4, extendPacket8 0x6001⟩,
      ⟨0, 5, extendPacket8 0x13⟩,
      ⟨0, 6, extendPacket8 0x930⟩,
      ⟨1, 2, extendPacket8 0x612⟩,
      ⟨1, 3, extendPacket8 0x307b⟩,
      ⟨1, 4, extendPacket8 0x70e3⟩,
      ⟨1, 5, extendPacket8 0x13⟩,
      ⟨1, 6, extendPacket8 0x3339⟩,
      ⟨2, 5, extendPacket8 0x342⟩,
      ⟨2, 6, extendPacket8 0x923⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_737
