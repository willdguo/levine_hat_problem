import Levine.ChartWalshData.SignedPivot4_3266Parts.Part008

namespace Levine.ChartWalshPrice.SignedPivot4_3266

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 4 3266 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3266 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3266


namespace Levine.ChartWalshPrice.SignedPivot4_3266

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 4 3266 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3266


namespace Levine.ChartWalshPrice.SignedPivot4_3266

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

end Levine.ChartWalshPrice.SignedPivot4_3266


namespace Levine.ChartWalshPrice.SignedPivot4_3266

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 8 0 0

def packet4 : Section.Packet :=
  ⟨0, masks 8 0 [0x6c], 7, ![
    ⟨extendPacket4 0x91, extendPacket4 0x1441⟩,
    ⟨extendPacket4 0x72, extendPacket4 0x6012⟩,
    ⟨extendPacket4 0x24, extendPacket4 0x7818⟩,
    ⟨extendPacket4 0x10, extendPacket4 0x14⟩,
    ⟨extendPacket4 0x60, extendPacket4 0x660⟩,
    ⟨extendPacket4 0xc8, extendPacket4 0x3880⟩,
    ⟨extendPacket4 0x80, extendPacket4 0x4100⟩], [
    ⟨16, [
      ⟨extendPacket4 0x81, extendPacket4 0x9, extendPacket4 0x1414⟩,
      ⟨extendPacket4 0x62, extendPacket4 0xa, extendPacket4 0x6006⟩,
      ⟨extendPacket4 0xf1, extendPacket4 0x11, extendPacket4 0x1221⟩,
      ⟨extendPacket4 0xf, extendPacket4 0x27, extendPacket4 0x483⟩,
      ⟨extendPacket4 0x4b, extendPacket4 0x33, extendPacket4 0x4830⟩,
      ⟨extendPacket4 0x29, extendPacket4 0x39, extendPacket4 0x2a80⟩], [
      ⟨0, 1, extendPacket4 0x7557⟩,
      ⟨0, 2, extendPacket4 0x421⟩,
      ⟨0, 3, extendPacket4 0x45e⟩,
      ⟨0, 4, extendPacket4 0x1089⟩,
      ⟨0, 5, extendPacket4 0x421⟩,
      ⟨1, 2, extendPacket4 0x3003⟩,
      ⟨1, 3, extendPacket4 0x619e⟩,
      ⟨1, 4, extendPacket4 0x61e1⟩,
      ⟨1, 5, extendPacket4 0x4982⟩,
      ⟨2, 3, extendPacket4 0x3003⟩,
      ⟨2, 4, extendPacket4 0x896⟩,
      ⟨2, 5, extendPacket4 0x2094⟩,
      ⟨3, 4, extendPacket4 0x241⟩,
      ⟨3, 5, extendPacket4 0x888⟩,
      ⟨4, 5, extendPacket4 0xaa8⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x91, extendPacket4 0x1, extendPacket4 0x1441⟩,
      ⟨extendPacket4 0x46, extendPacket4 0xe, extendPacket4 0x1806⟩,
      ⟨extendPacket4 0x60, extendPacket4 0x10, extendPacket4 0x660⟩,
      ⟨extendPacket4 0x2, extendPacket4 0x1a, extendPacket4 0x2222⟩,
      ⟨extendPacket4 0x49, extendPacket4 0x29, extendPacket4 0x2805⟩], [
      ⟨0, 1, extendPacket4 0x2094⟩,
      ⟨0, 3, extendPacket4 0x1097⟩,
      ⟨0, 4, extendPacket4 0x440⟩,
      ⟨0, 5, extendPacket4 0x1801⟩,
      ⟨1, 2, extendPacket4 0x1097⟩,
      ⟨1, 3, extendPacket4 0x2094⟩,
      ⟨1, 4, extendPacket4 0x22aa⟩,
      ⟨1, 5, extendPacket4 0x281c⟩,
      ⟨2, 3, extendPacket4 0x2094⟩,
      ⟨2, 5, extendPacket4 0x1801⟩,
      ⟨3, 4, extendPacket4 0x220⟩,
      ⟨3, 5, extendPacket4 0x1e⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x12, extendPacket4 0x12, extendPacket4 0x2222⟩,
      ⟨extendPacket4 0x44, extendPacket4 0x14, extendPacket4 0x2828⟩,
      ⟨extendPacket4 0x26, extendPacket4 0x1e, extendPacket4 0xa0a⟩], [
      ⟨0, 1, extendPacket4 0x10e8⟩,
      ⟨0, 3, extendPacket4 0x10e8⟩,
      ⟨1, 2, extendPacket4 0x388b⟩,
      ⟨1, 3, extendPacket4 0x208a⟩,
      ⟨1, 4, extendPacket4 0x61⟩,
      ⟨2, 3, extendPacket4 0x388b⟩,
      ⟨2, 4, extendPacket4 0x220⟩,
      ⟨3, 4, extendPacket4 0x241⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x24, extendPacket4 0x4, extendPacket4 0x7800⟩,
      ⟨extendPacket4 0x83, extendPacket4 0x13, extendPacket4 0x3003⟩,
      ⟨extendPacket4 0x2b, extendPacket4 0x23, extendPacket4 0x4803⟩], [
      ⟨0, 1, extendPacket4 0x6180⟩,
      ⟨0, 4, extendPacket4 0x1089⟩,
      ⟨0, 5, extendPacket4 0x1801⟩,
      ⟨1, 2, extendPacket4 0x7981⟩,
      ⟨1, 4, extendPacket4 0x208a⟩,
      ⟨1, 5, extendPacket4 0x410a⟩,
      ⟨2, 5, extendPacket4 0x1801⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3266
