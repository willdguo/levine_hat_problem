import Levine.ChartWalshData.SignedPivot3_1116Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot3_1116

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 7 0 0

def packet4 : Section.Packet :=
  ⟨0, masks 7 0 [0x59], 6, ![
    ⟨extendPacket4 0x52, extendPacket4 0x6202⟩,
    ⟨extendPacket4 0x3c, extendPacket4 0x688⟩,
    ⟨extendPacket4 0x61, extendPacket4 0x5041⟩,
    ⟨extendPacket4 0x20, extendPacket4 0x144⟩,
    ⟨extendPacket4 0x48, extendPacket4 0x7bd0⟩,
    ⟨extendPacket4 0x70, extendPacket4 0x520⟩], [
    ⟨16, [
      ⟨extendPacket4 0x41, extendPacket4 0xc, extendPacket4 0x5005⟩,
      ⟨extendPacket4 0x13, extendPacket4 0xd, extendPacket4 0x3300⟩,
      ⟨extendPacket4 0x4c, extendPacket4 0x22, extendPacket4 0x2a8⟩,
      ⟨extendPacket4 0x1e, extendPacket4 0x23, extendPacket4 0x208a⟩,
      ⟨extendPacket4 0x11, extendPacket4 0x24, extendPacket4 0x4141⟩,
      ⟨extendPacket4 0x2, extendPacket4 0x29, extendPacket4 0x66⟩], [
      ⟨0, 1, extendPacket4 0x621b⟩,
      ⟨0, 2, extendPacket4 0x324c⟩,
      ⟨0, 3, extendPacket4 0x624e⟩,
      ⟨0, 4, extendPacket4 0xcd⟩,
      ⟨0, 5, extendPacket4 0x233c⟩,
      ⟨1, 2, extendPacket4 0x4046⟩,
      ⟨1, 3, extendPacket4 0x161⟩,
      ⟨1, 5, extendPacket4 0x134⟩,
      ⟨2, 3, extendPacket4 0x55⟩,
      ⟨2, 5, extendPacket4 0x4013⟩,
      ⟨3, 5, extendPacket4 0x134⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x1a, extendPacket4 0x11, extendPacket4 0x942⟩,
      ⟨extendPacket4 0x15, extendPacket4 0x16, extendPacket4 0x909⟩,
      ⟨extendPacket4 0x6, extendPacket4 0x1b, extendPacket4 0x1e⟩,
      ⟨extendPacket4 0x9, extendPacket4 0x1c, extendPacket4 0x55⟩], [
      ⟨0, 1, extendPacket4 0x408b⟩,
      ⟨0, 3, extendPacket4 0x32e⟩,
      ⟨0, 4, extendPacket4 0x8dd⟩,
      ⟨1, 2, extendPacket4 0x408b⟩,
      ⟨1, 3, extendPacket4 0x32e⟩,
      ⟨1, 4, extendPacket4 0x810⟩,
      ⟨2, 3, extendPacket4 0x55⟩,
      ⟨2, 4, extendPacket4 0x9bc⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0xd, extendPacket4 0x2e, extendPacket4 0x5028⟩,
      ⟨extendPacket4 0x4, extendPacket4 0x32, extendPacket4 0x1818⟩,
      ⟨extendPacket4 0xb, extendPacket4 0x35, extendPacket4 0x4830⟩], [
      ⟨0, 1, extendPacket4 0x4291⟩,
      ⟨0, 3, extendPacket4 0x4368⟩,
      ⟨0, 4, extendPacket4 0x4ad4⟩,
      ⟨0, 5, extendPacket4 0x134⟩,
      ⟨1, 2, extendPacket4 0x98⟩,
      ⟨1, 3, extendPacket4 0x37b⟩,
      ⟨1, 4, extendPacket4 0xa5f⟩,
      ⟨1, 5, extendPacket4 0x134⟩,
      ⟨2, 3, extendPacket4 0x1170⟩,
      ⟨2, 4, extendPacket4 0x19f8⟩,
      ⟨3, 4, extendPacket4 0x161⟩,
      ⟨3, 5, extendPacket4 0x161⟩,
      ⟨4, 5, extendPacket4 0x161⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0xf, extendPacket4 0x7, extendPacket4 0x4c8⟩,
      ⟨extendPacket4 0x1c, extendPacket4 0xa, extendPacket4 0x4c8⟩], [
      ⟨0, 1, extendPacket4 0x428⟩,
      ⟨0, 3, extendPacket4 0x4209⟩,
      ⟨0, 4, extendPacket4 0xcd⟩,
      ⟨1, 2, extendPacket4 0x428⟩,
      ⟨1, 3, extendPacket4 0x6aa⟩,
      ⟨2, 3, extendPacket4 0x4172⟩,
      ⟨2, 4, extendPacket4 0x1ac⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x18, extendPacket4 0x38, extendPacket4 0x2a80⟩,
      ⟨extendPacket4 0x17, extendPacket4 0x3f, extendPacket4 0xa0a⟩,
      ⟨extendPacket4 0x6e, extendPacket4 0x3, extendPacket4 0x208a⟩], [
      ⟨0, 1, extendPacket4 0x2290⟩,
      ⟨0, 2, extendPacket4 0x21a⟩,
      ⟨0, 3, extendPacket4 0x2012⟩,
      ⟨0, 4, extendPacket4 0x2802⟩,
      ⟨0, 5, extendPacket4 0x2012⟩,
      ⟨1, 2, extendPacket4 0x98⟩,
      ⟨1, 3, extendPacket4 0x98⟩,
      ⟨1, 4, extendPacket4 0x888⟩,
      ⟨1, 5, extendPacket4 0x98⟩,
      ⟨2, 4, extendPacket4 0x888⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x33, extendPacket4 0x5, extendPacket4 0x3003⟩,
      ⟨extendPacket4 0x72, extendPacket4 0x9, extendPacket4 0x6006⟩,
      ⟨extendPacket4 0x7d, extendPacket4 0xe, extendPacket4 0x5005⟩], [
      ⟨0, 2, extendPacket4 0x725f⟩,
      ⟨0, 3, extendPacket4 0x2047⟩,
      ⟨1, 2, extendPacket4 0x52d5⟩,
      ⟨1, 3, extendPacket4 0x55⟩,
      ⟨2, 3, extendPacket4 0x1125⟩,
      ⟨2, 4, extendPacket4 0x1ac⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1116


namespace Levine.ChartWalshPrice.SignedPivot3_1116

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 3 1116 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 1116 ledger0.rates packet4 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1116


namespace Levine.ChartWalshPrice.SignedPivot3_1116

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block4 : Section.Block 3 1116 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1116


namespace Levine.ChartWalshPrice.SignedPivot3_1116

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid4 : Section.Scores.paid block4 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1116
