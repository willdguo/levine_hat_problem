import Levine.ChartWalshData.SignedPivot4_4312Parts.Part011

namespace Levine.ChartWalshPrice.SignedPivot4_4312

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet12_ok : packet12.valid 4 4312 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4312 ledger0.rates packet12 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4312

namespace Levine.ChartWalshPrice.SignedPivot4_4312

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block12 : Section.Block 4 4312 := ⟨ledger0, packet12, ⟨packet12_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4312

namespace Levine.ChartWalshPrice.SignedPivot4_4312

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid12 : Section.Scores.paid block12 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4312

namespace Levine.ChartWalshPrice.SignedPivot4_4312

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket13 := widen 8 0 0

def packet13 : Section.Packet :=
  ⟨0, masks 8 0 [0x5c], 7, ![
    ⟨extendPacket13 0x39, extendPacket13 0x2b81⟩,
    ⟨extendPacket13 0xea, extendPacket13 0x3e82⟩,
    ⟨extendPacket13 0xfc, extendPacket13 0x2088⟩,
    ⟨extendPacket13 0x68, extendPacket13 0x7a84⟩,
    ⟨extendPacket13 0x20, extendPacket13 0x140⟩,
    ⟨extendPacket13 0x70, extendPacket13 0x510⟩,
    ⟨extendPacket13 0xa0, extendPacket13 0x2320⟩], [
    ⟨16, [
      ⟨extendPacket13 0x51, extendPacket13 0x9, extendPacket13 0x5005⟩,
      ⟨extendPacket13 0xf3, extendPacket13 0x13, extendPacket13 0x1441⟩,
      ⟨extendPacket13 0xf, extendPacket13 0x17, extendPacket13 0x4b⟩,
      ⟨extendPacket13 0x21, extendPacket13 0x29, extendPacket13 0x4411⟩,
      ⟨extendPacket13 0xe, extendPacket13 0x2e, extendPacket13 0x1e⟩], [
      ⟨0, 1, extendPacket13 0x412⟩,
      ⟨0, 2, extendPacket13 0x8f⟩,
      ⟨0, 3, extendPacket13 0x1fe⟩,
      ⟨0, 5, extendPacket13 0x49d⟩,
      ⟨1, 3, extendPacket13 0x1006⟩,
      ⟨1, 4, extendPacket13 0x149b⟩,
      ⟨1, 5, extendPacket13 0x412⟩,
      ⟨2, 3, extendPacket13 0x8f⟩,
      ⟨2, 4, extendPacket13 0x1fe⟩,
      ⟨2, 5, extendPacket13 0x1fe⟩,
      ⟨3, 5, extendPacket13 0x4567⟩]⟩,
    ⟨16, [
      ⟨extendPacket13 0x19, extendPacket13 0x11, extendPacket13 0x20c1⟩,
      ⟨extendPacket13 0x71, extendPacket13 0x19, extendPacket13 0x5005⟩,
      ⟨extendPacket13 0xf2, extendPacket13 0x2a, extendPacket13 0x4114⟩,
      ⟨extendPacket13 0x1, extendPacket13 0x39, extendPacket13 0x1144⟩,
      ⟨extendPacket13 0x2e, extendPacket13 0x3e, extendPacket13 0x2094⟩], [
      ⟨0, 1, extendPacket13 0x254c⟩,
      ⟨0, 2, extendPacket13 0x23f6⟩,
      ⟨0, 3, extendPacket13 0x602b⟩,
      ⟨0, 5, extendPacket13 0x254c⟩,
      ⟨1, 3, extendPacket13 0x4499⟩,
      ⟨1, 5, extendPacket13 0x1089⟩,
      ⟨2, 3, extendPacket13 0x227⟩,
      ⟨2, 5, extendPacket13 0x171⟩,
      ⟨3, 4, extendPacket13 0x4175⟩,
      ⟨3, 5, extendPacket13 0x4567⟩,
      ⟨4, 5, extendPacket13 0x171⟩]⟩,
    ⟨16, [
      ⟨extendPacket13 0x17, extendPacket13 0x3f, extendPacket13 0x4803⟩,
      ⟨extendPacket13 0x5c, extendPacket13 0x44, extendPacket13 0x2a8⟩,
      ⟨extendPacket13 0x65, extendPacket13 0x45, extendPacket13 0x2828⟩,
      ⟨extendPacket13 0x22, extendPacket13 0x4a, extendPacket13 0x6600⟩,
      ⟨extendPacket13 0x1b, extendPacket13 0x4b, extendPacket13 0x483⟩], [
      ⟨0, 1, extendPacket13 0x3e94⟩,
      ⟨0, 2, extendPacket13 0x3d9⟩,
      ⟨0, 3, extendPacket13 0x7a82⟩,
      ⟨0, 4, extendPacket13 0x807⟩,
      ⟨0, 5, extendPacket13 0x807⟩,
      ⟨0, 6, extendPacket13 0x28a7⟩,
      ⟨1, 2, extendPacket13 0x227⟩,
      ⟨1, 4, extendPacket13 0x8f⟩,
      ⟨1, 5, extendPacket13 0x8f⟩,
      ⟨1, 6, extendPacket13 0x8f⟩,
      ⟨2, 3, extendPacket13 0x4223⟩,
      ⟨2, 6, extendPacket13 0x21d1⟩,
      ⟨3, 4, extendPacket13 0x408b⟩,
      ⟨3, 5, extendPacket13 0x408b⟩,
      ⟨3, 6, extendPacket13 0x408b⟩]⟩,
    ⟨16, [
      ⟨extendPacket13 0x7c, extendPacket13 0x54, extendPacket13 0x2a8⟩,
      ⟨extendPacket13 0x2d, extendPacket13 0x5d, extendPacket13 0x1089⟩,
      ⟨extendPacket13 0x3, extendPacket13 0x63, extendPacket13 0x3030⟩,
      ⟨extendPacket13 0x2c, extendPacket13 0x64, extendPacket13 0x618⟩,
      ⟨extendPacket13 0x15, extendPacket13 0x65, extendPacket13 0x2409⟩], [
      ⟨0, 1, extendPacket13 0x33f0⟩,
      ⟨0, 2, extendPacket13 0x20a0⟩,
      ⟨0, 3, extendPacket13 0x1089⟩,
      ⟨0, 4, extendPacket13 0x8f⟩,
      ⟨0, 5, extendPacket13 0x49d⟩,
      ⟨0, 6, extendPacket13 0x2a8⟩,
      ⟨1, 2, extendPacket13 0x1221⟩,
      ⟨1, 3, extendPacket13 0x1089⟩,
      ⟨1, 4, extendPacket13 0x1089⟩,
      ⟨1, 5, extendPacket13 0x11f8⟩,
      ⟨1, 6, extendPacket13 0x2a8⟩,
      ⟨2, 3, extendPacket13 0x2a8⟩,
      ⟨2, 5, extendPacket13 0x171⟩,
      ⟨2, 6, extendPacket13 0x171⟩,
      ⟨4, 6, extendPacket13 0x227⟩,
      ⟨5, 6, extendPacket13 0x227⟩]⟩,
    ⟨16, [
      ⟨extendPacket13 0xc5, extendPacket13 0x5, extendPacket13 0x909⟩,
      ⟨extendPacket13 0x16, extendPacket13 0x6, extendPacket13 0xa0a⟩,
      ⟨extendPacket13 0x2f, extendPacket13 0x7, extendPacket13 0x483⟩,
      ⟨extendPacket13 0x18, extendPacket13 0x28, extendPacket13 0x780⟩], [
      ⟨0, 1, extendPacket13 0x807⟩,
      ⟨0, 2, extendPacket13 0x2208⟩,
      ⟨0, 3, extendPacket13 0x2a8⟩,
      ⟨0, 5, extendPacket13 0x744⟩,
      ⟨0, 6, extendPacket13 0x2208⟩,
      ⟨1, 2, extendPacket13 0x49d⟩,
      ⟨1, 5, extendPacket13 0x5ec⟩,
      ⟨1, 6, extendPacket13 0x3d9⟩,
      ⟨2, 6, extendPacket13 0x21d1⟩,
      ⟨3, 5, extendPacket13 0x563⟩]⟩,
    ⟨16, [
      ⟨extendPacket13 0xe5, extendPacket13 0x15, extendPacket13 0xa41⟩,
      ⟨extendPacket13 0xd, extendPacket13 0x4d, extendPacket13 0x4209⟩,
      ⟨extendPacket13 0x2, extendPacket13 0x5a, extendPacket13 0x6060⟩,
      ⟨extendPacket13 0x14, extendPacket13 0x5c, extendPacket13 0x2828⟩], [
      ⟨0, 1, extendPacket13 0x20a0⟩,
      ⟨0, 2, extendPacket13 0x2208⟩,
      ⟨0, 3, extendPacket13 0x4aab⟩,
      ⟨0, 4, extendPacket13 0x171⟩,
      ⟨0, 6, extendPacket13 0xb51⟩,
      ⟨1, 3, extendPacket13 0x4499⟩,
      ⟨1, 4, extendPacket13 0x171⟩,
      ⟨1, 6, extendPacket13 0x171⟩,
      ⟨2, 3, extendPacket13 0x4223⟩,
      ⟨2, 4, extendPacket13 0x1fe⟩,
      ⟨2, 6, extendPacket13 0x171⟩,
      ⟨3, 4, extendPacket13 0x41fa⟩,
      ⟨3, 5, extendPacket13 0x563⟩,
      ⟨4, 6, extendPacket13 0x356⟩]⟩,
    ⟨16, [
      ⟨extendPacket13 0x1a, extendPacket13 0x72, extendPacket13 0x10c2⟩,
      ⟨extendPacket13 0x23, extendPacket13 0x73, extendPacket13 0x1212⟩,
      ⟨extendPacket13 0xc, extendPacket13 0x74, extendPacket13 0x2d0⟩], [
      ⟨0, 1, extendPacket13 0x15ea⟩,
      ⟨0, 2, extendPacket13 0x23f6⟩,
      ⟨0, 5, extendPacket13 0x412⟩,
      ⟨0, 6, extendPacket13 0x2208⟩,
      ⟨1, 4, extendPacket13 0x171⟩,
      ⟨1, 5, extendPacket13 0x171⟩,
      ⟨1, 6, extendPacket13 0x3d9⟩,
      ⟨2, 4, extendPacket13 0x171⟩,
      ⟨2, 5, extendPacket13 0x171⟩,
      ⟨2, 6, extendPacket13 0x21d1⟩]⟩,
    ⟨8, [
      ⟨extendPacket13 0xea, extendPacket13 0x2, extendPacket13 0x3480⟩,
      ⟨extendPacket13 0x68, extendPacket13 0x8, extendPacket13 0x5280⟩,
      ⟨extendPacket13 0xbb, extendPacket13 0xb, extendPacket13 0x6600⟩], [
      ⟨0, 1, extendPacket13 0x16bc⟩,
      ⟨0, 3, extendPacket13 0x70a2⟩,
      ⟨1, 3, extendPacket13 0x5410⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4312

namespace Levine.ChartWalshPrice.SignedPivot4_4312

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet13_ok : packet13.valid 4 4312 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4312 ledger0.rates packet13 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4312

namespace Levine.ChartWalshPrice.SignedPivot4_4312

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block13 : Section.Block 4 4312 := ⟨ledger0, packet13, ⟨packet13_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4312

namespace Levine.ChartWalshPrice.SignedPivot4_4312

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid13 : Section.Scores.paid block13 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4312

namespace Levine.ChartWalshPrice.SignedPivot4_4312

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket14 := widen 8 0 0

def packet14 : Section.Packet :=
  ⟨0, masks 8 0 [0xcc], 7, ![
    ⟨extendPacket14 0x31, extendPacket14 0x5401⟩,
    ⟨extendPacket14 0xe2, extendPacket14 0x4102⟩,
    ⟨extendPacket14 0xfc, extendPacket14 0x2088⟩,
    ⟨extendPacket14 0x68, extendPacket14 0x7a84⟩,
    ⟨extendPacket14 0x20, extendPacket14 0x140⟩,
    ⟨extendPacket14 0x78, extendPacket14 0x7a90⟩,
    ⟨extendPacket14 0xa8, extendPacket14 0x5ca0⟩], [
    ⟨16, [
      ⟨extendPacket14 0xf3, extendPacket14 0x13, extendPacket14 0x1441⟩,
      ⟨extendPacket14 0xf2, extendPacket14 0x2a, extendPacket14 0x4114⟩,
      ⟨extendPacket14 0xc0, extendPacket14 0x48, extendPacket14 0x2424⟩,
      ⟨extendPacket14 0x2, extendPacket14 0x5a, extendPacket14 0x6006⟩,
      ⟨extendPacket14 0x1c, extendPacket14 0x5c, extendPacket14 0x1e0⟩,
      ⟨extendPacket14 0x2d, extendPacket14 0x5d, extendPacket14 0x10a4⟩,
      ⟨extendPacket14 0x23, extendPacket14 0x73, extendPacket14 0x33⟩], [
      ⟨0, 1, extendPacket14 0x1556⟩,
      ⟨0, 3, extendPacket14 0x1414⟩,
      ⟨0, 4, extendPacket14 0x1556⟩,
      ⟨0, 5, extendPacket14 0x4037⟩,
      ⟨0, 6, extendPacket14 0x549f⟩,
      ⟨1, 2, extendPacket14 0x20a0⟩,
      ⟨1, 3, extendPacket14 0x142⟩,
      ⟨1, 4, extendPacket14 0x4175⟩,
      ⟨1, 5, extendPacket14 0x142⟩,
      ⟨1, 6, extendPacket14 0xbc⟩,
      ⟨2, 3, extendPacket14 0x1035⟩,
      ⟨2, 4, extendPacket14 0x21e2⟩,
      ⟨3, 4, extendPacket14 0x11cb⟩,
      ⟨3, 5, extendPacket14 0xbc⟩,
      ⟨3, 6, extendPacket14 0xbc⟩,
      ⟨4, 5, extendPacket14 0xbc⟩,
      ⟨4, 6, extendPacket14 0x1fe⟩,
      ⟨5, 6, extendPacket14 0xbc⟩]⟩,
    ⟨16, [
      ⟨extendPacket14 0x1e, extendPacket14 0x6, extendPacket14 0x6180⟩,
      ⟨extendPacket14 0x2f, extendPacket14 0x7, extendPacket14 0x3003⟩,
      ⟨extendPacket14 0x21, extendPacket14 0x29, extendPacket14 0x5005⟩,
      ⟨extendPacket14 0xe, extendPacket14 0x2e, extendPacket14 0x186⟩], [
      ⟨0, 1, extendPacket14 0x4037⟩,
      ⟨0, 2, extendPacket14 0x6097⟩,
      ⟨0, 3, extendPacket14 0x4037⟩,
      ⟨0, 5, extendPacket14 0x408b⟩,
      ⟨1, 3, extendPacket14 0x1177⟩,
      ⟨1, 5, extendPacket14 0x142⟩,
      ⟨2, 3, extendPacket14 0x1035⟩,
      ⟨3, 5, extendPacket14 0x1089⟩]⟩,
    ⟨16, [
      ⟨extendPacket14 0x11, extendPacket14 0x11, extendPacket14 0x5500⟩,
      ⟨extendPacket14 0xf, extendPacket14 0x17, extendPacket14 0x3003⟩,
      ⟨extendPacket14 0x1, extendPacket14 0x39, extendPacket14 0x505⟩,
      ⟨extendPacket14 0x2e, extendPacket14 0x3e, extendPacket14 0x6006⟩], [
      ⟨0, 1, extendPacket14 0x4037⟩,
      ⟨0, 2, extendPacket14 0x6097⟩,
      ⟨0, 3, extendPacket14 0x549f⟩,
      ⟨0, 5, extendPacket14 0x5423⟩,
      ⟨1, 3, extendPacket14 0x1177⟩,
      ⟨1, 5, extendPacket14 0x142⟩,
      ⟨2, 3, extendPacket14 0x3095⟩,
      ⟨2, 5, extendPacket14 0x20a0⟩,
      ⟨3, 5, extendPacket14 0x1089⟩]⟩,
    ⟨16, [
      ⟨extendPacket14 0xec, extendPacket14 0x2c, extendPacket14 0x2094⟩,
      ⟨extendPacket14 0x22, extendPacket14 0x4a, extendPacket14 0x6006⟩,
      ⟨extendPacket14 0xd, extendPacket14 0x4d, extendPacket14 0x40a1⟩,
      ⟨extendPacket14 0x3, extendPacket14 0x63, extendPacket14 0x33⟩], [
      ⟨0, 1, extendPacket14 0x4037⟩,
      ⟨0, 2, extendPacket14 0x4037⟩,
      ⟨0, 3, extendPacket14 0x408b⟩,
      ⟨0, 5, extendPacket14 0x4037⟩,
      ⟨1, 2, extendPacket14 0x20a0⟩,
      ⟨1, 3, extendPacket14 0x4037⟩,
      ⟨1, 5, extendPacket14 0x4037⟩,
      ⟨1, 6, extendPacket14 0xbc⟩,
      ⟨2, 3, extendPacket14 0x214⟩,
      ⟨2, 5, extendPacket14 0x22b4⟩,
      ⟨2, 6, extendPacket14 0x20a0⟩,
      ⟨3, 5, extendPacket14 0xbc⟩,
      ⟨3, 6, extendPacket14 0xbc⟩,
      ⟨5, 6, extendPacket14 0xbc⟩]⟩,
    ⟨16, [
      ⟨extendPacket14 0x1f, extendPacket14 0x3f, extendPacket14 0x3003⟩,
      ⟨extendPacket14 0x13, extendPacket14 0x4b, extendPacket14 0x3003⟩], [
      ⟨0, 2, extendPacket14 0x5423⟩,
      ⟨0, 4, extendPacket14 0x4037⟩,
      ⟨0, 5, extendPacket14 0x408b⟩,
      ⟨0, 6, extendPacket14 0x408b⟩,
      ⟨1, 2, extendPacket14 0x4037⟩,
      ⟨1, 4, extendPacket14 0x4037⟩,
      ⟨1, 5, extendPacket14 0x408b⟩,
      ⟨1, 6, extendPacket14 0x408b⟩,
      ⟨2, 4, extendPacket14 0x20a0⟩,
      ⟨2, 5, extendPacket14 0x20a0⟩,
      ⟨2, 6, extendPacket14 0x2481⟩,
      ⟨3, 4, extendPacket14 0x1089⟩,
      ⟨3, 5, extendPacket14 0x1089⟩,
      ⟨3, 6, extendPacket14 0x1089⟩]⟩,
    ⟨8, [
      ⟨extendPacket14 0x1d, extendPacket14 0x65, extendPacket14 0x40a1⟩,
      ⟨extendPacket14 0x12, extendPacket14 0x72, extendPacket14 0x4242⟩,
      ⟨extendPacket14 0xc, extendPacket14 0x74, extendPacket14 0x1e0⟩,
      ⟨extendPacket14 0x94, extendPacket14 0xc, extendPacket14 0x120c⟩,
      ⟨extendPacket14 0x76, extendPacket14 0xe, extendPacket14 0x1806⟩,
      ⟨extendPacket14 0x47, extendPacket14 0xf, extendPacket14 0x909⟩], [
      ⟨0, 1, extendPacket14 0x4175⟩,
      ⟨0, 2, extendPacket14 0x50be⟩,
      ⟨0, 3, extendPacket14 0xca9⟩,
      ⟨0, 4, extendPacket14 0x5002⟩,
      ⟨0, 5, extendPacket14 0x1089⟩,
      ⟨0, 6, extendPacket14 0x1035⟩,
      ⟨1, 2, extendPacket14 0x1fe⟩,
      ⟨1, 3, extendPacket14 0x13df⟩,
      ⟨1, 4, extendPacket14 0x142⟩,
      ⟨1, 5, extendPacket14 0x142⟩,
      ⟨1, 6, extendPacket14 0x142⟩,
      ⟨2, 3, extendPacket14 0x1221⟩,
      ⟨2, 4, extendPacket14 0x142⟩,
      ⟨3, 4, extendPacket14 0x1221⟩,
      ⟨3, 5, extendPacket14 0x1221⟩,
      ⟨3, 6, extendPacket14 0x1600⟩,
      ⟨4, 6, extendPacket14 0xbc⟩]⟩,
    ⟨8, [
      ⟨extendPacket14 0x65, extendPacket14 0x45, extendPacket14 0x2828⟩,
      ⟨extendPacket14 0x2c, extendPacket14 0x64, extendPacket14 0x2a8⟩,
      ⟨extendPacket14 0x68, extendPacket14 0x8, extendPacket14 0x2a80⟩], [
      ⟨0, 2, extendPacket14 0x3408⟩,
      ⟨0, 3, extendPacket14 0x888⟩,
      ⟨0, 6, extendPacket14 0xbc⟩,
      ⟨2, 3, extendPacket14 0x38a1⟩,
      ⟨2, 5, extendPacket14 0x2a8⟩,
      ⟨2, 6, extendPacket14 0x2481⟩,
      ⟨3, 5, extendPacket14 0x2a8⟩,
      ⟨3, 6, extendPacket14 0x888⟩,
      ⟨5, 6, extendPacket14 0x2a8⟩]⟩,
    ⟨8, [
      ⟨extendPacket14 0xcd, extendPacket14 0x5, extendPacket14 0x2409⟩,
      ⟨extendPacket14 0x59, extendPacket14 0x9, extendPacket14 0x2805⟩,
      ⟨extendPacket14 0xa5, extendPacket14 0xd, extendPacket14 0xc0c⟩], [
      ⟨0, 2, extendPacket14 0x1035⟩,
      ⟨0, 3, extendPacket14 0x421⟩,
      ⟨2, 3, extendPacket14 0x381d⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4312

namespace Levine.ChartWalshPrice.SignedPivot4_4312

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet14_ok : packet14.valid 4 4312 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4312 ledger0.rates packet14 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4312

namespace Levine.ChartWalshPrice.SignedPivot4_4312

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block14 : Section.Block 4 4312 := ⟨ledger0, packet14, ⟨packet14_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4312
