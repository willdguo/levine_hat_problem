import Levine.ChartWalshData.SignedPivot4_3903Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot4_3903

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet5_ok : packet5.valid 4 3903 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3903 ledger0.rates packet5 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3903


namespace Levine.ChartWalshPrice.SignedPivot4_3903

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block5 : Section.Block 4 3903 := ⟨ledger0, packet5, ⟨packet5_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3903


namespace Levine.ChartWalshPrice.SignedPivot4_3903

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid5 : Section.Scores.paid block5 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3903


namespace Levine.ChartWalshPrice.SignedPivot4_3903

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket6 := widen 8 0 0

def packet6 : Section.Packet :=
  ⟨0, masks 8 0 [0x78], 7, ![
    ⟨extendPacket6 0xd1, extendPacket6 0x4a41⟩,
    ⟨extendPacket6 0xe2, extendPacket6 0x7902⟩,
    ⟨extendPacket6 0x34, extendPacket6 0x7808⟩,
    ⟨extendPacket6 0x80, extendPacket6 0x1904⟩,
    ⟨extendPacket6 0x50, extendPacket6 0x610⟩,
    ⟨extendPacket6 0x60, extendPacket6 0x660⟩,
    ⟨extendPacket6 0xc8, extendPacket6 0x6080⟩], [
    ⟨16, [
      ⟨extendPacket6 0xb4, extendPacket6 0xc, extendPacket6 0x210c⟩,
      ⟨extendPacket6 0x56, extendPacket6 0xe, extendPacket6 0x1806⟩,
      ⟨extendPacket6 0x2, extendPacket6 0x2a, extendPacket6 0x66⟩,
      ⟨extendPacket6 0x5, extendPacket6 0x2d, extendPacket6 0x2d⟩,
      ⟨extendPacket6 0x19, extendPacket6 0x41, extendPacket6 0x20c1⟩,
      ⟨extendPacket6 0x2a, extendPacket6 0x42, extendPacket6 0x1980⟩], [
      ⟨0, 1, extendPacket6 0x1108⟩,
      ⟨0, 2, extendPacket6 0x106f⟩,
      ⟨0, 3, extendPacket6 0x167⟩,
      ⟨0, 5, extendPacket6 0x61⟩,
      ⟨0, 6, extendPacket6 0x20eb⟩,
      ⟨1, 2, extendPacket6 0x3182⟩,
      ⟨1, 3, extendPacket6 0x1108⟩,
      ⟨1, 5, extendPacket6 0x86e⟩,
      ⟨1, 6, extendPacket6 0x398d⟩,
      ⟨2, 3, extendPacket6 0x2885⟩,
      ⟨2, 5, extendPacket6 0x86e⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x34, extendPacket6 0x4, extendPacket6 0x7800⟩,
      ⟨extendPacket6 0x7, extendPacket6 0x7, extendPacket6 0x4803⟩,
      ⟨extendPacket6 0x62, extendPacket6 0xa, extendPacket6 0x6006⟩,
      ⟨extendPacket6 0x1, extendPacket6 0x19, extendPacket6 0x5005⟩], [
      ⟨0, 1, extendPacket6 0x80f⟩,
      ⟨0, 2, extendPacket6 0x1801⟩,
      ⟨0, 3, extendPacket6 0x80f⟩,
      ⟨0, 4, extendPacket6 0x408b⟩,
      ⟨1, 2, extendPacket6 0x3182⟩,
      ⟨1, 3, extendPacket6 0x100e⟩,
      ⟨1, 4, extendPacket6 0x1108⟩,
      ⟨2, 3, extendPacket6 0x2983⟩,
      ⟨3, 4, extendPacket6 0x106⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0xd1, extendPacket6 0x1, extendPacket6 0xa41⟩,
      ⟨extendPacket6 0x6, extendPacket6 0x1e, extendPacket6 0xc12⟩,
      ⟨extendPacket6 0x60, extendPacket6 0x20, extendPacket6 0x660⟩,
      ⟨extendPacket6 0x3, extendPacket6 0x33, extendPacket6 0x33⟩], [
      ⟨0, 1, extendPacket6 0xa5f⟩,
      ⟨0, 4, extendPacket6 0xc3f⟩,
      ⟨0, 5, extendPacket6 0xe6f⟩,
      ⟨1, 2, extendPacket6 0x106⟩,
      ⟨1, 3, extendPacket6 0x208a⟩,
      ⟨1, 4, extendPacket6 0x601⟩,
      ⟨1, 5, extendPacket6 0x86e⟩,
      ⟨2, 3, extendPacket6 0x2983⟩,
      ⟨2, 4, extendPacket6 0x430⟩,
      ⟨3, 4, extendPacket6 0x430⟩,
      ⟨4, 5, extendPacket6 0x430⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0xb1, extendPacket6 0x21, extendPacket6 0xc21⟩,
      ⟨extendPacket6 0x1f, extendPacket6 0x5f, extendPacket6 0x1089⟩,
      ⟨extendPacket6 0x1c, extendPacket6 0x6c, extendPacket6 0x528⟩,
      ⟨extendPacket6 0x1a, extendPacket6 0x72, extendPacket6 0x1980⟩], [
      ⟨0, 1, extendPacket6 0x5085⟩,
      ⟨0, 2, extendPacket6 0xa5f⟩,
      ⟨0, 3, extendPacket6 0x42db⟩,
      ⟨0, 4, extendPacket6 0x80f⟩,
      ⟨0, 5, extendPacket6 0xc3f⟩,
      ⟨0, 6, extendPacket6 0x42db⟩,
      ⟨1, 2, extendPacket6 0x398d⟩,
      ⟨1, 3, extendPacket6 0x7109⟩,
      ⟨1, 4, extendPacket6 0x909⟩,
      ⟨1, 5, extendPacket6 0x3084⟩,
      ⟨1, 6, extendPacket6 0x6001⟩,
      ⟨2, 4, extendPacket6 0xe0e⟩,
      ⟨2, 5, extendPacket6 0x86e⟩,
      ⟨2, 6, extendPacket6 0x2885⟩,
      ⟨3, 4, extendPacket6 0x601⟩,
      ⟨3, 5, extendPacket6 0x61⟩,
      ⟨3, 6, extendPacket6 0x208a⟩,
      ⟨4, 6, extendPacket6 0x601⟩,
      ⟨5, 6, extendPacket6 0x20eb⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x4, extendPacket6 0x34, extendPacket6 0x7800⟩,
      ⟨extendPacket6 0x1e, extendPacket6 0x46, extendPacket6 0x6180⟩,
      ⟨extendPacket6 0x18, extendPacket6 0x58, extendPacket6 0x1980⟩], [
      ⟨0, 4, extendPacket6 0x4884⟩,
      ⟨0, 5, extendPacket6 0x4884⟩,
      ⟨1, 2, extendPacket6 0x3084⟩,
      ⟨1, 3, extendPacket6 0x1108⟩,
      ⟨1, 4, extendPacket6 0x909⟩,
      ⟨1, 5, extendPacket6 0x3084⟩,
      ⟨1, 6, extendPacket6 0x5085⟩,
      ⟨2, 3, extendPacket6 0x2983⟩,
      ⟨2, 6, extendPacket6 0x2885⟩,
      ⟨3, 6, extendPacket6 0x208a⟩,
      ⟨4, 6, extendPacket6 0x208a⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x1b, extendPacket6 0x6b, extendPacket6 0x4c80⟩,
      ⟨extendPacket6 0x1d, extendPacket6 0x75, extendPacket6 0x5280⟩,
      ⟨extendPacket6 0xb5, extendPacket6 0x15, extendPacket6 0x1441⟩,
      ⟨extendPacket6 0xd0, extendPacket6 0x18, extendPacket6 0xa14⟩,
      ⟨extendPacket6 0xe3, extendPacket6 0x1b, extendPacket6 0x55⟩], [
      ⟨0, 1, extendPacket6 0x48e5⟩,
      ⟨0, 2, extendPacket6 0x48e5⟩,
      ⟨0, 3, extendPacket6 0x48e5⟩,
      ⟨0, 4, extendPacket6 0x42ba⟩,
      ⟨1, 2, extendPacket6 0x2885⟩,
      ⟨1, 3, extendPacket6 0x2885⟩,
      ⟨1, 4, extendPacket6 0x2cb5⟩,
      ⟨1, 5, extendPacket6 0x1801⟩,
      ⟨1, 6, extendPacket6 0x3084⟩,
      ⟨2, 4, extendPacket6 0x601⟩,
      ⟨2, 6, extendPacket6 0x2885⟩,
      ⟨3, 4, extendPacket6 0x601⟩,
      ⟨3, 6, extendPacket6 0x208a⟩,
      ⟨4, 5, extendPacket6 0x601⟩,
      ⟨4, 6, extendPacket6 0x268b⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x81, extendPacket6 0x11, extendPacket6 0x4411⟩,
      ⟨extendPacket6 0xb2, extendPacket6 0x12, extendPacket6 0x4b00⟩,
      ⟨extendPacket6 0x86, extendPacket6 0x16, extendPacket6 0x618⟩,
      ⟨extendPacket6 0xe4, extendPacket6 0x1c, extendPacket6 0x210c⟩,
      ⟨extendPacket6 0x35, extendPacket6 0x1d, extendPacket6 0x2805⟩], [
      ⟨0, 1, extendPacket6 0x6908⟩,
      ⟨0, 2, extendPacket6 0x231⟩,
      ⟨0, 3, extendPacket6 0x418d⟩,
      ⟨0, 4, extendPacket6 0x430⟩,
      ⟨1, 2, extendPacket6 0x909⟩,
      ⟨1, 3, extendPacket6 0x6908⟩,
      ⟨1, 4, extendPacket6 0x430⟩,
      ⟨2, 3, extendPacket6 0x208a⟩,
      ⟨2, 4, extendPacket6 0x430⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0xe2, extendPacket6 0x2, extendPacket6 0x7800⟩,
      ⟨extendPacket6 0x51, extendPacket6 0x9, extendPacket6 0x5005⟩,
      ⟨extendPacket6 0xb3, extendPacket6 0xb, extendPacket6 0x2805⟩], [
      ⟨0, 1, extendPacket6 0x7109⟩,
      ⟨0, 3, extendPacket6 0x4982⟩,
      ⟨1, 3, extendPacket6 0x3084⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x33, extendPacket6 0x3, extendPacket6 0x3003⟩,
      ⟨extendPacket6 0xe5, extendPacket6 0x5, extendPacket6 0x3048⟩,
      ⟨extendPacket6 0x57, extendPacket6 0x17, extendPacket6 0x4b⟩], [
      ⟨0, 1, extendPacket6 0x1860⟩,
      ⟨0, 2, extendPacket6 0x1801⟩,
      ⟨0, 4, extendPacket6 0x61⟩,
      ⟨1, 2, extendPacket6 0x388b⟩,
      ⟨1, 4, extendPacket6 0x80f⟩,
      ⟨2, 4, extendPacket6 0x80f⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3903
