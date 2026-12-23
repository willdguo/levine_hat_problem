import Levine.ChartWalshData.SignedPivot3_1166Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot3_1166

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 7 0 0

def packet4 : Section.Packet :=
  ⟨0, masks 7 0 [0x2b], 6, ![
    ⟨extendPacket4 0x49, extendPacket4 0x281⟩,
    ⟨extendPacket4 0x3c, extendPacket4 0x688⟩,
    ⟨extendPacket4 0x72, extendPacket4 0x4f42⟩,
    ⟨extendPacket4 0x28, extendPacket4 0x7ec4⟩,
    ⟨extendPacket4 0x68, extendPacket4 0x5690⟩,
    ⟨extendPacket4 0x50, extendPacket4 0x2860⟩], [
    ⟨16, [
      ⟨extendPacket4 0x7, extendPacket4 0x7, extendPacket4 0x348⟩,
      ⟨extendPacket4 0x1d, extendPacket4 0x13, extendPacket4 0x1089⟩,
      ⟨extendPacket4 0x9, extendPacket4 0x19, extendPacket4 0x2d0⟩,
      ⟨extendPacket4 0x3, extendPacket4 0x35, extendPacket4 0x1111⟩], [
      ⟨0, 1, extendPacket4 0x601⟩,
      ⟨0, 2, extendPacket4 0x601⟩,
      ⟨0, 5, extendPacket4 0x21f⟩,
      ⟨1, 2, extendPacket4 0x1f9⟩,
      ⟨1, 4, extendPacket4 0x1089⟩,
      ⟨2, 3, extendPacket4 0x12f0⟩,
      ⟨2, 4, extendPacket4 0x31d⟩,
      ⟨2, 5, extendPacket4 0x31d⟩,
      ⟨3, 4, extendPacket4 0xfb⟩,
      ⟨3, 5, extendPacket4 0x1089⟩,
      ⟨4, 5, extendPacket4 0x9d⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x14, extendPacket4 0xa, extendPacket4 0x3048⟩,
      ⟨extendPacket4 0x40, extendPacket4 0x18, extendPacket4 0x2850⟩,
      ⟨extendPacket4 0x4, extendPacket4 0x32, extendPacket4 0x1818⟩], [
      ⟨0, 3, extendPacket4 0x282⟩,
      ⟨0, 4, extendPacket4 0x282⟩,
      ⟨0, 5, extendPacket4 0x282⟩,
      ⟨1, 2, extendPacket4 0x840⟩,
      ⟨1, 3, extendPacket4 0x20b9⟩,
      ⟨1, 4, extendPacket4 0x9d⟩,
      ⟨1, 5, extendPacket4 0x9d⟩,
      ⟨2, 3, extendPacket4 0x2a80⟩,
      ⟨2, 4, extendPacket4 0x2e4⟩,
      ⟨2, 5, extendPacket4 0x2a1d⟩,
      ⟨3, 4, extendPacket4 0x3030⟩,
      ⟨3, 5, extendPacket4 0x1089⟩,
      ⟨4, 5, extendPacket4 0x9d⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x19, extendPacket4 0x21, extendPacket4 0x2a80⟩,
      ⟨extendPacket4 0x1e, extendPacket4 0x26, extendPacket4 0x6180⟩,
      ⟨extendPacket4 0xa, extendPacket4 0x2c, extendPacket4 0x186⟩,
      ⟨extendPacket4 0x28, extendPacket4 0x8, extendPacket4 0x4c80⟩,
      ⟨extendPacket4 0x66, extendPacket4 0xe, extendPacket4 0x606⟩], [
      ⟨0, 1, extendPacket4 0x282⟩,
      ⟨0, 2, extendPacket4 0x840⟩,
      ⟨0, 3, extendPacket4 0x2042⟩,
      ⟨1, 2, extendPacket4 0x4597⟩,
      ⟨1, 3, extendPacket4 0x2024⟩,
      ⟨2, 3, extendPacket4 0x4bb0⟩,
      ⟨2, 5, extendPacket4 0x6a0b⟩,
      ⟨3, 5, extendPacket4 0x9d⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x13, extendPacket4 0xd, extendPacket4 0x3003⟩,
      ⟨extendPacket4 0x1a, extendPacket4 0x14, extendPacket4 0x1980⟩,
      ⟨extendPacket4 0xe, extendPacket4 0x1e, extendPacket4 0x6180⟩,
      ⟨extendPacket4 0x3b, extendPacket4 0x5, extendPacket4 0x4803⟩], [
      ⟨0, 1, extendPacket4 0x282⟩,
      ⟨0, 2, extendPacket4 0x4ad4⟩,
      ⟨0, 3, extendPacket4 0x3249⟩,
      ⟨0, 4, extendPacket4 0x282⟩,
      ⟨1, 2, extendPacket4 0x43f0⟩,
      ⟨1, 3, extendPacket4 0x2042⟩,
      ⟨2, 3, extendPacket4 0x430b⟩,
      ⟨2, 4, extendPacket4 0x4a49⟩,
      ⟨3, 4, extendPacket4 0x30cb⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x44, extendPacket4 0x2a, extendPacket4 0x5028⟩,
      ⟨extendPacket4 0xd, extendPacket4 0x2b, extendPacket4 0x2d⟩,
      ⟨extendPacket4 0x61, extendPacket4 0x9, extendPacket4 0x5005⟩], [
      ⟨0, 1, extendPacket4 0x21f⟩,
      ⟨0, 2, extendPacket4 0x4294⟩,
      ⟨0, 3, extendPacket4 0x1072⟩,
      ⟨0, 5, extendPacket4 0x279⟩,
      ⟨1, 2, extendPacket4 0x4294⟩,
      ⟨1, 3, extendPacket4 0x1014⟩,
      ⟨2, 5, extendPacket4 0x4209⟩,
      ⟨3, 5, extendPacket4 0x1014⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x17, extendPacket4 0x3f, extendPacket4 0xa0a⟩,
      ⟨extendPacket4 0x26, extendPacket4 0x16, extendPacket4 0xa0a⟩], [
      ⟨0, 1, extendPacket4 0x69c⟩,
      ⟨0, 2, extendPacket4 0xeba⟩,
      ⟨0, 3, extendPacket4 0x282⟩,
      ⟨0, 5, extendPacket4 0x282⟩,
      ⟨1, 2, extendPacket4 0x2e4⟩,
      ⟨1, 3, extendPacket4 0xfb⟩,
      ⟨1, 5, extendPacket4 0x9d⟩,
      ⟨2, 3, extendPacket4 0x2802⟩,
      ⟨2, 5, extendPacket4 0x2802⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1166


namespace Levine.ChartWalshPrice.SignedPivot3_1166

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 3 1166 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 1166 ledger0.rates packet4 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1166


namespace Levine.ChartWalshPrice.SignedPivot3_1166

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block4 : Section.Block 3 1166 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1166


namespace Levine.ChartWalshPrice.SignedPivot3_1166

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

end Levine.ChartWalshPrice.SignedPivot3_1166
