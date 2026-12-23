import Levine.ChartWalshData.SignedPivot4_119Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_119

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 119 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 119 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_119


namespace Levine.ChartWalshPrice.SignedPivot4_119

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_119


namespace Levine.ChartWalshPrice.SignedPivot4_119

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 119 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_119


namespace Levine.ChartWalshPrice.SignedPivot4_119

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 119 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 8 3 [0x460046003200410046004100710033, 0xb8003b0074003e007800fc00460075], 6, ![
    ⟨extendPacket0 0x3100b9003100920031009200d20011, extendPacket0 0x554104c1554148625541486249225551⟩,
    ⟨extendPacket0 0xd200d20088002400d2002400880088, extendPacket0 0x49224922518078684922786851805180⟩,
    ⟨extendPacket0 0x90009800d2009800980090001100d2, extendPacket0 0x2e0451844922518451842e0455514922⟩,
    ⟨extendPacket0 0xa000a8003000a800a800a000300030, extendPacket0 0x2e1051900014519051902e1000140014⟩,
    ⟨extendPacket0 0xe400ec00440071006400f100640044, extendPacket0 0x572828a87938540179287a0179287938⟩,
    ⟨extendPacket0 0x880080008000800080008800800080, extendPacket0 0x51802e002e002e002e0051802e002e00⟩], [
    ⟨16, [
      ⟨extendPacket0 0x310021005a0024004a0024005a005a, extendPacket0 0x10005000600020006000200030006, extendPacket0 0x5500550008a2186008a2606008a208a2⟩,
      ⟨extendPacket0 0x42003e0044000a004b0002004b004b, extendPacket0 0x6001200100005000b000500070007, extendPacket0 0x6600410a2828186008a2606008a208a2⟩,
      ⟨extendPacket0 0x43001f001e0024004a0024005a005a, extendPacket0 0xb0017001600020006000200030006, extendPacket0 0x3003140a208a00000000000000000000⟩,
      ⟨extendPacket0 0x70021005a0024004a0024005a005a, extendPacket0 0x130005000600020006000200030006, extendPacket0 0x3030000000000000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x5028468a00004a751b2248f41b080196⟩,
      ⟨0, 2, extendPacket0 0x6482078a00005a68078a68e91b221b22⟩,
      ⟨0, 3, extendPacket0 0x17030000000000000000000000000000⟩,
      ⟨0, 4, extendPacket0 0x437069c000000000000000000000000⟩,
      ⟨1, 2, extendPacket0 0x6015b831b08500210a32802078a1128⟩,
      ⟨1, 3, extendPacket0 0x18b0000000000000bab000000000000⟩,
      ⟨1, 4, extendPacket0 0x397410023a900000000000000000037⟩,
      ⟨1, 5, extendPacket0 0xc0b0000⟩,
      ⟨2, 3, extendPacket0 0x2409000000000000018b000000000000⟩,
      ⟨2, 4, extendPacket0 0x6011089392a00000000000000000000⟩,
      ⟨2, 5, extendPacket0 0xc0b000000000c0b000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_119
