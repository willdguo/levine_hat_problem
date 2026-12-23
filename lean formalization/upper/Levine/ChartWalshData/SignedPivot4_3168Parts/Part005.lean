import Levine.ChartWalshData.SignedPivot4_3168Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_3168

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 3168 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3168


namespace Levine.ChartWalshPrice.SignedPivot4_3168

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

end Levine.ChartWalshPrice.SignedPivot4_3168


namespace Levine.ChartWalshPrice.SignedPivot4_3168

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 8 0 [], 8, ![
    ⟨extendPacket2 0x11, extendPacket2 0x5541⟩,
    ⟨extendPacket2 0xa2, extendPacket2 0x4502⟩,
    ⟨extendPacket2 0x74, extendPacket2 0x7d08⟩,
    ⟨extendPacket2 0xc8, extendPacket2 0x5980⟩,
    ⟨extendPacket2 0x40, extendPacket2 0x504⟩,
    ⟨extendPacket2 0x20, extendPacket2 0x60⟩,
    ⟨extendPacket2 0x50, extendPacket2 0x510⟩,
    ⟨extendPacket2 0xc0, extendPacket2 0x2600⟩], [
    ⟨16, [
      ⟨extendPacket2 0xfc, extendPacket2 0x1c, extendPacket2 0x210c⟩,
      ⟨extendPacket2 0xc2, extendPacket2 0x32, extendPacket2 0x66⟩,
      ⟨extendPacket2 0x70, extendPacket2 0x60, extendPacket2 0x550⟩,
      ⟨extendPacket2 0x4, extendPacket2 0x64, extendPacket2 0x4830⟩,
      ⟨extendPacket2 0x15, extendPacket2 0x65, extendPacket2 0x909⟩,
      ⟨extendPacket2 0x21, extendPacket2 0x71, extendPacket2 0x505⟩,
      ⟨extendPacket2 0x2e, extendPacket2 0x7e, extendPacket2 0x6006⟩], [
      ⟨0, 1, extendPacket2 0x4114⟩,
      ⟨0, 2, extendPacket2 0x8e9⟩,
      ⟨0, 3, extendPacket2 0x4114⟩,
      ⟨0, 4, extendPacket2 0x561d⟩,
      ⟨0, 6, extendPacket2 0x5002⟩,
      ⟨1, 2, extendPacket2 0x2397⟩,
      ⟨1, 3, extendPacket2 0x61f⟩,
      ⟨1, 5, extendPacket2 0x61⟩,
      ⟨1, 6, extendPacket2 0x408b⟩,
      ⟨2, 3, extendPacket2 0x61f⟩,
      ⟨2, 4, extendPacket2 0x1089⟩,
      ⟨2, 5, extendPacket2 0x2269⟩,
      ⟨2, 6, extendPacket2 0x331e⟩,
      ⟨4, 5, extendPacket2 0x1fe⟩,
      ⟨5, 6, extendPacket2 0x61⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xc8, extendPacket2 0x8, extendPacket2 0x1980⟩,
      ⟨extendPacket2 0x51, extendPacket2 0x11, extendPacket2 0x5005⟩,
      ⟨extendPacket2 0x2a, extendPacket2 0x1a, extendPacket2 0x186⟩,
      ⟨extendPacket2 0x1b, extendPacket2 0x3b, extendPacket2 0x4803⟩], [
      ⟨0, 1, extendPacket2 0x408b⟩,
      ⟨0, 3, extendPacket2 0x5915⟩,
      ⟨0, 4, extendPacket2 0x4114⟩,
      ⟨0, 5, extendPacket2 0x408b⟩,
      ⟨1, 3, extendPacket2 0x888⟩,
      ⟨1, 4, extendPacket2 0x4114⟩,
      ⟨1, 5, extendPacket2 0x19f⟩,
      ⟨2, 4, extendPacket2 0x1801⟩,
      ⟨2, 5, extendPacket2 0x917⟩,
      ⟨3, 4, extendPacket2 0x19f⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x5, extendPacket2 0x35, extendPacket2 0x528⟩,
      ⟨extendPacket2 0xec, extendPacket2 0x4c, extendPacket2 0x198⟩,
      ⟨extendPacket2 0x1f, extendPacket2 0x5f, extendPacket2 0x483⟩,
      ⟨extendPacket2 0xb, extendPacket2 0x6b, extendPacket2 0x33⟩], [
      ⟨0, 1, extendPacket2 0x1768⟩,
      ⟨0, 2, extendPacket2 0x8e9⟩,
      ⟨0, 3, extendPacket2 0xef6⟩,
      ⟨0, 4, extendPacket2 0x5063⟩,
      ⟨0, 5, extendPacket2 0x61f⟩,
      ⟨0, 6, extendPacket2 0x567c⟩,
      ⟨1, 2, extendPacket2 0x1116⟩,
      ⟨1, 3, extendPacket2 0x780⟩,
      ⟨1, 4, extendPacket2 0x408b⟩,
      ⟨1, 5, extendPacket2 0x1fe⟩,
      ⟨1, 6, extendPacket2 0x4114⟩,
      ⟨2, 3, extendPacket2 0x61f⟩,
      ⟨2, 4, extendPacket2 0x1089⟩,
      ⟨2, 5, extendPacket2 0x1fe⟩,
      ⟨2, 6, extendPacket2 0x199e⟩,
      ⟨3, 4, extendPacket2 0x780⟩,
      ⟨3, 5, extendPacket2 0x61⟩,
      ⟨3, 6, extendPacket2 0xf08⟩,
      ⟨4, 5, extendPacket2 0x61⟩,
      ⟨5, 6, extendPacket2 0x1fe⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x11, extendPacket2 0x1, extendPacket2 0x4141⟩,
      ⟨extendPacket2 0x1e, extendPacket2 0xe, extendPacket2 0x410a⟩,
      ⟨extendPacket2 0xf, extendPacket2 0xf, extendPacket2 0x4b⟩], [
      ⟨0, 1, extendPacket2 0x5063⟩,
      ⟨0, 2, extendPacket2 0x49fd⟩,
      ⟨0, 3, extendPacket2 0x4e7d⟩,
      ⟨1, 2, extendPacket2 0x1801⟩,
      ⟨1, 3, extendPacket2 0xf08⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x25, extendPacket2 0x15, extendPacket2 0x2409⟩,
      ⟨extendPacket2 0x45, extendPacket2 0x25, extendPacket2 0x2828⟩,
      ⟨extendPacket2 0xf9, extendPacket2 0x29, extendPacket2 0xc21⟩], [
      ⟨0, 2, extendPacket2 0x7e1⟩,
      ⟨0, 3, extendPacket2 0x61⟩,
      ⟨0, 4, extendPacket2 0x1709⟩,
      ⟨0, 5, extendPacket2 0x61f⟩,
      ⟨2, 3, extendPacket2 0x917⟩,
      ⟨2, 4, extendPacket2 0x3a09⟩,
      ⟨2, 5, extendPacket2 0x2269⟩,
      ⟨3, 4, extendPacket2 0xf08⟩,
      ⟨3, 5, extendPacket2 0x61⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x2f, extendPacket2 0x2f, extendPacket2 0x3003⟩,
      ⟨extendPacket2 0x14, extendPacket2 0x34, extendPacket2 0x7800⟩,
      ⟨extendPacket2 0x2b, extendPacket2 0x4b, extendPacket2 0x4803⟩], [
      ⟨0, 1, extendPacket2 0x4114⟩,
      ⟨0, 2, extendPacket2 0x6283⟩,
      ⟨0, 3, extendPacket2 0x5f0a⟩,
      ⟨0, 4, extendPacket2 0x5002⟩,
      ⟨0, 5, extendPacket2 0x408b⟩,
      ⟨0, 6, extendPacket2 0x1089⟩,
      ⟨1, 2, extendPacket2 0x3b96⟩,
      ⟨1, 5, extendPacket2 0x19f⟩,
      ⟨1, 6, extendPacket2 0x408b⟩,
      ⟨2, 3, extendPacket2 0x2d00⟩,
      ⟨2, 4, extendPacket2 0x2a80⟩,
      ⟨2, 5, extendPacket2 0x917⟩,
      ⟨2, 6, extendPacket2 0x1801⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x71, extendPacket2 0x31, extendPacket2 0x5005⟩,
      ⟨extendPacket2 0x41, extendPacket2 0x41, extendPacket2 0x5050⟩,
      ⟨extendPacket2 0x1, extendPacket2 0x51, extendPacket2 0x55⟩], [
      ⟨0, 4, extendPacket2 0x40ea⟩,
      ⟨0, 5, extendPacket2 0x519d⟩,
      ⟨0, 6, extendPacket2 0x408b⟩,
      ⟨2, 4, extendPacket2 0x1801⟩,
      ⟨2, 6, extendPacket2 0x1801⟩,
      ⟨3, 4, extendPacket2 0xf08⟩,
      ⟨3, 6, extendPacket2 0xf08⟩,
      ⟨4, 5, extendPacket2 0x19f⟩,
      ⟨4, 6, extendPacket2 0x19f⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xa, extendPacket2 0x3a, extendPacket2 0x1980⟩,
      ⟨extendPacket2 0x24, extendPacket2 0x44, extendPacket2 0x7800⟩,
      ⟨extendPacket2 0xe, extendPacket2 0x5e, extendPacket2 0x6180⟩], [
      ⟨0, 1, extendPacket2 0x4114⟩,
      ⟨0, 2, extendPacket2 0x1116⟩,
      ⟨0, 3, extendPacket2 0x5002⟩,
      ⟨0, 4, extendPacket2 0x5002⟩,
      ⟨0, 5, extendPacket2 0x1116⟩,
      ⟨1, 2, extendPacket2 0x3281⟩,
      ⟨1, 3, extendPacket2 0xf08⟩,
      ⟨2, 3, extendPacket2 0x2a80⟩,
      ⟨2, 4, extendPacket2 0x2a80⟩,
      ⟨2, 5, extendPacket2 0x917⟩,
      ⟨2, 6, extendPacket2 0x1801⟩,
      ⟨3, 5, extendPacket2 0x19f⟩,
      ⟨3, 6, extendPacket2 0x780⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3168


namespace Levine.ChartWalshPrice.SignedPivot4_3168

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 4 3168 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3168 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3168
