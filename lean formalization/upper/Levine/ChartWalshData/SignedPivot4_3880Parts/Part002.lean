import Levine.ChartWalshData.SignedPivot4_3880Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_3880

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3880


namespace Levine.ChartWalshPrice.SignedPivot4_3880

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 3880 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3880


namespace Levine.ChartWalshPrice.SignedPivot4_3880

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 3880 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [], 8, ![
    ⟨extendPacket0 0x91, extendPacket0 0x1c41⟩,
    ⟨extendPacket0 0x62, extendPacket0 0x6002⟩,
    ⟨extendPacket0 0x34, extendPacket0 0x7808⟩,
    ⟨extendPacket0 0xc8, extendPacket0 0x3080⟩,
    ⟨extendPacket0 0x20, extendPacket0 0x64⟩,
    ⟨extendPacket0 0x30, extendPacket0 0x70⟩,
    ⟨extendPacket0 0x40, extendPacket0 0x600⟩,
    ⟨extendPacket0 0x80, extendPacket0 0x4900⟩], [
    ⟨16, [
      ⟨extendPacket0 0x88, extendPacket0 0x48, extendPacket0 0x3480⟩,
      ⟨extendPacket0 0x4f, extendPacket0 0x4f, extendPacket0 0x208a⟩,
      ⟨extendPacket0 0x60, extendPacket0 0x50, extendPacket0 0x660⟩,
      ⟨extendPacket0 0x12, extendPacket0 0x62, extendPacket0 0x2222⟩,
      ⟨extendPacket0 0x44, extendPacket0 0x64, extendPacket0 0x3048⟩], [
      ⟨0, 1, extendPacket0 0x26de⟩,
      ⟨0, 2, extendPacket0 0x10dc⟩,
      ⟨0, 3, extendPacket0 0x1688⟩,
      ⟨0, 5, extendPacket0 0x1688⟩,
      ⟨1, 2, extendPacket0 0x208a⟩,
      ⟨1, 3, extendPacket0 0x208a⟩,
      ⟨1, 4, extendPacket0 0x61⟩,
      ⟨1, 5, extendPacket0 0x208a⟩,
      ⟨1, 6, extendPacket0 0x601⟩,
      ⟨2, 3, extendPacket0 0x208a⟩,
      ⟨2, 5, extendPacket0 0x208a⟩,
      ⟨4, 5, extendPacket0 0x61⟩,
      ⟨4, 6, extendPacket0 0x601⟩,
      ⟨5, 6, extendPacket0 0x601⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xc7, extendPacket0 0x7, extendPacket0 0x4b⟩,
      ⟨extendPacket0 0x4d, extendPacket0 0x1d, extendPacket0 0x2d⟩,
      ⟨extendPacket0 0xb, extendPacket0 0x2b, extendPacket0 0x33⟩,
      ⟨extendPacket0 0x49, extendPacket0 0x39, extendPacket0 0x55⟩], [
      ⟨0, 1, extendPacket0 0x10dc⟩,
      ⟨0, 2, extendPacket0 0x3056⟩,
      ⟨0, 3, extendPacket0 0x395f⟩,
      ⟨0, 4, extendPacket0 0x968⟩,
      ⟨0, 5, extendPacket0 0x968⟩,
      ⟨1, 2, extendPacket0 0x208a⟩,
      ⟨1, 3, extendPacket0 0x3003⟩,
      ⟨1, 5, extendPacket0 0x20be⟩,
      ⟨2, 3, extendPacket0 0x390a⟩,
      ⟨2, 4, extendPacket0 0x93d⟩,
      ⟨2, 5, extendPacket0 0x2983⟩,
      ⟨4, 5, extendPacket0 0x34⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x34, extendPacket0 0x4, extendPacket0 0x7800⟩,
      ⟨extendPacket0 0x1f, extendPacket0 0x3f, extendPacket0 0x1441⟩,
      ⟨extendPacket0 0x22, extendPacket0 0x42, extendPacket0 0x6600⟩,
      ⟨extendPacket0 0x19, extendPacket0 0x49, extendPacket0 0xa41⟩], [
      ⟨0, 1, extendPacket0 0x16dd⟩,
      ⟨0, 2, extendPacket0 0x2fd7⟩,
      ⟨0, 3, extendPacket0 0x390a⟩,
      ⟨0, 4, extendPacket0 0x16e9⟩,
      ⟨0, 5, extendPacket0 0x16e9⟩,
      ⟨0, 6, extendPacket0 0xf5d⟩,
      ⟨1, 2, extendPacket0 0x6180⟩,
      ⟨1, 6, extendPacket0 0x6781⟩,
      ⟨3, 6, extendPacket0 0x601⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x42, extendPacket0 0x12, extendPacket0 0x66⟩,
      ⟨extendPacket0 0x4, extendPacket0 0x24, extendPacket0 0x78⟩,
      ⟨extendPacket0 0x46, extendPacket0 0x36, extendPacket0 0x1e⟩], [
      ⟨0, 1, extendPacket0 0x10dc⟩,
      ⟨0, 2, extendPacket0 0x3056⟩,
      ⟨0, 3, extendPacket0 0x390a⟩,
      ⟨0, 4, extendPacket0 0x968⟩,
      ⟨0, 5, extendPacket0 0x968⟩,
      ⟨1, 2, extendPacket0 0x208a⟩,
      ⟨1, 3, extendPacket0 0x7109⟩,
      ⟨1, 5, extendPacket0 0x20be⟩,
      ⟨2, 3, extendPacket0 0x7800⟩,
      ⟨2, 4, extendPacket0 0x93d⟩,
      ⟨2, 5, extendPacket0 0x2983⟩,
      ⟨4, 5, extendPacket0 0x34⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x14, extendPacket0 0x14, extendPacket0 0x2828⟩,
      ⟨extendPacket0 0x16, extendPacket0 0x46, extendPacket0 0xa0a⟩,
      ⟨extendPacket0 0x2, extendPacket0 0x52, extendPacket0 0x2222⟩], [
      ⟨0, 1, extendPacket0 0x95c⟩,
      ⟨0, 2, extendPacket0 0x654⟩,
      ⟨0, 4, extendPacket0 0xf08⟩,
      ⟨0, 6, extendPacket0 0x95c⟩,
      ⟨1, 2, extendPacket0 0x208a⟩,
      ⟨1, 4, extendPacket0 0x20eb⟩,
      ⟨2, 4, extendPacket0 0x20eb⟩,
      ⟨2, 6, extendPacket0 0x268b⟩,
      ⟨4, 6, extendPacket0 0x660⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xd, extendPacket0 0x5d, extendPacket0 0x2d⟩,
      ⟨extendPacket0 0x4b, extendPacket0 0x6b, extendPacket0 0x33⟩,
      ⟨extendPacket0 0x6, extendPacket0 0x76, extendPacket0 0x1e⟩], [
      ⟨0, 1, extendPacket0 0x3003⟩,
      ⟨0, 2, extendPacket0 0x1089⟩,
      ⟨0, 3, extendPacket0 0x390a⟩,
      ⟨0, 4, extendPacket0 0x93d⟩,
      ⟨0, 5, extendPacket0 0x93d⟩,
      ⟨1, 2, extendPacket0 0x208a⟩,
      ⟨1, 3, extendPacket0 0x3003⟩,
      ⟨1, 4, extendPacket0 0x20be⟩,
      ⟨2, 3, extendPacket0 0x390a⟩,
      ⟨2, 4, extendPacket0 0x2983⟩,
      ⟨2, 5, extendPacket0 0x93d⟩,
      ⟨3, 4, extendPacket0 0x34⟩,
      ⟨3, 5, extendPacket0 0x34⟩,
      ⟨4, 5, extendPacket0 0x34⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xf, extendPacket0 0xf, extendPacket0 0x483⟩,
      ⟨extendPacket0 0x1b, extendPacket0 0x1b, extendPacket0 0x483⟩], [
      ⟨0, 1, extendPacket0 0x1980⟩,
      ⟨0, 2, extendPacket0 0x601⟩,
      ⟨0, 4, extendPacket0 0x1f81⟩,
      ⟨1, 2, extendPacket0 0x2983⟩,
      ⟨1, 3, extendPacket0 0x7109⟩,
      ⟨1, 4, extendPacket0 0x208a⟩,
      ⟨2, 3, extendPacket0 0x6180⟩,
      ⟨2, 4, extendPacket0 0x2983⟩,
      ⟨3, 4, extendPacket0 0x1089⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3880


namespace Levine.ChartWalshPrice.SignedPivot4_3880

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 3880 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3880 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3880
