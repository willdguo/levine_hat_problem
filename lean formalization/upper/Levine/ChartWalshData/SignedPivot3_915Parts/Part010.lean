import Levine.ChartWalshData.SignedPivot3_915Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot3_915

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket6 := widen 7 0 0

def packet6 : Section.Packet :=
  ⟨0, masks 7 0 [0x28], 6, ![
    ⟨extendPacket6 0x51, extendPacket6 0x1101⟩,
    ⟨extendPacket6 0x52, extendPacket6 0x2232⟩,
    ⟨extendPacket6 0x44, extendPacket6 0x3c38⟩,
    ⟨extendPacket6 0x10, extendPacket6 0x14⟩,
    ⟨extendPacket6 0x40, extendPacket6 0x4440⟩,
    ⟨extendPacket6 0x68, extendPacket6 0x3880⟩], [
    ⟨16, [
      ⟨extendPacket6 0x3, extendPacket6 0x3, extendPacket6 0x3333⟩,
      ⟨extendPacket6 0x15, extendPacket6 0x5, extendPacket6 0x2409⟩,
      ⟨extendPacket6 0x41, extendPacket6 0x9, extendPacket6 0x1111⟩,
      ⟨extendPacket6 0x5, extendPacket6 0xd, extendPacket6 0x2d⟩,
      ⟨extendPacket6 0x6, extendPacket6 0xe, extendPacket6 0x606⟩], [
      ⟨0, 1, extendPacket6 0x303⟩,
      ⟨0, 2, extendPacket6 0x456⟩,
      ⟨0, 3, extendPacket6 0x1196⟩,
      ⟨1, 2, extendPacket6 0x3663⟩,
      ⟨1, 3, extendPacket6 0x236⟩,
      ⟨2, 3, extendPacket6 0x448⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x50, extendPacket6 0x18, extendPacket6 0x4444⟩,
      ⟨extendPacket6 0x47, extendPacket6 0x7, extendPacket6 0x303⟩,
      ⟨extendPacket6 0x56, extendPacket6 0x16, extendPacket6 0x4242⟩,
      ⟨extendPacket6 0x78, extendPacket6 0x28, extendPacket6 0x2094⟩,
      ⟨extendPacket6 0x29, extendPacket6 0x29, extendPacket6 0x2805⟩,
      ⟨extendPacket6 0x7b, extendPacket6 0x2b, extendPacket6 0x186⟩,
      ⟨extendPacket6 0x28, extendPacket6 0x30, extendPacket6 0x4c80⟩,
      ⟨extendPacket6 0x7a, extendPacket6 0x32, extendPacket6 0x4092⟩], [
      ⟨0, 1, extendPacket6 0x3201⟩,
      ⟨0, 2, extendPacket6 0x101⟩,
      ⟨0, 3, extendPacket6 0x101⟩,
      ⟨0, 5, extendPacket6 0x989⟩,
      ⟨1, 2, extendPacket6 0x14c1⟩,
      ⟨1, 3, extendPacket6 0x1e⟩,
      ⟨1, 4, extendPacket6 0x654⟩,
      ⟨2, 3, extendPacket6 0xcc0⟩,
      ⟨2, 4, extendPacket6 0x48d6⟩,
      ⟨2, 5, extendPacket6 0x456⟩,
      ⟨3, 4, extendPacket6 0x405e⟩,
      ⟨3, 5, extendPacket6 0x1e⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x52, extendPacket6 0x2, extendPacket6 0x2222⟩,
      ⟨extendPacket6 0x16, extendPacket6 0x6, extendPacket6 0xa0a⟩,
      ⟨extendPacket6 0x13, extendPacket6 0xb, extendPacket6 0x3003⟩,
      ⟨extendPacket6 0x11, extendPacket6 0x11, extendPacket6 0x1441⟩,
      ⟨extendPacket6 0x4, extendPacket6 0x14, extendPacket6 0x78⟩,
      ⟨extendPacket6 0x54, extendPacket6 0xc, extendPacket6 0xc0c⟩,
      ⟨extendPacket6 0x57, extendPacket6 0xf, extendPacket6 0x1e⟩], [
      ⟨0, 1, extendPacket6 0x301d⟩,
      ⟨0, 2, extendPacket6 0x1e⟩,
      ⟨0, 3, extendPacket6 0x1097⟩,
      ⟨0, 4, extendPacket6 0x14c1⟩,
      ⟨1, 2, extendPacket6 0xaa0⟩,
      ⟨1, 3, extendPacket6 0x2094⟩,
      ⟨1, 4, extendPacket6 0x34⟩,
      ⟨2, 3, extendPacket6 0xcc0⟩,
      ⟨2, 4, extendPacket6 0x448⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x7, extendPacket6 0x17, extendPacket6 0x4803⟩,
      ⟨extendPacket6 0x14, extendPacket6 0x1c, extendPacket6 0x5028⟩,
      ⟨extendPacket6 0x44, extendPacket6 0x4, extendPacket6 0x1818⟩,
      ⟨extendPacket6 0x45, extendPacket6 0x1d, extendPacket6 0x2d⟩,
      ⟨extendPacket6 0x46, extendPacket6 0x1e, extendPacket6 0x1e⟩], [
      ⟨0, 1, extendPacket6 0x10a3⟩,
      ⟨0, 2, extendPacket6 0xcde⟩,
      ⟨0, 3, extendPacket6 0x1097⟩,
      ⟨0, 4, extendPacket6 0x4408⟩,
      ⟨1, 2, extendPacket6 0x1c49⟩,
      ⟨1, 3, extendPacket6 0x1e⟩,
      ⟨1, 4, extendPacket6 0x4408⟩,
      ⟨2, 3, extendPacket6 0x448⟩,
      ⟨2, 4, extendPacket6 0x181f⟩,
      ⟨3, 4, extendPacket6 0x4408⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x42, extendPacket6 0xa, extendPacket6 0x2222⟩,
      ⟨extendPacket6 0x12, extendPacket6 0x12, extendPacket6 0x660⟩,
      ⟨extendPacket6 0x2c, extendPacket6 0x24, extendPacket6 0x4b0⟩,
      ⟨extendPacket6 0x55, extendPacket6 0x15, extendPacket6 0x78⟩,
      ⟨extendPacket6 0x7e, extendPacket6 0x26, extendPacket6 0x208a⟩], [
      ⟨0, 1, extendPacket6 0x34⟩,
      ⟨0, 2, extendPacket6 0x448⟩,
      ⟨0, 4, extendPacket6 0x448⟩,
      ⟨1, 2, extendPacket6 0x208a⟩,
      ⟨1, 3, extendPacket6 0x22a2⟩,
      ⟨1, 4, extendPacket6 0x654⟩,
      ⟨1, 5, extendPacket6 0x20be⟩,
      ⟨2, 4, extendPacket6 0x448⟩,
      ⟨2, 5, extendPacket6 0x448⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x17, extendPacket6 0x1f, extendPacket6 0x4209⟩,
      ⟨extendPacket6 0x53, extendPacket6 0x1b, extendPacket6 0x6600⟩,
      ⟨extendPacket6 0x6b, extendPacket6 0x23, extendPacket6 0x33⟩,
      ⟨extendPacket6 0x7d, extendPacket6 0x25, extendPacket6 0x4b0⟩,
      ⟨extendPacket6 0x2f, extendPacket6 0x27, extendPacket6 0x208a⟩], [
      ⟨0, 2, extendPacket6 0x1801⟩,
      ⟨0, 3, extendPacket6 0x1089⟩,
      ⟨0, 4, extendPacket6 0x1089⟩,
      ⟨0, 5, extendPacket6 0x1801⟩,
      ⟨1, 2, extendPacket6 0xef6⟩,
      ⟨1, 3, extendPacket6 0x20a0⟩,
      ⟨1, 4, extendPacket6 0x2094⟩,
      ⟨1, 5, extendPacket6 0x888⟩,
      ⟨2, 3, extendPacket6 0x14eb⟩,
      ⟨2, 4, extendPacket6 0x549f⟩,
      ⟨2, 5, extendPacket6 0x344b⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x1, extendPacket6 0x19, extendPacket6 0x55⟩,
      ⟨extendPacket6 0x2, extendPacket6 0x1a, extendPacket6 0x66⟩,
      ⟨extendPacket6 0x43, extendPacket6 0x13, extendPacket6 0x33⟩], [
      ⟨0, 1, extendPacket6 0x10a3⟩,
      ⟨0, 2, extendPacket6 0x456⟩,
      ⟨0, 3, extendPacket6 0x1097⟩,
      ⟨0, 4, extendPacket6 0x448⟩,
      ⟨1, 2, extendPacket6 0x14c1⟩,
      ⟨1, 3, extendPacket6 0x1e⟩,
      ⟨1, 4, extendPacket6 0x448⟩,
      ⟨2, 3, extendPacket6 0x10a3⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_915


namespace Levine.ChartWalshPrice.SignedPivot3_915

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet6_ok : packet6.valid 3 915 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 915 ledger0.rates packet6 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_915


namespace Levine.ChartWalshPrice.SignedPivot3_915

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block6 : Section.Block 3 915 := ⟨ledger0, packet6, ⟨packet6_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_915


namespace Levine.ChartWalshPrice.SignedPivot3_915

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

end Levine.ChartWalshPrice.SignedPivot3_915
