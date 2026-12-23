import Levine.ChartWalshData.SignedPivot5_1382Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot5_1382

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 1382 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1382


namespace Levine.ChartWalshPrice.SignedPivot5_1382

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 1382 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 9 0 [0xbe], 8, ![
    ⟨extendPacket0 0x91, extendPacket0 0x5101⟩,
    ⟨extendPacket0 0xb2, extendPacket0 0x6202⟩,
    ⟨extendPacket0 0x64, extendPacket0 0x7908⟩,
    ⟨extendPacket0 0x190, extendPacket0 0x1404⟩,
    ⟨extendPacket0 0x140, extendPacket0 0x1110⟩,
    ⟨extendPacket0 0x40, extendPacket0 0x140⟩,
    ⟨extendPacket0 0xe0, extendPacket0 0x520⟩,
    ⟨extendPacket0 0x188, extendPacket0 0x6b80⟩], [
    ⟨16, [
      ⟨extendPacket0 0x23, extendPacket0 0x3, extendPacket0 0x3003⟩,
      ⟨extendPacket0 0x196, extendPacket0 0x16, extendPacket0 0xa0a⟩,
      ⟨extendPacket0 0x41, extendPacket0 0x19, extendPacket0 0x4411⟩,
      ⟨extendPacket0 0x6, extendPacket0 0x1e, extendPacket0 0x618⟩,
      ⟨extendPacket0 0x24, extendPacket0 0x24, extendPacket0 0x7800⟩], [
      ⟨0, 1, extendPacket0 0x2173⟩,
      ⟨0, 2, extendPacket0 0x4172⟩,
      ⟨0, 3, extendPacket0 0x1439⟩,
      ⟨0, 4, extendPacket0 0x1f9⟩,
      ⟨1, 2, extendPacket0 0x2802⟩,
      ⟨1, 3, extendPacket0 0x5630⟩,
      ⟨1, 4, extendPacket0 0x4172⟩,
      ⟨1, 5, extendPacket0 0x6001⟩,
      ⟨2, 3, extendPacket0 0x1439⟩,
      ⟨2, 4, extendPacket0 0x971⟩,
      ⟨2, 5, extendPacket0 0x1895⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x36, extendPacket0 0x46, extendPacket0 0x140a⟩,
      ⟨extendPacket0 0x13, extendPacket0 0x5b, extendPacket0 0x1111⟩,
      ⟨extendPacket0 0x31, extendPacket0 0x61, extendPacket0 0x4141⟩,
      ⟨extendPacket0 0x12, extendPacket0 0x62, extendPacket0 0x4422⟩,
      ⟨extendPacket0 0x184, extendPacket0 0x74, extendPacket0 0x78⟩], [
      ⟨0, 1, extendPacket0 0x1f9⟩,
      ⟨0, 2, extendPacket0 0x5096⟩,
      ⟨0, 3, extendPacket0 0x1f9⟩,
      ⟨0, 4, extendPacket0 0x1f9⟩,
      ⟨0, 5, extendPacket0 0x516f⟩,
      ⟨1, 2, extendPacket0 0x408b⟩,
      ⟨1, 4, extendPacket0 0x1f9⟩,
      ⟨1, 5, extendPacket0 0x408b⟩,
      ⟨1, 6, extendPacket0 0x1f9⟩,
      ⟨2, 4, extendPacket0 0x1f9⟩,
      ⟨2, 5, extendPacket0 0x1f9⟩,
      ⟨2, 6, extendPacket0 0x424⟩,
      ⟨3, 4, extendPacket0 0x1439⟩,
      ⟨3, 5, extendPacket0 0x1439⟩,
      ⟨4, 5, extendPacket0 0x1f9⟩,
      ⟨4, 6, extendPacket0 0x424⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x141, extendPacket0 0x29, extendPacket0 0x4444⟩,
      ⟨extendPacket0 0x191, extendPacket0 0x31, extendPacket0 0x4141⟩,
      ⟨extendPacket0 0x15, extendPacket0 0x45, extendPacket0 0x528⟩,
      ⟨extendPacket0 0x185, extendPacket0 0x4d, extendPacket0 0x2d⟩], [
      ⟨0, 1, extendPacket0 0x2208⟩,
      ⟨0, 2, extendPacket0 0x2173⟩,
      ⟨0, 3, extendPacket0 0x408b⟩,
      ⟨0, 4, extendPacket0 0x408b⟩,
      ⟨0, 5, extendPacket0 0x101d⟩,
      ⟨0, 6, extendPacket0 0x408b⟩,
      ⟨0, 7, extendPacket0 0x1366⟩,
      ⟨1, 6, extendPacket0 0x4209⟩,
      ⟨2, 3, extendPacket0 0x5dd⟩,
      ⟨3, 5, extendPacket0 0x5dd⟩,
      ⟨3, 6, extendPacket0 0x424⟩,
      ⟨3, 7, extendPacket0 0x1439⟩,
      ⟨4, 5, extendPacket0 0x11e4⟩,
      ⟨6, 7, extendPacket0 0x75f⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x1d0, extendPacket0 0x28, extendPacket0 0x1144⟩,
      ⟨extendPacket0 0x46, extendPacket0 0x3e, extendPacket0 0x1212⟩,
      ⟨extendPacket0 0x183, extendPacket0 0x53, extendPacket0 0x330⟩,
      ⟨extendPacket0 0x182, extendPacket0 0x6a, extendPacket0 0x66⟩], [
      ⟨0, 2, extendPacket0 0x11e4⟩,
      ⟨0, 3, extendPacket0 0x4172⟩,
      ⟨0, 4, extendPacket0 0x5096⟩,
      ⟨0, 5, extendPacket0 0x5096⟩,
      ⟨0, 6, extendPacket0 0x11e4⟩,
      ⟨0, 7, extendPacket0 0x1366⟩,
      ⟨1, 2, extendPacket0 0x282⟩,
      ⟨1, 3, extendPacket0 0x5214⟩,
      ⟨1, 4, extendPacket0 0x6283⟩,
      ⟨1, 5, extendPacket0 0x43f0⟩,
      ⟨1, 6, extendPacket0 0x282⟩,
      ⟨2, 4, extendPacket0 0x2173⟩,
      ⟨3, 4, extendPacket0 0x1f9⟩,
      ⟨3, 6, extendPacket0 0x11e4⟩,
      ⟨4, 5, extendPacket0 0x101d⟩,
      ⟨4, 6, extendPacket0 0x1f9⟩,
      ⟨4, 7, extendPacket0 0x1366⟩,
      ⟨5, 6, extendPacket0 0x1f9⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x47, extendPacket0 0x7, extendPacket0 0x4209⟩,
      ⟨extendPacket0 0x163, extendPacket0 0x13, extendPacket0 0x2211⟩,
      ⟨extendPacket0 0x124, extendPacket0 0x14, extendPacket0 0x6018⟩], [
      ⟨0, 1, extendPacket0 0x61f8⟩,
      ⟨0, 2, extendPacket0 0x1f9⟩,
      ⟨0, 4, extendPacket0 0x1f9⟩,
      ⟨1, 2, extendPacket0 0x2208⟩,
      ⟨1, 4, extendPacket0 0x43f0⟩,
      ⟨2, 4, extendPacket0 0x1f9⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x7, extendPacket0 0x27, extendPacket0 0x303⟩,
      ⟨extendPacket0 0x1, extendPacket0 0x39, extendPacket0 0x505⟩,
      ⟨extendPacket0 0x22, extendPacket0 0x3a, extendPacket0 0x606⟩], [
      ⟨0, 1, extendPacket0 0x2173⟩,
      ⟨0, 2, extendPacket0 0x2173⟩,
      ⟨0, 3, extendPacket0 0x5dd⟩,
      ⟨0, 4, extendPacket0 0x408b⟩,
      ⟨0, 7, extendPacket0 0x1366⟩,
      ⟨1, 2, extendPacket0 0x282⟩,
      ⟨1, 3, extendPacket0 0x6a6⟩,
      ⟨1, 4, extendPacket0 0x408b⟩,
      ⟨4, 7, extendPacket0 0x1366⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x14, extendPacket0 0x7c, extendPacket0 0x7800⟩,
      ⟨extendPacket0 0x188, extendPacket0 0x80, extendPacket0 0x6180⟩,
      ⟨extendPacket0 0x18, extendPacket0 0x88, extendPacket0 0x1980⟩], [
      ⟨0, 3, extendPacket0 0x15c0⟩,
      ⟨0, 4, extendPacket0 0x11e4⟩,
      ⟨0, 6, extendPacket0 0x15c0⟩,
      ⟨1, 2, extendPacket0 0x6001⟩,
      ⟨1, 3, extendPacket0 0x6001⟩,
      ⟨1, 4, extendPacket0 0x4209⟩,
      ⟨1, 5, extendPacket0 0x6001⟩,
      ⟨1, 6, extendPacket0 0x6001⟩,
      ⟨1, 7, extendPacket0 0x6001⟩,
      ⟨2, 3, extendPacket0 0x15c0⟩,
      ⟨2, 4, extendPacket0 0x2802⟩,
      ⟨2, 5, extendPacket0 0x1895⟩,
      ⟨2, 6, extendPacket0 0xd55⟩,
      ⟨2, 7, extendPacket0 0x971⟩,
      ⟨3, 7, extendPacket0 0x1f9⟩,
      ⟨4, 7, extendPacket0 0x1366⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x37, extendPacket0 0x7f, extendPacket0 0x4b⟩,
      ⟨extendPacket0 0x3b, extendPacket0 0x8b, extendPacket0 0x483⟩,
      ⟨extendPacket0 0x3c, extendPacket0 0xac, extendPacket0 0x4c8⟩], [
      ⟨0, 1, extendPacket0 0x11e4⟩,
      ⟨0, 2, extendPacket0 0x408b⟩,
      ⟨0, 4, extendPacket0 0x408b⟩,
      ⟨0, 5, extendPacket0 0x516f⟩,
      ⟨0, 6, extendPacket0 0x5dd⟩,
      ⟨0, 7, extendPacket0 0x408b⟩,
      ⟨1, 2, extendPacket0 0x408b⟩,
      ⟨1, 3, extendPacket0 0x1439⟩,
      ⟨1, 4, extendPacket0 0x6283⟩,
      ⟨1, 5, extendPacket0 0x4172⟩,
      ⟨1, 6, extendPacket0 0x282⟩,
      ⟨1, 7, extendPacket0 0x408b⟩,
      ⟨2, 4, extendPacket0 0x208a⟩,
      ⟨2, 6, extendPacket0 0x5dd⟩,
      ⟨2, 7, extendPacket0 0x1f9⟩,
      ⟨3, 7, extendPacket0 0x1439⟩,
      ⟨4, 5, extendPacket0 0x11e4⟩,
      ⟨4, 7, extendPacket0 0x1366⟩,
      ⟨5, 6, extendPacket0 0x5dd⟩,
      ⟨5, 7, extendPacket0 0x1f9⟩,
      ⟨6, 7, extendPacket0 0x75f⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x101, extendPacket0 0x9, extendPacket0 0x505⟩,
      ⟨extendPacket0 0x25, extendPacket0 0x1d, extendPacket0 0x505⟩], [
      ⟨0, 1, extendPacket0 0x2208⟩,
      ⟨0, 2, extendPacket0 0x2173⟩,
      ⟨0, 4, extendPacket0 0x408b⟩,
      ⟨0, 7, extendPacket0 0x1366⟩,
      ⟨1, 4, extendPacket0 0x4209⟩,
      ⟨2, 3, extendPacket0 0x424⟩,
      ⟨3, 4, extendPacket0 0x424⟩,
      ⟨4, 7, extendPacket0 0x1366⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1382


namespace Levine.ChartWalshPrice.SignedPivot5_1382

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 1382 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 1382 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1382


namespace Levine.ChartWalshPrice.SignedPivot5_1382

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 1382 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1382
