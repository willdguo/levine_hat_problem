import Levine.ChartWalshData.SignedPivot4_3266Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot4_3266

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 4 3266 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3266 ledger0.rates packet4 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3266


namespace Levine.ChartWalshPrice.SignedPivot4_3266

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block4 : Section.Block 4 3266 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3266


namespace Levine.ChartWalshPrice.SignedPivot4_3266

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid4 : Section.Scores.paid block4 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3266


namespace Levine.ChartWalshPrice.SignedPivot4_3266

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket5 := widen 8 0 0

def packet5 : Section.Packet :=
  ⟨0, masks 8 0 [], 8, ![
    ⟨extendPacket5 0x91, extendPacket5 0x1441⟩,
    ⟨extendPacket5 0x72, extendPacket5 0x6012⟩,
    ⟨extendPacket5 0x24, extendPacket5 0x7818⟩,
    ⟨extendPacket5 0xc8, extendPacket5 0x3880⟩,
    ⟨extendPacket5 0x10, extendPacket5 0x14⟩,
    ⟨extendPacket5 0x20, extendPacket5 0x60⟩,
    ⟨extendPacket5 0x40, extendPacket5 0x600⟩,
    ⟨extendPacket5 0x80, extendPacket5 0x4100⟩], [
    ⟨16, [
      ⟨extendPacket5 0x91, extendPacket5 0x1, extendPacket5 0x1441⟩,
      ⟨extendPacket5 0x24, extendPacket5 0x4, extendPacket5 0x6018⟩,
      ⟨extendPacket5 0x9e, extendPacket5 0xe, extendPacket5 0x208a⟩,
      ⟨extendPacket5 0x81, extendPacket5 0x11, extendPacket5 0x55⟩,
      ⟨extendPacket5 0x62, extendPacket5 0x12, extendPacket5 0x6006⟩,
      ⟨extendPacket5 0x46, extendPacket5 0x16, extendPacket5 0x1806⟩,
      ⟨extendPacket5 0x49, extendPacket5 0x19, extendPacket5 0x2805⟩,
      ⟨extendPacket5 0x1f, extendPacket5 0x1f, extendPacket5 0x483⟩], [
      ⟨0, 1, extendPacket5 0x268b⟩,
      ⟨0, 2, extendPacket5 0xe97⟩,
      ⟨0, 3, extendPacket5 0x1688⟩,
      ⟨0, 4, extendPacket5 0x16e9⟩,
      ⟨1, 2, extendPacket5 0x590b⟩,
      ⟨1, 4, extendPacket5 0x410a⟩,
      ⟨2, 3, extendPacket5 0x181f⟩,
      ⟨2, 4, extendPacket5 0x896⟩,
      ⟨3, 4, extendPacket5 0x896⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0xfc, extendPacket5 0x1c, extendPacket5 0x408c⟩,
      ⟨extendPacket5 0x8e, extendPacket5 0x1e, extendPacket5 0x2094⟩,
      ⟨extendPacket5 0x4, extendPacket5 0x24, extendPacket5 0x1818⟩,
      ⟨extendPacket5 0x85, extendPacket5 0x35, extendPacket5 0x2805⟩,
      ⟨extendPacket5 0x4d, extendPacket5 0x3d, extendPacket5 0x5005⟩], [
      ⟨0, 1, extendPacket5 0x6180⟩,
      ⟨0, 3, extendPacket5 0x1801⟩,
      ⟨1, 3, extendPacket5 0x2094⟩,
      ⟨1, 4, extendPacket5 0x2094⟩,
      ⟨1, 5, extendPacket5 0x6180⟩,
      ⟨2, 3, extendPacket5 0x1e⟩,
      ⟨2, 4, extendPacket5 0x388b⟩,
      ⟨2, 5, extendPacket5 0x1e⟩,
      ⟨3, 4, extendPacket5 0x1e⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x8a, extendPacket5 0x3a, extendPacket5 0x1806⟩,
      ⟨extendPacket5 0x16, extendPacket5 0x46, extendPacket5 0x1e00⟩,
      ⟨extendPacket5 0x6, extendPacket5 0x56, extendPacket5 0x606⟩,
      ⟨extendPacket5 0x9, extendPacket5 0x59, extendPacket5 0x285⟩,
      ⟨extendPacket5 0x2d, extendPacket5 0x5d, extendPacket5 0x285⟩], [
      ⟨0, 2, extendPacket5 0x601⟩,
      ⟨1, 2, extendPacket5 0x2802⟩,
      ⟨1, 3, extendPacket5 0x2802⟩,
      ⟨1, 5, extendPacket5 0x1e⟩,
      ⟨1, 6, extendPacket5 0x1e⟩,
      ⟨2, 3, extendPacket5 0x3895⟩,
      ⟨2, 4, extendPacket5 0x1801⟩,
      ⟨2, 5, extendPacket5 0x1801⟩,
      ⟨2, 6, extendPacket5 0x1e00⟩,
      ⟨3, 4, extendPacket5 0x1e⟩,
      ⟨4, 5, extendPacket5 0x1e⟩,
      ⟨4, 6, extendPacket5 0x61f⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x87, extendPacket5 0x47, extendPacket5 0x4b⟩,
      ⟨extendPacket5 0x88, extendPacket5 0x48, extendPacket5 0x2a80⟩,
      ⟨extendPacket5 0x19, extendPacket5 0x49, extendPacket5 0x20c1⟩,
      ⟨extendPacket5 0x12, extendPacket5 0x62, extendPacket5 0x2222⟩,
      ⟨extendPacket5 0x44, extendPacket5 0x64, extendPacket5 0x2828⟩], [
      ⟨0, 1, extendPacket5 0x268b⟩,
      ⟨0, 2, extendPacket5 0x1089⟩,
      ⟨0, 3, extendPacket5 0x16e9⟩,
      ⟨0, 5, extendPacket5 0x1688⟩,
      ⟨1, 2, extendPacket5 0x208a⟩,
      ⟨1, 5, extendPacket5 0x7f⟩,
      ⟨1, 6, extendPacket5 0x601⟩,
      ⟨2, 3, extendPacket5 0x1801⟩,
      ⟨2, 5, extendPacket5 0x187e⟩,
      ⟨3, 6, extendPacket5 0x601⟩,
      ⟨5, 6, extendPacket5 0x601⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x42, extendPacket5 0x32, extendPacket5 0x6006⟩,
      ⟨extendPacket5 0x22, extendPacket5 0x52, extendPacket5 0x606⟩,
      ⟨extendPacket5 0x83, extendPacket5 0x63, extendPacket5 0x3003⟩,
      ⟨extendPacket5 0x4b, extendPacket5 0x6b, extendPacket5 0x4803⟩,
      ⟨extendPacket5 0x26, extendPacket5 0x76, extendPacket5 0x1e00⟩], [
      ⟨0, 1, extendPacket5 0x6180⟩,
      ⟨0, 3, extendPacket5 0x1801⟩,
      ⟨1, 3, extendPacket5 0x410a⟩,
      ⟨1, 4, extendPacket5 0x6180⟩,
      ⟨1, 5, extendPacket5 0x1e⟩,
      ⟨1, 6, extendPacket5 0x619e⟩,
      ⟨2, 3, extendPacket5 0x1801⟩,
      ⟨2, 4, extendPacket5 0x1801⟩,
      ⟨2, 6, extendPacket5 0x601⟩,
      ⟨4, 5, extendPacket5 0x1e⟩,
      ⟨4, 6, extendPacket5 0x1e⟩,
      ⟨5, 6, extendPacket5 0x601⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x14, extendPacket5 0x34, extendPacket5 0x7800⟩,
      ⟨extendPacket5 0x1b, extendPacket5 0x3b, extendPacket5 0x4803⟩,
      ⟨extendPacket5 0x4f, extendPacket5 0x4f, extendPacket5 0x3003⟩], [
      ⟨0, 1, extendPacket5 0x6180⟩,
      ⟨0, 2, extendPacket5 0x1801⟩,
      ⟨0, 4, extendPacket5 0x1089⟩,
      ⟨0, 5, extendPacket5 0x1089⟩,
      ⟨0, 6, extendPacket5 0x1089⟩,
      ⟨1, 2, extendPacket5 0x5183⟩,
      ⟨1, 3, extendPacket5 0x6908⟩,
      ⟨1, 4, extendPacket5 0x208a⟩,
      ⟨1, 5, extendPacket5 0x208a⟩,
      ⟨1, 6, extendPacket5 0x208a⟩,
      ⟨2, 3, extendPacket5 0x1801⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x2b, extendPacket5 0xb, extendPacket5 0x483⟩,
      ⟨extendPacket5 0xf, extendPacket5 0xf, extendPacket5 0x483⟩], [
      ⟨0, 2, extendPacket5 0x601⟩,
      ⟨1, 2, extendPacket5 0x2802⟩,
      ⟨1, 3, extendPacket5 0x281c⟩,
      ⟨2, 3, extendPacket5 0x2094⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0xb, extendPacket5 0x2b, extendPacket5 0x483⟩,
      ⟨extendPacket5 0x2f, extendPacket5 0x2f, extendPacket5 0x483⟩], [
      ⟨0, 2, extendPacket5 0x601⟩,
      ⟨1, 2, extendPacket5 0x2802⟩,
      ⟨1, 3, extendPacket5 0x281c⟩,
      ⟨2, 3, extendPacket5 0x2094⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3266
