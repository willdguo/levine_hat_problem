import Levine.ChartWalshData.SignedPivot4_3973Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot4_3973

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 4 3973 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3973 ledger0.rates packet4 = true)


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
def block4 : Section.Block 4 3973 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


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
theorem paid4 : Section.Scores.paid block4 = true :=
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
def extendPacket5 := widen 8 0 0

def packet5 : Section.Packet :=
  ⟨0, masks 8 0 [0x24], 7, ![
    ⟨extendPacket5 0x51, extendPacket5 0x5241⟩,
    ⟨extendPacket5 0xc2, extendPacket5 0x2062⟩,
    ⟨extendPacket5 0x48, extendPacket5 0x7880⟩,
    ⟨extendPacket5 0xc0, extendPacket5 0x4604⟩,
    ⟨extendPacket5 0x34, extendPacket5 0x7808⟩,
    ⟨extendPacket5 0x40, extendPacket5 0x700⟩,
    ⟨extendPacket5 0xd0, extendPacket5 0x4610⟩], [
    ⟨16, [
      ⟨extendPacket5 0x48, extendPacket5 0x4, extendPacket5 0x7800⟩,
      ⟨extendPacket5 0x91, extendPacket5 0x9, extendPacket5 0x1441⟩,
      ⟨extendPacket5 0x11, extendPacket5 0x21, extendPacket5 0x4141⟩,
      ⟨extendPacket5 0x13, extendPacket5 0x2b, extendPacket5 0x2222⟩,
      ⟨extendPacket5 0x1a, extendPacket5 0x66, extendPacket5 0x8a2⟩,
      ⟨extendPacket5 0x18, extendPacket5 0x6c, extendPacket5 0x780⟩], [
      ⟨0, 1, extendPacket5 0x13be⟩,
      ⟨0, 2, extendPacket5 0x3040⟩,
      ⟨0, 3, extendPacket5 0x5301⟩,
      ⟨0, 5, extendPacket5 0x5301⟩,
      ⟨0, 6, extendPacket5 0x1688⟩,
      ⟨1, 2, extendPacket5 0x38ea⟩,
      ⟨1, 3, extendPacket5 0x20eb⟩,
      ⟨1, 5, extendPacket5 0x20c9⟩,
      ⟨1, 6, extendPacket5 0x22⟩,
      ⟨2, 3, extendPacket5 0x4589⟩,
      ⟨2, 5, extendPacket5 0x1b14⟩,
      ⟨2, 6, extendPacket5 0x1801⟩,
      ⟨3, 5, extendPacket5 0x4589⟩,
      ⟨3, 6, extendPacket5 0x601⟩,
      ⟨5, 6, extendPacket5 0x4388⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x34, extendPacket5 0x10, extendPacket5 0x7800⟩,
      ⟨extendPacket5 0x74, extendPacket5 0x30, extendPacket5 0x2d00⟩,
      ⟨extendPacket5 0xfc, extendPacket5 0x3c, extendPacket5 0x408c⟩,
      ⟨extendPacket5 0x81, extendPacket5 0x41, extendPacket5 0x1441⟩,
      ⟨extendPacket5 0x75, extendPacket5 0x59, extendPacket5 0x55⟩,
      ⟨extendPacket5 0xec, extendPacket5 0x74, extendPacket5 0x198⟩], [
      ⟨0, 2, extendPacket5 0x4b00⟩,
      ⟨0, 3, extendPacket5 0x46df⟩,
      ⟨0, 4, extendPacket5 0x1b57⟩,
      ⟨0, 5, extendPacket5 0x10ca⟩,
      ⟨0, 6, extendPacket5 0x139c⟩,
      ⟨1, 5, extendPacket5 0x20c9⟩,
      ⟨2, 3, extendPacket5 0xb9d⟩,
      ⟨2, 5, extendPacket5 0x1b14⟩,
      ⟨2, 6, extendPacket5 0xb9d⟩,
      ⟨3, 4, extendPacket5 0xe89⟩,
      ⟨3, 5, extendPacket5 0x469c⟩,
      ⟨3, 6, extendPacket5 0x514⟩,
      ⟨4, 6, extendPacket5 0x888⟩,
      ⟨5, 6, extendPacket5 0x315⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x19, extendPacket5 0x5, extendPacket5 0x20c1⟩,
      ⟨extendPacket5 0x2, extendPacket5 0xa, extendPacket5 0x2442⟩,
      ⟨extendPacket5 0x1b, extendPacket5 0xf, extendPacket5 0x483⟩], [
      ⟨0, 1, extendPacket5 0x43⟩,
      ⟨0, 2, extendPacket5 0x6054⟩,
      ⟨0, 3, extendPacket5 0x4589⟩,
      ⟨1, 2, extendPacket5 0x208a⟩,
      ⟨1, 3, extendPacket5 0x20c9⟩,
      ⟨2, 3, extendPacket5 0x4589⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x7e, extendPacket5 0x1e, extendPacket5 0x606⟩,
      ⟨extendPacket5 0x8, extendPacket5 0x24, extendPacket5 0x780⟩,
      ⟨extendPacket5 0xa, extendPacket5 0x2e, extendPacket5 0x186⟩], [
      ⟨0, 1, extendPacket5 0x139c⟩,
      ⟨0, 3, extendPacket5 0x1688⟩,
      ⟨0, 4, extendPacket5 0x356⟩,
      ⟨0, 5, extendPacket5 0x642⟩,
      ⟨1, 2, extendPacket5 0x1089⟩,
      ⟨1, 3, extendPacket5 0x601⟩,
      ⟨1, 4, extendPacket5 0x43⟩,
      ⟨1, 5, extendPacket5 0x356⟩,
      ⟨2, 3, extendPacket5 0x1089⟩,
      ⟨3, 4, extendPacket5 0x514⟩,
      ⟨3, 5, extendPacket5 0x514⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x76, extendPacket5 0x3a, extendPacket5 0x66⟩,
      ⟨extendPacket5 0xb, extendPacket5 0x47, extendPacket5 0x33⟩,
      ⟨extendPacket5 0x9, extendPacket5 0x4d, extendPacket5 0x55⟩], [
      ⟨0, 1, extendPacket5 0x20eb⟩,
      ⟨0, 2, extendPacket5 0x6054⟩,
      ⟨0, 3, extendPacket5 0x5615⟩,
      ⟨0, 4, extendPacket5 0x356⟩,
      ⟨0, 5, extendPacket5 0x40de⟩,
      ⟨0, 6, extendPacket5 0x642⟩,
      ⟨1, 2, extendPacket5 0x22⟩,
      ⟨1, 3, extendPacket5 0x337⟩,
      ⟨1, 4, extendPacket5 0x22⟩,
      ⟨1, 5, extendPacket5 0x22⟩,
      ⟨1, 6, extendPacket5 0x337⟩,
      ⟨2, 3, extendPacket5 0x5014⟩,
      ⟨3, 4, extendPacket5 0x315⟩,
      ⟨3, 5, extendPacket5 0x409d⟩,
      ⟨3, 6, extendPacket5 0x315⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x77, extendPacket5 0x53, extendPacket5 0xc21⟩,
      ⟨extendPacket5 0x3, extendPacket5 0x63, extendPacket5 0x3003⟩,
      ⟨extendPacket5 0x1, extendPacket5 0x69, extendPacket5 0x1441⟩,
      ⟨extendPacket5 0xdb, extendPacket5 0x7, extendPacket5 0x8a2⟩,
      ⟨extendPacket5 0xd9, extendPacket5 0xd, extendPacket5 0x20c1⟩], [
      ⟨0, 1, extendPacket5 0x139c⟩,
      ⟨0, 2, extendPacket5 0x1801⟩,
      ⟨0, 3, extendPacket5 0x642⟩,
      ⟨0, 4, extendPacket5 0x1b57⟩,
      ⟨0, 5, extendPacket5 0x642⟩,
      ⟨0, 6, extendPacket5 0x1089⟩,
      ⟨1, 2, extendPacket5 0x20eb⟩,
      ⟨1, 3, extendPacket5 0x26c8⟩,
      ⟨1, 4, extendPacket5 0x61⟩,
      ⟨1, 5, extendPacket5 0x208a⟩,
      ⟨1, 6, extendPacket5 0x20eb⟩,
      ⟨2, 3, extendPacket5 0x1089⟩,
      ⟨2, 4, extendPacket5 0x1801⟩,
      ⟨2, 6, extendPacket5 0x1801⟩,
      ⟨3, 4, extendPacket5 0x601⟩,
      ⟨3, 5, extendPacket5 0x601⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x12, extendPacket5 0x42, extendPacket5 0x2222⟩,
      ⟨extendPacket5 0x8a, extendPacket5 0x6, extendPacket5 0x8a2⟩,
      ⟨extendPacket5 0x88, extendPacket5 0xc, extendPacket5 0x2a80⟩], [
      ⟨0, 1, extendPacket5 0x139c⟩,
      ⟨0, 2, extendPacket5 0x356⟩,
      ⟨0, 3, extendPacket5 0x642⟩,
      ⟨0, 6, extendPacket5 0x642⟩,
      ⟨1, 2, extendPacket5 0x38ea⟩,
      ⟨1, 3, extendPacket5 0x20c9⟩,
      ⟨1, 6, extendPacket5 0x20eb⟩,
      ⟨2, 3, extendPacket5 0x888⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3973
