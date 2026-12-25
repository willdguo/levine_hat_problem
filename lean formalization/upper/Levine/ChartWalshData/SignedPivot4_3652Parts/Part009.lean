import Levine.ChartWalshData.SignedPivot4_3652Parts.Part008

namespace Levine.ChartWalshPrice.SignedPivot4_3652

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 4 3652 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3652 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3652


namespace Levine.ChartWalshPrice.SignedPivot4_3652

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 4 3652 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3652


namespace Levine.ChartWalshPrice.SignedPivot4_3652

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid3 : Section.Scores.paid block3 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3652


namespace Levine.ChartWalshPrice.SignedPivot4_3652

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 8 0 0

def packet4 : Section.Packet :=
  ⟨0, masks 8 0 [], 8, ![
    ⟨extendPacket4 0x11, extendPacket4 0x5541⟩,
    ⟨extendPacket4 0xe2, extendPacket4 0x6002⟩,
    ⟨extendPacket4 0x34, extendPacket4 0x7808⟩,
    ⟨extendPacket4 0xc8, extendPacket4 0x7980⟩,
    ⟨extendPacket4 0xa0, extendPacket4 0x544⟩,
    ⟨extendPacket4 0xb0, extendPacket4 0x550⟩,
    ⟨extendPacket4 0x80, extendPacket4 0x520⟩,
    ⟨extendPacket4 0xc0, extendPacket4 0x600⟩], [
    ⟨16, [
      ⟨extendPacket4 0x34, extendPacket4 0x4, extendPacket4 0x7800⟩,
      ⟨extendPacket4 0xb1, extendPacket4 0x11, extendPacket4 0x5005⟩,
      ⟨extendPacket4 0xb0, extendPacket4 0x20, extendPacket4 0x550⟩,
      ⟨extendPacket4 0x43, extendPacket4 0x23, extendPacket4 0x3003⟩,
      ⟨extendPacket4 0x1, extendPacket4 0x31, extendPacket4 0x550⟩,
      ⟨extendPacket4 0xc6, extendPacket4 0x36, extendPacket4 0x1806⟩], [
      ⟨0, 1, extendPacket4 0x20df⟩,
      ⟨0, 2, extendPacket4 0x4856⟩,
      ⟨0, 3, extendPacket4 0x968⟩,
      ⟨0, 4, extendPacket4 0x635⟩,
      ⟨0, 5, extendPacket4 0x5057⟩,
      ⟨1, 2, extendPacket4 0x2802⟩,
      ⟨1, 4, extendPacket4 0x40de⟩,
      ⟨1, 5, extendPacket4 0x6001⟩,
      ⟨2, 4, extendPacket4 0x55⟩,
      ⟨2, 5, extendPacket4 0x1801⟩,
      ⟨3, 4, extendPacket4 0x968⟩,
      ⟨4, 5, extendPacket4 0x55⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x2a, extendPacket4 0xa, extendPacket4 0x1980⟩,
      ⟨extendPacket4 0xf2, extendPacket4 0x32, extendPacket4 0x6006⟩,
      ⟨extendPacket4 0xec, extendPacket4 0x3c, extendPacket4 0x198⟩,
      ⟨extendPacket4 0xe, extendPacket4 0x3e, extendPacket4 0x2094⟩,
      ⟨extendPacket4 0x1b, extendPacket4 0x5b, extendPacket4 0x8a2⟩,
      ⟨extendPacket4 0xcd, extendPacket4 0x5d, extendPacket4 0x5028⟩], [
      ⟨0, 1, extendPacket4 0x3056⟩,
      ⟨0, 2, extendPacket4 0x38de⟩,
      ⟨0, 3, extendPacket4 0x40de⟩,
      ⟨1, 2, extendPacket4 0x6001⟩,
      ⟨1, 3, extendPacket4 0x208a⟩,
      ⟨1, 5, extendPacket4 0x40de⟩,
      ⟨1, 6, extendPacket4 0x413e⟩,
      ⟨2, 4, extendPacket4 0x1854⟩,
      ⟨2, 5, extendPacket4 0x888⟩,
      ⟨2, 6, extendPacket4 0x113c⟩,
      ⟨3, 4, extendPacket4 0x1b5⟩,
      ⟨3, 5, extendPacket4 0x968⟩,
      ⟨3, 6, extendPacket4 0x888⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x11, extendPacket4 0x1, extendPacket4 0x5500⟩,
      ⟨extendPacket4 0xc7, extendPacket4 0x7, extendPacket4 0x4803⟩,
      ⟨extendPacket4 0xc8, extendPacket4 0x8, extendPacket4 0x1980⟩,
      ⟨extendPacket4 0xf, extendPacket4 0xf, extendPacket4 0x483⟩], [
      ⟨0, 1, extendPacket4 0x16bc⟩,
      ⟨0, 2, extendPacket4 0x5782⟩,
      ⟨0, 3, extendPacket4 0x4f83⟩,
      ⟨1, 2, extendPacket4 0x1801⟩,
      ⟨1, 3, extendPacket4 0x408b⟩,
      ⟨2, 3, extendPacket4 0x19b4⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x1e, extendPacket4 0xe, extendPacket4 0x208a⟩,
      ⟨extendPacket4 0xc9, extendPacket4 0x39, extendPacket4 0x20c1⟩,
      ⟨extendPacket4 0xc2, extendPacket4 0x52, extendPacket4 0x66⟩,
      ⟨extendPacket4 0x5, extendPacket4 0x55, extendPacket4 0x2d⟩], [
      ⟨0, 1, extendPacket4 0x61b4⟩,
      ⟨0, 2, extendPacket4 0x1169⟩,
      ⟨0, 3, extendPacket4 0x57d7⟩,
      ⟨0, 4, extendPacket4 0x113c⟩,
      ⟨0, 5, extendPacket4 0x416b⟩,
      ⟨0, 6, extendPacket4 0x416b⟩,
      ⟨1, 2, extendPacket4 0x208a⟩,
      ⟨1, 3, extendPacket4 0x408b⟩,
      ⟨1, 4, extendPacket4 0x20df⟩,
      ⟨1, 5, extendPacket4 0x6001⟩,
      ⟨1, 6, extendPacket4 0x413e⟩,
      ⟨2, 3, extendPacket4 0x1089⟩,
      ⟨2, 4, extendPacket4 0x10dc⟩,
      ⟨2, 6, extendPacket4 0x93d⟩,
      ⟨3, 4, extendPacket4 0x1e0⟩,
      ⟨3, 5, extendPacket4 0x1e0⟩,
      ⟨3, 6, extendPacket4 0xf08⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x85, extendPacket4 0x15, extendPacket4 0x2805⟩,
      ⟨extendPacket4 0x1f, extendPacket4 0x3f, extendPacket4 0x4b⟩,
      ⟨extendPacket4 0x14, extendPacket4 0x54, extendPacket4 0x2828⟩,
      ⟨extendPacket4 0xa, extendPacket4 0x5a, extendPacket4 0x66⟩], [
      ⟨0, 1, extendPacket4 0x416b⟩,
      ⟨0, 2, extendPacket4 0x7088⟩,
      ⟨0, 3, extendPacket4 0x1e61⟩,
      ⟨0, 4, extendPacket4 0x113c⟩,
      ⟨0, 5, extendPacket4 0x416b⟩,
      ⟨1, 2, extendPacket4 0x408b⟩,
      ⟨1, 4, extendPacket4 0x55⟩,
      ⟨1, 5, extendPacket4 0x408b⟩,
      ⟨1, 6, extendPacket4 0x213f⟩,
      ⟨2, 3, extendPacket4 0x113c⟩,
      ⟨2, 4, extendPacket4 0x1854⟩,
      ⟨2, 5, extendPacket4 0x888⟩,
      ⟨2, 6, extendPacket4 0x93d⟩,
      ⟨3, 4, extendPacket4 0x93d⟩,
      ⟨3, 5, extendPacket4 0x968⟩,
      ⟨3, 6, extendPacket4 0x635⟩,
      ⟨4, 6, extendPacket4 0x55⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x22, extendPacket4 0x82, extendPacket4 0x6600⟩,
      ⟨extendPacket4 0xcf, extendPacket4 0x8f, extendPacket4 0x3003⟩,
      ⟨extendPacket4 0xc1, extendPacket4 0xb1, extendPacket4 0x5005⟩,
      ⟨extendPacket4 0x6, extendPacket4 0xb6, extendPacket4 0x606⟩], [
      ⟨0, 1, extendPacket4 0x31e3⟩,
      ⟨0, 2, extendPacket4 0x5057⟩,
      ⟨0, 3, extendPacket4 0x1169⟩,
      ⟨0, 4, extendPacket4 0x1b5⟩,
      ⟨0, 5, extendPacket4 0x1089⟩,
      ⟨1, 2, extendPacket4 0x6001⟩,
      ⟨1, 3, extendPacket4 0x213f⟩,
      ⟨1, 4, extendPacket4 0x40de⟩,
      ⟨1, 5, extendPacket4 0x408b⟩,
      ⟨2, 4, extendPacket4 0x1854⟩,
      ⟨2, 7, extendPacket4 0x635⟩,
      ⟨3, 4, extendPacket4 0x968⟩,
      ⟨4, 7, extendPacket4 0x660⟩,
      ⟨5, 7, extendPacket4 0x660⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x4c, extendPacket4 0x2c, extendPacket4 0x4c8⟩,
      ⟨extendPacket4 0x15, extendPacket4 0x65, extendPacket4 0x528⟩,
      ⟨extendPacket4 0x1a, extendPacket4 0x6a, extendPacket4 0x1e0⟩], [
      ⟨0, 1, extendPacket4 0x1e0⟩,
      ⟨0, 2, extendPacket4 0x10dc⟩,
      ⟨0, 3, extendPacket4 0x113c⟩,
      ⟨0, 6, extendPacket4 0x660⟩,
      ⟨1, 3, extendPacket4 0x1b5⟩,
      ⟨1, 6, extendPacket4 0x1b5⟩,
      ⟨2, 3, extendPacket4 0x1089⟩,
      ⟨2, 6, extendPacket4 0x93d⟩,
      ⟨3, 6, extendPacket4 0xebd⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0xb, extendPacket4 0x6b, extendPacket4 0x33⟩,
      ⟨extendPacket4 0xcc, extendPacket4 0x6c, extendPacket4 0x78⟩,
      ⟨extendPacket4 0x7, extendPacket4 0x87, extendPacket4 0x4b⟩], [
      ⟨0, 2, extendPacket4 0x58df⟩,
      ⟨0, 3, extendPacket4 0x5f5f⟩,
      ⟨0, 5, extendPacket4 0x5057⟩,
      ⟨0, 6, extendPacket4 0x416b⟩,
      ⟨0, 7, extendPacket4 0x5057⟩,
      ⟨1, 2, extendPacket4 0x408b⟩,
      ⟨1, 3, extendPacket4 0x413e⟩,
      ⟨1, 5, extendPacket4 0x40de⟩,
      ⟨1, 6, extendPacket4 0x413e⟩,
      ⟨1, 7, extendPacket4 0x408b⟩,
      ⟨2, 3, extendPacket4 0x113c⟩,
      ⟨2, 5, extendPacket4 0x10dc⟩,
      ⟨2, 6, extendPacket4 0x93d⟩,
      ⟨2, 7, extendPacket4 0x1089⟩,
      ⟨3, 6, extendPacket4 0xf08⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0xc3, extendPacket4 0x63, extendPacket4 0x3030⟩,
      ⟨extendPacket4 0x4, extendPacket4 0x64, extendPacket4 0x3030⟩], [
      ⟨0, 1, extendPacket4 0x7168⟩,
      ⟨0, 2, extendPacket4 0x51e2⟩,
      ⟨0, 3, extendPacket4 0x660⟩,
      ⟨0, 5, extendPacket4 0x113c⟩,
      ⟨0, 6, extendPacket4 0x113c⟩,
      ⟨1, 2, extendPacket4 0x6001⟩,
      ⟨1, 5, extendPacket4 0x55⟩,
      ⟨1, 6, extendPacket4 0x1b5⟩,
      ⟨2, 5, extendPacket4 0x1854⟩,
      ⟨2, 6, extendPacket4 0x19b4⟩,
      ⟨3, 5, extendPacket4 0x968⟩,
      ⟨3, 6, extendPacket4 0xf08⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3652
