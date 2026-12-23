import Levine.ChartWalshData.SignedPivot3_1165Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot3_1165

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 7 0 0

def packet4 : Section.Packet :=
  ⟨0, masks 7 0 [0x1f], 6, ![
    ⟨extendPacket4 0x71, extendPacket4 0x7c61⟩,
    ⟨extendPacket4 0x2a, extendPacket4 0x18a2⟩,
    ⟨extendPacket4 0x54, extendPacket4 0x5008⟩,
    ⟨extendPacket4 0x40, extendPacket4 0x2844⟩,
    ⟨extendPacket4 0x38, extendPacket4 0x7ef0⟩,
    ⟨extendPacket4 0x60, extendPacket4 0x2900⟩], [
    ⟨16, [
      ⟨extendPacket4 0x2a, extendPacket4 0x2, extendPacket4 0x8a2⟩,
      ⟨extendPacket4 0xf, extendPacket4 0x7, extendPacket4 0x4c8⟩,
      ⟨extendPacket4 0x1b, extendPacket4 0xb, extendPacket4 0x4803⟩,
      ⟨extendPacket4 0x65, extendPacket4 0xd, extendPacket4 0x2d⟩,
      ⟨extendPacket4 0x12, extendPacket4 0x12, extendPacket4 0x4242⟩,
      ⟨extendPacket4 0x6, extendPacket4 0x1e, extendPacket4 0x606⟩], [
      ⟨0, 1, extendPacket4 0x49af⟩,
      ⟨0, 2, extendPacket4 0x55⟩,
      ⟨0, 3, extendPacket4 0x5446⟩,
      ⟨0, 4, extendPacket4 0x4408⟩,
      ⟨1, 2, extendPacket4 0x408b⟩,
      ⟨1, 3, extendPacket4 0x924⟩,
      ⟨2, 3, extendPacket4 0x101b⟩,
      ⟨2, 4, extendPacket4 0x223⟩,
      ⟨3, 4, extendPacket4 0x245⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x14, extendPacket4 0xc, extendPacket4 0x3048⟩,
      ⟨extendPacket4 0x1d, extendPacket4 0x15, extendPacket4 0x1089⟩,
      ⟨extendPacket4 0x11, extendPacket4 0x21, extendPacket4 0x4141⟩,
      ⟨extendPacket4 0x1e, extendPacket4 0x26, extendPacket4 0x6180⟩], [
      ⟨0, 1, extendPacket4 0x1028⟩,
      ⟨0, 2, extendPacket4 0x495b⟩,
      ⟨0, 3, extendPacket4 0x2140⟩,
      ⟨0, 4, extendPacket4 0xa1⟩,
      ⟨0, 5, extendPacket4 0x2173⟩,
      ⟨1, 2, extendPacket4 0x5031⟩,
      ⟨1, 4, extendPacket4 0xa1⟩,
      ⟨1, 5, extendPacket4 0x21b4⟩,
      ⟨2, 3, extendPacket4 0x101b⟩,
      ⟨2, 4, extendPacket4 0x1028⟩,
      ⟨2, 5, extendPacket4 0x917⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x9, extendPacket4 0x19, extendPacket4 0x2805⟩,
      ⟨extendPacket4 0xa, extendPacket4 0x2a, extendPacket4 0x1806⟩,
      ⟨extendPacket4 0x3, extendPacket4 0x33, extendPacket4 0x3003⟩], [
      ⟨0, 1, extendPacket4 0x2173⟩,
      ⟨0, 3, extendPacket4 0x387f⟩,
      ⟨0, 4, extendPacket4 0x196a⟩,
      ⟨0, 5, extendPacket4 0x2857⟩,
      ⟨1, 3, extendPacket4 0x917⟩,
      ⟨1, 4, extendPacket4 0x66⟩,
      ⟨3, 4, extendPacket4 0x66⟩,
      ⟨3, 5, extendPacket4 0x55⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x5, extendPacket4 0x2d, extendPacket4 0x528⟩,
      ⟨extendPacket4 0xc, extendPacket4 0x34, extendPacket4 0x528⟩], [
      ⟨0, 1, extendPacket4 0x2140⟩,
      ⟨0, 2, extendPacket4 0x1028⟩,
      ⟨0, 3, extendPacket4 0x140a⟩,
      ⟨0, 4, extendPacket4 0x1d2e⟩,
      ⟨0, 5, extendPacket4 0x942⟩,
      ⟨1, 3, extendPacket4 0x971⟩,
      ⟨1, 5, extendPacket4 0x2831⟩,
      ⟨2, 3, extendPacket4 0x101b⟩,
      ⟨2, 4, extendPacket4 0x1028⟩,
      ⟨3, 5, extendPacket4 0x942⟩,
      ⟨4, 5, extendPacket4 0x924⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x18, extendPacket4 0x38, extendPacket4 0x780⟩,
      ⟨extendPacket4 0x17, extendPacket4 0x3f, extendPacket4 0x303⟩,
      ⟨extendPacket4 0x5b, extendPacket4 0x3, extendPacket4 0x483⟩], [
      ⟨0, 1, extendPacket4 0xd94⟩,
      ⟨0, 2, extendPacket4 0x917⟩,
      ⟨0, 3, extendPacket4 0x411⟩,
      ⟨0, 4, extendPacket4 0x601⟩,
      ⟨0, 5, extendPacket4 0xd35⟩,
      ⟨1, 2, extendPacket4 0x33⟩,
      ⟨1, 3, extendPacket4 0x92⟩,
      ⟨1, 4, extendPacket4 0x282⟩,
      ⟨1, 5, extendPacket4 0x9b6⟩,
      ⟨2, 4, extendPacket4 0x223⟩,
      ⟨2, 5, extendPacket4 0x917⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1165


namespace Levine.ChartWalshPrice.SignedPivot3_1165

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 3 1165 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 1165 ledger0.rates packet4 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1165


namespace Levine.ChartWalshPrice.SignedPivot3_1165

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block4 : Section.Block 3 1165 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1165


namespace Levine.ChartWalshPrice.SignedPivot3_1165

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

end Levine.ChartWalshPrice.SignedPivot3_1165
