import Levine.ChartWalshData.SignedPivot4_3282Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_3282

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 3282 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3282 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3282


namespace Levine.ChartWalshPrice.SignedPivot4_3282

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 3282 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3282


namespace Levine.ChartWalshPrice.SignedPivot4_3282

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid0 : Section.Scores.paid block0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3282


namespace Levine.ChartWalshPrice.SignedPivot4_3282

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 8 0 [], 8, ![
    ⟨extendPacket1 0x11, extendPacket1 0x5541⟩,
    ⟨extendPacket1 0xe2, extendPacket1 0x802⟩,
    ⟨extendPacket1 0xb4, extendPacket1 0x1008⟩,
    ⟨extendPacket1 0x48, extendPacket1 0x7980⟩,
    ⟨extendPacket1 0x80, extendPacket1 0x6804⟩,
    ⟨extendPacket1 0x20, extendPacket1 0x60⟩,
    ⟨extendPacket1 0x40, extendPacket1 0x600⟩,
    ⟨extendPacket1 0x90, extendPacket1 0x6810⟩], [
    ⟨16, [
      ⟨extendPacket1 0xe7, extendPacket1 0x37, extendPacket1 0x2424⟩,
      ⟨extendPacket1 0xe8, extendPacket1 0x38, extendPacket1 0x1e0⟩,
      ⟨extendPacket1 0xa, extendPacket1 0x3a, extendPacket1 0x1806⟩,
      ⟨extendPacket1 0xb3, extendPacket1 0x43, extendPacket1 0xa41⟩,
      ⟨extendPacket1 0x16, extendPacket1 0x46, extendPacket1 0x1e00⟩,
      ⟨extendPacket1 0x8, extendPacket1 0x48, extendPacket1 0x1980⟩,
      ⟨extendPacket1 0x4f, extendPacket1 0x4f, extendPacket1 0x3003⟩], [
      ⟨0, 1, extendPacket1 0x199e⟩,
      ⟨0, 2, extendPacket1 0x7e1⟩,
      ⟨0, 3, extendPacket1 0x181f⟩,
      ⟨0, 4, extendPacket1 0x1ffe⟩,
      ⟨0, 5, extendPacket1 0x1768⟩,
      ⟨0, 6, extendPacket1 0x1768⟩,
      ⟨1, 2, extendPacket1 0x896⟩,
      ⟨1, 3, extendPacket1 0x2115⟩,
      ⟨1, 4, extendPacket1 0x2802⟩,
      ⟨1, 5, extendPacket1 0x8f7⟩,
      ⟨1, 6, extendPacket1 0x896⟩,
      ⟨2, 3, extendPacket1 0x917⟩,
      ⟨2, 4, extendPacket1 0x896⟩,
      ⟨2, 5, extendPacket1 0x61⟩,
      ⟨2, 6, extendPacket1 0x601⟩,
      ⟨3, 4, extendPacket1 0x2094⟩,
      ⟨3, 5, extendPacket1 0x20f5⟩,
      ⟨3, 6, extendPacket1 0x2094⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0xb6, extendPacket1 0x76, extendPacket1 0x2244⟩,
      ⟨extendPacket1 0xb9, extendPacket1 0x79, extendPacket1 0x4224⟩,
      ⟨extendPacket1 0x1c, extendPacket1 0x7c, extendPacket1 0x528⟩,
      ⟨extendPacket1 0x1, extendPacket1 0x91, extendPacket1 0x5500⟩,
      ⟨extendPacket1 0x46, extendPacket1 0x96, extendPacket1 0x1806⟩,
      ⟨extendPacket1 0x49, extendPacket1 0x99, extendPacket1 0x2805⟩,
      ⟨extendPacket1 0x1f, extendPacket1 0x9f, extendPacket1 0x4b⟩], [
      ⟨0, 1, extendPacket1 0xe97⟩,
      ⟨0, 2, extendPacket1 0x1169⟩,
      ⟨0, 3, extendPacket1 0x2174⟩,
      ⟨0, 5, extendPacket1 0x567c⟩,
      ⟨0, 6, extendPacket1 0x567c⟩,
      ⟨0, 7, extendPacket1 0x1768⟩,
      ⟨1, 2, extendPacket1 0x1089⟩,
      ⟨1, 3, extendPacket1 0x2802⟩,
      ⟨1, 6, extendPacket1 0x601⟩,
      ⟨2, 3, extendPacket1 0x2802⟩,
      ⟨2, 5, extendPacket1 0x10e8⟩,
      ⟨2, 6, extendPacket1 0x1688⟩,
      ⟨2, 7, extendPacket1 0x1089⟩,
      ⟨3, 5, extendPacket1 0x2115⟩,
      ⟨3, 6, extendPacket1 0x2714⟩,
      ⟨3, 7, extendPacket1 0x6001⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0xed, extendPacket1 0xd, extendPacket1 0x4c8⟩,
      ⟨extendPacket1 0x1e, extendPacket1 0xe, extendPacket1 0x6180⟩,
      ⟨extendPacket1 0xf, extendPacket1 0xf, extendPacket1 0x4b⟩,
      ⟨extendPacket1 0x62, extendPacket1 0x12, extendPacket1 0x6006⟩,
      ⟨extendPacket1 0x25, extendPacket1 0x15, extendPacket1 0x505⟩], [
      ⟨0, 1, extendPacket1 0x19ff⟩,
      ⟨0, 2, extendPacket1 0x4114⟩,
      ⟨0, 3, extendPacket1 0x4f83⟩,
      ⟨0, 4, extendPacket1 0x4715⟩,
      ⟨1, 2, extendPacket1 0x181f⟩,
      ⟨1, 3, extendPacket1 0x896⟩,
      ⟨1, 4, extendPacket1 0x896⟩,
      ⟨2, 3, extendPacket1 0x2115⟩,
      ⟨2, 4, extendPacket1 0x896⟩,
      ⟨3, 4, extendPacket1 0x2802⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x6c, extendPacket1 0x8c, extendPacket1 0x198⟩,
      ⟨extendPacket1 0xe3, extendPacket1 0x93, extendPacket1 0x5005⟩,
      ⟨extendPacket1 0xec, extendPacket1 0x9c, extendPacket1 0x408c⟩,
      ⟨extendPacket1 0x4, extendPacket1 0xa4, extendPacket1 0x1818⟩,
      ⟨extendPacket1 0x15, extendPacket1 0xa5, extendPacket1 0x909⟩], [
      ⟨0, 1, extendPacket1 0x519d⟩,
      ⟨0, 2, extendPacket1 0x519d⟩,
      ⟨0, 3, extendPacket1 0x4114⟩,
      ⟨0, 4, extendPacket1 0x4095⟩,
      ⟨0, 5, extendPacket1 0x1089⟩,
      ⟨0, 7, extendPacket1 0x4982⟩,
      ⟨1, 3, extendPacket1 0x2115⟩,
      ⟨1, 4, extendPacket1 0x2094⟩,
      ⟨2, 3, extendPacket1 0x917⟩,
      ⟨2, 4, extendPacket1 0x181f⟩,
      ⟨3, 4, extendPacket1 0x4095⟩,
      ⟨3, 5, extendPacket1 0x917⟩,
      ⟨3, 7, extendPacket1 0x4114⟩,
      ⟨5, 7, extendPacket1 0x896⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0xb5, extendPacket1 0x95, extendPacket1 0x4444⟩,
      ⟨extendPacket1 0xba, extendPacket1 0x9a, extendPacket1 0x6006⟩,
      ⟨extendPacket1 0xb0, extendPacket1 0xa0, extendPacket1 0x6060⟩,
      ⟨extendPacket1 0x43, extendPacket1 0xa3, extendPacket1 0x33⟩,
      ⟨extendPacket1 0xe9, extendPacket1 0xa9, extendPacket1 0x4411⟩], [
      ⟨0, 1, extendPacket1 0x49e3⟩,
      ⟨0, 2, extendPacket1 0x4774⟩,
      ⟨0, 3, extendPacket1 0x601⟩,
      ⟨0, 4, extendPacket1 0x4774⟩,
      ⟨0, 5, extendPacket1 0x660⟩,
      ⟨0, 7, extendPacket1 0x4982⟩,
      ⟨1, 3, extendPacket1 0x917⟩,
      ⟨1, 4, extendPacket1 0x896⟩,
      ⟨1, 5, extendPacket1 0x8f7⟩,
      ⟨1, 7, extendPacket1 0x2094⟩,
      ⟨2, 3, extendPacket1 0x917⟩,
      ⟨2, 4, extendPacket1 0x896⟩,
      ⟨3, 4, extendPacket1 0x6916⟩,
      ⟨3, 5, extendPacket1 0x2802⟩,
      ⟨3, 7, extendPacket1 0x4114⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0xe, extendPacket1 0x9e, extendPacket1 0x408c⟩,
      ⟨extendPacket1 0xe6, extendPacket1 0xa6, extendPacket1 0x5028⟩,
      ⟨extendPacket1 0x1a, extendPacket1 0xaa, extendPacket1 0x1122⟩,
      ⟨extendPacket1 0xb, extendPacket1 0xab, extendPacket1 0x483⟩,
      ⟨extendPacket1 0x21, extendPacket1 0xb1, extendPacket1 0x505⟩], [
      ⟨0, 1, extendPacket1 0xe97⟩,
      ⟨0, 2, extendPacket1 0x1e0⟩,
      ⟨0, 3, extendPacket1 0x7e1⟩,
      ⟨0, 4, extendPacket1 0x1f9f⟩,
      ⟨0, 5, extendPacket1 0x501c⟩,
      ⟨1, 3, extendPacket1 0x2115⟩,
      ⟨1, 4, extendPacket1 0x2094⟩,
      ⟨2, 3, extendPacket1 0x199e⟩,
      ⟨2, 4, extendPacket1 0x181f⟩,
      ⟨2, 5, extendPacket1 0x10e8⟩,
      ⟨3, 4, extendPacket1 0x4095⟩,
      ⟨3, 5, extendPacket1 0x8f7⟩,
      ⟨4, 5, extendPacket1 0x896⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x60, extendPacket1 0x60, extendPacket1 0x660⟩,
      ⟨extendPacket1 0x4c, extendPacket1 0xac, extendPacket1 0x78⟩,
      ⟨extendPacket1 0xbf, extendPacket1 0xaf, extendPacket1 0x4411⟩,
      ⟨extendPacket1 0x2e, extendPacket1 0xbe, extendPacket1 0x410a⟩,
      ⟨extendPacket1 0x23, extendPacket1 0xc3, extendPacket1 0x303⟩], [
      ⟨0, 1, extendPacket1 0x199e⟩,
      ⟨0, 2, extendPacket1 0x601⟩,
      ⟨0, 3, extendPacket1 0x4715⟩,
      ⟨0, 4, extendPacket1 0x1108⟩,
      ⟨0, 5, extendPacket1 0x601⟩,
      ⟨0, 6, extendPacket1 0x601⟩,
      ⟨0, 7, extendPacket1 0x896⟩,
      ⟨1, 2, extendPacket1 0x181f⟩,
      ⟨1, 3, extendPacket1 0x917⟩,
      ⟨1, 4, extendPacket1 0x2802⟩,
      ⟨1, 5, extendPacket1 0x896⟩,
      ⟨1, 6, extendPacket1 0xe97⟩,
      ⟨1, 7, extendPacket1 0x2094⟩,
      ⟨2, 3, extendPacket1 0x917⟩,
      ⟨2, 4, extendPacket1 0x1089⟩,
      ⟨2, 5, extendPacket1 0x61⟩,
      ⟨3, 4, extendPacket1 0x4803⟩,
      ⟨3, 5, extendPacket1 0x976⟩,
      ⟨3, 6, extendPacket1 0x917⟩,
      ⟨5, 6, extendPacket1 0x660⟩,
      ⟨5, 7, extendPacket1 0x61⟩,
      ⟨6, 7, extendPacket1 0x601⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x11, extendPacket1 0x1, extendPacket1 0x5500⟩,
      ⟨extendPacket1 0x47, extendPacket1 0x7, extendPacket1 0x4803⟩,
      ⟨extendPacket1 0x48, extendPacket1 0x8, extendPacket1 0x1980⟩,
      ⟨extendPacket1 0xbb, extendPacket1 0xb, extendPacket1 0x483⟩], [
      ⟨0, 1, extendPacket1 0x4694⟩,
      ⟨0, 2, extendPacket1 0x4095⟩,
      ⟨0, 3, extendPacket1 0x1f9f⟩,
      ⟨1, 2, extendPacket1 0x896⟩,
      ⟨1, 3, extendPacket1 0x896⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x2f, extendPacket1 0x2f, extendPacket1 0x3003⟩,
      ⟨extendPacket1 0xb1, extendPacket1 0x31, extendPacket1 0x2805⟩,
      ⟨extendPacket1 0x42, extendPacket1 0x32, extendPacket1 0x6006⟩,
      ⟨extendPacket1 0x14, extendPacket1 0x34, extendPacket1 0x7800⟩], [
      ⟨0, 1, extendPacket1 0x590b⟩,
      ⟨0, 2, extendPacket1 0x4095⟩,
      ⟨0, 3, extendPacket1 0x181f⟩,
      ⟨0, 4, extendPacket1 0x181f⟩,
      ⟨1, 2, extendPacket1 0x896⟩,
      ⟨1, 3, extendPacket1 0x917⟩,
      ⟨1, 4, extendPacket1 0x896⟩,
      ⟨3, 4, extendPacket1 0x2802⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x2a, extendPacket1 0x1a, extendPacket1 0x1806⟩,
      ⟨extendPacket1 0x5, extendPacket1 0x35, extendPacket1 0x2d⟩,
      ⟨extendPacket1 0x1b, extendPacket1 0x3b, extendPacket1 0x4803⟩,
      ⟨extendPacket1 0x4d, extendPacket1 0x3d, extendPacket1 0x5028⟩], [
      ⟨0, 1, extendPacket1 0x590b⟩,
      ⟨0, 2, extendPacket1 0x4095⟩,
      ⟨0, 3, extendPacket1 0x507d⟩,
      ⟨0, 4, extendPacket1 0x4114⟩,
      ⟨0, 5, extendPacket1 0x1108⟩,
      ⟨1, 3, extendPacket1 0x2115⟩,
      ⟨1, 4, extendPacket1 0x2094⟩,
      ⟨1, 5, extendPacket1 0x896⟩,
      ⟨2, 3, extendPacket1 0x181f⟩,
      ⟨2, 4, extendPacket1 0x896⟩,
      ⟨3, 4, extendPacket1 0x4114⟩,
      ⟨3, 5, extendPacket1 0x976⟩,
      ⟨4, 5, extendPacket1 0x896⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0xbe, extendPacket1 0x3e, extendPacket1 0x186⟩,
      ⟨extendPacket1 0xe5, extendPacket1 0x45, extendPacket1 0x348⟩,
      ⟨extendPacket1 0x7, extendPacket1 0x47, extendPacket1 0x4b⟩,
      ⟨extendPacket1 0x2d, extendPacket1 0x5d, extendPacket1 0x285⟩], [
      ⟨0, 1, extendPacket1 0x19ff⟩,
      ⟨0, 3, extendPacket1 0x4f83⟩,
      ⟨0, 4, extendPacket1 0x4715⟩,
      ⟨1, 2, extendPacket1 0x1089⟩,
      ⟨1, 3, extendPacket1 0x896⟩,
      ⟨1, 4, extendPacket1 0x896⟩,
      ⟨1, 5, extendPacket1 0x896⟩,
      ⟨1, 6, extendPacket1 0x896⟩,
      ⟨3, 4, extendPacket1 0x4803⟩,
      ⟨3, 5, extendPacket1 0x181⟩,
      ⟨3, 6, extendPacket1 0x780⟩,
      ⟨4, 5, extendPacket1 0x896⟩,
      ⟨4, 6, extendPacket1 0xe97⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x19, extendPacket1 0x49, extendPacket1 0x2a80⟩,
      ⟨extendPacket1 0xea, extendPacket1 0x4a, extendPacket1 0x6180⟩,
      ⟨extendPacket1 0x27, extendPacket1 0x67, extendPacket1 0x4803⟩,
      ⟨extendPacket1 0x13, extendPacket1 0x73, extendPacket1 0x303⟩], [
      ⟨0, 1, extendPacket1 0x780⟩,
      ⟨0, 2, extendPacket1 0x4095⟩,
      ⟨0, 3, extendPacket1 0x2f82⟩,
      ⟨0, 4, extendPacket1 0x4f83⟩,
      ⟨0, 5, extendPacket1 0x4694⟩,
      ⟨1, 2, extendPacket1 0x896⟩,
      ⟨1, 3, extendPacket1 0x181⟩,
      ⟨1, 4, extendPacket1 0x2802⟩,
      ⟨1, 6, extendPacket1 0x601⟩,
      ⟨3, 4, extendPacket1 0x4803⟩,
      ⟨3, 5, extendPacket1 0x917⟩,
      ⟨3, 6, extendPacket1 0x601⟩,
      ⟨4, 6, extendPacket1 0x601⟩,
      ⟨5, 6, extendPacket1 0x601⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0xbc, extendPacket1 0x4c, extendPacket1 0x4c80⟩,
      ⟨extendPacket1 0x22, extendPacket1 0x52, extendPacket1 0x606⟩,
      ⟨extendPacket1 0xe0, extendPacket1 0x70, extendPacket1 0x4224⟩,
      ⟨extendPacket1 0x4a, extendPacket1 0x7a, extendPacket1 0x8a2⟩], [
      ⟨0, 1, extendPacket1 0x1e0⟩,
      ⟨0, 2, extendPacket1 0x4694⟩,
      ⟨0, 3, extendPacket1 0x660⟩,
      ⟨0, 4, extendPacket1 0x780⟩,
      ⟨0, 5, extendPacket1 0x4694⟩,
      ⟨1, 3, extendPacket1 0x2983⟩,
      ⟨1, 4, extendPacket1 0x2094⟩,
      ⟨1, 5, extendPacket1 0x8f7⟩,
      ⟨1, 6, extendPacket1 0x601⟩,
      ⟨2, 3, extendPacket1 0x896⟩,
      ⟨3, 4, extendPacket1 0x4982⟩,
      ⟨3, 5, extendPacket1 0x8f7⟩,
      ⟨4, 5, extendPacket1 0x896⟩,
      ⟨5, 6, extendPacket1 0x601⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x2, extendPacket1 0x72, extendPacket1 0x6006⟩,
      ⟨extendPacket1 0xef, extendPacket1 0x7f, extendPacket1 0x5005⟩,
      ⟨extendPacket1 0x24, extendPacket1 0x84, extendPacket1 0x7800⟩,
      ⟨extendPacket1 0x2b, extendPacket1 0x8b, extendPacket1 0x4803⟩], [
      ⟨0, 1, extendPacket1 0x588a⟩,
      ⟨0, 2, extendPacket1 0x181⟩,
      ⟨0, 3, extendPacket1 0x501c⟩,
      ⟨0, 4, extendPacket1 0x519d⟩,
      ⟨0, 5, extendPacket1 0x1089⟩,
      ⟨0, 6, extendPacket1 0x1089⟩,
      ⟨0, 7, extendPacket1 0x1089⟩,
      ⟨1, 3, extendPacket1 0x2802⟩,
      ⟨1, 4, extendPacket1 0x2802⟩,
      ⟨1, 5, extendPacket1 0x896⟩,
      ⟨1, 6, extendPacket1 0x896⟩,
      ⟨1, 7, extendPacket1 0x2802⟩,
      ⟨2, 3, extendPacket1 0x2115⟩,
      ⟨2, 4, extendPacket1 0x896⟩,
      ⟨3, 4, extendPacket1 0x6916⟩,
      ⟨3, 5, extendPacket1 0x2802⟩,
      ⟨3, 6, extendPacket1 0x2802⟩,
      ⟨3, 7, extendPacket1 0x2802⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x41, extendPacket1 0xd1, extendPacket1 0x5050⟩,
      ⟨extendPacket1 0xb2, extendPacket1 0xd2, extendPacket1 0xa14⟩,
      ⟨extendPacket1 0xe4, extendPacket1 0xd4, extendPacket1 0x120c⟩,
      ⟨extendPacket1 0x17, extendPacket1 0xd7, extendPacket1 0x4848⟩], [
      ⟨0, 1, extendPacket1 0x567c⟩,
      ⟨0, 2, extendPacket1 0x567c⟩,
      ⟨0, 7, extendPacket1 0x896⟩,
      ⟨1, 2, extendPacket1 0x1089⟩,
      ⟨1, 4, extendPacket1 0x2094⟩,
      ⟨1, 6, extendPacket1 0x601⟩,
      ⟨1, 7, extendPacket1 0x2094⟩,
      ⟨2, 4, extendPacket1 0x896⟩,
      ⟨2, 6, extendPacket1 0x601⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x28, extendPacket1 0x68, extendPacket1 0x7800⟩,
      ⟨extendPacket1 0x45, extendPacket1 0x75, extendPacket1 0x2828⟩,
      ⟨extendPacket1 0xd, extendPacket1 0x7d, extendPacket1 0x5028⟩], [
      ⟨0, 2, extendPacket1 0x4114⟩,
      ⟨0, 3, extendPacket1 0x307c⟩,
      ⟨0, 4, extendPacket1 0x588a⟩,
      ⟨2, 3, extendPacket1 0x390a⟩,
      ⟨3, 4, extendPacket1 0x2802⟩,
      ⟨3, 5, extendPacket1 0x61⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3282
