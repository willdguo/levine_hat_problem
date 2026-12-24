import Levine.ChartWalshData.SignedPivot4_3941Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_3941

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 3941 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3941


namespace Levine.ChartWalshPrice.SignedPivot4_3941

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid1 : Section.Scores.paid block1 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3941


namespace Levine.ChartWalshPrice.SignedPivot4_3941

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 8 0 [], 8, ![
    ⟨extendPacket2 0xf1, extendPacket2 0x5801⟩,
    ⟨extendPacket2 0x22, extendPacket2 0x6602⟩,
    ⟨extendPacket2 0x34, extendPacket2 0x7808⟩,
    ⟨extendPacket2 0x48, extendPacket2 0x7880⟩,
    ⟨extendPacket2 0x80, extendPacket2 0xa24⟩,
    ⟨extendPacket2 0x90, extendPacket2 0xa30⟩,
    ⟨extendPacket2 0x40, extendPacket2 0x700⟩,
    ⟨extendPacket2 0xa0, extendPacket2 0xa40⟩], [
    ⟨16, [
      ⟨extendPacket2 0x48, extendPacket2 0x8, extendPacket2 0x7800⟩,
      ⟨extendPacket2 0xa9, extendPacket2 0x39, extendPacket2 0x2094⟩,
      ⟨extendPacket2 0x7a, extendPacket2 0x3a, extendPacket2 0xa14⟩,
      ⟨extendPacket2 0x74, extendPacket2 0x44, extendPacket2 0x4b00⟩,
      ⟨extendPacket2 0x2a, extendPacket2 0x4a, extendPacket2 0x1980⟩], [
      ⟨0, 1, extendPacket2 0x1854⟩,
      ⟨0, 2, extendPacket2 0x4856⟩,
      ⟨0, 3, extendPacket2 0x68dc⟩,
      ⟨0, 4, extendPacket2 0x34⟩,
      ⟨0, 5, extendPacket2 0x34⟩,
      ⟨0, 6, extendPacket2 0x1854⟩,
      ⟨1, 3, extendPacket2 0x8dd⟩,
      ⟨1, 4, extendPacket2 0x23dc⟩,
      ⟨1, 5, extendPacket2 0x23dc⟩,
      ⟨1, 6, extendPacket2 0x43dd⟩,
      ⟨2, 6, extendPacket2 0x356⟩,
      ⟨3, 4, extendPacket2 0x8e9⟩,
      ⟨3, 5, extendPacket2 0x8e9⟩,
      ⟨3, 6, extendPacket2 0xb8b⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x22, extendPacket2 0x2, extendPacket2 0x6600⟩,
      ⟨extendPacket2 0x34, extendPacket2 0x4, extendPacket2 0x7800⟩,
      ⟨extendPacket2 0x71, extendPacket2 0x11, extendPacket2 0x1221⟩,
      ⟨extendPacket2 0x1b, extendPacket2 0x1b, extendPacket2 0xc21⟩], [
      ⟨0, 1, extendPacket2 0x2d55⟩,
      ⟨0, 2, extendPacket2 0x1854⟩,
      ⟨0, 3, extendPacket2 0x2857⟩,
      ⟨0, 4, extendPacket2 0x1b02⟩,
      ⟨1, 2, extendPacket2 0x6001⟩,
      ⟨1, 3, extendPacket2 0x654⟩,
      ⟨1, 4, extendPacket2 0x660⟩,
      ⟨3, 4, extendPacket2 0x362⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xa7, extendPacket2 0x47, extendPacket2 0x410a⟩,
      ⟨extendPacket2 0x8, extendPacket2 0x48, extendPacket2 0x780⟩,
      ⟨extendPacket2 0x3c, extendPacket2 0x4c, extendPacket2 0x780⟩,
      ⟨extendPacket2 0x1e, extendPacket2 0x4e, extendPacket2 0x410a⟩], [
      ⟨0, 1, extendPacket2 0x6b8a⟩,
      ⟨0, 2, extendPacket2 0x68dc⟩,
      ⟨0, 3, extendPacket2 0x4856⟩,
      ⟨0, 6, extendPacket2 0x356⟩,
      ⟨1, 2, extendPacket2 0x4d54⟩,
      ⟨1, 3, extendPacket2 0x356⟩,
      ⟨2, 3, extendPacket2 0x8dd⟩,
      ⟨2, 6, extendPacket2 0x356⟩,
      ⟨3, 6, extendPacket2 0x356⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x16, extendPacket2 0x6, extendPacket2 0x1e00⟩,
      ⟨extendPacket2 0xd, extendPacket2 0x1d, extendPacket2 0x1221⟩,
      ⟨extendPacket2 0x77, extendPacket2 0x27, extendPacket2 0xc21⟩], [
      ⟨0, 1, extendPacket2 0x3501⟩,
      ⟨0, 3, extendPacket2 0x3003⟩,
      ⟨0, 4, extendPacket2 0x13eb⟩,
      ⟨0, 5, extendPacket2 0x8e9⟩,
      ⟨1, 5, extendPacket2 0x660⟩,
      ⟨3, 4, extendPacket2 0x362⟩,
      ⟨4, 5, extendPacket2 0x362⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xb, extendPacket2 0x2b, extendPacket2 0xc21⟩,
      ⟨extendPacket2 0x1d, extendPacket2 0x2d, extendPacket2 0x1221⟩,
      ⟨extendPacket2 0x6, extendPacket2 0x36, extendPacket2 0x1e00⟩], [
      ⟨0, 1, extendPacket2 0x3501⟩,
      ⟨0, 2, extendPacket2 0x2857⟩,
      ⟨0, 3, extendPacket2 0x1854⟩,
      ⟨0, 4, extendPacket2 0x1b02⟩,
      ⟨1, 2, extendPacket2 0x654⟩,
      ⟨1, 3, extendPacket2 0x654⟩,
      ⟨1, 4, extendPacket2 0x660⟩,
      ⟨2, 4, extendPacket2 0x362⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xc0, extendPacket2 0x50, extendPacket2 0x924⟩,
      ⟨extendPacket2 0x13, extendPacket2 0x53, extendPacket2 0x2121⟩,
      ⟨extendPacket2 0x5, extendPacket2 0x55, extendPacket2 0x2805⟩], [
      ⟨0, 1, extendPacket2 0x2b01⟩,
      ⟨0, 2, extendPacket2 0x2857⟩,
      ⟨0, 4, extendPacket2 0x34⟩,
      ⟨0, 6, extendPacket2 0x4b00⟩,
      ⟨1, 2, extendPacket2 0x2b01⟩,
      ⟨1, 4, extendPacket2 0x660⟩,
      ⟨1, 6, extendPacket2 0x43dd⟩,
      ⟨2, 4, extendPacket2 0x356⟩,
      ⟨4, 6, extendPacket2 0xe89⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x79, extendPacket2 0x59, extendPacket2 0x2121⟩,
      ⟨extendPacket2 0x3, extendPacket2 0x63, extendPacket2 0x2121⟩], [
      ⟨0, 1, extendPacket2 0x6001⟩,
      ⟨0, 3, extendPacket2 0x6001⟩,
      ⟨0, 4, extendPacket2 0x408b⟩,
      ⟨0, 5, extendPacket2 0x408b⟩,
      ⟨0, 6, extendPacket2 0x4856⟩,
      ⟨1, 3, extendPacket2 0x6001⟩,
      ⟨1, 4, extendPacket2 0x6661⟩,
      ⟨1, 5, extendPacket2 0x6001⟩,
      ⟨1, 6, extendPacket2 0x43dd⟩,
      ⟨3, 4, extendPacket2 0x362⟩,
      ⟨3, 6, extendPacket2 0x356⟩,
      ⟨4, 5, extendPacket2 0x362⟩,
      ⟨4, 6, extendPacket2 0xdeb⟩,
      ⟨5, 6, extendPacket2 0x362⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3941


namespace Levine.ChartWalshPrice.SignedPivot4_3941

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 4 3941 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3941 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3941
