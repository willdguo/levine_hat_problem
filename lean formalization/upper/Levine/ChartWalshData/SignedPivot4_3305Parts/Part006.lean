import Levine.ChartWalshData.SignedPivot4_3305Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot4_3305

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 4 3305 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3305 ledger0.rates packet2 = true)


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
def block2 : Section.Block 4 3305 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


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
theorem paid2 : Section.Scores.paid block2 = true :=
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
def extendPacket3 := widen 8 1 0

def packet3 : Section.Packet :=
  ⟨1, masks 8 1 [0xaa00ac], 7, ![
    ⟨extendPacket3 0x110011, extendPacket3 0x55415541⟩,
    ⟨extendPacket3 0xf400e2, extendPacket3 0x5f084102⟩,
    ⟨extendPacket3 0x620074, extendPacket3 0x60027e08⟩,
    ⟨extendPacket3 0x400040, extendPacket3 0x6040604⟩,
    ⟨extendPacket3 0xa000a0, extendPacket3 0x21602160⟩,
    ⟨extendPacket3 0x500050, extendPacket3 0x6100610⟩,
    ⟨extendPacket3 0x880088, extendPacket3 0x5e805e80⟩], [
    ⟨16, [
      ⟨extendPacket3 0x110027, extendPacket3 0x10017, extendPacket3 0x4141410a⟩,
      ⟨extendPacket3 0x820085, extendPacket3 0x1c001d, extendPacket3 0x44440c0c⟩,
      ⟨extendPacket3 0x10024, extendPacket3 0x290024, extendPacket3 0x5051818⟩,
      ⟨extendPacket3 0x720001, extendPacket3 0x2c0029, extendPacket3 0x60065500⟩,
      ⟨extendPacket3 0x860086, extendPacket3 0x2e002e, extendPacket3 0x1e001e⟩,
      ⟨extendPacket3 0x40027, extendPacket3 0x320017, extendPacket3 0x60180000⟩], [
      ⟨0, 1, extendPacket3 0x47c240ea⟩,
      ⟨0, 2, extendPacket3 0x5b45d34⟩,
      ⟨0, 3, extendPacket3 0x435f4416⟩,
      ⟨0, 4, extendPacket3 0x455e4416⟩,
      ⟨0, 5, extendPacket3 0x1295002⟩,
      ⟨1, 2, extendPacket3 0x210b0000⟩,
      ⟨1, 3, extendPacket3 0x29c03bf⟩,
      ⟨1, 4, extendPacket3 0x1480142⟩,
      ⟨1, 5, extendPacket3 0x60103bf⟩,
      ⟨2, 3, extendPacket3 0x62351e00⟩,
      ⟨2, 4, extendPacket3 0x60c80a14⟩,
      ⟨2, 5, extendPacket3 0x29c1e00⟩,
      ⟨3, 4, extendPacket3 0x29c029c⟩,
      ⟨3, 5, extendPacket3 0x29c029c⟩,
      ⟨4, 5, extendPacket3 0x29c0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x870011, extendPacket3 0x70001, extendPacket3 0x48034141⟩,
      ⟨extendPacket3 0x220087, extendPacket3 0xc0007, extendPacket3 0x60064848⟩,
      ⟨extendPacket3 0x140025, extendPacket3 0x1a000d, extendPacket3 0x28280909⟩,
      ⟨extendPacket3 0x50011, extendPacket3 0x1b0001, extendPacket3 0x2d0000⟩], [
      ⟨0, 1, extendPacket3 0x4c9e04fc⟩,
      ⟨0, 2, extendPacket3 0x20430061⟩,
      ⟨0, 3, extendPacket3 0x49d0123⟩,
      ⟨0, 4, extendPacket3 0x60a90000⟩,
      ⟨1, 2, extendPacket3 0x2a364dbd⟩,
      ⟨1, 3, extendPacket3 0xc150000⟩,
      ⟨1, 4, extendPacket3 0xa140000⟩,
      ⟨2, 3, extendPacket3 0x42170888⟩,
      ⟨2, 4, extendPacket3 0x60c80000⟩,
      ⟨3, 4, extendPacket3 0x29c0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x2700f3, extendPacket3 0x170003, extendPacket3 0x3031441⟩,
      ⟨extendPacket3 0x230002, extendPacket3 0x25001a, extendPacket3 0x3032442⟩,
      ⟨extendPacket3 0x270013, extendPacket3 0x17001b, extendPacket3 0x3003⟩], [
      ⟨0, 1, extendPacket3 0x47a34416⟩,
      ⟨0, 2, extendPacket3 0x61804334⟩,
      ⟨0, 3, extendPacket3 0x16e9⟩,
      ⟨0, 4, extendPacket3 0x651d345d⟩,
      ⟨0, 5, extendPacket3 0x47a30000⟩,
      ⟨1, 2, extendPacket3 0x41a24535⟩,
      ⟨1, 4, extendPacket3 0x6010000⟩,
      ⟨1, 5, extendPacket3 0x6010000⟩,
      ⟨2, 4, extendPacket3 0x408b0000⟩,
      ⟨2, 5, extendPacket3 0x408b0000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3305
