import Levine.ChartWalshData.SignedPivot4_1591Parts.Part008

namespace Levine.ChartWalshPrice.SignedPivot4_1591

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 4 1591 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1591 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1591


namespace Levine.ChartWalshPrice.SignedPivot4_1591

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 4 1591 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1591


namespace Levine.ChartWalshPrice.SignedPivot4_1591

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

end Levine.ChartWalshPrice.SignedPivot4_1591


namespace Levine.ChartWalshPrice.SignedPivot4_1591

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 8 0 0

def packet4 : Section.Packet :=
  ⟨0, masks 8 0 [0x62], 7, ![
    ⟨extendPacket4 0x71, extendPacket4 0x5f11⟩,
    ⟨extendPacket4 0xe4, extendPacket4 0x4118⟩,
    ⟨extendPacket4 0x8, extendPacket4 0x7f80⟩,
    ⟨extendPacket4 0x10, extendPacket4 0x4⟩,
    ⟨extendPacket4 0xb2, extendPacket4 0x5512⟩,
    ⟨extendPacket4 0x60, extendPacket4 0xa40⟩,
    ⟨extendPacket4 0x80, extendPacket4 0x3320⟩], [
    ⟨16, [
      ⟨extendPacket4 0x56, extendPacket4 0x12, extendPacket4 0x140a⟩,
      ⟨extendPacket4 0x2f, extendPacket4 0x17, extendPacket4 0x483⟩,
      ⟨extendPacket4 0x19, extendPacket4 0x25, extendPacket4 0x2211⟩,
      ⟨extendPacket4 0x80, extendPacket4 0x40, extendPacket4 0x3300⟩,
      ⟨extendPacket4 0xc, extendPacket4 0x66, extendPacket4 0x198⟩], [
      ⟨0, 1, extendPacket4 0x16c1⟩,
      ⟨0, 2, extendPacket4 0x26c2⟩,
      ⟨0, 4, extendPacket4 0x1113⟩,
      ⟨0, 5, extendPacket4 0x1b⟩,
      ⟨0, 6, extendPacket4 0x1d4a⟩,
      ⟨1, 2, extendPacket4 0x34a⟩,
      ⟨1, 4, extendPacket4 0x498⟩,
      ⟨1, 5, extendPacket4 0x1b⟩,
      ⟨1, 6, extendPacket4 0x1b⟩,
      ⟨2, 4, extendPacket4 0x1ab⟩,
      ⟨2, 5, extendPacket4 0x20a0⟩,
      ⟨2, 6, extendPacket4 0x2588⟩,
      ⟨5, 6, extendPacket4 0xb8b⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x1, extendPacket4 0x29, extendPacket4 0x55⟩,
      ⟨extendPacket4 0x9, extendPacket4 0x2d, extendPacket4 0x55⟩,
      ⟨extendPacket4 0x5, extendPacket4 0x4b, extendPacket4 0x2d⟩,
      ⟨extendPacket4 0xd, extendPacket4 0x4f, extendPacket4 0x2d⟩], [
      ⟨0, 2, extendPacket4 0x34a⟩,
      ⟨0, 6, extendPacket4 0xf08⟩,
      ⟨1, 2, extendPacket4 0x1b⟩,
      ⟨2, 5, extendPacket4 0x34a⟩,
      ⟨2, 6, extendPacket4 0x528⟩,
      ⟨5, 6, extendPacket4 0xb8b⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x8, extendPacket4 0x4, extendPacket4 0x6180⟩,
      ⟨extendPacket4 0x15, extendPacket4 0x43, extendPacket4 0x2121⟩,
      ⟨extendPacket4 0x1d, extendPacket4 0x47, extendPacket4 0x40a1⟩], [
      ⟨0, 1, extendPacket4 0x4120⟩,
      ⟨0, 2, extendPacket4 0x1ab⟩,
      ⟨0, 6, extendPacket4 0x6180⟩,
      ⟨1, 2, extendPacket4 0x20a0⟩,
      ⟨2, 6, extendPacket4 0x20a0⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x18, extendPacket4 0xc, extendPacket4 0x2a80⟩,
      ⟨extendPacket4 0x22, extendPacket4 0x58, extendPacket4 0x2222⟩,
      ⟨extendPacket4 0x2a, extendPacket4 0x5c, extendPacket4 0x8a2⟩], [
      ⟨0, 2, extendPacket4 0x225a⟩,
      ⟨0, 4, extendPacket4 0xa20⟩,
      ⟨0, 6, extendPacket4 0x2a80⟩,
      ⟨2, 4, extendPacket4 0x20bb⟩,
      ⟨2, 6, extendPacket4 0x20a0⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x27, extendPacket4 0x13, extendPacket4 0x909⟩,
      ⟨extendPacket4 0x11, extendPacket4 0x21, extendPacket4 0x1111⟩,
      ⟨extendPacket4 0x4, extendPacket4 0x62, extendPacket4 0x1818⟩], [
      ⟨0, 1, extendPacket4 0x158b⟩,
      ⟨0, 4, extendPacket4 0x971⟩,
      ⟨0, 5, extendPacket4 0xa3b⟩,
      ⟨0, 6, extendPacket4 0x1242⟩,
      ⟨1, 4, extendPacket4 0x498⟩,
      ⟨1, 5, extendPacket4 0x1b⟩,
      ⟨1, 6, extendPacket4 0x1b⟩,
      ⟨5, 6, extendPacket4 0xb8b⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x2e, extendPacket4 0x3e, extendPacket4 0x6180⟩,
      ⟨extendPacket4 0x23, extendPacket4 0x71, extendPacket4 0x2121⟩,
      ⟨extendPacket4 0x2b, extendPacket4 0x75, extendPacket4 0x40a1⟩], [
      ⟨0, 1, extendPacket4 0x4120⟩,
      ⟨0, 2, extendPacket4 0x1ab⟩,
      ⟨0, 3, extendPacket4 0x4120⟩,
      ⟨0, 6, extendPacket4 0x6180⟩,
      ⟨1, 2, extendPacket4 0x20a0⟩,
      ⟨2, 3, extendPacket4 0x20a0⟩,
      ⟨2, 6, extendPacket4 0x20a0⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x14, extendPacket4 0x6a, extendPacket4 0x78⟩,
      ⟨extendPacket4 0x1c, extendPacket4 0x6e, extendPacket4 0x78⟩], [
      ⟨0, 2, extendPacket4 0x34a⟩,
      ⟨0, 6, extendPacket4 0xf08⟩,
      ⟨1, 2, extendPacket4 0x1b⟩,
      ⟨2, 5, extendPacket4 0x34a⟩,
      ⟨2, 6, extendPacket4 0x528⟩,
      ⟨5, 6, extendPacket4 0xb8b⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1591
