import Levine.ChartWalshData.SignedPivot5_2644Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot5_2644

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 5 2644 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 2644 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2644


namespace Levine.ChartWalshPrice.SignedPivot5_2644

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 5 2644 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2644


namespace Levine.ChartWalshPrice.SignedPivot5_2644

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

end Levine.ChartWalshPrice.SignedPivot5_2644


namespace Levine.ChartWalshPrice.SignedPivot5_2644

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 9 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 9 0 [], 9, ![
    ⟨extendPacket2 0x1f1, extendPacket2 0x2001⟩,
    ⟨extendPacket2 0x92, extendPacket2 0x4442⟩,
    ⟨extendPacket2 0x124, extendPacket2 0x2a08⟩,
    ⟨extendPacket2 0x1c8, extendPacket2 0xa80⟩,
    ⟨extendPacket2 0x10, extendPacket2 0x4⟩,
    ⟨extendPacket2 0x20, extendPacket2 0x50⟩,
    ⟨extendPacket2 0x40, extendPacket2 0x500⟩,
    ⟨extendPacket2 0x80, extendPacket2 0x2220⟩,
    ⟨extendPacket2 0x180, extendPacket2 0x7000⟩], [
    ⟨16, [
      ⟨extendPacket2 0x29, extendPacket2 0x19, extendPacket2 0x2a80⟩,
      ⟨extendPacket2 0x1c1, extendPacket2 0x31, extendPacket2 0x55⟩,
      ⟨extendPacket2 0x9, extendPacket2 0x39, extendPacket2 0x55⟩,
      ⟨extendPacket2 0x1f6, extendPacket2 0x46, extendPacket2 0x348⟩,
      ⟨extendPacket2 0x188, extendPacket2 0x48, extendPacket2 0x780⟩,
      ⟨extendPacket2 0x1a1, extendPacket2 0x51, extendPacket2 0x505⟩,
      ⟨extendPacket2 0x2e, extendPacket2 0x5e, extendPacket2 0x186⟩,
      ⟨extendPacket2 0x6c, extendPacket2 0x8c, extendPacket2 0x2a8⟩,
      ⟨extendPacket2 0x2, extendPacket2 0x92, extendPacket2 0x66⟩,
      ⟨extendPacket2 0x45, extendPacket2 0x95, extendPacket2 0x2805⟩], [
      ⟨0, 2, extendPacket2 0x3281⟩,
      ⟨0, 3, extendPacket2 0x3281⟩,
      ⟨0, 6, extendPacket2 0x352b⟩,
      ⟨0, 7, extendPacket2 0x3281⟩,
      ⟨1, 2, extendPacket2 0x2fa⟩,
      ⟨1, 3, extendPacket2 0x7aa⟩,
      ⟨1, 4, extendPacket2 0x550⟩,
      ⟨1, 6, extendPacket2 0x52⟩,
      ⟨1, 7, extendPacket2 0x2fa⟩,
      ⟨2, 3, extendPacket2 0x3a09⟩,
      ⟨2, 6, extendPacket2 0x3029⟩,
      ⟨2, 7, extendPacket2 0x2a8⟩,
      ⟨3, 5, extendPacket2 0x52⟩,
      ⟨3, 7, extendPacket2 0x38a1⟩,
      ⟨4, 7, extendPacket2 0x2a8⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x39, extendPacket2 0x9, extendPacket2 0x2a80⟩,
      ⟨extendPacket2 0x4e, extendPacket2 0x3e, extendPacket2 0x208a⟩,
      ⟨extendPacket2 0x12, extendPacket2 0x82, extendPacket2 0x2222⟩,
      ⟨extendPacket2 0x55, extendPacket2 0x85, extendPacket2 0x2828⟩], [
      ⟨0, 2, extendPacket2 0x2a8⟩,
      ⟨0, 3, extendPacket2 0x2a8⟩,
      ⟨0, 7, extendPacket2 0x2a8⟩,
      ⟨1, 2, extendPacket2 0x52aa⟩,
      ⟨1, 3, extendPacket2 0x52aa⟩,
      ⟨1, 4, extendPacket2 0x5002⟩,
      ⟨1, 5, extendPacket2 0x5002⟩,
      ⟨1, 7, extendPacket2 0x52aa⟩,
      ⟨2, 3, extendPacket2 0x888⟩,
      ⟨2, 4, extendPacket2 0x2a8⟩,
      ⟨2, 5, extendPacket2 0x2a8⟩,
      ⟨2, 7, extendPacket2 0x3029⟩,
      ⟨2, 8, extendPacket2 0x6283⟩,
      ⟨3, 4, extendPacket2 0x2a8⟩,
      ⟨3, 5, extendPacket2 0x2a8⟩,
      ⟨3, 7, extendPacket2 0x3a09⟩,
      ⟨3, 8, extendPacket2 0x602b⟩,
      ⟨4, 8, extendPacket2 0x602b⟩,
      ⟨5, 8, extendPacket2 0x602b⟩,
      ⟨7, 8, extendPacket2 0x6283⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x47, extendPacket2 0x7, extendPacket2 0x4803⟩,
      ⟨extendPacket2 0x2b, extendPacket2 0x8b, extendPacket2 0x4803⟩], [
      ⟨0, 2, extendPacket2 0x3281⟩,
      ⟨0, 3, extendPacket2 0x3029⟩,
      ⟨0, 7, extendPacket2 0x3281⟩,
      ⟨1, 2, extendPacket2 0x5002⟩,
      ⟨1, 3, extendPacket2 0x5002⟩,
      ⟨1, 7, extendPacket2 0x5002⟩,
      ⟨2, 3, extendPacket2 0xa20⟩,
      ⟨2, 7, extendPacket2 0x3281⟩,
      ⟨3, 7, extendPacket2 0x3a09⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2644
