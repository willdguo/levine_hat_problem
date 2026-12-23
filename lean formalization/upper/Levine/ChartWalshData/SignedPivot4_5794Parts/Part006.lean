import Levine.ChartWalshData.SignedPivot4_5794Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot4_5794

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 4 5794 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5794 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5794


namespace Levine.ChartWalshPrice.SignedPivot4_5794

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 4 5794 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5794


namespace Levine.ChartWalshPrice.SignedPivot4_5794

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid2 : Section.Scores.paid block2 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5794


namespace Levine.ChartWalshPrice.SignedPivot4_5794

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 8 0 0

def packet3 : Section.Packet :=
  ⟨0, masks 8 0 [], 8, ![
    ⟨extendPacket3 0x61, extendPacket3 0x5201⟩,
    ⟨extendPacket3 0x52, extendPacket3 0x6042⟩,
    ⟨extendPacket3 0x94, extendPacket3 0x5008⟩,
    ⟨extendPacket3 0xa8, extendPacket3 0x5680⟩,
    ⟨extendPacket3 0x80, extendPacket3 0x2844⟩,
    ⟨extendPacket3 0x40, extendPacket3 0x610⟩,
    ⟨extendPacket3 0xd0, extendPacket3 0x2e60⟩,
    ⟨extendPacket3 0xa0, extendPacket3 0x2900⟩], [
    ⟨16, [
      ⟨extendPacket3 0x19, extendPacket3 0x49, extendPacket3 0x20c1⟩,
      ⟨extendPacket3 0xf8, extendPacket3 0x58, extendPacket3 0x10a4⟩,
      ⟨extendPacket3 0xd, extendPacket3 0x5d, extendPacket3 0x5005⟩,
      ⟨extendPacket3 0x90, extendPacket3 0x60, extendPacket3 0x2850⟩,
      ⟨extendPacket3 0xc2, extendPacket3 0x62, extendPacket3 0x4830⟩], [
      ⟨0, 1, extendPacket3 0x2140⟩,
      ⟨0, 2, extendPacket3 0x52b3⟩,
      ⟨0, 3, extendPacket3 0x4b0⟩,
      ⟨0, 4, extendPacket3 0x40ed⟩,
      ⟨0, 6, extendPacket3 0x4d6⟩,
      ⟨1, 3, extendPacket3 0x631c⟩,
      ⟨1, 5, extendPacket3 0x631c⟩,
      ⟨1, 6, extendPacket3 0x924⟩,
      ⟨2, 4, extendPacket3 0x66⟩,
      ⟨2, 6, extendPacket3 0x2d7⟩,
      ⟨3, 4, extendPacket3 0x2b1⟩,
      ⟨3, 6, extendPacket3 0x66⟩,
      ⟨4, 6, extendPacket3 0x2b1⟩,
      ⟨5, 6, extendPacket3 0x66⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x14, extendPacket3 0x14, extendPacket3 0x4848⟩,
      ⟨extendPacket3 0x1b, extendPacket3 0x1b, extendPacket3 0x4803⟩,
      ⟨extendPacket3 0x6, extendPacket3 0x36, extendPacket3 0x1e⟩,
      ⟨extendPacket3 0x9, extendPacket3 0x39, extendPacket3 0x55⟩], [
      ⟨0, 1, extendPacket3 0x2d7⟩,
      ⟨0, 3, extendPacket3 0x423a⟩,
      ⟨0, 4, extendPacket3 0x924⟩,
      ⟨0, 5, extendPacket3 0x2b1⟩,
      ⟨1, 2, extendPacket3 0x408b⟩,
      ⟨1, 3, extendPacket3 0x66⟩,
      ⟨1, 4, extendPacket3 0x924⟩,
      ⟨1, 5, extendPacket3 0x2d7⟩,
      ⟨2, 4, extendPacket3 0x924⟩,
      ⟨2, 5, extendPacket3 0x1238⟩,
      ⟨2, 6, extendPacket3 0x2d7⟩,
      ⟨3, 4, extendPacket3 0x924⟩,
      ⟨3, 5, extendPacket3 0x1238⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x21, extendPacket3 0x21, extendPacket3 0x4411⟩,
      ⟨extendPacket3 0x2a, extendPacket3 0x4a, extendPacket3 0x8a2⟩,
      ⟨extendPacket3 0x4, extendPacket3 0x64, extendPacket3 0x4830⟩,
      ⟨extendPacket3 0xb, extendPacket3 0x6b, extendPacket3 0x483⟩], [
      ⟨0, 1, extendPacket3 0x52b3⟩,
      ⟨0, 3, extendPacket3 0x2b1⟩,
      ⟨0, 5, extendPacket3 0x1238⟩,
      ⟨0, 6, extendPacket3 0x408b⟩,
      ⟨1, 2, extendPacket3 0x5064⟩,
      ⟨1, 3, extendPacket3 0x601⟩,
      ⟨1, 5, extendPacket3 0x66⟩,
      ⟨1, 6, extendPacket3 0x924⟩,
      ⟨2, 4, extendPacket3 0x942⟩,
      ⟨2, 5, extendPacket3 0x2b1⟩,
      ⟨2, 6, extendPacket3 0x2b1⟩,
      ⟨3, 4, extendPacket3 0x942⟩,
      ⟨3, 5, extendPacket3 0x1089⟩,
      ⟨3, 6, extendPacket3 0x667⟩,
      ⟨4, 5, extendPacket3 0x942⟩,
      ⟨5, 6, extendPacket3 0x2b1⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0xf2, extendPacket3 0x82, extendPacket3 0x942⟩,
      ⟨extendPacket3 0x13, extendPacket3 0x93, extendPacket3 0x303⟩,
      ⟨extendPacket3 0x1c, extendPacket3 0x9c, extendPacket3 0x348⟩,
      ⟨extendPacket3 0x15, extendPacket3 0xa5, extendPacket3 0x909⟩], [
      ⟨0, 1, extendPacket3 0x2d7⟩,
      ⟨0, 2, extendPacket3 0x1089⟩,
      ⟨0, 3, extendPacket3 0x1238⟩,
      ⟨0, 4, extendPacket3 0x19cb⟩,
      ⟨0, 5, extendPacket3 0x1089⟩,
      ⟨1, 4, extendPacket3 0x942⟩,
      ⟨2, 3, extendPacket3 0x1238⟩,
      ⟨2, 4, extendPacket3 0x19cb⟩,
      ⟨2, 5, extendPacket3 0x1089⟩,
      ⟨3, 4, extendPacket3 0x942⟩,
      ⟨3, 7, extendPacket3 0x924⟩,
      ⟨5, 7, extendPacket3 0x924⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0xc6, extendPacket3 0x6, extendPacket3 0x3048⟩,
      ⟨extendPacket3 0xf, extendPacket3 0xf, extendPacket3 0x140a⟩,
      ⟨extendPacket3 0x12, extendPacket3 0x22, extendPacket3 0x2442⟩], [
      ⟨0, 1, extendPacket3 0x423a⟩,
      ⟨0, 2, extendPacket3 0x1238⟩,
      ⟨0, 3, extendPacket3 0x423a⟩,
      ⟨0, 5, extendPacket3 0x468a⟩,
      ⟨1, 2, extendPacket3 0x2126⟩,
      ⟨1, 3, extendPacket3 0x423a⟩,
      ⟨1, 5, extendPacket3 0x61cb⟩,
      ⟨2, 3, extendPacket3 0x1439⟩,
      ⟨2, 6, extendPacket3 0x2d7⟩,
      ⟨3, 5, extendPacket3 0x601⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x46, extendPacket3 0x16, extendPacket3 0x1806⟩,
      ⟨extendPacket3 0x16, extendPacket3 0x46, extendPacket3 0x1e00⟩,
      ⟨extendPacket3 0x2, extendPacket3 0x52, extendPacket3 0x606⟩], [
      ⟨0, 4, extendPacket3 0x1238⟩,
      ⟨0, 6, extendPacket3 0x5002⟩,
      ⟨1, 2, extendPacket3 0x66⟩,
      ⟨1, 6, extendPacket3 0x408b⟩,
      ⟨2, 3, extendPacket3 0x601⟩,
      ⟨2, 4, extendPacket3 0x66⟩,
      ⟨3, 4, extendPacket3 0x601⟩,
      ⟨4, 6, extendPacket3 0xb95⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x1f, extendPacket3 0x7f, extendPacket3 0x483⟩,
      ⟨extendPacket3 0x7, extendPacket3 0x87, extendPacket3 0x303⟩,
      ⟨extendPacket3 0x8, extendPacket3 0x88, extendPacket3 0x780⟩], [
      ⟨0, 1, extendPacket3 0x425c⟩,
      ⟨0, 3, extendPacket3 0x408b⟩,
      ⟨0, 4, extendPacket3 0x49c9⟩,
      ⟨0, 5, extendPacket3 0x5603⟩,
      ⟨0, 6, extendPacket3 0x408b⟩,
      ⟨0, 7, extendPacket3 0x49af⟩,
      ⟨1, 3, extendPacket3 0x468a⟩,
      ⟨1, 4, extendPacket3 0x408b⟩,
      ⟨1, 5, extendPacket3 0x408b⟩,
      ⟨1, 6, extendPacket3 0x4b1e⟩,
      ⟨1, 7, extendPacket3 0x49af⟩,
      ⟨2, 3, extendPacket3 0x4b0⟩,
      ⟨2, 4, extendPacket3 0x942⟩,
      ⟨2, 6, extendPacket3 0x2d7⟩,
      ⟨2, 7, extendPacket3 0x924⟩,
      ⟨3, 4, extendPacket3 0xdf2⟩,
      ⟨3, 5, extendPacket3 0x1688⟩,
      ⟨3, 6, extendPacket3 0x4d6⟩,
      ⟨3, 7, extendPacket3 0xd94⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0xa8, extendPacket3 0x8, extendPacket3 0x5280⟩,
      ⟨extendPacket3 0x1d, extendPacket3 0x2d, extendPacket3 0x5280⟩], [
      ⟨0, 2, extendPacket3 0x5002⟩,
      ⟨0, 3, extendPacket3 0x4b0⟩,
      ⟨0, 5, extendPacket3 0x468a⟩,
      ⟨2, 3, extendPacket3 0x2b1⟩,
      ⟨3, 5, extendPacket3 0x1089⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5794
