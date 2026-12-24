import Levine.ChartWalshData.SignedPivot4_3386Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_3386

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 3386 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3386


namespace Levine.ChartWalshPrice.SignedPivot4_3386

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

end Levine.ChartWalshPrice.SignedPivot4_3386


namespace Levine.ChartWalshPrice.SignedPivot4_3386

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
    ⟨extendPacket2 0xf1, extendPacket2 0xa01⟩,
    ⟨extendPacket2 0x32, extendPacket2 0x6612⟩,
    ⟨extendPacket2 0x24, extendPacket2 0x7818⟩,
    ⟨extendPacket2 0x48, extendPacket2 0x7880⟩,
    ⟨extendPacket2 0x10, extendPacket2 0x14⟩,
    ⟨extendPacket2 0x80, extendPacket2 0x5820⟩,
    ⟨extendPacket2 0x40, extendPacket2 0x700⟩,
    ⟨extendPacket2 0xa0, extendPacket2 0x5840⟩], [
    ⟨16, [
      ⟨extendPacket2 0xc3, extendPacket2 0x3, extendPacket2 0x4803⟩,
      ⟨extendPacket2 0x24, extendPacket2 0x4, extendPacket2 0x1818⟩,
      ⟨extendPacket2 0x16, extendPacket2 0x6, extendPacket2 0xa0a⟩,
      ⟨extendPacket2 0xe1, extendPacket2 0x11, extendPacket2 0xa14⟩,
      ⟨extendPacket2 0xc5, extendPacket2 0x15, extendPacket2 0x5005⟩], [
      ⟨0, 1, extendPacket2 0x303⟩,
      ⟨0, 2, extendPacket2 0x13f5⟩,
      ⟨0, 4, extendPacket2 0x8e9⟩,
      ⟨1, 2, extendPacket2 0x40ea⟩,
      ⟨1, 4, extendPacket2 0x43e9⟩,
      ⟨2, 4, extendPacket2 0x10f6⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xe7, extendPacket2 0x7, extendPacket2 0x140a⟩,
      ⟨extendPacket2 0x22, extendPacket2 0x12, extendPacket2 0x606⟩,
      ⟨extendPacket2 0x6, extendPacket2 0x16, extendPacket2 0x1e⟩,
      ⟨extendPacket2 0x71, extendPacket2 0x21, extendPacket2 0x1221⟩,
      ⟨extendPacket2 0xb, extendPacket2 0x2b, extendPacket2 0x33⟩], [
      ⟨0, 1, extendPacket2 0x601⟩,
      ⟨0, 2, extendPacket2 0x1b1c⟩,
      ⟨0, 3, extendPacket2 0x1801⟩,
      ⟨1, 2, extendPacket2 0x1e00⟩,
      ⟨1, 3, extendPacket2 0x1e⟩,
      ⟨1, 4, extendPacket2 0x601⟩,
      ⟨1, 5, extendPacket2 0x2b7e⟩,
      ⟨2, 4, extendPacket2 0x1e⟩,
      ⟨2, 5, extendPacket2 0x1801⟩,
      ⟨3, 5, extendPacket2 0x2863⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x48, extendPacket2 0x8, extendPacket2 0x7800⟩,
      ⟨extendPacket2 0xd, extendPacket2 0x3d, extendPacket2 0x5280⟩,
      ⟨extendPacket2 0x72, extendPacket2 0x42, extendPacket2 0x2112⟩,
      ⟨extendPacket2 0x8, extendPacket2 0x48, extendPacket2 0x1980⟩,
      ⟨extendPacket2 0xcb, extendPacket2 0x4b, extendPacket2 0x1212⟩], [
      ⟨0, 1, extendPacket2 0x40ea⟩,
      ⟨0, 2, extendPacket2 0x10f6⟩,
      ⟨0, 3, extendPacket2 0xbea⟩,
      ⟨0, 5, extendPacket2 0x1b02⟩,
      ⟨1, 2, extendPacket2 0x5301⟩,
      ⟨1, 3, extendPacket2 0x2863⟩,
      ⟨1, 4, extendPacket2 0x43e9⟩,
      ⟨1, 5, extendPacket2 0x6889⟩,
      ⟨1, 6, extendPacket2 0x2389⟩,
      ⟨2, 3, extendPacket2 0x8f7⟩,
      ⟨2, 4, extendPacket2 0x1801⟩,
      ⟨2, 5, extendPacket2 0x1801⟩,
      ⟨3, 4, extendPacket2 0x8e9⟩,
      ⟨3, 5, extendPacket2 0x208a⟩,
      ⟨3, 6, extendPacket2 0xbea⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xcd, extendPacket2 0x5d, extendPacket2 0x909⟩,
      ⟨extendPacket2 0xe, extendPacket2 0x5e, extendPacket2 0x410a⟩,
      ⟨extendPacket2 0xc0, extendPacket2 0x60, extendPacket2 0x4b00⟩,
      ⟨extendPacket2 0x3, extendPacket2 0x63, extendPacket2 0x303⟩], [
      ⟨0, 1, extendPacket2 0x303⟩,
      ⟨0, 2, extendPacket2 0x8e9⟩,
      ⟨0, 3, extendPacket2 0x1801⟩,
      ⟨0, 4, extendPacket2 0x8e9⟩,
      ⟨0, 5, extendPacket2 0x1801⟩,
      ⟨1, 2, extendPacket2 0x40ea⟩,
      ⟨1, 3, extendPacket2 0x4803⟩,
      ⟨1, 4, extendPacket2 0x40ea⟩,
      ⟨1, 5, extendPacket2 0x4803⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x1d, extendPacket2 0x2d, extendPacket2 0x1089⟩,
      ⟨extendPacket2 0x29, extendPacket2 0x39, extendPacket2 0x891⟩,
      ⟨extendPacket2 0xce, extendPacket2 0x3e, extendPacket2 0x1818⟩], [
      ⟨0, 2, extendPacket2 0x31d⟩,
      ⟨0, 3, extendPacket2 0x1b02⟩,
      ⟨0, 4, extendPacket2 0x8e9⟩,
      ⟨1, 2, extendPacket2 0x1b1c⟩,
      ⟨1, 3, extendPacket2 0x31d⟩,
      ⟨2, 3, extendPacket2 0x8f7⟩,
      ⟨2, 4, extendPacket2 0x10e8⟩,
      ⟨3, 4, extendPacket2 0x8e9⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x1e, extendPacket2 0x4e, extendPacket2 0x6180⟩,
      ⟨extendPacket2 0x62, extendPacket2 0x52, extendPacket2 0x6006⟩,
      ⟨extendPacket2 0x2a, extendPacket2 0x5a, extendPacket2 0x186⟩], [
      ⟨0, 2, extendPacket2 0x1b02⟩,
      ⟨0, 3, extendPacket2 0x1b02⟩,
      ⟨0, 4, extendPacket2 0xbea⟩,
      ⟨1, 2, extendPacket2 0x6060⟩,
      ⟨1, 3, extendPacket2 0x6363⟩,
      ⟨1, 4, extendPacket2 0x6060⟩,
      ⟨2, 3, extendPacket2 0x8f7⟩,
      ⟨2, 6, extendPacket2 0x303⟩,
      ⟨3, 4, extendPacket2 0x8f7⟩,
      ⟨4, 6, extendPacket2 0x303⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x2f, extendPacket2 0x2f, extendPacket2 0x483⟩,
      ⟨extendPacket2 0x1b, extendPacket2 0x3b, extendPacket2 0x483⟩], [
      ⟨0, 2, extendPacket2 0x1801⟩,
      ⟨0, 3, extendPacket2 0x1b02⟩,
      ⟨0, 4, extendPacket2 0x8e9⟩,
      ⟨1, 2, extendPacket2 0x502⟩,
      ⟨1, 3, extendPacket2 0x31d⟩,
      ⟨1, 4, extendPacket2 0x502⟩,
      ⟨2, 3, extendPacket2 0x8f7⟩,
      ⟨3, 4, extendPacket2 0x8e9⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x2c, extendPacket2 0x4c, extendPacket2 0x780⟩,
      ⟨extendPacket2 0x18, extendPacket2 0x58, extendPacket2 0x780⟩], [
      ⟨0, 2, extendPacket2 0x1b02⟩,
      ⟨0, 3, extendPacket2 0x1b02⟩,
      ⟨0, 4, extendPacket2 0xbea⟩,
      ⟨1, 2, extendPacket2 0x601⟩,
      ⟨1, 3, extendPacket2 0x31d⟩,
      ⟨1, 4, extendPacket2 0x601⟩,
      ⟨2, 3, extendPacket2 0x8f7⟩,
      ⟨2, 6, extendPacket2 0x303⟩,
      ⟨3, 4, extendPacket2 0x8e9⟩,
      ⟨4, 6, extendPacket2 0x303⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3386


namespace Levine.ChartWalshPrice.SignedPivot4_3386

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 4 3386 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3386 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3386
