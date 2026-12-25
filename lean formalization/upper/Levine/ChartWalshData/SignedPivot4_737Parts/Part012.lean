import Levine.ChartWalshData.SignedPivot4_737Parts.Part011

namespace Levine.ChartWalshPrice.SignedPivot4_737

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet6_ok : packet6.valid 4 737 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 737 ledger0.rates packet6 = true)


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
def block6 : Section.Block 4 737 := ⟨ledger0, packet6, ⟨packet6_ok⟩⟩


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
theorem paid6 : Section.Scores.paid block6 = true :=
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
def extendPacket7 := widen 8 0 0

def packet7 : Section.Packet :=
  ⟨0, masks 8 0 [0x24], 7, ![
    ⟨extendPacket7 0xd1, extendPacket7 0x4c41⟩,
    ⟨extendPacket7 0x92, extendPacket7 0x7e42⟩,
    ⟨extendPacket7 0x8, extendPacket7 0x7f80⟩,
    ⟨extendPacket7 0x10, extendPacket7 0x4⟩,
    ⟨extendPacket7 0xa4, extendPacket7 0x6008⟩,
    ⟨extendPacket7 0xc0, extendPacket7 0x1910⟩,
    ⟨extendPacket7 0x80, extendPacket7 0x1820⟩], [
    ⟨16, [
      ⟨extendPacket7 0x18, extendPacket7 0xc, extendPacket7 0x780⟩,
      ⟨extendPacket7 0x26, extendPacket7 0x1a, extendPacket7 0x606⟩,
      ⟨extendPacket7 0x2e, extendPacket7 0x1e, extendPacket7 0x186⟩,
      ⟨extendPacket7 0x1, extendPacket7 0x29, extendPacket7 0x55⟩,
      ⟨extendPacket7 0x9, extendPacket7 0x2d, extendPacket7 0x55⟩], [
      ⟨0, 2, extendPacket7 0x923⟩,
      ⟨0, 4, extendPacket7 0x4c0⟩,
      ⟨0, 5, extendPacket7 0x960⟩,
      ⟨1, 2, extendPacket7 0x7d2⟩,
      ⟨1, 4, extendPacket7 0x2c1⟩,
      ⟨1, 5, extendPacket7 0x2c1⟩,
      ⟨2, 4, extendPacket7 0x190⟩,
      ⟨2, 5, extendPacket7 0xa31⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x43, extendPacket7 0x3, extendPacket7 0x3003⟩,
      ⟨extendPacket7 0x27, extendPacket7 0x33, extendPacket7 0x4209⟩,
      ⟨extendPacket7 0x2f, extendPacket7 0x37, extendPacket7 0x140a⟩,
      ⟨extendPacket7 0x12, extendPacket7 0x42, extendPacket7 0x6600⟩], [
      ⟨0, 1, extendPacket7 0x6600⟩,
      ⟨0, 4, extendPacket7 0x483⟩,
      ⟨0, 5, extendPacket7 0x444b⟩,
      ⟨0, 6, extendPacket7 0x4408⟩,
      ⟨1, 2, extendPacket7 0x352b⟩,
      ⟨1, 4, extendPacket7 0x70b3⟩,
      ⟨1, 5, extendPacket7 0x13e3⟩,
      ⟨1, 6, extendPacket7 0x2208⟩,
      ⟨2, 4, extendPacket7 0x2208⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x6c, extendPacket7 0x34, extendPacket7 0x618⟩,
      ⟨extendPacket7 0x2c, extendPacket7 0x54, extendPacket7 0x2a8⟩,
      ⟨extendPacket7 0x3, extendPacket7 0x63, extendPacket7 0x33⟩,
      ⟨extendPacket7 0xb, extendPacket7 0x67, extendPacket7 0x483⟩], [
      ⟨0, 1, extendPacket7 0xc30⟩,
      ⟨0, 2, extendPacket7 0x1d3⟩,
      ⟨0, 4, extendPacket7 0xc30⟩,
      ⟨0, 5, extendPacket7 0x190⟩,
      ⟨0, 6, extendPacket7 0xc30⟩,
      ⟨1, 2, extendPacket7 0x1d3⟩,
      ⟨1, 5, extendPacket7 0x2398⟩,
      ⟨1, 6, extendPacket7 0x2839⟩,
      ⟨2, 4, extendPacket7 0x190⟩,
      ⟨2, 5, extendPacket7 0x8b3⟩,
      ⟨2, 6, extendPacket7 0xa31⟩,
      ⟨4, 5, extendPacket7 0x211a⟩,
      ⟨4, 6, extendPacket7 0x2839⟩,
      ⟨5, 6, extendPacket7 0x8b3⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x8, extendPacket7 0x4, extendPacket7 0x3300⟩,
      ⟨extendPacket7 0x11, extendPacket7 0x21, extendPacket7 0x1111⟩,
      ⟨extendPacket7 0x19, extendPacket7 0x25, extendPacket7 0x2211⟩], [
      ⟨0, 1, extendPacket7 0x3038⟩,
      ⟨0, 2, extendPacket7 0x351⟩,
      ⟨1, 2, extendPacket7 0x1161⟩,
      ⟨1, 5, extendPacket7 0x31a8⟩,
      ⟨2, 5, extendPacket7 0x312⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x1a, extendPacket7 0x46, extendPacket7 0x1860⟩,
      ⟨extendPacket7 0x2, extendPacket7 0x4a, extendPacket7 0x6060⟩,
      ⟨extendPacket7 0x24, extendPacket7 0x50, extendPacket7 0x7800⟩], [
      ⟨0, 1, extendPacket7 0x1e00⟩,
      ⟨0, 2, extendPacket7 0x642⟩,
      ⟨0, 3, extendPacket7 0x4838⟩,
      ⟨0, 4, extendPacket7 0x8f0⟩,
      ⟨0, 6, extendPacket7 0x1842⟩,
      ⟨1, 2, extendPacket7 0x1431⟩,
      ⟨1, 3, extendPacket7 0x20c9⟩,
      ⟨1, 4, extendPacket7 0x70f0⟩,
      ⟨1, 6, extendPacket7 0x2c1⟩,
      ⟨2, 6, extendPacket7 0xa31⟩,
      ⟨3, 6, extendPacket7 0x8b3⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0xa, extendPacket7 0x4e, extendPacket7 0x1980⟩,
      ⟨extendPacket7 0x13, extendPacket7 0x6b, extendPacket7 0x3300⟩,
      ⟨extendPacket7 0x1b, extendPacket7 0x6f, extendPacket7 0x4c80⟩,
      ⟨extendPacket7 0x92, extendPacket7 0x2, extendPacket7 0x6600⟩], [
      ⟨0, 1, extendPacket7 0x3038⟩,
      ⟨0, 2, extendPacket7 0x4fea⟩,
      ⟨0, 3, extendPacket7 0x4408⟩,
      ⟨0, 5, extendPacket7 0x4408⟩,
      ⟨0, 6, extendPacket7 0x4408⟩,
      ⟨1, 2, extendPacket7 0x1161⟩,
      ⟨1, 3, extendPacket7 0x2208⟩,
      ⟨1, 5, extendPacket7 0x31a8⟩,
      ⟨1, 6, extendPacket7 0x2208⟩,
      ⟨2, 5, extendPacket7 0xba1⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0x8a, extendPacket7 0xe, extendPacket7 0x186⟩,
      ⟨extendPacket7 0x25, extendPacket7 0x79, extendPacket7 0x505⟩,
      ⟨extendPacket7 0x2d, extendPacket7 0x7d, extendPacket7 0x285⟩,
      ⟨extendPacket7 0x82, extendPacket7 0xa, extendPacket7 0x606⟩], [
      ⟨0, 2, extendPacket7 0xef1⟩,
      ⟨0, 4, extendPacket7 0x4c0⟩,
      ⟨0, 5, extendPacket7 0xda0⟩,
      ⟨0, 6, extendPacket7 0x4c0⟩,
      ⟨1, 2, extendPacket7 0x7d2⟩,
      ⟨1, 4, extendPacket7 0x2c1⟩,
      ⟨1, 6, extendPacket7 0x2c1⟩,
      ⟨2, 4, extendPacket7 0x190⟩,
      ⟨2, 5, extendPacket7 0xba1⟩,
      ⟨2, 6, extendPacket7 0x190⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_737
