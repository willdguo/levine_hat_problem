import Levine.ChartWalshData.SignedPivot4_4355Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot4_4355

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 4355 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4355 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4355


namespace Levine.ChartWalshPrice.SignedPivot4_4355

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 4355 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4355


namespace Levine.ChartWalshPrice.SignedPivot4_4355

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid1 : Section.Scores.paid block1 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4355


namespace Levine.ChartWalshPrice.SignedPivot4_4355

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 8 0 [0x42], 7, ![
    ⟨extendPacket2 0x31, extendPacket2 0x5401⟩,
    ⟨extendPacket2 0x84, extendPacket2 0x218⟩,
    ⟨extendPacket2 0x8, extendPacket2 0x7f80⟩,
    ⟨extendPacket2 0x10, extendPacket2 0x14⟩,
    ⟨extendPacket2 0x20, extendPacket2 0x140⟩,
    ⟨extendPacket2 0xe2, extendPacket2 0x1902⟩,
    ⟨extendPacket2 0xa0, extendPacket2 0x7b20⟩], [
    ⟨16, [
      ⟨extendPacket2 0x21, extendPacket2 0x9, extendPacket2 0x5005⟩,
      ⟨extendPacket2 0x18, extendPacket2 0xc, extendPacket2 0x4c80⟩,
      ⟨extendPacket2 0x29, extendPacket2 0xd, extendPacket2 0x285⟩,
      ⟨extendPacket2 0x24, extendPacket2 0x42, extendPacket2 0x1818⟩,
      ⟨extendPacket2 0x2c, extendPacket2 0x46, extendPacket2 0x618⟩], [
      ⟨0, 1, extendPacket2 0x1422⟩,
      ⟨0, 2, extendPacket2 0x43eb⟩,
      ⟨0, 3, extendPacket2 0x1422⟩,
      ⟨0, 6, extendPacket2 0x15c0⟩,
      ⟨1, 2, extendPacket2 0xa0a⟩,
      ⟨2, 3, extendPacket2 0xa16⟩,
      ⟨2, 6, extendPacket2 0xa0a⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x8, extendPacket2 0x4, extendPacket2 0x6600⟩,
      ⟨extendPacket2 0x11, extendPacket2 0x11, extendPacket2 0x4141⟩,
      ⟨extendPacket2 0xa4, extendPacket2 0x12, extendPacket2 0x348⟩,
      ⟨extendPacket2 0x15, extendPacket2 0x43, extendPacket2 0x2409⟩], [
      ⟨0, 1, extendPacket2 0x629⟩,
      ⟨0, 2, extendPacket2 0x6628⟩,
      ⟨0, 4, extendPacket2 0x4143⟩,
      ⟨0, 6, extendPacket2 0x481⟩,
      ⟨1, 2, extendPacket2 0x2142⟩,
      ⟨1, 4, extendPacket2 0x34a⟩,
      ⟨1, 6, extendPacket2 0x34a⟩,
      ⟨2, 6, extendPacket2 0x2208⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x1, extendPacket2 0x19, extendPacket2 0x5005⟩,
      ⟨extendPacket2 0x9, extendPacket2 0x1d, extendPacket2 0x285⟩,
      ⟨extendPacket2 0x1d, extendPacket2 0x47, extendPacket2 0x5280⟩], [
      ⟨0, 1, extendPacket2 0x5002⟩,
      ⟨0, 2, extendPacket2 0x4143⟩,
      ⟨0, 3, extendPacket2 0x5002⟩,
      ⟨0, 4, extendPacket2 0x5002⟩,
      ⟨0, 6, extendPacket2 0x45c2⟩,
      ⟨1, 2, extendPacket2 0x2b4⟩,
      ⟨2, 3, extendPacket2 0x2b4⟩,
      ⟨2, 4, extendPacket2 0x2a8⟩,
      ⟨2, 6, extendPacket2 0x168a⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x28, extendPacket2 0x14, extendPacket2 0x4c80⟩,
      ⟨extendPacket2 0x99, extendPacket2 0x45, extendPacket2 0x40a1⟩,
      ⟨extendPacket2 0x5, extendPacket2 0x4b, extendPacket2 0xc21⟩], [
      ⟨0, 1, extendPacket2 0x481⟩,
      ⟨0, 2, extendPacket2 0xdc1⟩,
      ⟨0, 3, extendPacket2 0x481⟩,
      ⟨0, 4, extendPacket2 0x4420⟩,
      ⟨0, 6, extendPacket2 0x45c2⟩,
      ⟨1, 2, extendPacket2 0x940⟩,
      ⟨1, 6, extendPacket2 0x1e2⟩,
      ⟨2, 3, extendPacket2 0x940⟩,
      ⟨2, 4, extendPacket2 0x8a2⟩,
      ⟨2, 6, extendPacket2 0x8a2⟩,
      ⟨3, 6, extendPacket2 0x1e2⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xd, extendPacket2 0x4f, extendPacket2 0x2d⟩,
      ⟨extendPacket2 0x25, extendPacket2 0x5b, extendPacket2 0x2d⟩], [
      ⟨0, 2, extendPacket2 0x1141⟩,
      ⟨0, 4, extendPacket2 0x481⟩,
      ⟨0, 6, extendPacket2 0x15c0⟩,
      ⟨1, 2, extendPacket2 0x1c⟩,
      ⟨1, 4, extendPacket2 0x1c⟩,
      ⟨2, 3, extendPacket2 0x1c⟩,
      ⟨2, 4, extendPacket2 0x629⟩,
      ⟨2, 6, extendPacket2 0x1422⟩,
      ⟨3, 4, extendPacket2 0x1c⟩,
      ⟨4, 6, extendPacket2 0x2a8⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x1c, extendPacket2 0x5e, extendPacket2 0x2a8⟩,
      ⟨extendPacket2 0x42, extendPacket2 0x60, extendPacket2 0x2222⟩,
      ⟨extendPacket2 0x39, extendPacket2 0x5, extendPacket2 0x2a80⟩,
      ⟨extendPacket2 0x8c, extendPacket2 0x6, extendPacket2 0x7800⟩,
      ⟨extendPacket2 0xa5, extendPacket2 0xb, extendPacket2 0x4209⟩,
      ⟨extendPacket2 0xdb, extendPacket2 0x25, extendPacket2 0x3003⟩], [
      ⟨0, 1, extendPacket2 0x120b⟩,
      ⟨0, 2, extendPacket2 0x4aab⟩,
      ⟨0, 3, extendPacket2 0x40a1⟩,
      ⟨0, 5, extendPacket2 0x10a3⟩,
      ⟨1, 2, extendPacket2 0x2aaa⟩,
      ⟨1, 4, extendPacket2 0x2a8⟩,
      ⟨1, 6, extendPacket2 0x2a8⟩,
      ⟨2, 3, extendPacket2 0x1e2⟩,
      ⟨2, 4, extendPacket2 0x2a8⟩,
      ⟨2, 5, extendPacket2 0x34a⟩,
      ⟨2, 6, extendPacket2 0x23ea⟩,
      ⟨3, 6, extendPacket2 0x1e2⟩,
      ⟨4, 6, extendPacket2 0x2a8⟩,
      ⟨5, 6, extendPacket2 0x1e2⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x19, extendPacket2 0x15, extendPacket2 0xa41⟩,
      ⟨extendPacket2 0xc, extendPacket2 0x56, extendPacket2 0x618⟩,
      ⟨extendPacket2 0x14, extendPacket2 0x5a, extendPacket2 0x4848⟩,
      ⟨extendPacket2 0x95, extendPacket2 0x13, extendPacket2 0x4411⟩], [
      ⟨0, 1, extendPacket2 0x635⟩,
      ⟨0, 2, extendPacket2 0xc23⟩,
      ⟨0, 3, extendPacket2 0x4420⟩,
      ⟨0, 4, extendPacket2 0x1e2⟩,
      ⟨0, 6, extendPacket2 0x45c2⟩,
      ⟨1, 2, extendPacket2 0xc3f⟩,
      ⟨1, 3, extendPacket2 0x2a8⟩,
      ⟨1, 4, extendPacket2 0x1e2⟩,
      ⟨1, 6, extendPacket2 0x356⟩,
      ⟨2, 3, extendPacket2 0xf69⟩,
      ⟨2, 4, extendPacket2 0x34a⟩,
      ⟨2, 6, extendPacket2 0x940⟩,
      ⟨3, 4, extendPacket2 0x1e2⟩,
      ⟨4, 6, extendPacket2 0x34a⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x4, extendPacket2 0x52, extendPacket2 0x2828⟩,
      ⟨extendPacket2 0x2d, extendPacket2 0x5f, extendPacket2 0x2d⟩,
      ⟨extendPacket2 0xad, extendPacket2 0xf, extendPacket2 0x2805⟩], [
      ⟨0, 1, extendPacket2 0x2a8⟩,
      ⟨0, 2, extendPacket2 0x2b48⟩,
      ⟨0, 4, extendPacket2 0x481⟩,
      ⟨0, 6, extendPacket2 0x563⟩,
      ⟨1, 2, extendPacket2 0x34a⟩,
      ⟨1, 3, extendPacket2 0x2a8⟩,
      ⟨1, 4, extendPacket2 0x2b4⟩,
      ⟨1, 6, extendPacket2 0x356⟩,
      ⟨2, 3, extendPacket2 0x2b48⟩,
      ⟨2, 4, extendPacket2 0x2e2b⟩,
      ⟨2, 6, extendPacket2 0x2e2b⟩,
      ⟨3, 4, extendPacket2 0x1c⟩,
      ⟨3, 6, extendPacket2 0x1fe⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4355
