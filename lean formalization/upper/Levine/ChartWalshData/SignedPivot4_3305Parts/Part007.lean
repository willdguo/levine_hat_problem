import Levine.ChartWalshData.SignedPivot4_3305Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot4_3305

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 4 3305 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3305 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3305


namespace Levine.ChartWalshPrice.SignedPivot4_3305

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 4 3305 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3305


namespace Levine.ChartWalshPrice.SignedPivot4_3305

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

end Levine.ChartWalshPrice.SignedPivot4_3305


namespace Levine.ChartWalshPrice.SignedPivot4_3305

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 8 0 0

def packet4 : Section.Packet :=
  ⟨0, masks 8 0 [], 8, ![
    ⟨extendPacket4 0x91, extendPacket4 0x7441⟩,
    ⟨extendPacket4 0x62, extendPacket4 0x6002⟩,
    ⟨extendPacket4 0x74, extendPacket4 0x7e08⟩,
    ⟨extendPacket4 0x88, extendPacket4 0x5e80⟩,
    ⟨extendPacket4 0x40, extendPacket4 0x604⟩,
    ⟨extendPacket4 0x20, extendPacket4 0x60⟩,
    ⟨extendPacket4 0x50, extendPacket4 0x610⟩,
    ⟨extendPacket4 0x80, extendPacket4 0x2100⟩], [
    ⟨16, [
      ⟨extendPacket4 0xf, extendPacket4 0xf, extendPacket4 0x1089⟩,
      ⟨extendPacket4 0x56, extendPacket4 0x16, extendPacket4 0x1806⟩,
      ⟨extendPacket4 0x2d, extendPacket4 0x1d, extendPacket4 0x285⟩,
      ⟨extendPacket4 0x2, extendPacket4 0x32, extendPacket4 0x2222⟩,
      ⟨extendPacket4 0x14, extendPacket4 0x34, extendPacket4 0x2828⟩], [
      ⟨0, 1, extendPacket4 0x61⟩,
      ⟨0, 2, extendPacket4 0x4fc⟩,
      ⟨0, 3, extendPacket4 0x331e⟩,
      ⟨0, 4, extendPacket4 0x49d⟩,
      ⟨0, 5, extendPacket4 0x2596⟩,
      ⟨1, 2, extendPacket4 0x2b1f⟩,
      ⟨1, 3, extendPacket4 0x29c⟩,
      ⟨1, 4, extendPacket4 0x29c⟩,
      ⟨1, 5, extendPacket4 0x216a⟩,
      ⟨2, 3, extendPacket4 0x210b⟩,
      ⟨2, 4, extendPacket4 0x1688⟩,
      ⟨2, 5, extendPacket4 0xee8⟩,
      ⟨3, 4, extendPacket4 0x29c⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0xf3, extendPacket4 0x3, extendPacket4 0x1441⟩,
      ⟨extendPacket4 0x88, extendPacket4 0x8, extendPacket4 0x5280⟩,
      ⟨extendPacket4 0x19, extendPacket4 0x9, extendPacket4 0x20c1⟩,
      ⟨extendPacket4 0x22, extendPacket4 0x12, extendPacket4 0x6600⟩], [
      ⟨0, 1, extendPacket4 0x75f5⟩,
      ⟨0, 3, extendPacket4 0x75f5⟩,
      ⟨0, 4, extendPacket4 0x6180⟩,
      ⟨1, 2, extendPacket4 0x601⟩,
      ⟨2, 3, extendPacket4 0x601⟩,
      ⟨2, 4, extendPacket4 0x601⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x42, extendPacket4 0x22, extendPacket4 0x6060⟩,
      ⟨extendPacket4 0x60, extendPacket4 0x30, extendPacket4 0x660⟩,
      ⟨extendPacket4 0x72, extendPacket4 0x52, extendPacket4 0x6006⟩,
      ⟨extendPacket4 0x6, extendPacket4 0x56, extendPacket4 0x606⟩], [
      ⟨0, 1, extendPacket4 0x6180⟩,
      ⟨0, 2, extendPacket4 0x2596⟩,
      ⟨0, 3, extendPacket4 0x631c⟩,
      ⟨0, 4, extendPacket4 0x7708⟩,
      ⟨0, 5, extendPacket4 0x6180⟩,
      ⟨0, 6, extendPacket4 0x6180⟩,
      ⟨1, 2, extendPacket4 0x2596⟩,
      ⟨1, 3, extendPacket4 0x631c⟩,
      ⟨1, 5, extendPacket4 0x61⟩,
      ⟨2, 4, extendPacket4 0x1414⟩,
      ⟨2, 5, extendPacket4 0x601⟩,
      ⟨2, 6, extendPacket4 0x601⟩,
      ⟨4, 5, extendPacket4 0x61⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0xe5, extendPacket4 0x5, extendPacket4 0xa41⟩,
      ⟨extendPacket4 0x16, extendPacket4 0x6, extendPacket4 0xa0a⟩,
      ⟨extendPacket4 0x87, extendPacket4 0x7, extendPacket4 0x4b⟩], [
      ⟨0, 1, extendPacket4 0x4477⟩,
      ⟨0, 2, extendPacket4 0x888⟩,
      ⟨0, 3, extendPacket4 0x631c⟩,
      ⟨1, 2, extendPacket4 0xc15⟩,
      ⟨1, 3, extendPacket4 0x631c⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x8a, extendPacket4 0x3a, extendPacket4 0x1806⟩,
      ⟨extendPacket4 0x2b, extendPacket4 0x4b, extendPacket4 0xc12⟩,
      ⟨extendPacket4 0x81, extendPacket4 0x51, extendPacket4 0x1414⟩], [
      ⟨0, 1, extendPacket4 0x5002⟩,
      ⟨0, 2, extendPacket4 0xa14⟩,
      ⟨0, 3, extendPacket4 0x7708⟩,
      ⟨0, 4, extendPacket4 0x2596⟩,
      ⟨0, 5, extendPacket4 0x3182⟩,
      ⟨0, 6, extendPacket4 0x3182⟩,
      ⟨1, 2, extendPacket4 0x601⟩,
      ⟨1, 3, extendPacket4 0x631c⟩,
      ⟨1, 4, extendPacket4 0x2397⟩,
      ⟨1, 5, extendPacket4 0x210b⟩,
      ⟨1, 6, extendPacket4 0x2397⟩,
      ⟨2, 5, extendPacket4 0xa14⟩,
      ⟨3, 4, extendPacket4 0xa14⟩,
      ⟨3, 6, extendPacket4 0xa14⟩,
      ⟨4, 5, extendPacket4 0x29c⟩,
      ⟨4, 6, extendPacket4 0x29c⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x2f, extendPacket4 0x2f, extendPacket4 0x483⟩,
      ⟨extendPacket4 0x1b, extendPacket4 0x3b, extendPacket4 0x483⟩], [
      ⟨0, 1, extendPacket4 0x6180⟩,
      ⟨0, 2, extendPacket4 0x2397⟩,
      ⟨0, 3, extendPacket4 0x4416⟩,
      ⟨0, 4, extendPacket4 0x3783⟩,
      ⟨1, 2, extendPacket4 0x2397⟩,
      ⟨1, 3, extendPacket4 0x631c⟩,
      ⟨1, 4, extendPacket4 0x210b⟩,
      ⟨2, 3, extendPacket4 0x2596⟩,
      ⟨2, 4, extendPacket4 0x1801⟩,
      ⟨3, 4, extendPacket4 0x888⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x85, extendPacket4 0x35, extendPacket4 0x2d⟩,
      ⟨extendPacket4 0xd, extendPacket4 0x3d, extendPacket4 0x2d⟩], [
      ⟨0, 3, extendPacket4 0x276b⟩,
      ⟨0, 4, extendPacket4 0x1688⟩,
      ⟨2, 3, extendPacket4 0x270a⟩,
      ⟨2, 4, extendPacket4 0x1e00⟩,
      ⟨3, 4, extendPacket4 0xa14⟩,
      ⟨3, 5, extendPacket4 0x61⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3305
