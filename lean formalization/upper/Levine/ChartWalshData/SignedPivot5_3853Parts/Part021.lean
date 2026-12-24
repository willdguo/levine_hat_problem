import Levine.ChartWalshData.SignedPivot5_3853Parts.Part020

namespace Levine.ChartWalshPrice.SignedPivot5_3853

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket8 := widen 9 0 0

def packet8 : Section.Packet :=
  ⟨0, masks 9 0 [], 9, ![
    ⟨extendPacket8 0x131, extendPacket8 0x1c01⟩,
    ⟨extendPacket8 0x62, extendPacket8 0x6022⟩,
    ⟨extendPacket8 0x34, extendPacket8 0x7828⟩,
    ⟨extendPacket8 0x1c8, extendPacket8 0x2880⟩,
    ⟨extendPacket8 0x80, extendPacket8 0x1804⟩,
    ⟨extendPacket8 0x90, extendPacket8 0x1810⟩,
    ⟨extendPacket8 0x40, extendPacket8 0x600⟩,
    ⟨extendPacket8 0xa0, extendPacket8 0x1840⟩,
    ⟨extendPacket8 0x180, extendPacket8 0x5100⟩], [
    ⟨16, [
      ⟨extendPacket8 0x1f8, extendPacket8 0xa8, extendPacket8 0x2850⟩,
      ⟨extendPacket8 0x49, extendPacket8 0xb9, extendPacket8 0x55⟩,
      ⟨extendPacket8 0x19, extendPacket8 0xc9, extendPacket8 0x2a80⟩,
      ⟨extendPacket8 0x2d, extendPacket8 0xcd, extendPacket8 0x2a8⟩,
      ⟨extendPacket8 0x4f, extendPacket8 0xcf, extendPacket8 0x4b⟩,
      ⟨extendPacket8 0x2, extendPacket8 0xd2, extendPacket8 0x66⟩], [
      ⟨0, 1, extendPacket8 0x8f7⟩,
      ⟨0, 2, extendPacket8 0x601⟩,
      ⟨0, 3, extendPacket8 0x390a⟩,
      ⟨0, 4, extendPacket8 0x8dd⟩,
      ⟨0, 5, extendPacket8 0x8dd⟩,
      ⟨0, 6, extendPacket8 0x8dd⟩,
      ⟨1, 2, extendPacket8 0x2a⟩,
      ⟨1, 3, extendPacket8 0x2a⟩,
      ⟨1, 4, extendPacket8 0x8f7⟩,
      ⟨1, 6, extendPacket8 0x20a0⟩,
      ⟨1, 7, extendPacket8 0x20a0⟩,
      ⟨2, 3, extendPacket8 0x1980⟩,
      ⟨2, 6, extendPacket8 0xef6⟩,
      ⟨2, 7, extendPacket8 0x8f7⟩,
      ⟨3, 4, extendPacket8 0x115d⟩,
      ⟨3, 5, extendPacket8 0x390a⟩,
      ⟨3, 7, extendPacket8 0x2857⟩,
      ⟨4, 5, extendPacket8 0x8dd⟩,
      ⟨4, 6, extendPacket8 0x8dd⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0xf9, extendPacket8 0x9, extendPacket8 0x3480⟩,
      ⟨extendPacket8 0x3f, extendPacket8 0x2f, extendPacket8 0x2409⟩,
      ⟨extendPacket8 0x16, extendPacket8 0x46, extendPacket8 0x1e00⟩,
      ⟨extendPacket8 0x86, extendPacket8 0x66, extendPacket8 0x618⟩,
      ⟨extendPacket8 0x29, extendPacket8 0x69, extendPacket8 0x891⟩], [
      ⟨0, 1, extendPacket8 0x3f21⟩,
      ⟨0, 2, extendPacket8 0x1fab⟩,
      ⟨0, 3, extendPacket8 0x390a⟩,
      ⟨0, 5, extendPacket8 0xedc⟩,
      ⟨0, 6, extendPacket8 0x115d⟩,
      ⟨1, 3, extendPacket8 0x287d⟩,
      ⟨1, 5, extendPacket8 0x287d⟩,
      ⟨2, 3, extendPacket8 0x287d⟩,
      ⟨2, 5, extendPacket8 0x8f7⟩,
      ⟨2, 6, extendPacket8 0x8dd⟩,
      ⟨3, 5, extendPacket8 0x8dd⟩,
      ⟨3, 6, extendPacket8 0x8dd⟩,
      ⟨5, 6, extendPacket8 0x601⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0xa4, extendPacket8 0x24, extendPacket8 0x6018⟩,
      ⟨extendPacket8 0x46, extendPacket8 0x36, extendPacket8 0x1e⟩,
      ⟨extendPacket8 0x22, extendPacket8 0x42, extendPacket8 0x6600⟩,
      ⟨extendPacket8 0x96, extendPacket8 0x56, extendPacket8 0x606⟩], [
      ⟨1, 2, extendPacket8 0x695d⟩,
      ⟨1, 4, extendPacket8 0x20a0⟩,
      ⟨1, 5, extendPacket8 0x49d7⟩,
      ⟨1, 6, extendPacket8 0x61aa⟩,
      ⟨2, 4, extendPacket8 0x2a⟩,
      ⟨2, 6, extendPacket8 0xef6⟩,
      ⟨3, 4, extendPacket8 0x390a⟩,
      ⟨3, 5, extendPacket8 0x390a⟩,
      ⟨4, 5, extendPacket8 0x8dd⟩,
      ⟨4, 6, extendPacket8 0xedc⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x1d8, extendPacket8 0x38, extendPacket8 0x2094⟩,
      ⟨extendPacket8 0x32, extendPacket8 0x72, extendPacket8 0x2222⟩,
      ⟨extendPacket8 0x6, extendPacket8 0x76, extendPacket8 0xa14⟩,
      ⟨extendPacket8 0x3b, extendPacket8 0x8b, extendPacket8 0x8a2⟩], [
      ⟨0, 1, extendPacket8 0x208a⟩,
      ⟨0, 2, extendPacket8 0xef6⟩,
      ⟨0, 3, extendPacket8 0x208a⟩,
      ⟨1, 3, extendPacket8 0x208a⟩,
      ⟨1, 4, extendPacket8 0x2857⟩,
      ⟨1, 5, extendPacket8 0x2857⟩,
      ⟨1, 6, extendPacket8 0x208a⟩,
      ⟨1, 7, extendPacket8 0x2a⟩,
      ⟨2, 3, extendPacket8 0x1177⟩,
      ⟨2, 4, extendPacket8 0x8f7⟩,
      ⟨2, 5, extendPacket8 0x8f7⟩,
      ⟨2, 6, extendPacket8 0xef6⟩,
      ⟨3, 4, extendPacket8 0x31d7⟩,
      ⟨3, 5, extendPacket8 0x31d7⟩,
      ⟨3, 7, extendPacket8 0x1980⟩,
      ⟨4, 6, extendPacket8 0x8dd⟩,
      ⟨5, 6, extendPacket8 0x8dd⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0xf, extendPacket8 0x8f, extendPacket8 0x20c1⟩,
      ⟨extendPacket8 0x1e8, extendPacket8 0x98, extendPacket8 0x8c4⟩,
      ⟨extendPacket8 0x4, extendPacket8 0xa4, extendPacket8 0x2850⟩,
      ⟨extendPacket8 0x181, extendPacket8 0xb1, extendPacket8 0x55⟩], [
      ⟨0, 1, extendPacket8 0x287d⟩,
      ⟨0, 2, extendPacket8 0x8f7⟩,
      ⟨0, 3, extendPacket8 0x8dd⟩,
      ⟨0, 4, extendPacket8 0x8dd⟩,
      ⟨0, 5, extendPacket8 0x8dd⟩,
      ⟨1, 3, extendPacket8 0x20a0⟩,
      ⟨1, 5, extendPacket8 0x20a0⟩,
      ⟨1, 7, extendPacket8 0x8dd⟩,
      ⟨2, 3, extendPacket8 0x8f7⟩,
      ⟨2, 5, extendPacket8 0x8f7⟩,
      ⟨3, 4, extendPacket8 0x8dd⟩,
      ⟨4, 5, extendPacket8 0x8dd⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x1e2, extendPacket8 0x102, extendPacket8 0x1122⟩,
      ⟨extendPacket8 0x1b4, extendPacket8 0x104, extendPacket8 0x2828⟩,
      ⟨extendPacket8 0x1d6, extendPacket8 0x106, extendPacket8 0x410a⟩,
      ⟨extendPacket8 0x48, extendPacket8 0x108, extendPacket8 0x7800⟩], [
      ⟨0, 1, extendPacket8 0x7800⟩,
      ⟨0, 2, extendPacket8 0x1980⟩,
      ⟨0, 3, extendPacket8 0x390a⟩,
      ⟨0, 8, extendPacket8 0x588a⟩,
      ⟨1, 2, extendPacket8 0x61aa⟩,
      ⟨1, 3, extendPacket8 0x695d⟩,
      ⟨2, 8, extendPacket8 0x1980⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x2a, extendPacket8 0x10a, extendPacket8 0x1122⟩,
      ⟨extendPacket8 0x1e, extendPacket8 0x10e, extendPacket8 0x410a⟩,
      ⟨extendPacket8 0x31, extendPacket8 0x111, extendPacket8 0x5005⟩,
      ⟨extendPacket8 0x5, extendPacket8 0x115, extendPacket8 0x2d⟩], [
      ⟨0, 1, extendPacket8 0x3920⟩,
      ⟨0, 2, extendPacket8 0x115d⟩,
      ⟨0, 3, extendPacket8 0x390a⟩,
      ⟨0, 4, extendPacket8 0x1980⟩,
      ⟨0, 8, extendPacket8 0x588a⟩,
      ⟨1, 2, extendPacket8 0x61aa⟩,
      ⟨1, 3, extendPacket8 0x695d⟩,
      ⟨1, 4, extendPacket8 0x4120⟩,
      ⟨2, 3, extendPacket8 0x287d⟩,
      ⟨2, 4, extendPacket8 0x8dd⟩,
      ⟨2, 8, extendPacket8 0x1980⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x34, extendPacket8 0x4, extendPacket8 0x2828⟩,
      ⟨extendPacket8 0x1aa, extendPacket8 0xa, extendPacket8 0x8a2⟩,
      ⟨extendPacket8 0x19e, extendPacket8 0xe, extendPacket8 0x208a⟩], [
      ⟨1, 2, extendPacket8 0x2a⟩,
      ⟨1, 3, extendPacket8 0x287d⟩,
      ⟨2, 3, extendPacket8 0x8dd⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x1fc, extendPacket8 0xc, extendPacket8 0x5028⟩,
      ⟨extendPacket8 0x1b, extendPacket8 0x1b, extendPacket8 0x40a1⟩,
      ⟨extendPacket8 0x4d, extendPacket8 0x1d, extendPacket8 0x1089⟩], [
      ⟨0, 1, extendPacket8 0x49fd⟩,
      ⟨0, 2, extendPacket8 0x8dd⟩,
      ⟨0, 4, extendPacket8 0x1980⟩,
      ⟨1, 2, extendPacket8 0x4120⟩,
      ⟨1, 3, extendPacket8 0x8dd⟩,
      ⟨1, 4, extendPacket8 0x6180⟩,
      ⟨2, 3, extendPacket8 0x1980⟩,
      ⟨2, 4, extendPacket8 0x2a⟩,
      ⟨3, 4, extendPacket8 0x390a⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x24, extendPacket8 0x34, extendPacket8 0x5028⟩,
      ⟨extendPacket8 0x4b, extendPacket8 0x6b, extendPacket8 0x40a1⟩,
      ⟨extendPacket8 0x1d, extendPacket8 0x6d, extendPacket8 0x1089⟩], [
      ⟨0, 1, extendPacket8 0x49fd⟩,
      ⟨0, 2, extendPacket8 0x8dd⟩,
      ⟨0, 4, extendPacket8 0x1980⟩,
      ⟨0, 6, extendPacket8 0x1980⟩,
      ⟨1, 2, extendPacket8 0x4120⟩,
      ⟨1, 3, extendPacket8 0x49fd⟩,
      ⟨1, 4, extendPacket8 0x6180⟩,
      ⟨1, 6, extendPacket8 0x4120⟩,
      ⟨2, 3, extendPacket8 0x8dd⟩,
      ⟨2, 4, extendPacket8 0x2a⟩,
      ⟨2, 6, extendPacket8 0x8dd⟩,
      ⟨3, 4, extendPacket8 0x390a⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0xc0, extendPacket8 0x50, extendPacket8 0x1e00⟩,
      ⟨extendPacket8 0x12, extendPacket8 0xe2, extendPacket8 0x660⟩,
      ⟨extendPacket8 0x44, extendPacket8 0xe4, extendPacket8 0x1860⟩], [
      ⟨0, 2, extendPacket8 0x1980⟩,
      ⟨0, 4, extendPacket8 0x1980⟩,
      ⟨0, 5, extendPacket8 0x1980⟩,
      ⟨0, 7, extendPacket8 0x1980⟩,
      ⟨1, 2, extendPacket8 0x20a0⟩,
      ⟨1, 3, extendPacket8 0x287d⟩,
      ⟨1, 6, extendPacket8 0x601⟩,
      ⟨1, 7, extendPacket8 0x287d⟩,
      ⟨2, 3, extendPacket8 0x3920⟩,
      ⟨2, 7, extendPacket8 0x8f7⟩,
      ⟨3, 7, extendPacket8 0x390a⟩,
      ⟨4, 6, extendPacket8 0x601⟩,
      ⟨5, 6, extendPacket8 0x601⟩,
      ⟨6, 7, extendPacket8 0x601⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x2f, extendPacket8 0x1f, extendPacket8 0x483⟩,
      ⟨extendPacket8 0xb, extendPacket8 0x2b, extendPacket8 0x483⟩], [
      ⟨0, 2, extendPacket8 0x601⟩,
      ⟨0, 4, extendPacket8 0x601⟩,
      ⟨0, 5, extendPacket8 0x601⟩,
      ⟨1, 2, extendPacket8 0x2857⟩,
      ⟨1, 3, extendPacket8 0x287d⟩,
      ⟨1, 4, extendPacket8 0x208a⟩,
      ⟨1, 5, extendPacket8 0x208a⟩,
      ⟨2, 3, extendPacket8 0x20a0⟩,
      ⟨3, 4, extendPacket8 0x208a⟩,
      ⟨3, 5, extendPacket8 0x208a⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x39, extendPacket8 0x59, extendPacket8 0x285⟩,
      ⟨extendPacket8 0xd, extendPacket8 0x5d, extendPacket8 0x285⟩], [
      ⟨0, 2, extendPacket8 0x601⟩,
      ⟨1, 4, extendPacket8 0x20a0⟩,
      ⟨2, 3, extendPacket8 0x1980⟩,
      ⟨2, 4, extendPacket8 0x8f7⟩,
      ⟨2, 6, extendPacket8 0x601⟩,
      ⟨3, 4, extendPacket8 0x390a⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x42, extendPacket8 0x92, extendPacket8 0x6060⟩,
      ⟨extendPacket8 0x14, extendPacket8 0x94, extendPacket8 0x6060⟩], [
      ⟨1, 2, extendPacket8 0x4120⟩,
      ⟨1, 3, extendPacket8 0x287d⟩,
      ⟨1, 7, extendPacket8 0x287d⟩,
      ⟨2, 3, extendPacket8 0x3920⟩,
      ⟨2, 7, extendPacket8 0x8f7⟩,
      ⟨3, 7, extendPacket8 0x390a⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x2b, extendPacket8 0xbb, extendPacket8 0x483⟩,
      ⟨extendPacket8 0x1f, extendPacket8 0xbf, extendPacket8 0x483⟩], [
      ⟨0, 2, extendPacket8 0x601⟩,
      ⟨1, 2, extendPacket8 0x2857⟩,
      ⟨1, 3, extendPacket8 0x287d⟩,
      ⟨2, 3, extendPacket8 0x20a0⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x9, extendPacket8 0xf9, extendPacket8 0x285⟩,
      ⟨extendPacket8 0x3d, extendPacket8 0xfd, extendPacket8 0x285⟩], [
      ⟨0, 2, extendPacket8 0x601⟩,
      ⟨1, 4, extendPacket8 0x20a0⟩,
      ⟨2, 3, extendPacket8 0x1980⟩,
      ⟨2, 4, extendPacket8 0x8f7⟩,
      ⟨2, 6, extendPacket8 0x601⟩,
      ⟨3, 4, extendPacket8 0x390a⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3853

namespace Levine.ChartWalshPrice.SignedPivot5_3853

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet8_ok : packet8.valid 5 3853 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 3853 ledger0.rates packet8 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3853

namespace Levine.ChartWalshPrice.SignedPivot5_3853

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block8 : Section.Block 5 3853 := ⟨ledger0, packet8, ⟨packet8_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3853
