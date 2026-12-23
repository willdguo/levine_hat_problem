import Levine.ChartWalshData.SignedPivot3_1165Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot3_1165

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 7 0 0

def packet3 : Section.Packet :=
  ⟨0, masks 7 0 [0x1d], 6, ![
    ⟨extendPacket3 0x42, extendPacket3 0x4e22⟩,
    ⟨extendPacket3 0x71, extendPacket3 0x7c61⟩,
    ⟨extendPacket3 0x54, extendPacket3 0x5008⟩,
    ⟨extendPacket3 0x40, extendPacket3 0x2844⟩,
    ⟨extendPacket3 0x38, extendPacket3 0x7ef0⟩,
    ⟨extendPacket3 0x60, extendPacket3 0x2900⟩], [
    ⟨16, [
      ⟨extendPacket3 0x16, extendPacket3 0x5, extendPacket3 0xa0a⟩,
      ⟨extendPacket3 0x14, extendPacket3 0xc, extendPacket3 0x4848⟩,
      ⟨extendPacket3 0x11, extendPacket3 0x22, extendPacket3 0x4141⟩,
      ⟨extendPacket3 0x7, extendPacket3 0x27, extendPacket3 0x303⟩], [
      ⟨0, 1, extendPacket3 0x6a0b⟩,
      ⟨0, 2, extendPacket3 0x490c⟩,
      ⟨0, 3, extendPacket3 0x4028⟩,
      ⟨0, 5, extendPacket3 0x632f⟩,
      ⟨1, 2, extendPacket3 0x55⟩,
      ⟨1, 3, extendPacket3 0x1968⟩,
      ⟨1, 5, extendPacket3 0x66⟩,
      ⟨2, 3, extendPacket3 0x1019⟩,
      ⟨2, 5, extendPacket3 0x917⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x2, extendPacket3 0x9, extendPacket3 0x606⟩,
      ⟨extendPacket3 0xb, extendPacket3 0x13, extendPacket3 0x483⟩,
      ⟨extendPacket3 0x9, extendPacket3 0x1a, extendPacket3 0x285⟩], [
      ⟨0, 1, extendPacket3 0x667⟩,
      ⟨0, 3, extendPacket3 0x446⟩,
      ⟨0, 4, extendPacket3 0x6a2⟩,
      ⟨1, 3, extendPacket3 0x55⟩,
      ⟨1, 4, extendPacket3 0x66⟩,
      ⟨3, 4, extendPacket3 0xc5⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x65, extendPacket3 0xe, extendPacket3 0x2d⟩,
      ⟨extendPacket3 0x5, extendPacket3 0x2e, extendPacket3 0x505⟩,
      ⟨extendPacket3 0xc, extendPacket3 0x34, extendPacket3 0x528⟩], [
      ⟨0, 1, extendPacket3 0x2c44⟩,
      ⟨0, 3, extendPacket3 0xd51⟩,
      ⟨0, 4, extendPacket3 0xd04⟩,
      ⟨0, 5, extendPacket3 0x2831⟩,
      ⟨1, 2, extendPacket3 0x102a⟩,
      ⟨1, 3, extendPacket3 0x102a⟩,
      ⟨1, 4, extendPacket3 0x102a⟩,
      ⟨1, 5, extendPacket3 0x193d⟩,
      ⟨2, 3, extendPacket3 0x1019⟩,
      ⟨2, 4, extendPacket3 0x102a⟩,
      ⟨2, 5, extendPacket3 0x1019⟩,
      ⟨3, 5, extendPacket3 0x917⟩,
      ⟨4, 5, extendPacket3 0x924⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x1f, extendPacket3 0x1f, extendPacket3 0x3003⟩,
      ⟨extendPacket3 0x13, extendPacket3 0x2b, extendPacket3 0x3003⟩], [
      ⟨0, 1, extendPacket3 0x7a74⟩,
      ⟨0, 2, extendPacket3 0x5002⟩,
      ⟨0, 4, extendPacket3 0x66⟩,
      ⟨0, 5, extendPacket3 0x2802⟩,
      ⟨1, 2, extendPacket3 0x7117⟩,
      ⟨1, 4, extendPacket3 0x332d⟩,
      ⟨1, 5, extendPacket3 0x381b⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x18, extendPacket3 0x38, extendPacket3 0x6180⟩,
      ⟨extendPacket3 0xe, extendPacket3 0x3d, extendPacket3 0x6180⟩], [
      ⟨0, 1, extendPacket3 0x104c⟩,
      ⟨0, 2, extendPacket3 0x5915⟩,
      ⟨0, 4, extendPacket3 0xc5⟩,
      ⟨0, 5, extendPacket3 0x2115⟩,
      ⟨1, 2, extendPacket3 0x2126⟩,
      ⟨2, 4, extendPacket3 0xa3⟩,
      ⟨2, 5, extendPacket3 0x917⟩]⟩]⟩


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
theorem packet3_ok : packet3.valid 3 1165 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 1165 ledger0.rates packet3 = true)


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
def block3 : Section.Block 3 1165 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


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
theorem paid3 : Section.Scores.paid block3 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1165
