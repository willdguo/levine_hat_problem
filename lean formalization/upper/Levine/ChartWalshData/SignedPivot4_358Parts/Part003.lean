import Levine.ChartWalshData.SignedPivot4_358Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_358

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_358


namespace Levine.ChartWalshPrice.SignedPivot4_358

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 358 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_358


namespace Levine.ChartWalshPrice.SignedPivot4_358

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 358 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 8 1 [0x530052, 0x280029], 6, ![
    ⟨extendPacket0 0x91002c, extendPacket0 0x424107c8⟩,
    ⟨extendPacket0 0x2c0059, extendPacket0 0x7c82a81⟩,
    ⟨extendPacket0 0xba00ba, extendPacket0 0xec20ec2⟩,
    ⟨extendPacket0 0x800080, extendPacket0 0x17101710⟩,
    ⟨extendPacket0 0xd000d0, extendPacket0 0x17441744⟩,
    ⟨extendPacket0 0xa800a8, extendPacket0 0x68a068a0⟩], [
    ⟨16, [
      ⟨extendPacket0 0x2c002c, extendPacket0 0x20001, extendPacket0 0x4c80780⟩,
      ⟨extendPacket0 0x2b004f, extendPacket0 0x5000f, extendPacket0 0x4c800483⟩,
      ⟨extendPacket0 0x70033, extendPacket0 0x70016, extendPacket0 0x9090303⟩,
      ⟨extendPacket0 0x11002c, extendPacket0 0x90001, extendPacket0 0x41410000⟩], [
      ⟨0, 1, extendPacket0 0x47d904b5⟩,
      ⟨0, 2, extendPacket0 0x402107b6⟩,
      ⟨0, 3, extendPacket0 0x436d06e4⟩,
      ⟨0, 4, extendPacket0 0x303⟩,
      ⟨1, 2, extendPacket0 0x5a80000⟩,
      ⟨1, 3, extendPacket0 0x3030303⟩,
      ⟨1, 4, extendPacket0 0xab⟩,
      ⟨1, 5, extendPacket0 0x48030000⟩,
      ⟨2, 3, extendPacket0 0x4e⟩,
      ⟨2, 4, extendPacket0 0xab⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x3a0016, extendPacket0 0xc000d, extendPacket0 0x19801212⟩,
      ⟨extendPacket0 0x160063, extendPacket0 0xe000e, extendPacket0 0x1e001212⟩,
      ⟨extendPacket0 0x280016, extendPacket0 0x28000d, extendPacket0 0x7800000⟩], [
      ⟨0, 1, extendPacket0 0x41720a72⟩,
      ⟨0, 2, extendPacket0 0x2500823⟩,
      ⟨0, 3, extendPacket0 0x34c1014⟩,
      ⟨0, 5, extendPacket0 0x2500000⟩,
      ⟨1, 2, extendPacket0 0xdc5004e⟩,
      ⟨1, 3, extendPacket0 0x12441014⟩,
      ⟨1, 5, extendPacket0 0x45c60000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_358


namespace Levine.ChartWalshPrice.SignedPivot4_358

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 358 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 358 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_358
