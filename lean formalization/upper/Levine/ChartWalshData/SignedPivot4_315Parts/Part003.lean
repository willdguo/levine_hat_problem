import Levine.ChartWalshData.SignedPivot4_315Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_315

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_315


namespace Levine.ChartWalshPrice.SignedPivot4_315

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 315 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_315


namespace Levine.ChartWalshPrice.SignedPivot4_315

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 315 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 8 2 [0x36003600f300d6, 0x49004900c50019], 6, ![
    ⟨extendPacket0 0x12001200b100da, extendPacket0 0x66626662424104e2⟩,
    ⟨extendPacket0 0xf100f100c800b1, extendPacket0 0x4841484162804241⟩,
    ⟨extendPacket0 0x30003000120098, extendPacket0 0x14001466626884⟩,
    ⟨extendPacket0 0x24002400300020, extendPacket0 0x7868786800140010⟩,
    ⟨extendPacket0 0xc800c800640064, extendPacket0 0x6280628072687268⟩,
    ⟨extendPacket0 0x80008000c000c0, extendPacket0 0x170017001d001d00⟩], [
    ⟨16, [
      ⟨extendPacket0 0x12001200790042, extendPacket0 0x1000100030005, extendPacket0 0x6060606020c14422⟩,
      ⟨extendPacket0 0x3900390012004b, extendPacket0 0x1200120004000b, extendPacket0 0x20c120c160604422⟩,
      ⟨extendPacket0 0x2b002b001d0042, extendPacket0 0x13001300130005, extendPacket0 0x40a140a140a10000⟩], [
      ⟨0, 1, extendPacket0 0x23692369604a05ae⟩,
      ⟨0, 2, extendPacket0 0x42000563⟩,
      ⟨0, 3, extendPacket0 0x563⟩,
      ⟨0, 4, extendPacket0 0x20a020a042610000⟩,
      ⟨1, 2, extendPacket0 0x220140c0⟩,
      ⟨1, 3, extendPacket0 0x4046⟩,
      ⟨1, 4, extendPacket0 0x4342434202a10000⟩,
      ⟨2, 4, extendPacket0 0x610000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_315


namespace Levine.ChartWalshPrice.SignedPivot4_315

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 315 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 315 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_315
