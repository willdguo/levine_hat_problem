import Levine.ChartWalshData.SignedPivot4_3361Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_3361

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3361


namespace Levine.ChartWalshPrice.SignedPivot4_3361

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 3361 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3361


namespace Levine.ChartWalshPrice.SignedPivot4_3361

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 3361 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [], 8, ![
    ⟨extendPacket0 0xb1, extendPacket0 0x4601⟩,
    ⟨extendPacket0 0x32, extendPacket0 0x6612⟩,
    ⟨extendPacket0 0x24, extendPacket0 0x7818⟩,
    ⟨extendPacket0 0x48, extendPacket0 0x7880⟩,
    ⟨extendPacket0 0x10, extendPacket0 0x14⟩,
    ⟨extendPacket0 0xc0, extendPacket0 0x1420⟩,
    ⟨extendPacket0 0x40, extendPacket0 0x700⟩,
    ⟨extendPacket0 0xe0, extendPacket0 0x1440⟩], [
    ⟨16, [
      ⟨extendPacket0 0x16, extendPacket0 0x6, extendPacket0 0x140a⟩,
      ⟨extendPacket0 0x22, extendPacket0 0x12, extendPacket0 0x606⟩,
      ⟨extendPacket0 0x6, extendPacket0 0x16, extendPacket0 0x1e⟩,
      ⟨extendPacket0 0x71, extendPacket0 0x21, extendPacket0 0x1221⟩,
      ⟨extendPacket0 0xb, extendPacket0 0x2b, extendPacket0 0x33⟩], [
      ⟨0, 1, extendPacket0 0x46eb⟩,
      ⟨0, 2, extendPacket0 0x4396⟩,
      ⟨0, 3, extendPacket0 0x563⟩,
      ⟨0, 4, extendPacket0 0x660⟩,
      ⟨0, 5, extendPacket0 0x1688⟩,
      ⟨1, 2, extendPacket0 0x5360⟩,
      ⟨1, 3, extendPacket0 0x1e⟩,
      ⟨1, 5, extendPacket0 0x563⟩,
      ⟨2, 4, extendPacket0 0x1e⟩,
      ⟨2, 5, extendPacket0 0x1595⟩,
      ⟨3, 5, extendPacket0 0x563⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xc6, extendPacket0 0x36, extendPacket0 0xa0a⟩,
      ⟨extendPacket0 0x29, extendPacket0 0x39, extendPacket0 0x2a80⟩,
      ⟨extendPacket0 0x1e, extendPacket0 0x4e, extendPacket0 0x410a⟩,
      ⟨extendPacket0 0x62, extendPacket0 0x52, extendPacket0 0x6006⟩,
      ⟨extendPacket0 0x2a, extendPacket0 0x5a, extendPacket0 0x186⟩], [
      ⟨0, 1, extendPacket0 0x631c⟩,
      ⟨0, 2, extendPacket0 0x896⟩,
      ⟨0, 3, extendPacket0 0x4388⟩,
      ⟨0, 4, extendPacket0 0x4388⟩,
      ⟨1, 2, extendPacket0 0x6001⟩,
      ⟨1, 3, extendPacket0 0x888⟩,
      ⟨1, 4, extendPacket0 0x208a⟩,
      ⟨1, 5, extendPacket0 0x208a⟩,
      ⟨1, 6, extendPacket0 0x208a⟩,
      ⟨2, 3, extendPacket0 0x281c⟩,
      ⟨2, 4, extendPacket0 0x208a⟩,
      ⟨2, 5, extendPacket0 0x888⟩,
      ⟨2, 6, extendPacket0 0xb8b⟩,
      ⟨3, 4, extendPacket0 0x1e⟩,
      ⟨3, 5, extendPacket0 0x888⟩,
      ⟨3, 6, extendPacket0 0x888⟩,
      ⟨4, 6, extendPacket0 0x303⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x24, extendPacket0 0x4, extendPacket0 0x6018⟩,
      ⟨extendPacket0 0xcb, extendPacket0 0xb, extendPacket0 0x4092⟩,
      ⟨extendPacket0 0xef, extendPacket0 0xf, extendPacket0 0x208a⟩], [
      ⟨0, 1, extendPacket0 0x2094⟩,
      ⟨0, 2, extendPacket0 0x888⟩,
      ⟨0, 3, extendPacket0 0x4b00⟩,
      ⟨1, 2, extendPacket0 0x601f⟩,
      ⟨1, 3, extendPacket0 0x31d⟩,
      ⟨2, 3, extendPacket0 0x208a⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xcd, extendPacket0 0x1d, extendPacket0 0x408c⟩,
      ⟨extendPacket0 0x1b, extendPacket0 0x3b, extendPacket0 0x40a1⟩,
      ⟨extendPacket0 0xd, extendPacket0 0x3d, extendPacket0 0x2d⟩], [
      ⟨0, 1, extendPacket0 0x57d⟩,
      ⟨0, 2, extendPacket0 0x1595⟩,
      ⟨0, 5, extendPacket0 0x5500⟩,
      ⟨1, 2, extendPacket0 0x6001⟩,
      ⟨1, 3, extendPacket0 0x2094⟩,
      ⟨1, 5, extendPacket0 0x57d⟩,
      ⟨2, 3, extendPacket0 0x2094⟩,
      ⟨2, 5, extendPacket0 0xdeb⟩,
      ⟨3, 5, extendPacket0 0x888⟩,
      ⟨4, 5, extendPacket0 0x1e⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x1d, extendPacket0 0x2d, extendPacket0 0x1089⟩,
      ⟨extendPacket0 0x2f, extendPacket0 0x2f, extendPacket0 0x1089⟩], [
      ⟨0, 1, extendPacket0 0x4095⟩,
      ⟨0, 2, extendPacket0 0x4396⟩,
      ⟨1, 2, extendPacket0 0x5be8⟩,
      ⟨1, 3, extendPacket0 0x888⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x72, extendPacket0 0x42, extendPacket0 0x2112⟩,
      ⟨extendPacket0 0xc3, extendPacket0 0x43, extendPacket0 0x2112⟩], [
      ⟨0, 1, extendPacket0 0x208a⟩,
      ⟨0, 2, extendPacket0 0x10f6⟩,
      ⟨0, 5, extendPacket0 0x1688⟩,
      ⟨0, 6, extendPacket0 0x45e8⟩,
      ⟨1, 6, extendPacket0 0x4095⟩,
      ⟨2, 6, extendPacket0 0x10f6⟩,
      ⟨5, 6, extendPacket0 0x1688⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x8, extendPacket0 0x48, extendPacket0 0x780⟩,
      ⟨extendPacket0 0x2c, extendPacket0 0x4c, extendPacket0 0x780⟩], [
      ⟨0, 2, extendPacket0 0x660⟩,
      ⟨1, 2, extendPacket0 0x2b01⟩,
      ⟨1, 3, extendPacket0 0x281c⟩,
      ⟨2, 3, extendPacket0 0x2094⟩,
      ⟨2, 6, extendPacket0 0x303⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3361


namespace Levine.ChartWalshPrice.SignedPivot4_3361

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 3361 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3361 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3361
