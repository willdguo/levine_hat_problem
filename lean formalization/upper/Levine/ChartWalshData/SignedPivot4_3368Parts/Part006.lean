import Levine.ChartWalshData.SignedPivot4_3368Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot4_3368

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 4 3368 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3368 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3368


namespace Levine.ChartWalshPrice.SignedPivot4_3368

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 4 3368 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3368


namespace Levine.ChartWalshPrice.SignedPivot4_3368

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

end Levine.ChartWalshPrice.SignedPivot4_3368


namespace Levine.ChartWalshPrice.SignedPivot4_3368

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
    ⟨extendPacket3 0x51, extendPacket3 0x5241⟩,
    ⟨extendPacket3 0xe2, extendPacket3 0x4002⟩,
    ⟨extendPacket3 0xf4, extendPacket3 0x5e08⟩,
    ⟨extendPacket3 0x48, extendPacket3 0x7880⟩,
    ⟨extendPacket3 0xc0, extendPacket3 0x2604⟩,
    ⟨extendPacket3 0x20, extendPacket3 0x60⟩,
    ⟨extendPacket3 0x40, extendPacket3 0x700⟩,
    ⟨extendPacket3 0xd0, extendPacket3 0x2610⟩], [
    ⟨16, [
      ⟨extendPacket3 0x19, extendPacket3 0x9, extendPacket3 0xa41⟩,
      ⟨extendPacket3 0xf, extendPacket3 0xf, extendPacket3 0x3480⟩,
      ⟨extendPacket3 0x9e, extendPacket3 0x1e, extendPacket3 0x408c⟩,
      ⟨extendPacket3 0x71, extendPacket3 0x21, extendPacket3 0x1221⟩,
      ⟨extendPacket3 0xe0, extendPacket3 0x30, extendPacket3 0x2424⟩,
      ⟨extendPacket3 0x2, extendPacket3 0x32, extendPacket3 0x6060⟩,
      ⟨extendPacket3 0x14, extendPacket3 0x34, extendPacket3 0x2828⟩], [
      ⟨0, 1, extendPacket3 0x1394⟩,
      ⟨0, 2, extendPacket3 0x45f6⟩,
      ⟨0, 3, extendPacket3 0x6beb⟩,
      ⟨0, 5, extendPacket3 0x5063⟩,
      ⟨1, 2, extendPacket3 0x51c⟩,
      ⟨1, 4, extendPacket3 0x31d⟩,
      ⟨1, 5, extendPacket3 0x61⟩,
      ⟨2, 3, extendPacket3 0x1d1d⟩,
      ⟨2, 4, extendPacket3 0xd94⟩,
      ⟨2, 5, extendPacket3 0x57d⟩,
      ⟨3, 4, extendPacket3 0x2094⟩,
      ⟨3, 5, extendPacket3 0x281c⟩,
      ⟨4, 5, extendPacket3 0x37c⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x16, extendPacket3 0x6, extendPacket3 0xa0a⟩,
      ⟨extendPacket3 0x48, extendPacket3 0x8, extendPacket3 0x7800⟩,
      ⟨extendPacket3 0xed, extendPacket3 0xd, extendPacket3 0x1089⟩,
      ⟨extendPacket3 0x22, extendPacket3 0x12, extendPacket3 0x6006⟩,
      ⟨extendPacket3 0x2d, extendPacket3 0x1d, extendPacket3 0x285⟩], [
      ⟨0, 2, extendPacket3 0x468a⟩,
      ⟨0, 3, extendPacket3 0x5002⟩,
      ⟨0, 4, extendPacket3 0x1595⟩,
      ⟨1, 2, extendPacket3 0x408b⟩,
      ⟨1, 3, extendPacket3 0x281c⟩,
      ⟨1, 4, extendPacket3 0x4396⟩,
      ⟨2, 3, extendPacket3 0x1b1c⟩,
      ⟨2, 4, extendPacket3 0x1394⟩,
      ⟨3, 4, extendPacket3 0x2094⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x93, extendPacket3 0x23, extendPacket3 0x1221⟩,
      ⟨extendPacket3 0xef, extendPacket3 0x3f, extendPacket3 0x2a8⟩,
      ⟨extendPacket3 0x11, extendPacket3 0x41, extendPacket3 0x1441⟩,
      ⟨extendPacket3 0xe5, extendPacket3 0x45, extendPacket3 0x348⟩,
      ⟨extendPacket3 0x8, extendPacket3 0x48, extendPacket3 0x780⟩], [
      ⟨0, 1, extendPacket3 0x1089⟩,
      ⟨0, 2, extendPacket3 0x1394⟩,
      ⟨0, 3, extendPacket3 0x10e8⟩,
      ⟨0, 4, extendPacket3 0x660⟩,
      ⟨0, 5, extendPacket3 0x1089⟩,
      ⟨0, 6, extendPacket3 0x31d⟩,
      ⟨1, 2, extendPacket3 0x888⟩,
      ⟨1, 3, extendPacket3 0x888⟩,
      ⟨2, 3, extendPacket3 0x1688⟩,
      ⟨2, 4, extendPacket3 0x888⟩,
      ⟨2, 5, extendPacket3 0x8e9⟩,
      ⟨2, 6, extendPacket3 0x1b1c⟩,
      ⟨3, 4, extendPacket3 0x888⟩,
      ⟨3, 5, extendPacket3 0x8e9⟩,
      ⟨3, 6, extendPacket3 0xb95⟩,
      ⟨4, 5, extendPacket3 0x61⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x85, extendPacket3 0x25, extendPacket3 0xc21⟩,
      ⟨extendPacket3 0x2f, extendPacket3 0x2f, extendPacket3 0x140a⟩,
      ⟨extendPacket3 0x1b, extendPacket3 0x3b, extendPacket3 0x4803⟩,
      ⟨extendPacket3 0xd, extendPacket3 0x3d, extendPacket3 0x5028⟩], [
      ⟨0, 1, extendPacket3 0x1089⟩,
      ⟨0, 2, extendPacket3 0x1801⟩,
      ⟨0, 3, extendPacket3 0x1b7d⟩,
      ⟨0, 4, extendPacket3 0x5063⟩,
      ⟨1, 2, extendPacket3 0x4d1f⟩,
      ⟨1, 4, extendPacket3 0x408b⟩,
      ⟨2, 3, extendPacket3 0x1e00⟩,
      ⟨2, 4, extendPacket3 0x888⟩,
      ⟨3, 5, extendPacket3 0x61⟩,
      ⟨4, 5, extendPacket3 0x61⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x1e, extendPacket3 0x4e, extendPacket3 0x410a⟩,
      ⟨extendPacket3 0x62, extendPacket3 0x52, extendPacket3 0x6006⟩,
      ⟨extendPacket3 0x13, extendPacket3 0x73, extendPacket3 0x2121⟩,
      ⟨extendPacket3 0x5, extendPacket3 0x75, extendPacket3 0x2d⟩], [
      ⟨0, 1, extendPacket3 0x61⟩,
      ⟨0, 2, extendPacket3 0x8e9⟩,
      ⟨0, 3, extendPacket3 0x281c⟩,
      ⟨0, 4, extendPacket3 0x51c⟩,
      ⟨0, 6, extendPacket3 0x51c⟩,
      ⟨1, 2, extendPacket3 0x4b1e⟩,
      ⟨1, 3, extendPacket3 0x4803⟩,
      ⟨1, 4, extendPacket3 0x4396⟩,
      ⟨1, 5, extendPacket3 0x61⟩,
      ⟨2, 3, extendPacket3 0x31d⟩,
      ⟨2, 4, extendPacket3 0x31d⟩,
      ⟨2, 5, extendPacket3 0x8e9⟩,
      ⟨2, 6, extendPacket3 0xb95⟩,
      ⟨3, 5, extendPacket3 0x281c⟩,
      ⟨3, 6, extendPacket3 0x2b01⟩,
      ⟨4, 5, extendPacket3 0x31d⟩,
      ⟨4, 6, extendPacket3 0x2389⟩,
      ⟨5, 6, extendPacket3 0x31d⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x7, extendPacket3 0x47, extendPacket3 0x909⟩,
      ⟨extendPacket3 0x25, extendPacket3 0x55, extendPacket3 0x909⟩], [
      ⟨0, 1, extendPacket3 0x31d⟩,
      ⟨0, 4, extendPacket3 0x601⟩,
      ⟨0, 6, extendPacket3 0x1688⟩,
      ⟨1, 2, extendPacket3 0x888⟩,
      ⟨1, 6, extendPacket3 0x31d⟩,
      ⟨2, 4, extendPacket3 0x888⟩,
      ⟨2, 6, extendPacket3 0x1801⟩,
      ⟨3, 6, extendPacket3 0x281c⟩,
      ⟨4, 6, extendPacket3 0x2389⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0xea, extendPacket3 0x4a, extendPacket3 0x1980⟩,
      ⟨extendPacket3 0x2a, extendPacket3 0x5a, extendPacket3 0x1980⟩], [
      ⟨0, 4, extendPacket3 0x1688⟩,
      ⟨0, 6, extendPacket3 0x1688⟩,
      ⟨2, 6, extendPacket3 0x1801⟩,
      ⟨3, 4, extendPacket3 0x888⟩,
      ⟨3, 6, extendPacket3 0x281c⟩,
      ⟨4, 6, extendPacket3 0x2389⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x27, extendPacket3 0x67, extendPacket3 0x909⟩,
      ⟨extendPacket3 0xe7, extendPacket3 0x77, extendPacket3 0x909⟩], [
      ⟨0, 4, extendPacket3 0x601⟩,
      ⟨0, 6, extendPacket3 0x1688⟩,
      ⟨2, 4, extendPacket3 0x888⟩,
      ⟨2, 6, extendPacket3 0x1801⟩,
      ⟨3, 6, extendPacket3 0x281c⟩,
      ⟨4, 6, extendPacket3 0x2389⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3368
