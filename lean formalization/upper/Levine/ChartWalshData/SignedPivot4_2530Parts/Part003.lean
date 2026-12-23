import Levine.ChartWalshData.SignedPivot4_2530Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_2530

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2530


namespace Levine.ChartWalshPrice.SignedPivot4_2530

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 2530 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2530


namespace Levine.ChartWalshPrice.SignedPivot4_2530

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 2530 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 8 2 [0xf600f600760052, 0x9b009b001a0024], 6, ![
    ⟨extendPacket0 0xf900f900b90051, extendPacket0 0x3581358130815041⟩,
    ⟨extendPacket0 0x2a002a002a0008, extendPacket0 0x19a219a219a27f80⟩,
    ⟨extendPacket0 0xc800c8008000c2, extendPacket0 0x608460841a047962⟩,
    ⟨extendPacket0 0x90009000d80080, extendPacket0 0x1a101a1060901a04⟩,
    ⟨extendPacket0 0x7c007c007c0074, extendPacket0 0x2a802a802a87d28⟩,
    ⟨extendPacket0 0xa800a800e000d0, extendPacket0 0x65c065c01f401f10⟩], [
    ⟨16, [
      ⟨extendPacket0 0x2a002a002a0008, extendPacket0 0x2000200020002, extendPacket0 0x1122112219800780⟩,
      ⟨extendPacket0 0x43004300390013, extendPacket0 0xb000b0005000d, extendPacket0 0x122112212a800303⟩,
      ⟨extendPacket0 0x7c007c0013001b, extendPacket0 0x1000100007000f, extendPacket0 0x2a802a833000483⟩,
      ⟨extendPacket0 0x4d004d002a0008, extendPacket0 0x15001500020002, extendPacket0 0x2d002d00000000⟩,
      ⟨extendPacket0 0xe000e002a0008, extendPacket0 0x1e001e00020002, extendPacket0 0x186018600000000⟩], [
      ⟨0, 1, extendPacket0 0x38a138a121c8159d⟩,
      ⟨0, 2, extendPacket0 0xcf00cf189a0000⟩,
      ⟨0, 3, extendPacket0 0xb490b4900005280⟩,
      ⟨0, 4, extendPacket0 0x169016900000000⟩,
      ⟨1, 2, extendPacket0 0x210621060b480796⟩,
      ⟨1, 3, extendPacket0 0x120b120b00005782⟩,
      ⟨1, 4, extendPacket0 0x812081200000000⟩,
      ⟨2, 3, extendPacket0 0xcf00cf00000000⟩,
      ⟨2, 4, extendPacket0 0x2a002a00000000⟩,
      ⟨3, 4, extendPacket0 0xa200a2000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x1b001b004b0042, extendPacket0 0x70007000b000c, extendPacket0 0x483048300330066⟩,
      ⟨extendPacket0 0x3f003f0045004a, extendPacket0 0x1b001b0015000e, extendPacket0 0x4830483002d0066⟩,
      ⟨extendPacket0 0x1b001b000e0042, extendPacket0 0x70007001e000c, extendPacket0 0x1e0000⟩], [
      ⟨0, 1, extendPacket0 0x20a020a010471248⟩,
      ⟨0, 2, extendPacket0 0x441044110470000⟩,
      ⟨0, 3, extendPacket0 0x4410441009b5280⟩,
      ⟨0, 4, extendPacket0 0x5e705e7009b0000⟩,
      ⟨1, 2, extendPacket0 0x208a208a10f6002a⟩,
      ⟨1, 3, extendPacket0 0xcf00cf086c5014⟩,
      ⟨1, 4, extendPacket0 0x1430143002a0000⟩,
      ⟨2, 3, extendPacket0 0x8dd0000⟩,
      ⟨3, 4, extendPacket0 0x9b0000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2530


namespace Levine.ChartWalshPrice.SignedPivot4_2530

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 2530 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2530 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2530
