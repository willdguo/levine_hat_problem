import Levine.ChartWalshData.SignedPivot3_1292Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot3_1292

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 7 0 0

def packet4 : Section.Packet :=
  ⟨0, masks 7 0 [], 7, ![
    ⟨extendPacket4 0x11, extendPacket4 0x5501⟩,
    ⟨extendPacket4 0x72, extendPacket4 0x5702⟩,
    ⟨extendPacket4 0x34, extendPacket4 0x7908⟩,
    ⟨extendPacket4 0x8, extendPacket4 0x7f80⟩,
    ⟨extendPacket4 0x20, extendPacket4 0x124⟩,
    ⟨extendPacket4 0x60, extendPacket4 0x3130⟩,
    ⟨extendPacket4 0x50, extendPacket4 0x3040⟩], [
    ⟨16, [
      ⟨extendPacket4 0x25, extendPacket4 0x5, extendPacket4 0x2409⟩,
      ⟨extendPacket4 0x60, extendPacket4 0x20, extendPacket4 0x3030⟩,
      ⟨extendPacket4 0xb, extendPacket4 0x2b, extendPacket4 0xc21⟩,
      ⟨extendPacket4 0x6, extendPacket4 0x36, extendPacket4 0x1818⟩], [
      ⟨0, 1, extendPacket4 0x1745⟩,
      ⟨0, 2, extendPacket4 0x388b⟩,
      ⟨0, 3, extendPacket4 0x601⟩,
      ⟨0, 4, extendPacket4 0x528⟩,
      ⟨0, 5, extendPacket4 0x483⟩,
      ⟨1, 2, extendPacket4 0x51c⟩,
      ⟨1, 4, extendPacket4 0x601⟩,
      ⟨1, 5, extendPacket4 0x34⟩,
      ⟨2, 3, extendPacket4 0x917⟩,
      ⟨2, 4, extendPacket4 0x888⟩,
      ⟨2, 5, extendPacket4 0x20d8⟩,
      ⟨3, 4, extendPacket4 0x329⟩,
      ⟨4, 5, extendPacket4 0x10db⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x19, extendPacket4 0x9, extendPacket4 0x2a80⟩,
      ⟨extendPacket4 0xe, extendPacket4 0x3e, extendPacket4 0x6180⟩,
      ⟨extendPacket4 0x64, extendPacket4 0x44, extendPacket4 0x4848⟩,
      ⟨extendPacket4 0x7, extendPacket4 0x47, extendPacket4 0x348⟩], [
      ⟨0, 1, extendPacket4 0x5050⟩,
      ⟨0, 2, extendPacket4 0x51c⟩,
      ⟨0, 3, extendPacket4 0x499c⟩,
      ⟨0, 4, extendPacket4 0x5050⟩,
      ⟨0, 5, extendPacket4 0x61cc⟩,
      ⟨0, 6, extendPacket4 0x5050⟩,
      ⟨1, 2, extendPacket4 0x2d4c⟩,
      ⟨1, 3, extendPacket4 0xb95⟩,
      ⟨1, 6, extendPacket4 0x1259⟩,
      ⟨2, 3, extendPacket4 0xb95⟩,
      ⟨2, 4, extendPacket4 0x3003⟩,
      ⟨2, 5, extendPacket4 0x2147⟩,
      ⟨2, 6, extendPacket4 0x917⟩,
      ⟨3, 4, extendPacket4 0x1ab⟩,
      ⟨3, 5, extendPacket4 0x1ab⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x8, extendPacket4 0x8, extendPacket4 0x780⟩,
      ⟨extendPacket4 0x5f, extendPacket4 0xf, extendPacket4 0x483⟩,
      ⟨extendPacket4 0x3, extendPacket4 0x23, extendPacket4 0x303⟩], [
      ⟨0, 1, extendPacket4 0x51c⟩,
      ⟨0, 2, extendPacket4 0x2cd3⟩,
      ⟨0, 3, extendPacket4 0xb95⟩,
      ⟨0, 5, extendPacket4 0x2147⟩,
      ⟨1, 2, extendPacket4 0x282⟩,
      ⟨1, 3, extendPacket4 0x282⟩,
      ⟨1, 5, extendPacket4 0x282⟩,
      ⟨2, 3, extendPacket4 0x282⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x2a, extendPacket4 0x4a, extendPacket4 0x10c2⟩,
      ⟨extendPacket4 0xf, extendPacket4 0x4f, extendPacket4 0x3480⟩,
      ⟨extendPacket4 0x2, extendPacket4 0x52, extendPacket4 0x2442⟩], [
      ⟨0, 2, extendPacket4 0x1cd0⟩,
      ⟨0, 3, extendPacket4 0x1cd0⟩,
      ⟨0, 6, extendPacket4 0x319c⟩,
      ⟨1, 2, extendPacket4 0xb95⟩,
      ⟨1, 3, extendPacket4 0x917⟩,
      ⟨1, 4, extendPacket4 0x483⟩,
      ⟨2, 3, extendPacket4 0x23c5⟩,
      ⟨2, 4, extendPacket4 0x3003⟩,
      ⟨3, 6, extendPacket4 0x1144⟩,
      ⟨4, 6, extendPacket4 0x10db⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x5, extendPacket4 0x15, extendPacket4 0x2d⟩,
      ⟨extendPacket4 0xd, extendPacket4 0x1d, extendPacket4 0x2d⟩], [
      ⟨0, 2, extendPacket4 0xd94⟩,
      ⟨0, 3, extendPacket4 0x917⟩,
      ⟨1, 2, extendPacket4 0x601⟩,
      ⟨2, 3, extendPacket4 0x31d⟩,
      ⟨3, 4, extendPacket4 0x34⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x1, extendPacket4 0x71, extendPacket4 0x55⟩,
      ⟨extendPacket4 0x9, extendPacket4 0x79, extendPacket4 0x55⟩], [
      ⟨0, 2, extendPacket4 0x2850⟩,
      ⟨0, 3, extendPacket4 0x1853⟩,
      ⟨0, 6, extendPacket4 0x319c⟩,
      ⟨3, 4, extendPacket4 0x34⟩,
      ⟨3, 5, extendPacket4 0x34⟩,
      ⟨3, 6, extendPacket4 0x1144⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x37, extendPacket4 0x27, extendPacket4 0x4803⟩,
      ⟨extendPacket4 0x1a, extendPacket4 0x2a, extendPacket4 0x1980⟩,
      ⟨extendPacket4 0x2e, extendPacket4 0x2e, extendPacket4 0x4092⟩,
      ⟨extendPacket4 0x3f, extendPacket4 0x2f, extendPacket4 0x3003⟩,
      ⟨extendPacket4 0x23, extendPacket4 0x33, extendPacket4 0x2211⟩,
      ⟨extendPacket4 0x17, extendPacket4 0x37, extendPacket4 0x303⟩], [
      ⟨0, 1, extendPacket4 0x282⟩,
      ⟨0, 2, extendPacket4 0x1853⟩,
      ⟨0, 3, extendPacket4 0x4209⟩,
      ⟨0, 4, extendPacket4 0x1170⟩,
      ⟨0, 5, extendPacket4 0x34⟩,
      ⟨1, 4, extendPacket4 0x282⟩,
      ⟨2, 3, extendPacket4 0x2ad2⟩,
      ⟨2, 4, extendPacket4 0x2173⟩,
      ⟨2, 5, extendPacket4 0x34⟩,
      ⟨3, 4, extendPacket4 0x329⟩,
      ⟨3, 5, extendPacket4 0x34⟩,
      ⟨4, 5, extendPacket4 0x10db⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x11, extendPacket4 0x1, extendPacket4 0x5500⟩,
      ⟨extendPacket4 0x54, extendPacket4 0x24, extendPacket4 0x4830⟩,
      ⟨extendPacket4 0xa, extendPacket4 0x5a, extendPacket4 0x1122⟩,
      ⟨extendPacket4 0xc, extendPacket4 0x6c, extendPacket4 0x618⟩,
      ⟨extendPacket4 0x46, extendPacket4 0x6, extendPacket4 0xa0a⟩], [
      ⟨0, 1, extendPacket4 0x1144⟩,
      ⟨0, 2, extendPacket4 0x4114⟩,
      ⟨0, 3, extendPacket4 0x1458⟩,
      ⟨0, 4, extendPacket4 0x528⟩,
      ⟨0, 5, extendPacket4 0x64e4⟩,
      ⟨0, 6, extendPacket4 0x3480⟩,
      ⟨1, 2, extendPacket4 0x79e⟩,
      ⟨1, 3, extendPacket4 0xa0a⟩,
      ⟨1, 4, extendPacket4 0x483⟩,
      ⟨1, 5, extendPacket4 0x329⟩,
      ⟨1, 6, extendPacket4 0x282⟩,
      ⟨2, 3, extendPacket4 0x31d⟩,
      ⟨2, 4, extendPacket4 0x1170⟩,
      ⟨2, 5, extendPacket4 0x888⟩,
      ⟨2, 6, extendPacket4 0x19f⟩,
      ⟨3, 5, extendPacket4 0x34⟩,
      ⟨4, 5, extendPacket4 0x1ab⟩,
      ⟨5, 6, extendPacket4 0x34⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x72, extendPacket4 0x2, extendPacket4 0x5500⟩,
      ⟨extendPacket4 0x4e, extendPacket4 0xe, extendPacket4 0x410a⟩,
      ⟨extendPacket4 0x31, extendPacket4 0x11, extendPacket4 0x5005⟩,
      ⟨extendPacket4 0x52, extendPacket4 0x12, extendPacket4 0x606⟩,
      ⟨extendPacket4 0x77, extendPacket4 0x17, extendPacket4 0x4209⟩], [
      ⟨0, 1, extendPacket4 0x534d⟩,
      ⟨0, 2, extendPacket4 0x19f⟩,
      ⟨0, 3, extendPacket4 0x4114⟩,
      ⟨0, 4, extendPacket4 0x51c⟩,
      ⟨1, 2, extendPacket4 0x917⟩,
      ⟨1, 3, extendPacket4 0x917⟩,
      ⟨1, 4, extendPacket4 0x19f⟩,
      ⟨2, 3, extendPacket4 0x31d⟩,
      ⟨2, 4, extendPacket4 0x10db⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x4, extendPacket4 0x64, extendPacket4 0x5028⟩,
      ⟨extendPacket4 0x66, extendPacket4 0x16, extendPacket4 0xc0c⟩,
      ⟨extendPacket4 0x1c, extendPacket4 0x1c, extendPacket4 0x2a8⟩,
      ⟨extendPacket4 0x6e, extendPacket4 0x1e, extendPacket4 0x408c⟩,
      ⟨extendPacket4 0x26, extendPacket4 0x26, extendPacket4 0x1e00⟩], [
      ⟨0, 1, extendPacket4 0x5050⟩,
      ⟨0, 2, extendPacket4 0x25c4⟩,
      ⟨0, 3, extendPacket4 0x4114⟩,
      ⟨0, 4, extendPacket4 0x4408⟩,
      ⟨0, 5, extendPacket4 0x4408⟩,
      ⟨0, 6, extendPacket4 0x7088⟩,
      ⟨1, 2, extendPacket4 0xd94⟩,
      ⟨1, 3, extendPacket4 0xb95⟩,
      ⟨1, 4, extendPacket4 0x329⟩,
      ⟨1, 5, extendPacket4 0x329⟩,
      ⟨2, 4, extendPacket4 0x888⟩,
      ⟨2, 5, extendPacket4 0x888⟩,
      ⟨2, 6, extendPacket4 0x19f⟩,
      ⟨3, 4, extendPacket4 0x34⟩,
      ⟨4, 5, extendPacket4 0x1ab⟩,
      ⟨4, 6, extendPacket4 0x1ab⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x34, extendPacket4 0x4, extendPacket4 0x7800⟩,
      ⟨extendPacket4 0x14, extendPacket4 0x14, extendPacket4 0x2828⟩,
      ⟨extendPacket4 0x7f, extendPacket4 0x1f, extendPacket4 0x528⟩,
      ⟨extendPacket4 0x71, extendPacket4 0x21, extendPacket4 0x4411⟩,
      ⟨extendPacket4 0x79, extendPacket4 0x29, extendPacket4 0x1111⟩], [
      ⟨0, 1, extendPacket4 0x51c⟩,
      ⟨0, 2, extendPacket4 0x7d1c⟩,
      ⟨0, 3, extendPacket4 0x1d4f⟩,
      ⟨0, 5, extendPacket4 0x75a0⟩,
      ⟨1, 2, extendPacket4 0x31d⟩,
      ⟨1, 4, extendPacket4 0x528⟩,
      ⟨2, 3, extendPacket4 0x31d⟩,
      ⟨2, 4, extendPacket4 0x2850⟩,
      ⟨3, 5, extendPacket4 0x34⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x43, extendPacket4 0x13, extendPacket4 0x303⟩,
      ⟨extendPacket4 0x28, extendPacket4 0x18, extendPacket4 0x2a80⟩,
      ⟨extendPacket4 0x39, extendPacket4 0x19, extendPacket4 0x2805⟩,
      ⟨extendPacket4 0x5a, extendPacket4 0x1a, extendPacket4 0x186⟩], [
      ⟨0, 1, extendPacket4 0x19f⟩,
      ⟨0, 2, extendPacket4 0x2850⟩,
      ⟨0, 3, extendPacket4 0x31d⟩,
      ⟨0, 4, extendPacket4 0x51c⟩,
      ⟨1, 3, extendPacket4 0x282⟩,
      ⟨1, 4, extendPacket4 0x51c⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x45, extendPacket4 0x25, extendPacket4 0xc21⟩,
      ⟨extendPacket4 0x68, extendPacket4 0x28, extendPacket4 0x4830⟩,
      ⟨extendPacket4 0x5c, extendPacket4 0x2c, extendPacket4 0x618⟩,
      ⟨extendPacket4 0x4d, extendPacket4 0x2d, extendPacket4 0x4209⟩], [
      ⟨0, 2, extendPacket4 0x499c⟩,
      ⟨0, 3, extendPacket4 0x601⟩,
      ⟨0, 4, extendPacket4 0x528⟩,
      ⟨1, 4, extendPacket4 0x601⟩,
      ⟨2, 3, extendPacket4 0x917⟩,
      ⟨2, 5, extendPacket4 0x34⟩,
      ⟨3, 4, extendPacket4 0x329⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x57, extendPacket4 0x7, extendPacket4 0x909⟩,
      ⟨extendPacket4 0x6b, extendPacket4 0xb, extendPacket4 0x1980⟩,
      ⟨extendPacket4 0x2d, extendPacket4 0xd, extendPacket4 0x1089⟩], [
      ⟨0, 1, extendPacket4 0x1259⟩,
      ⟨0, 2, extendPacket4 0x1144⟩,
      ⟨0, 3, extendPacket4 0x31d⟩,
      ⟨1, 2, extendPacket4 0x888⟩,
      ⟨1, 3, extendPacket4 0x888⟩,
      ⟨2, 3, extendPacket4 0x888⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x51, extendPacket4 0x31, extendPacket4 0x505⟩,
      ⟨extendPacket4 0x48, extendPacket4 0x38, extendPacket4 0x780⟩,
      ⟨extendPacket4 0x59, extendPacket4 0x39, extendPacket4 0x285⟩], [
      ⟨0, 2, extendPacket4 0x2850⟩,
      ⟨0, 3, extendPacket4 0xe89⟩,
      ⟨0, 4, extendPacket4 0x528⟩,
      ⟨0, 5, extendPacket4 0x20ec⟩,
      ⟨1, 4, extendPacket4 0x601⟩,
      ⟨3, 4, extendPacket4 0x31d⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x4b, extendPacket4 0x1b, extendPacket4 0x4422⟩,
      ⟨extendPacket4 0x12, extendPacket4 0x22, extendPacket4 0x4422⟩], [
      ⟨0, 1, extendPacket4 0x282⟩,
      ⟨0, 2, extendPacket4 0xd94⟩,
      ⟨0, 3, extendPacket4 0x4e02⟩,
      ⟨0, 4, extendPacket4 0x4120⟩,
      ⟨0, 5, extendPacket4 0x4408⟩,
      ⟨1, 2, extendPacket4 0xd94⟩,
      ⟨1, 3, extendPacket4 0x917⟩,
      ⟨1, 4, extendPacket4 0x7aa⟩,
      ⟨1, 5, extendPacket4 0x1ab⟩,
      ⟨3, 4, extendPacket4 0x329⟩,
      ⟨4, 5, extendPacket4 0x1ab⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1292


namespace Levine.ChartWalshPrice.SignedPivot3_1292

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 3 1292 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 1292 ledger0.rates packet4 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1292


namespace Levine.ChartWalshPrice.SignedPivot3_1292

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block4 : Section.Block 3 1292 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1292


namespace Levine.ChartWalshPrice.SignedPivot3_1292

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

end Levine.ChartWalshPrice.SignedPivot3_1292
