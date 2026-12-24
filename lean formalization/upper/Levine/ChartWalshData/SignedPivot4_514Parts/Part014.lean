import Levine.ChartWalshData.SignedPivot4_514Parts.Part013

namespace Levine.ChartWalshPrice.SignedPivot4_514

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet8_ok : packet8.valid 4 514 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 514 ledger0.rates packet8 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_514


namespace Levine.ChartWalshPrice.SignedPivot4_514

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block8 : Section.Block 4 514 := ⟨ledger0, packet8, ⟨packet8_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_514


namespace Levine.ChartWalshPrice.SignedPivot4_514

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid8 : Section.Scores.paid block8 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_514


namespace Levine.ChartWalshPrice.SignedPivot4_514

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket9 := widen 8 0 0

def packet9 : Section.Packet :=
  ⟨0, masks 8 0 [0xb6], 7, ![
    ⟨extendPacket9 0x91, extendPacket9 0x4801⟩,
    ⟨extendPacket9 0xb2, extendPacket9 0x7b02⟩,
    ⟨extendPacket9 0x8, extendPacket9 0x7f80⟩,
    ⟨extendPacket9 0xd0, extendPacket9 0x1e14⟩,
    ⟨extendPacket9 0x64, extendPacket9 0x7b08⟩,
    ⟨extendPacket9 0x40, extendPacket9 0x340⟩,
    ⟨extendPacket9 0xe0, extendPacket9 0x1e20⟩], [
    ⟨16, [
      ⟨extendPacket9 0x47, extendPacket9 0x13, extendPacket9 0x4803⟩,
      ⟨extendPacket9 0x24, extendPacket9 0x30, extendPacket9 0x4848⟩,
      ⟨extendPacket9 0x96, extendPacket9 0x32, extendPacket9 0x348⟩,
      ⟨extendPacket9 0x7, extendPacket9 0x33, extendPacket9 0x4b⟩,
      ⟨extendPacket9 0x2c, extendPacket9 0x34, extendPacket9 0x4c8⟩,
      ⟨extendPacket9 0xd7, extendPacket9 0x3b, extendPacket9 0x505⟩,
      ⟨extendPacket9 0xdf, extendPacket9 0x3f, extendPacket9 0x285⟩], [
      ⟨0, 1, extendPacket9 0x4824⟩,
      ⟨0, 2, extendPacket9 0xdc1⟩,
      ⟨0, 3, extendPacket9 0x4aca⟩,
      ⟨0, 4, extendPacket9 0x1ca⟩,
      ⟨0, 5, extendPacket9 0x4141⟩,
      ⟨1, 2, extendPacket9 0xee5⟩,
      ⟨1, 3, extendPacket9 0x4b00⟩,
      ⟨1, 4, extendPacket9 0x324⟩,
      ⟨1, 5, extendPacket9 0xb8b⟩,
      ⟨2, 3, extendPacket9 0x4a4⟩,
      ⟨2, 4, extendPacket9 0x56e⟩,
      ⟨2, 5, extendPacket9 0x56e⟩,
      ⟨3, 4, extendPacket9 0x780⟩,
      ⟨3, 5, extendPacket9 0x780⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0xd0, extendPacket9 0x8, extendPacket9 0x1414⟩,
      ⟨extendPacket9 0xd8, extendPacket9 0xc, extendPacket9 0x2094⟩,
      ⟨extendPacket9 0xde, extendPacket9 0x16, extendPacket9 0x780⟩,
      ⟨extendPacket9 0xd1, extendPacket9 0x21, extendPacket9 0x4141⟩,
      ⟨extendPacket9 0x63, extendPacket9 0x23, extendPacket9 0x3003⟩,
      ⟨extendPacket9 0x22, extendPacket9 0x2a, extendPacket9 0x4242⟩], [
      ⟨0, 1, extendPacket9 0x70af⟩,
      ⟨0, 5, extendPacket9 0x1ca⟩,
      ⟨1, 2, extendPacket9 0x25e4⟩,
      ⟨1, 3, extendPacket9 0x738b⟩,
      ⟨1, 4, extendPacket9 0x324⟩,
      ⟨1, 5, extendPacket9 0x3941⟩,
      ⟨2, 3, extendPacket9 0x794⟩,
      ⟨2, 4, extendPacket9 0x4a4⟩,
      ⟨2, 5, extendPacket9 0xc0b⟩,
      ⟨3, 5, extendPacket9 0x64a⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0x1b, extendPacket9 0x4f, extendPacket9 0x4803⟩,
      ⟨extendPacket9 0x36, extendPacket9 0x52, extendPacket9 0xa0a⟩,
      ⟨extendPacket9 0x3e, extendPacket9 0x56, extendPacket9 0x410a⟩,
      ⟨extendPacket9 0x31, extendPacket9 0x61, extendPacket9 0x4141⟩,
      ⟨extendPacket9 0x12, extendPacket9 0x62, extendPacket9 0x4242⟩], [
      ⟨0, 1, extendPacket9 0x43af⟩,
      ⟨0, 2, extendPacket9 0x965⟩,
      ⟨0, 3, extendPacket9 0xa41⟩,
      ⟨0, 4, extendPacket9 0x4824⟩,
      ⟨0, 5, extendPacket9 0x965⟩,
      ⟨1, 3, extendPacket9 0x408b⟩,
      ⟨1, 5, extendPacket9 0x1ca⟩,
      ⟨2, 4, extendPacket9 0x56e⟩,
      ⟨2, 5, extendPacket9 0xc0b⟩,
      ⟨3, 4, extendPacket9 0x780⟩,
      ⟨3, 5, extendPacket9 0x780⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0x23, extendPacket9 0x3, extendPacket9 0x303⟩,
      ⟨extendPacket9 0x2b, extendPacket9 0x7, extendPacket9 0x483⟩,
      ⟨extendPacket9 0x6, extendPacket9 0x1a, extendPacket9 0x606⟩,
      ⟨extendPacket9 0xe, extendPacket9 0x1e, extendPacket9 0x186⟩], [
      ⟨0, 2, extendPacket9 0xdc1⟩,
      ⟨0, 3, extendPacket9 0x4aca⟩,
      ⟨1, 2, extendPacket9 0x965⟩,
      ⟨1, 3, extendPacket9 0x4b00⟩,
      ⟨1, 4, extendPacket9 0x324⟩,
      ⟨2, 3, extendPacket9 0x4a4⟩,
      ⟨2, 4, extendPacket9 0x4a4⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0xd9, extendPacket9 0x25, extendPacket9 0x3480⟩,
      ⟨extendPacket9 0x1, extendPacket9 0x29, extendPacket9 0x505⟩,
      ⟨extendPacket9 0x9, extendPacket9 0x2d, extendPacket9 0x2805⟩,
      ⟨extendPacket9 0x2a, extendPacket9 0x2e, extendPacket9 0x1980⟩], [
      ⟨0, 1, extendPacket9 0x1164⟩,
      ⟨0, 2, extendPacket9 0x8af⟩,
      ⟨1, 2, extendPacket9 0xdc1⟩,
      ⟨1, 3, extendPacket9 0x3480⟩,
      ⟨2, 3, extendPacket9 0x4a4⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0x8, extendPacket9 0x4, extendPacket9 0x780⟩,
      ⟨extendPacket9 0x25, extendPacket9 0x19, extendPacket9 0x505⟩,
      ⟨extendPacket9 0x2d, extendPacket9 0x1d, extendPacket9 0x285⟩], [
      ⟨0, 2, extendPacket9 0xdc1⟩,
      ⟨0, 3, extendPacket9 0x4aca⟩,
      ⟨1, 2, extendPacket9 0x965⟩,
      ⟨1, 3, extendPacket9 0x4b00⟩,
      ⟨1, 4, extendPacket9 0x324⟩,
      ⟨2, 3, extendPacket9 0x4a4⟩,
      ⟨2, 4, extendPacket9 0x4a4⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0xb5, extendPacket9 0x31, extendPacket9 0x3048⟩,
      ⟨extendPacket9 0xf, extendPacket9 0x37, extendPacket9 0x4b⟩,
      ⟨extendPacket9 0x13, extendPacket9 0x4b, extendPacket9 0x3003⟩], [
      ⟨0, 2, extendPacket9 0x965⟩,
      ⟨0, 3, extendPacket9 0xa41⟩,
      ⟨0, 4, extendPacket9 0x965⟩,
      ⟨0, 5, extendPacket9 0x8af⟩,
      ⟨0, 6, extendPacket9 0xa41⟩,
      ⟨1, 2, extendPacket9 0xc0b⟩,
      ⟨1, 3, extendPacket9 0x3f0b⟩,
      ⟨1, 4, extendPacket9 0x3baf⟩,
      ⟨1, 5, extendPacket9 0x31ee⟩,
      ⟨1, 6, extendPacket9 0x388b⟩,
      ⟨2, 4, extendPacket9 0x56e⟩,
      ⟨2, 5, extendPacket9 0x965⟩,
      ⟨3, 4, extendPacket9 0x780⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0x38, extendPacket9 0x4c, extendPacket9 0x6180⟩,
      ⟨extendPacket9 0x15, extendPacket9 0x51, extendPacket9 0x2121⟩,
      ⟨extendPacket9 0x1d, extendPacket9 0x55, extendPacket9 0x40a1⟩], [
      ⟨0, 1, extendPacket9 0x2140⟩,
      ⟨0, 2, extendPacket9 0x8af⟩,
      ⟨0, 4, extendPacket9 0x4824⟩,
      ⟨1, 2, extendPacket9 0x2b01⟩,
      ⟨1, 3, extendPacket9 0x6781⟩,
      ⟨1, 4, extendPacket9 0x2b01⟩,
      ⟨1, 6, extendPacket9 0x780⟩,
      ⟨2, 3, extendPacket9 0x1ca⟩,
      ⟨2, 4, extendPacket9 0x4a4⟩,
      ⟨2, 6, extendPacket9 0x324⟩,
      ⟨3, 4, extendPacket9 0x780⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0x1a, extendPacket9 0x66, extendPacket9 0x1980⟩,
      ⟨extendPacket9 0x14, extendPacket9 0x78, extendPacket9 0x1818⟩,
      ⟨extendPacket9 0x1c, extendPacket9 0x7c, extendPacket9 0x198⟩], [
      ⟨1, 2, extendPacket9 0x1f81⟩,
      ⟨1, 3, extendPacket9 0x1f81⟩,
      ⟨1, 4, extendPacket9 0x1801⟩,
      ⟨2, 3, extendPacket9 0x2fa⟩,
      ⟨2, 4, extendPacket9 0x1ca⟩]⟩,
    ⟨8, [
      ⟨extendPacket9 0x39, extendPacket9 0x65, extendPacket9 0x2a80⟩,
      ⟨extendPacket9 0x37, extendPacket9 0x7b, extendPacket9 0x4b00⟩,
      ⟨extendPacket9 0x3f, extendPacket9 0x7f, extendPacket9 0x3480⟩,
      ⟨extendPacket9 0x41, extendPacket9 0x9, extendPacket9 0x5005⟩,
      ⟨extendPacket9 0xf3, extendPacket9 0xb, extendPacket9 0x505⟩], [
      ⟨0, 1, extendPacket9 0x4265⟩,
      ⟨0, 4, extendPacket9 0x4824⟩,
      ⟨0, 5, extendPacket9 0x4824⟩,
      ⟨0, 6, extendPacket9 0x4aca⟩,
      ⟨1, 2, extendPacket9 0x1ca5⟩,
      ⟨1, 3, extendPacket9 0x2825⟩,
      ⟨1, 4, extendPacket9 0x3300⟩,
      ⟨1, 5, extendPacket9 0x1b25⟩,
      ⟨1, 6, extendPacket9 0x1f81⟩,
      ⟨2, 3, extendPacket9 0x1ca⟩,
      ⟨2, 4, extendPacket9 0x4a4⟩,
      ⟨2, 6, extendPacket9 0x64a⟩,
      ⟨3, 5, extendPacket9 0x780⟩]⟩,
    ⟨8, [
      ⟨extendPacket9 0xb2, extendPacket9 0x2, extendPacket9 0x7800⟩,
      ⟨extendPacket9 0x62, extendPacket9 0xa, extendPacket9 0x6006⟩,
      ⟨extendPacket9 0x6a, extendPacket9 0xe, extendPacket9 0x1806⟩], [
      ⟨1, 2, extendPacket9 0x1e4b⟩,
      ⟨1, 3, extendPacket9 0x7f80⟩,
      ⟨2, 3, extendPacket9 0x324⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_514
