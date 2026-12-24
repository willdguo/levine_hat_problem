import Levine.ChartWalshData.SignedPivot4_3193Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_3193

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3193


namespace Levine.ChartWalshPrice.SignedPivot4_3193

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 3193 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3193


namespace Levine.ChartWalshPrice.SignedPivot4_3193

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 3193 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [], 8, ![
    ⟨extendPacket0 0x71, extendPacket0 0x5001⟩,
    ⟨extendPacket0 0x32, extendPacket0 0x6612⟩,
    ⟨extendPacket0 0x24, extendPacket0 0x7818⟩,
    ⟨extendPacket0 0xc8, extendPacket0 0x7080⟩,
    ⟨extendPacket0 0x10, extendPacket0 0x14⟩,
    ⟨extendPacket0 0x80, extendPacket0 0xa20⟩,
    ⟨extendPacket0 0xa0, extendPacket0 0xa40⟩,
    ⟨extendPacket0 0xc0, extendPacket0 0xf00⟩], [
    ⟨16, [
      ⟨extendPacket0 0xa9, extendPacket0 0x19, extendPacket0 0x2094⟩,
      ⟨extendPacket0 0x29, extendPacket0 0x39, extendPacket0 0x2a80⟩,
      ⟨extendPacket0 0xb6, extendPacket0 0x46, extendPacket0 0x140a⟩,
      ⟨extendPacket0 0x2b, extendPacket0 0x4b, extendPacket0 0x4c80⟩,
      ⟨extendPacket0 0x4c, extendPacket0 0x4c, extendPacket0 0x2d0⟩,
      ⟨extendPacket0 0x2d, extendPacket0 0x5d, extendPacket0 0x5005⟩,
      ⟨extendPacket0 0x1f, extendPacket0 0x5f, extendPacket0 0x4b⟩], [
      ⟨0, 1, extendPacket0 0x6503⟩,
      ⟨0, 2, extendPacket0 0x501c⟩,
      ⟨0, 3, extendPacket0 0x208a⟩,
      ⟨0, 5, extendPacket0 0x5002⟩,
      ⟨0, 6, extendPacket0 0x362⟩,
      ⟨1, 2, extendPacket0 0x660⟩,
      ⟨1, 3, extendPacket0 0x158b⟩,
      ⟨1, 4, extendPacket0 0x408b⟩,
      ⟨1, 5, extendPacket0 0x6a15⟩,
      ⟨1, 6, extendPacket0 0x37c⟩,
      ⟨2, 3, extendPacket0 0x1089⟩,
      ⟨2, 4, extendPacket0 0x19ff⟩,
      ⟨2, 5, extendPacket0 0xa14⟩,
      ⟨2, 6, extendPacket0 0xa14⟩,
      ⟨3, 5, extendPacket0 0x1089⟩,
      ⟨4, 6, extendPacket0 0x37c⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x24, extendPacket0 0x4, extendPacket0 0x6018⟩,
      ⟨extendPacket0 0x16, extendPacket0 0x6, extendPacket0 0xa0a⟩,
      ⟨extendPacket0 0x8b, extendPacket0 0xb, extendPacket0 0x4411⟩,
      ⟨extendPacket0 0x22, extendPacket0 0x12, extendPacket0 0x606⟩,
      ⟨extendPacket0 0x45, extendPacket0 0x15, extendPacket0 0x2805⟩], [
      ⟨0, 1, extendPacket0 0x4589⟩,
      ⟨0, 2, extendPacket0 0x49e3⟩,
      ⟨0, 3, extendPacket0 0x6001⟩,
      ⟨0, 4, extendPacket0 0x4095⟩,
      ⟨1, 2, extendPacket0 0xa0a⟩,
      ⟨1, 3, extendPacket0 0x51c⟩,
      ⟨1, 4, extendPacket0 0x667f⟩,
      ⟨2, 4, extendPacket0 0x976⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x61, extendPacket0 0x11, extendPacket0 0x5005⟩,
      ⟨extendPacket0 0x6, extendPacket0 0x16, extendPacket0 0x1212⟩,
      ⟨extendPacket0 0x8d, extendPacket0 0x1d, extendPacket0 0x408c⟩,
      ⟨extendPacket0 0xb, extendPacket0 0x2b, extendPacket0 0x33⟩,
      ⟨extendPacket0 0x6c, extendPacket0 0x2c, extendPacket0 0x2a8⟩], [
      ⟨0, 1, extendPacket0 0x13eb⟩,
      ⟨0, 2, extendPacket0 0x501c⟩,
      ⟨0, 3, extendPacket0 0x408b⟩,
      ⟨0, 4, extendPacket0 0x1089⟩,
      ⟨0, 5, extendPacket0 0x13eb⟩,
      ⟨1, 2, extendPacket0 0x362⟩,
      ⟨1, 3, extendPacket0 0x362⟩,
      ⟨1, 4, extendPacket0 0x362⟩,
      ⟨1, 5, extendPacket0 0x362⟩,
      ⟨2, 4, extendPacket0 0x1e⟩,
      ⟨2, 5, extendPacket0 0x37c⟩,
      ⟨3, 4, extendPacket0 0x1097⟩,
      ⟨3, 5, extendPacket0 0x1089⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x7c, extendPacket0 0x3c, extendPacket0 0x2a8⟩,
      ⟨extendPacket0 0xb0, extendPacket0 0x50, extendPacket0 0xa14⟩,
      ⟨extendPacket0 0x9, extendPacket0 0x59, extendPacket0 0x2ad5⟩,
      ⟨extendPacket0 0x12, extendPacket0 0x62, extendPacket0 0x2222⟩,
      ⟨extendPacket0 0x8f, extendPacket0 0x6f, extendPacket0 0x4b⟩], [
      ⟨0, 1, extendPacket0 0x43f7⟩,
      ⟨0, 2, extendPacket0 0x19ff⟩,
      ⟨0, 3, extendPacket0 0x7088⟩,
      ⟨0, 4, extendPacket0 0x1097⟩,
      ⟨0, 5, extendPacket0 0x1089⟩,
      ⟨0, 6, extendPacket0 0x5002⟩,
      ⟨1, 2, extendPacket0 0xa0a⟩,
      ⟨1, 3, extendPacket0 0x6363⟩,
      ⟨1, 4, extendPacket0 0x23e8⟩,
      ⟨1, 5, extendPacket0 0x23e8⟩,
      ⟨1, 6, extendPacket0 0x49fd⟩,
      ⟨2, 3, extendPacket0 0x19e1⟩,
      ⟨2, 4, extendPacket0 0x1089⟩,
      ⟨2, 5, extendPacket0 0x362⟩,
      ⟨2, 6, extendPacket0 0x37c⟩,
      ⟨3, 4, extendPacket0 0x1e⟩,
      ⟨3, 5, extendPacket0 0x13eb⟩,
      ⟨3, 6, extendPacket0 0x1089⟩,
      ⟨4, 5, extendPacket0 0x362⟩,
      ⟨4, 6, extendPacket0 0x362⟩,
      ⟨5, 6, extendPacket0 0x362⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x86, extendPacket0 0x36, extendPacket0 0x140a⟩,
      ⟨extendPacket0 0xd, extendPacket0 0x3d, extendPacket0 0x1089⟩,
      ⟨extendPacket0 0x19, extendPacket0 0x49, extendPacket0 0x20c1⟩,
      ⟨extendPacket0 0x82, extendPacket0 0x52, extendPacket0 0x2442⟩], [
      ⟨0, 1, extendPacket0 0x23e8⟩,
      ⟨0, 2, extendPacket0 0x1089⟩,
      ⟨0, 4, extendPacket0 0x1089⟩,
      ⟨0, 5, extendPacket0 0x1089⟩,
      ⟨0, 6, extendPacket0 0x13eb⟩,
      ⟨1, 2, extendPacket0 0xc6a⟩,
      ⟨1, 3, extendPacket0 0x3361⟩,
      ⟨1, 4, extendPacket0 0x23e8⟩,
      ⟨1, 5, extendPacket0 0x502⟩,
      ⟨1, 6, extendPacket0 0xc6a⟩,
      ⟨2, 3, extendPacket0 0x1089⟩,
      ⟨3, 4, extendPacket0 0x1089⟩,
      ⟨3, 5, extendPacket0 0x1089⟩,
      ⟨3, 6, extendPacket0 0x13eb⟩,
      ⟨4, 6, extendPacket0 0x362⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x2f, extendPacket0 0x2f, extendPacket0 0x3003⟩,
      ⟨extendPacket0 0x84, extendPacket0 0x44, extendPacket0 0x3048⟩,
      ⟨extendPacket0 0xf, extendPacket0 0x4f, extendPacket0 0x4b⟩], [
      ⟨0, 1, extendPacket0 0x73f4⟩,
      ⟨0, 2, extendPacket0 0x1e⟩,
      ⟨0, 3, extendPacket0 0x5002⟩,
      ⟨0, 5, extendPacket0 0x1089⟩,
      ⟨0, 6, extendPacket0 0x13eb⟩,
      ⟨1, 2, extendPacket0 0x968⟩,
      ⟨1, 3, extendPacket0 0x637d⟩,
      ⟨1, 5, extendPacket0 0x208a⟩,
      ⟨1, 6, extendPacket0 0x29e2⟩,
      ⟨2, 3, extendPacket0 0x1e⟩,
      ⟨3, 6, extendPacket0 0x362⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x1d, extendPacket0 0x2d, extendPacket0 0x40a1⟩,
      ⟨extendPacket0 0x1b, extendPacket0 0x3b, extendPacket0 0x40a1⟩], [
      ⟨0, 1, extendPacket0 0x4095⟩,
      ⟨0, 2, extendPacket0 0x1097⟩,
      ⟨0, 3, extendPacket0 0x5002⟩,
      ⟨0, 4, extendPacket0 0x1089⟩,
      ⟨1, 2, extendPacket0 0x4a81⟩,
      ⟨1, 3, extendPacket0 0x4095⟩,
      ⟨1, 4, extendPacket0 0x43e9⟩,
      ⟨1, 5, extendPacket0 0x968⟩,
      ⟨2, 3, extendPacket0 0x1097⟩,
      ⟨2, 5, extendPacket0 0x362⟩,
      ⟨3, 4, extendPacket0 0x1089⟩,
      ⟨4, 5, extendPacket0 0x362⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3193


namespace Levine.ChartWalshPrice.SignedPivot4_3193

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 3193 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3193 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3193
