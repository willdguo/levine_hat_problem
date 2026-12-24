import Levine.ChartWalshData.SignedPivot4_2936Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_2936

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2936


namespace Levine.ChartWalshPrice.SignedPivot4_2936

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 2936 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2936


namespace Levine.ChartWalshPrice.SignedPivot4_2936

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 2936 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [], 8, ![
    ⟨extendPacket0 0x51, extendPacket0 0x5641⟩,
    ⟨extendPacket0 0xa2, extendPacket0 0x7e02⟩,
    ⟨extendPacket0 0xb4, extendPacket0 0x6008⟩,
    ⟨extendPacket0 0x48, extendPacket0 0x7c80⟩,
    ⟨extendPacket0 0x80, extendPacket0 0x1804⟩,
    ⟨extendPacket0 0x20, extendPacket0 0x60⟩,
    ⟨extendPacket0 0x40, extendPacket0 0x300⟩,
    ⟨extendPacket0 0x90, extendPacket0 0x1810⟩], [
    ⟨16, [
      ⟨extendPacket0 0xe5, extendPacket0 0x5, extendPacket0 0x2409⟩,
      ⟨extendPacket0 0x16, extendPacket0 0x6, extendPacket0 0x140a⟩,
      ⟨extendPacket0 0x47, extendPacket0 0x7, extendPacket0 0x4803⟩,
      ⟨extendPacket0 0x48, extendPacket0 0x8, extendPacket0 0x7800⟩], [
      ⟨0, 1, extendPacket0 0x7c83⟩,
      ⟨0, 2, extendPacket0 0x501c⟩,
      ⟨0, 3, extendPacket0 0x501c⟩,
      ⟨1, 2, extendPacket0 0x281c⟩,
      ⟨1, 3, extendPacket0 0x281c⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x94, extendPacket0 0x24, extendPacket0 0x6060⟩,
      ⟨extendPacket0 0xa0, extendPacket0 0x30, extendPacket0 0x1860⟩,
      ⟨extendPacket0 0x45, extendPacket0 0x35, extendPacket0 0x2805⟩,
      ⟨extendPacket0 0xe7, extendPacket0 0x37, extendPacket0 0x5005⟩], [
      ⟨0, 1, extendPacket0 0x6001⟩,
      ⟨0, 2, extendPacket0 0x1394⟩,
      ⟨0, 4, extendPacket0 0x588a⟩,
      ⟨1, 2, extendPacket0 0xb95⟩,
      ⟨1, 4, extendPacket0 0x301d⟩,
      ⟨2, 5, extendPacket0 0x61⟩,
      ⟨4, 5, extendPacket0 0x61⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x22, extendPacket0 0x12, extendPacket0 0x606⟩,
      ⟨extendPacket0 0x2d, extendPacket0 0x1d, extendPacket0 0x285⟩,
      ⟨extendPacket0 0x2f, extendPacket0 0x2f, extendPacket0 0x483⟩], [
      ⟨0, 1, extendPacket0 0x303⟩,
      ⟨0, 2, extendPacket0 0x780⟩,
      ⟨0, 3, extendPacket0 0xf16⟩,
      ⟨0, 4, extendPacket0 0xc15⟩,
      ⟨0, 5, extendPacket0 0x303⟩,
      ⟨1, 2, extendPacket0 0x896⟩,
      ⟨1, 3, extendPacket0 0x896⟩,
      ⟨1, 4, extendPacket0 0x896⟩,
      ⟨1, 5, extendPacket0 0x303⟩,
      ⟨2, 4, extendPacket0 0x896⟩,
      ⟨3, 4, extendPacket0 0x896⟩,
      ⟨3, 5, extendPacket0 0x483⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x96, extendPacket0 0x16, extendPacket0 0x606⟩,
      ⟨extendPacket0 0x1b, extendPacket0 0x3b, extendPacket0 0x483⟩,
      ⟨extendPacket0 0xd, extendPacket0 0x3d, extendPacket0 0x285⟩], [
      ⟨0, 1, extendPacket0 0x303⟩,
      ⟨0, 2, extendPacket0 0x303⟩,
      ⟨0, 3, extendPacket0 0xf16⟩,
      ⟨0, 4, extendPacket0 0xf16⟩,
      ⟨0, 5, extendPacket0 0x780⟩,
      ⟨1, 2, extendPacket0 0x303⟩,
      ⟨1, 3, extendPacket0 0x896⟩,
      ⟨1, 4, extendPacket0 0xb95⟩,
      ⟨1, 5, extendPacket0 0x896⟩,
      ⟨2, 3, extendPacket0 0x483⟩,
      ⟨3, 4, extendPacket0 0xc15⟩,
      ⟨4, 5, extendPacket0 0x896⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x11, extendPacket0 0x41, extendPacket0 0x1441⟩,
      ⟨extendPacket0 0x7, extendPacket0 0x47, extendPacket0 0xa41⟩,
      ⟨extendPacket0 0x8, extendPacket0 0x48, extendPacket0 0x1e00⟩], [
      ⟨0, 1, extendPacket0 0x7e1⟩,
      ⟨0, 2, extendPacket0 0x61⟩,
      ⟨0, 3, extendPacket0 0x1b02⟩,
      ⟨1, 2, extendPacket0 0xb95⟩,
      ⟨1, 3, extendPacket0 0xc15⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x19, extendPacket0 0x9, extendPacket0 0x20c1⟩,
      ⟨extendPacket0 0xf, extendPacket0 0xf, extendPacket0 0x20c1⟩], [
      ⟨0, 1, extendPacket0 0x6c75⟩,
      ⟨0, 2, extendPacket0 0x64e3⟩,
      ⟨0, 3, extendPacket0 0xf16⟩,
      ⟨1, 2, extendPacket0 0x6001⟩,
      ⟨1, 3, extendPacket0 0x780⟩,
      ⟨2, 3, extendPacket0 0x483⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x2, extendPacket0 0x32, extendPacket0 0x66⟩,
      ⟨extendPacket0 0x4a, extendPacket0 0x3a, extendPacket0 0x66⟩], [
      ⟨0, 1, extendPacket0 0x1414⟩,
      ⟨0, 3, extendPacket0 0xf16⟩,
      ⟨0, 4, extendPacket0 0x1c82⟩,
      ⟨1, 3, extendPacket0 0xf16⟩,
      ⟨1, 4, extendPacket0 0x1801⟩,
      ⟨3, 4, extendPacket0 0xc15⟩,
      ⟨3, 5, extendPacket0 0x61⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2936


namespace Levine.ChartWalshPrice.SignedPivot4_2936

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 2936 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2936 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2936
