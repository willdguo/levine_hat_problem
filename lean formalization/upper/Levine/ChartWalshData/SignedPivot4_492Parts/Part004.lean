import Levine.ChartWalshData.SignedPivot4_492Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_492

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 492 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_492


namespace Levine.ChartWalshPrice.SignedPivot4_492

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 492 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 8 1 [0x730075, 0x1c0019], 6, ![
    ⟨extendPacket0 0xf900da, extendPacket0 0x11e122e2⟩,
    ⟨extendPacket0 0x6c0071, extendPacket0 0x4c85661⟩,
    ⟨extendPacket0 0x9a00d8, extendPacket0 0x21e24484⟩,
    ⟨extendPacket0 0xd800a4, extendPacket0 0x44844048⟩,
    ⟨extendPacket0 0x600060, extendPacket0 0x3300330⟩,
    ⟨extendPacket0 0x800080, extendPacket0 0x38003800⟩], [
    ⟨16, [
      ⟨extendPacket0 0x4d000d, extendPacket0 0xb000e, extendPacket0 0x10a44209⟩,
      ⟨extendPacket0 0x600060, extendPacket0 0x100010, extendPacket0 0x3300330⟩,
      ⟨extendPacket0 0x30011, extendPacket0 0x150012, extendPacket0 0x11114141⟩,
      ⟨extendPacket0 0x2d001c, extendPacket0 0x1b001c, extendPacket0 0x2850078⟩], [
      ⟨0, 1, extendPacket0 0x180142e0⟩,
      ⟨0, 2, extendPacket0 0x19210258⟩,
      ⟨0, 3, extendPacket0 0x18014255⟩,
      ⟨0, 4, extendPacket0 0x1a5a0220⟩,
      ⟨1, 2, extendPacket0 0x408b⟩,
      ⟨1, 3, extendPacket0 0x400d⟩,
      ⟨1, 4, extendPacket0 0x2234165⟩,
      ⟨2, 4, extendPacket0 0x780033⟩,
      ⟨3, 4, extendPacket0 0x2ac0078⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x630013, extendPacket0 0x50017, extendPacket0 0x30032121⟩,
      ⟨extendPacket0 0x41001e, extendPacket0 0x190019, extendPacket0 0x14146180⟩,
      ⟨extendPacket0 0x4e005a, extendPacket0 0x1e0021, extendPacket0 0x1e08a2⟩,
      ⟨extendPacket0 0x15002b, extendPacket0 0x230023, extendPacket0 0x24094803⟩], [
      ⟨0, 1, extendPacket0 0x4b4046⟩,
      ⟨0, 2, extendPacket0 0xf72831⟩,
      ⟨0, 3, extendPacket0 0x188e68f1⟩,
      ⟨0, 4, extendPacket0 0x183200cd⟩,
      ⟨0, 5, extendPacket0 0x3300b5⟩,
      ⟨1, 2, extendPacket0 0x287a0033⟩,
      ⟨1, 3, extendPacket0 0x40c4046⟩,
      ⟨1, 4, extendPacket0 0x43f4165⟩,
      ⟨1, 5, extendPacket0 0x40c680f⟩,
      ⟨2, 3, extendPacket0 0x8f0000⟩,
      ⟨2, 4, extendPacket0 0x330123⟩,
      ⟨2, 5, extendPacket0 0x30300000⟩,
      ⟨3, 4, extendPacket0 0x123⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x6c0002, extendPacket0 0x20005, extendPacket0 0x4c82442⟩,
      ⟨extendPacket0 0xf000f, extendPacket0 0x7000b, extendPacket0 0x10892442⟩,
      ⟨extendPacket0 0x210002, extendPacket0 0x90005, extendPacket0 0x14410000⟩], [
      ⟨0, 1, extendPacket0 0x18bd68c2⟩,
      ⟨0, 2, extendPacket0 0x18c5287a⟩,
      ⟨0, 3, extendPacket0 0x1cc96877⟩,
      ⟨1, 2, extendPacket0 0x7804b0⟩,
      ⟨1, 3, extendPacket0 0x4830436⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x420058, extendPacket0 0xc0024, extendPacket0 0x667800⟩,
      ⟨extendPacket0 0x2e0024, extendPacket0 0xe0028, extendPacket0 0x1867800⟩,
      ⟨extendPacket0 0xc0058, extendPacket0 0x120024, extendPacket0 0x1e00000⟩], [
      ⟨0, 1, extendPacket0 0xc440c0⟩,
      ⟨0, 2, extendPacket0 0x1e42831⟩,
      ⟨0, 3, extendPacket0 0x1206844⟩,
      ⟨0, 4, extendPacket0 0x1e40000⟩,
      ⟨1, 2, extendPacket0 0x3340b8⟩,
      ⟨1, 3, extendPacket0 0xc44046⟩,
      ⟨2, 5, extendPacket0 0x1801⟩,
      ⟨3, 5, extendPacket0 0x1801⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_492


namespace Levine.ChartWalshPrice.SignedPivot4_492

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 492 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 492 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_492


namespace Levine.ChartWalshPrice.SignedPivot4_492

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 492 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_492
