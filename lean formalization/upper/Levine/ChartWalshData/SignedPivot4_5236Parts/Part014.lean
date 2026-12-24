import Levine.ChartWalshData.SignedPivot4_5236Parts.Part013

namespace Levine.ChartWalshPrice.SignedPivot4_5236

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet16_ok : packet16.valid 4 5236 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5236 ledger0.rates packet16 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5236

namespace Levine.ChartWalshPrice.SignedPivot4_5236

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block16 : Section.Block 4 5236 := ⟨ledger0, packet16, ⟨packet16_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5236

namespace Levine.ChartWalshPrice.SignedPivot4_5236

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid16 : Section.Scores.paid block16 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5236

namespace Levine.ChartWalshPrice.SignedPivot4_5236

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket17 := widen 8 0 0

def packet17 : Section.Packet :=
  ⟨0, masks 8 0 [0x1c], 7, ![
    ⟨extendPacket17 0x19, extendPacket17 0x2ac1⟩,
    ⟨extendPacket17 0xa2, extendPacket17 0x4102⟩,
    ⟨extendPacket17 0xf4, extendPacket17 0x4b08⟩,
    ⟨extendPacket17 0x20, extendPacket17 0x144⟩,
    ⟨extendPacket17 0x78, extendPacket17 0x6ad0⟩,
    ⟨extendPacket17 0x40, extendPacket17 0x1400⟩,
    ⟨extendPacket17 0xc0, extendPacket17 0x3220⟩], [
    ⟨16, [
      ⟨extendPacket17 0x41, extendPacket17 0x19, extendPacket17 0x55⟩,
      ⟨extendPacket17 0x16, extendPacket17 0x26, extendPacket17 0x140a⟩,
      ⟨extendPacket17 0x60, extendPacket17 0x28, extendPacket17 0x1144⟩,
      ⟨extendPacket17 0x21, extendPacket17 0x31, extendPacket17 0x4411⟩,
      ⟨extendPacket17 0x4e, extendPacket17 0x3e, extendPacket17 0x186⟩,
      ⟨extendPacket17 0xd, extendPacket17 0x4d, extendPacket17 0x408c⟩], [
      ⟨0, 1, extendPacket17 0x2a8⟩,
      ⟨0, 2, extendPacket17 0x26c⟩,
      ⟨0, 3, extendPacket17 0x91⟩,
      ⟨0, 4, extendPacket17 0xc4⟩,
      ⟨0, 5, extendPacket17 0x14b1⟩,
      ⟨0, 6, extendPacket17 0x1688⟩,
      ⟨1, 2, extendPacket17 0x432d⟩,
      ⟨1, 3, extendPacket17 0x404f⟩,
      ⟨1, 4, extendPacket17 0x404f⟩,
      ⟨1, 5, extendPacket17 0x5534⟩,
      ⟨1, 6, extendPacket17 0x4114⟩,
      ⟨2, 3, extendPacket17 0x239⟩,
      ⟨2, 4, extendPacket17 0x362⟩,
      ⟨2, 5, extendPacket17 0x152e⟩,
      ⟨2, 6, extendPacket17 0x10e⟩,
      ⟨3, 4, extendPacket17 0x91⟩,
      ⟨3, 6, extendPacket17 0x164c⟩,
      ⟨4, 5, extendPacket17 0x1475⟩,
      ⟨4, 6, extendPacket17 0x164c⟩]⟩,
    ⟨16, [
      ⟨extendPacket17 0xf4, extendPacket17 0x4, extendPacket17 0x4b00⟩,
      ⟨extendPacket17 0x4f, extendPacket17 0x7, extendPacket17 0x4b⟩,
      ⟨extendPacket17 0xf, extendPacket17 0x27, extendPacket17 0x483⟩,
      ⟨extendPacket17 0x18, extendPacket17 0x38, extendPacket17 0x780⟩,
      ⟨extendPacket17 0x14, extendPacket17 0x4c, extendPacket17 0x4848⟩], [
      ⟨0, 1, extendPacket17 0xc4⟩,
      ⟨0, 2, extendPacket17 0x21ae⟩,
      ⟨0, 3, extendPacket17 0xbea⟩,
      ⟨0, 4, extendPacket17 0x2a8⟩,
      ⟨0, 5, extendPacket17 0x1619⟩,
      ⟨0, 6, extendPacket17 0x1e00⟩,
      ⟨1, 2, extendPacket17 0x239⟩,
      ⟨1, 5, extendPacket17 0x152e⟩,
      ⟨1, 6, extendPacket17 0x570d⟩,
      ⟨2, 3, extendPacket17 0x4378⟩,
      ⟨2, 4, extendPacket17 0x362⟩,
      ⟨2, 5, extendPacket17 0x1420⟩,
      ⟨2, 6, extendPacket17 0x351f⟩,
      ⟨3, 5, extendPacket17 0x1420⟩,
      ⟨3, 6, extendPacket17 0x1619⟩,
      ⟨4, 5, extendPacket17 0x1420⟩,
      ⟨4, 6, extendPacket17 0x164c⟩]⟩,
    ⟨16, [
      ⟨extendPacket17 0x19, extendPacket17 0x1, extendPacket17 0x20c1⟩,
      ⟨extendPacket17 0xe, extendPacket17 0x1e, extendPacket17 0x186⟩,
      ⟨extendPacket17 0x17, extendPacket17 0x1f, extendPacket17 0x303⟩,
      ⟨extendPacket17 0x42, extendPacket17 0x4a, extendPacket17 0x2244⟩], [
      ⟨0, 1, extendPacket17 0x60ef⟩,
      ⟨0, 2, extendPacket17 0x3f3⟩,
      ⟨0, 3, extendPacket17 0x2031⟩,
      ⟨0, 4, extendPacket17 0x42e7⟩,
      ⟨0, 6, extendPacket17 0x2208⟩,
      ⟨2, 3, extendPacket17 0x55⟩,
      ⟨3, 4, extendPacket17 0xc4⟩,
      ⟨3, 6, extendPacket17 0x55⟩]⟩,
    ⟨16, [
      ⟨extendPacket17 0x1, extendPacket17 0x39, extendPacket17 0x1414⟩,
      ⟨extendPacket17 0x1a, extendPacket17 0x52, extendPacket17 0x1122⟩,
      ⟨extendPacket17 0x3, extendPacket17 0x53, extendPacket17 0x330⟩,
      ⟨extendPacket17 0x2, extendPacket17 0x6a, extendPacket17 0x606⟩], [
      ⟨0, 2, extendPacket17 0x362⟩,
      ⟨0, 3, extendPacket17 0x26c⟩,
      ⟨0, 4, extendPacket17 0x26c⟩,
      ⟨0, 5, extendPacket17 0x164c⟩,
      ⟨0, 6, extendPacket17 0x26c⟩,
      ⟨1, 3, extendPacket17 0x404f⟩,
      ⟨1, 4, extendPacket17 0x15b⟩,
      ⟨1, 5, extendPacket17 0x152e⟩,
      ⟨2, 3, extendPacket17 0x4223⟩,
      ⟨2, 4, extendPacket17 0x362⟩,
      ⟨2, 5, extendPacket17 0x337⟩,
      ⟨3, 4, extendPacket17 0x55⟩,
      ⟨3, 6, extendPacket17 0x164c⟩,
      ⟨4, 5, extendPacket17 0x1475⟩,
      ⟨4, 6, extendPacket17 0x1619⟩,
      ⟨5, 6, extendPacket17 0x1619⟩]⟩,
    ⟨8, [
      ⟨extendPacket17 0x56, extendPacket17 0x6, extendPacket17 0xa0a⟩,
      ⟨extendPacket17 0x1b, extendPacket17 0x6b, extendPacket17 0x8a2⟩,
      ⟨extendPacket17 0x4d, extendPacket17 0x6d, extendPacket17 0x2d⟩,
      ⟨extendPacket17 0x39, extendPacket17 0x9, extendPacket17 0x285⟩], [
      ⟨0, 1, extendPacket17 0x1ca⟩,
      ⟨0, 2, extendPacket17 0x2b1f⟩,
      ⟨0, 3, extendPacket17 0xa20⟩,
      ⟨0, 5, extendPacket17 0x8dd⟩,
      ⟨0, 6, extendPacket17 0x8dd⟩,
      ⟨1, 2, extendPacket17 0x10e⟩,
      ⟨1, 3, extendPacket17 0x15b⟩,
      ⟨1, 5, extendPacket17 0x10e⟩,
      ⟨1, 6, extendPacket17 0x337⟩,
      ⟨2, 3, extendPacket17 0x10e⟩,
      ⟨2, 5, extendPacket17 0x10e⟩,
      ⟨2, 6, extendPacket17 0x213f⟩,
      ⟨3, 5, extendPacket17 0x55⟩,
      ⟨3, 6, extendPacket17 0x55⟩]⟩,
    ⟨8, [
      ⟨extendPacket17 0xac, extendPacket17 0x1c, extendPacket17 0x2094⟩,
      ⟨extendPacket17 0xc, extendPacket17 0x74, extendPacket17 0x618⟩,
      ⟨extendPacket17 0x15, extendPacket17 0x75, extendPacket17 0x2409⟩,
      ⟨extendPacket17 0x9b, extendPacket17 0xb, extendPacket17 0x285⟩], [
      ⟨0, 1, extendPacket17 0x43e9⟩,
      ⟨0, 2, extendPacket17 0x21fb⟩,
      ⟨0, 3, extendPacket17 0x225d⟩,
      ⟨0, 4, extendPacket17 0x42e7⟩,
      ⟨0, 5, extendPacket17 0x367d⟩,
      ⟨0, 6, extendPacket17 0x3c5d⟩,
      ⟨1, 3, extendPacket17 0x55⟩,
      ⟨2, 3, extendPacket17 0x55⟩,
      ⟨2, 6, extendPacket17 0x2a11⟩,
      ⟨3, 4, extendPacket17 0x55⟩,
      ⟨4, 5, extendPacket17 0x55⟩,
      ⟨4, 6, extendPacket17 0x55⟩]⟩,
    ⟨8, [
      ⟨extendPacket17 0xd4, extendPacket17 0xc, extendPacket17 0x4848⟩,
      ⟨extendPacket17 0x6f, extendPacket17 0xf, extendPacket17 0x208a⟩,
      ⟨extendPacket17 0xda, extendPacket17 0x12, extendPacket17 0x2850⟩,
      ⟨extendPacket17 0x2e, extendPacket17 0x16, extendPacket17 0x4092⟩], [
      ⟨0, 1, extendPacket17 0xb2e⟩,
      ⟨0, 2, extendPacket17 0x2828⟩,
      ⟨0, 3, extendPacket17 0x29e2⟩,
      ⟨0, 4, extendPacket17 0x28ec⟩,
      ⟨1, 2, extendPacket17 0x239⟩,
      ⟨1, 3, extendPacket17 0x401a⟩,
      ⟨1, 4, extendPacket17 0x404f⟩,
      ⟨2, 4, extendPacket17 0x55⟩]⟩,
    ⟨8, [
      ⟨extendPacket17 0x95, extendPacket17 0x15, extendPacket17 0x909⟩,
      ⟨extendPacket17 0x37, extendPacket17 0x17, extendPacket17 0x4209⟩,
      ⟨extendPacket17 0xe2, extendPacket17 0x22, extendPacket17 0x5500⟩,
      ⟨extendPacket17 0xfb, extendPacket17 0x23, extendPacket17 0x1e00⟩], [
      ⟨0, 1, extendPacket17 0x4b61⟩,
      ⟨0, 2, extendPacket17 0xa20⟩,
      ⟨0, 4, extendPacket17 0xa20⟩,
      ⟨0, 5, extendPacket17 0x1e00⟩,
      ⟨1, 2, extendPacket17 0x432d⟩,
      ⟨1, 4, extendPacket17 0x4141⟩,
      ⟨1, 5, extendPacket17 0x4114⟩]⟩,
    ⟨8, [
      ⟨extendPacket17 0x4c, extendPacket17 0x54, extendPacket17 0x330⟩,
      ⟨extendPacket17 0x43, extendPacket17 0x73, extendPacket17 0x33⟩,
      ⟨extendPacket17 0xbb, extendPacket17 0x3, extendPacket17 0x303⟩], [
      ⟨0, 2, extendPacket17 0x2306⟩,
      ⟨0, 4, extendPacket17 0x239⟩,
      ⟨0, 5, extendPacket17 0x55⟩,
      ⟨0, 6, extendPacket17 0x239⟩,
      ⟨1, 3, extendPacket17 0x4141⟩,
      ⟨1, 4, extendPacket17 0x15b⟩,
      ⟨1, 5, extendPacket17 0x10e⟩,
      ⟨1, 6, extendPacket17 0x337⟩,
      ⟨2, 3, extendPacket17 0x4141⟩,
      ⟨2, 4, extendPacket17 0x55⟩,
      ⟨2, 5, extendPacket17 0x337⟩,
      ⟨2, 6, extendPacket17 0x2031⟩,
      ⟨4, 5, extendPacket17 0x55⟩,
      ⟨5, 6, extendPacket17 0x239⟩]⟩,
    ⟨8, [
      ⟨extendPacket17 0x76, extendPacket17 0xe, extendPacket17 0x348⟩,
      ⟨extendPacket17 0x78, extendPacket17 0x10, extendPacket17 0x2d0⟩,
      ⟨extendPacket17 0x8c, extendPacket17 0x14, extendPacket17 0x198⟩], [
      ⟨0, 2, extendPacket17 0x3a6⟩,
      ⟨0, 3, extendPacket17 0x362⟩,
      ⟨0, 4, extendPacket17 0x26c⟩,
      ⟨1, 2, extendPacket17 0x239⟩,
      ⟨1, 3, extendPacket17 0x4141⟩,
      ⟨2, 3, extendPacket17 0x401a⟩,
      ⟨2, 4, extendPacket17 0x15b⟩]⟩,
    ⟨8, [
      ⟨extendPacket17 0xb4, extendPacket17 0x24, extendPacket17 0x5500⟩,
      ⟨extendPacket17 0x79, extendPacket17 0x29, extendPacket17 0x780⟩,
      ⟨extendPacket17 0xdb, extendPacket17 0x2b, extendPacket17 0x5280⟩], [
      ⟨0, 1, extendPacket17 0x41d0⟩,
      ⟨0, 5, extendPacket17 0x1420⟩,
      ⟨1, 2, extendPacket17 0x4114⟩,
      ⟨1, 3, extendPacket17 0x4141⟩,
      ⟨1, 6, extendPacket17 0x1619⟩,
      ⟨2, 5, extendPacket17 0x1420⟩,
      ⟨3, 5, extendPacket17 0x1420⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5236

namespace Levine.ChartWalshPrice.SignedPivot4_5236

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet17_ok : packet17.valid 4 5236 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5236 ledger0.rates packet17 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5236

namespace Levine.ChartWalshPrice.SignedPivot4_5236

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block17 : Section.Block 4 5236 := ⟨ledger0, packet17, ⟨packet17_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5236

namespace Levine.ChartWalshPrice.SignedPivot4_5236

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid17 : Section.Scores.paid block17 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5236

namespace Levine.ChartWalshPrice.SignedPivot4_5236

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket18 := widen 8 0 0

def packet18 : Section.Packet :=
  ⟨0, masks 8 0 [], 8, ![
    ⟨extendPacket18 0x51, extendPacket18 0x4141⟩,
    ⟨extendPacket18 0xa2, extendPacket18 0x4102⟩,
    ⟨extendPacket18 0xf4, extendPacket18 0x4b08⟩,
    ⟨extendPacket18 0x48, extendPacket18 0x6b80⟩,
    ⟨extendPacket18 0x20, extendPacket18 0x144⟩,
    ⟨extendPacket18 0x30, extendPacket18 0x150⟩,
    ⟨extendPacket18 0x40, extendPacket18 0x1400⟩,
    ⟨extendPacket18 0xc0, extendPacket18 0x3220⟩], [
    ⟨16, [
      ⟨extendPacket18 0xf4, extendPacket18 0x4, extendPacket18 0x4b00⟩,
      ⟨extendPacket18 0x56, extendPacket18 0x6, extendPacket18 0xa0a⟩,
      ⟨extendPacket18 0x7, extendPacket18 0x7, extendPacket18 0x303⟩,
      ⟨extendPacket18 0x48, extendPacket18 0x8, extendPacket18 0x6180⟩,
      ⟨extendPacket18 0x1e, extendPacket18 0xe, extendPacket18 0x208a⟩,
      ⟨extendPacket18 0x9, extendPacket18 0x39, extendPacket18 0x285⟩,
      ⟨extendPacket18 0xe, extendPacket18 0x3e, extendPacket18 0x186⟩], [
      ⟨0, 1, extendPacket18 0x19f⟩,
      ⟨0, 2, extendPacket18 0x4141⟩,
      ⟨0, 3, extendPacket18 0x408b⟩,
      ⟨0, 4, extendPacket18 0x19f⟩,
      ⟨0, 5, extendPacket18 0x408b⟩,
      ⟨1, 2, extendPacket18 0xa20⟩,
      ⟨1, 3, extendPacket18 0x2208⟩,
      ⟨1, 4, extendPacket18 0x19f⟩,
      ⟨1, 5, extendPacket18 0x408b⟩,
      ⟨2, 3, extendPacket18 0x2208⟩,
      ⟨2, 4, extendPacket18 0x337⟩,
      ⟨2, 5, extendPacket18 0x362⟩]⟩,
    ⟨16, [
      ⟨extendPacket18 0xb3, extendPacket18 0x43, extendPacket18 0x1441⟩,
      ⟨extendPacket18 0xfc, extendPacket18 0x4c, extendPacket18 0x3480⟩,
      ⟨extendPacket18 0x13, extendPacket18 0x93, extendPacket18 0x2121⟩,
      ⟨extendPacket18 0x3, extendPacket18 0xa3, extendPacket18 0x33⟩,
      ⟨extendPacket18 0x4, extendPacket18 0xa4, extendPacket18 0x78⟩,
      ⟨extendPacket18 0x1a, extendPacket18 0xaa, extendPacket18 0x1122⟩,
      ⟨extendPacket18 0x1d, extendPacket18 0xad, extendPacket18 0x1089⟩], [
      ⟨0, 1, extendPacket18 0x19f⟩,
      ⟨0, 2, extendPacket18 0x19f⟩,
      ⟨0, 3, extendPacket18 0x2397⟩,
      ⟨0, 4, extendPacket18 0x408b⟩,
      ⟨0, 5, extendPacket18 0x40de⟩,
      ⟨0, 6, extendPacket18 0x1475⟩,
      ⟨0, 7, extendPacket18 0x16dd⟩,
      ⟨1, 3, extendPacket18 0x213f⟩,
      ⟨1, 4, extendPacket18 0x4141⟩,
      ⟨1, 5, extendPacket18 0x4114⟩,
      ⟨1, 6, extendPacket18 0x1420⟩,
      ⟨1, 7, extendPacket18 0x1420⟩,
      ⟨2, 3, extendPacket18 0x213f⟩,
      ⟨2, 4, extendPacket18 0x362⟩,
      ⟨2, 5, extendPacket18 0x337⟩,
      ⟨2, 6, extendPacket18 0x1420⟩,
      ⟨2, 7, extendPacket18 0x1420⟩,
      ⟨3, 4, extendPacket18 0x216a⟩,
      ⟨3, 5, extendPacket18 0x1ca⟩,
      ⟨3, 6, extendPacket18 0x3480⟩,
      ⟨3, 7, extendPacket18 0x20a0⟩,
      ⟨4, 7, extendPacket18 0x2a8⟩,
      ⟨5, 7, extendPacket18 0x2a8⟩]⟩,
    ⟨16, [
      ⟨extendPacket18 0xa5, extendPacket18 0x5, extendPacket18 0xa41⟩,
      ⟨extendPacket18 0x4f, extendPacket18 0xf, extendPacket18 0x4b⟩,
      ⟨extendPacket18 0x46, extendPacket18 0x36, extendPacket18 0xa0a⟩,
      ⟨extendPacket18 0x17, extendPacket18 0x37, extendPacket18 0x303⟩,
      ⟨extendPacket18 0x1, extendPacket18 0x71, extendPacket18 0x505⟩,
      ⟨extendPacket18 0x6, extendPacket18 0x76, extendPacket18 0x606⟩], [
      ⟨0, 2, extendPacket18 0xbbf⟩,
      ⟨0, 3, extendPacket18 0x55⟩,
      ⟨0, 4, extendPacket18 0x4114⟩,
      ⟨0, 6, extendPacket18 0x15bf⟩,
      ⟨0, 7, extendPacket18 0x1688⟩,
      ⟨1, 2, extendPacket18 0xa20⟩,
      ⟨1, 3, extendPacket18 0x337⟩,
      ⟨1, 4, extendPacket18 0x19f⟩,
      ⟨1, 5, extendPacket18 0x1ca⟩,
      ⟨1, 6, extendPacket18 0x15bf⟩,
      ⟨1, 7, extendPacket18 0x1688⟩,
      ⟨2, 3, extendPacket18 0x213f⟩,
      ⟨2, 4, extendPacket18 0x4afe⟩,
      ⟨2, 5, extendPacket18 0xbea⟩,
      ⟨2, 6, extendPacket18 0x1717⟩,
      ⟨2, 7, extendPacket18 0x3480⟩]⟩,
    ⟨16, [
      ⟨extendPacket18 0x19, extendPacket18 0x9, extendPacket18 0xa41⟩,
      ⟨extendPacket18 0x16, extendPacket18 0x46, extendPacket18 0xa0a⟩,
      ⟨extendPacket18 0x47, extendPacket18 0x47, extendPacket18 0x303⟩,
      ⟨extendPacket18 0xf, extendPacket18 0x4f, extendPacket18 0x4b⟩,
      ⟨extendPacket18 0x49, extendPacket18 0x79, extendPacket18 0x285⟩,
      ⟨extendPacket18 0x4e, extendPacket18 0x7e, extendPacket18 0x186⟩], [
      ⟨0, 2, extendPacket18 0xbea⟩,
      ⟨0, 3, extendPacket18 0x19f⟩,
      ⟨0, 4, extendPacket18 0x19f⟩,
      ⟨0, 5, extendPacket18 0x408b⟩,
      ⟨0, 6, extendPacket18 0x55⟩,
      ⟨1, 2, extendPacket18 0xa20⟩,
      ⟨1, 3, extendPacket18 0x2a8⟩,
      ⟨1, 4, extendPacket18 0x40de⟩,
      ⟨1, 5, extendPacket18 0x408b⟩,
      ⟨2, 3, extendPacket18 0x888⟩,
      ⟨2, 4, extendPacket18 0x4276⟩,
      ⟨2, 5, extendPacket18 0x362⟩,
      ⟨2, 6, extendPacket18 0xa20⟩]⟩,
    ⟨16, [
      ⟨extendPacket18 0xb2, extendPacket18 0x32, extendPacket18 0x4114⟩,
      ⟨extendPacket18 0xac, extendPacket18 0x3c, extendPacket18 0x2094⟩,
      ⟨extendPacket18 0x11, extendPacket18 0x41, extendPacket18 0x4141⟩,
      ⟨extendPacket18 0x1f, extendPacket18 0x7f, extendPacket18 0x4b⟩,
      ⟨extendPacket18 0x7c, extendPacket18 0x8c, extendPacket18 0x2a8⟩,
      ⟨extendPacket18 0x42, extendPacket18 0x92, extendPacket18 0x2222⟩], [
      ⟨0, 1, extendPacket18 0x408b⟩,
      ⟨0, 2, extendPacket18 0x2fd⟩,
      ⟨0, 3, extendPacket18 0x337⟩,
      ⟨0, 4, extendPacket18 0x4141⟩,
      ⟨0, 5, extendPacket18 0x4141⟩,
      ⟨0, 6, extendPacket18 0x4114⟩,
      ⟨1, 2, extendPacket18 0x19f⟩,
      ⟨1, 3, extendPacket18 0x213f⟩,
      ⟨1, 4, extendPacket18 0x55⟩,
      ⟨1, 5, extendPacket18 0x19f⟩,
      ⟨1, 6, extendPacket18 0x19f⟩,
      ⟨1, 7, extendPacket18 0x337⟩,
      ⟨2, 3, extendPacket18 0x337⟩,
      ⟨2, 4, extendPacket18 0x19f⟩,
      ⟨2, 5, extendPacket18 0x19f⟩,
      ⟨2, 6, extendPacket18 0x19f⟩,
      ⟨2, 7, extendPacket18 0x213f⟩,
      ⟨3, 4, extendPacket18 0x19f⟩,
      ⟨3, 5, extendPacket18 0x20f5⟩,
      ⟨3, 7, extendPacket18 0x20a0⟩,
      ⟨4, 7, extendPacket18 0x2a8⟩]⟩,
    ⟨16, [
      ⟨extendPacket18 0x8, extendPacket18 0x48, extendPacket18 0x3480⟩,
      ⟨extendPacket18 0x50, extendPacket18 0x70, extendPacket18 0x1414⟩,
      ⟨extendPacket18 0x2a, extendPacket18 0x8a, extendPacket18 0x8a2⟩,
      ⟨extendPacket18 0x14, extendPacket18 0x94, extendPacket18 0x2828⟩,
      ⟨extendPacket18 0xa, extendPacket18 0x9a, extendPacket18 0x66⟩,
      ⟨extendPacket18 0x4c, extendPacket18 0xac, extendPacket18 0x78⟩], [
      ⟨0, 2, extendPacket18 0x362⟩,
      ⟨0, 3, extendPacket18 0x362⟩,
      ⟨1, 2, extendPacket18 0xa20⟩,
      ⟨1, 3, extendPacket18 0x2a8⟩,
      ⟨1, 4, extendPacket18 0x40de⟩,
      ⟨2, 3, extendPacket18 0x2828⟩,
      ⟨2, 4, extendPacket18 0x49c9⟩,
      ⟨2, 5, extendPacket18 0x2fd⟩,
      ⟨3, 4, extendPacket18 0x213f⟩,
      ⟨3, 5, extendPacket18 0x55⟩,
      ⟨3, 6, extendPacket18 0x3480⟩,
      ⟨3, 7, extendPacket18 0x20a0⟩,
      ⟨4, 5, extendPacket18 0x55⟩,
      ⟨4, 6, extendPacket18 0x1475⟩,
      ⟨4, 7, extendPacket18 0x55⟩,
      ⟨5, 6, extendPacket18 0x1475⟩,
      ⟨5, 7, extendPacket18 0x2fd⟩]⟩,
    ⟨16, [
      ⟨extendPacket18 0x4a, extendPacket18 0xda, extendPacket18 0x1e0⟩,
      ⟨extendPacket18 0x1b, extendPacket18 0xdb, extendPacket18 0x483⟩,
      ⟨extendPacket18 0x1c, extendPacket18 0xdc, extendPacket18 0x528⟩,
      ⟨extendPacket18 0x43, extendPacket18 0xe3, extendPacket18 0x33⟩,
      ⟨extendPacket18 0x44, extendPacket18 0xe4, extendPacket18 0x78⟩], [
      ⟨0, 2, extendPacket18 0x362⟩,
      ⟨0, 3, extendPacket18 0x2fd⟩,
      ⟨0, 4, extendPacket18 0x4141⟩,
      ⟨0, 5, extendPacket18 0x55⟩,
      ⟨0, 6, extendPacket18 0x1420⟩,
      ⟨0, 7, extendPacket18 0x1420⟩,
      ⟨1, 3, extendPacket18 0x337⟩,
      ⟨1, 4, extendPacket18 0x1ca⟩,
      ⟨1, 5, extendPacket18 0x19f⟩,
      ⟨1, 6, extendPacket18 0x1420⟩,
      ⟨1, 7, extendPacket18 0x1688⟩,
      ⟨2, 3, extendPacket18 0x213f⟩,
      ⟨2, 4, extendPacket18 0x408b⟩,
      ⟨2, 5, extendPacket18 0x19f⟩,
      ⟨2, 6, extendPacket18 0x1420⟩,
      ⟨2, 7, extendPacket18 0x3480⟩]⟩,
    ⟨16, [
      ⟨extendPacket18 0x4b, extendPacket18 0xab, extendPacket18 0x40a1⟩,
      ⟨extendPacket18 0x3c, extendPacket18 0xcc, extendPacket18 0x2a8⟩,
      ⟨extendPacket18 0x2, extendPacket18 0xd2, extendPacket18 0x4224⟩,
      ⟨extendPacket18 0x5, extendPacket18 0xd5, extendPacket18 0x2d⟩], [
      ⟨0, 1, extendPacket18 0x55⟩,
      ⟨0, 2, extendPacket18 0x2fd⟩,
      ⟨0, 3, extendPacket18 0x43e9⟩,
      ⟨0, 4, extendPacket18 0x19f⟩,
      ⟨0, 5, extendPacket18 0x408b⟩,
      ⟨0, 6, extendPacket18 0x408b⟩,
      ⟨1, 3, extendPacket18 0x2a8⟩,
      ⟨1, 4, extendPacket18 0x55⟩,
      ⟨2, 3, extendPacket18 0x2a8⟩,
      ⟨2, 4, extendPacket18 0x43bc⟩,
      ⟨2, 5, extendPacket18 0x362⟩,
      ⟨2, 6, extendPacket18 0x337⟩,
      ⟨3, 5, extendPacket18 0x1ca⟩,
      ⟨3, 6, extendPacket18 0x19f⟩,
      ⟨5, 7, extendPacket18 0x2a8⟩,
      ⟨6, 7, extendPacket18 0x2a8⟩]⟩,
    ⟨16, [
      ⟨extendPacket18 0x51, extendPacket18 0x1, extendPacket18 0x4141⟩,
      ⟨extendPacket18 0x60, extendPacket18 0x50, extendPacket18 0x1144⟩,
      ⟨extendPacket18 0x31, extendPacket18 0x51, extendPacket18 0x5005⟩], [
      ⟨0, 2, extendPacket18 0x362⟩,
      ⟨0, 4, extendPacket18 0x55⟩,
      ⟨0, 6, extendPacket18 0x4141⟩,
      ⟨0, 7, extendPacket18 0x1688⟩,
      ⟨2, 4, extendPacket18 0x4141⟩]⟩,
    ⟨16, [
      ⟨extendPacket18 0x41, extendPacket18 0x31, extendPacket18 0x4141⟩,
      ⟨extendPacket18 0x70, extendPacket18 0x60, extendPacket18 0x550⟩,
      ⟨extendPacket18 0x21, extendPacket18 0x61, extendPacket18 0x4411⟩], [
      ⟨0, 2, extendPacket18 0x362⟩,
      ⟨0, 4, extendPacket18 0x4141⟩,
      ⟨0, 5, extendPacket18 0x4114⟩,
      ⟨0, 6, extendPacket18 0x5561⟩,
      ⟨0, 7, extendPacket18 0x1688⟩,
      ⟨1, 4, extendPacket18 0x4141⟩,
      ⟨1, 5, extendPacket18 0x4141⟩,
      ⟨2, 4, extendPacket18 0x4141⟩]⟩,
    ⟨16, [
      ⟨extendPacket18 0x18, extendPacket18 0x78, extendPacket18 0x4b00⟩,
      ⟨extendPacket18 0x4d, extendPacket18 0xdd, extendPacket18 0x4209⟩,
      ⟨extendPacket18 0x15, extendPacket18 0xe5, extendPacket18 0x909⟩], [
      ⟨0, 2, extendPacket18 0x4856⟩,
      ⟨0, 3, extendPacket18 0x337⟩,
      ⟨0, 4, extendPacket18 0x408b⟩,
      ⟨0, 5, extendPacket18 0x408b⟩,
      ⟨0, 7, extendPacket18 0x4114⟩,
      ⟨2, 3, extendPacket18 0x2828⟩,
      ⟨2, 4, extendPacket18 0x49c9⟩,
      ⟨2, 5, extendPacket18 0x2a8⟩,
      ⟨2, 7, extendPacket18 0x2a80⟩]⟩,
    ⟨16, [
      ⟨extendPacket18 0x45, extendPacket18 0x95, extendPacket18 0x2d⟩,
      ⟨extendPacket18 0xd, extendPacket18 0x9d, extendPacket18 0x2d⟩], [
      ⟨0, 3, extendPacket18 0x55⟩,
      ⟨2, 3, extendPacket18 0x2208⟩,
      ⟨2, 7, extendPacket18 0x2397⟩,
      ⟨3, 4, extendPacket18 0x55⟩,
      ⟨3, 7, extendPacket18 0x337⟩]⟩,
    ⟨8, [
      ⟨extendPacket18 0x6a, extendPacket18 0xca, extendPacket18 0x8a2⟩,
      ⟨extendPacket18 0x12, extendPacket18 0xe2, extendPacket18 0x6060⟩,
      ⟨extendPacket18 0xea, extendPacket18 0xa, extendPacket18 0x2a80⟩,
      ⟨extendPacket18 0x27, extendPacket18 0x17, extendPacket18 0x4803⟩,
      ⟨extendPacket18 0x68, extendPacket18 0x18, extendPacket18 0x8c4⟩,
      ⟨extendPacket18 0x39, extendPacket18 0x19, extendPacket18 0x285⟩], [
      ⟨0, 1, extendPacket18 0x19f⟩,
      ⟨0, 2, extendPacket18 0x4b61⟩,
      ⟨0, 3, extendPacket18 0x19f⟩,
      ⟨0, 4, extendPacket18 0x40de⟩,
      ⟨0, 5, extendPacket18 0x1ca⟩,
      ⟨0, 6, extendPacket18 0x40de⟩,
      ⟨0, 7, extendPacket18 0x40de⟩,
      ⟨1, 2, extendPacket18 0x917⟩,
      ⟨1, 3, extendPacket18 0x337⟩,
      ⟨1, 4, extendPacket18 0x408b⟩,
      ⟨1, 5, extendPacket18 0x4141⟩,
      ⟨1, 6, extendPacket18 0x19f⟩,
      ⟨1, 7, extendPacket18 0x19f⟩,
      ⟨2, 3, extendPacket18 0x917⟩,
      ⟨2, 4, extendPacket18 0x4223⟩,
      ⟨2, 5, extendPacket18 0x362⟩,
      ⟨2, 6, extendPacket18 0x917⟩,
      ⟨2, 7, extendPacket18 0x917⟩,
      ⟨3, 5, extendPacket18 0x216a⟩,
      ⟨3, 6, extendPacket18 0x20a0⟩,
      ⟨3, 7, extendPacket18 0x20a0⟩,
      ⟨5, 7, extendPacket18 0x2a8⟩]⟩,
    ⟨8, [
      ⟨extendPacket18 0xb, extendPacket18 0xeb, extendPacket18 0x4830⟩,
      ⟨extendPacket18 0xc, extendPacket18 0xec, extendPacket18 0x78⟩,
      ⟨extendPacket18 0xd4, extendPacket18 0x14, extendPacket18 0x4848⟩], [
      ⟨0, 1, extendPacket18 0x4114⟩,
      ⟨0, 2, extendPacket18 0x4856⟩,
      ⟨0, 3, extendPacket18 0x4276⟩,
      ⟨0, 4, extendPacket18 0x1ca⟩,
      ⟨0, 5, extendPacket18 0x40de⟩,
      ⟨0, 6, extendPacket18 0x40de⟩,
      ⟨0, 7, extendPacket18 0x4276⟩,
      ⟨1, 2, extendPacket18 0xa20⟩,
      ⟨1, 4, extendPacket18 0x4141⟩,
      ⟨1, 5, extendPacket18 0x55⟩,
      ⟨1, 7, extendPacket18 0x2a8⟩,
      ⟨2, 3, extendPacket18 0x2828⟩,
      ⟨2, 4, extendPacket18 0x888⟩,
      ⟨2, 5, extendPacket18 0x8dd⟩,
      ⟨2, 6, extendPacket18 0x888⟩,
      ⟨2, 7, extendPacket18 0x2828⟩]⟩,
    ⟨8, [
      ⟨extendPacket18 0xbb, extendPacket18 0xb, extendPacket18 0x303⟩,
      ⟨extendPacket18 0x85, extendPacket18 0x15, extendPacket18 0x909⟩,
      ⟨extendPacket18 0x76, extendPacket18 0x16, extendPacket18 0xa0a⟩], [
      ⟨0, 1, extendPacket18 0x19f⟩,
      ⟨0, 2, extendPacket18 0x8dd⟩,
      ⟨0, 3, extendPacket18 0x337⟩,
      ⟨0, 4, extendPacket18 0x408b⟩,
      ⟨1, 2, extendPacket18 0xbbf⟩,
      ⟨1, 3, extendPacket18 0x337⟩,
      ⟨1, 4, extendPacket18 0x408b⟩,
      ⟨2, 3, extendPacket18 0x337⟩,
      ⟨2, 4, extendPacket18 0x362⟩]⟩,
    ⟨8, [
      ⟨extendPacket18 0xca, extendPacket18 0x1a, extendPacket18 0x8c4⟩,
      ⟨extendPacket18 0xcd, extendPacket18 0x1d, extendPacket18 0x408c⟩,
      ⟨extendPacket18 0xc4, extendPacket18 0x24, extendPacket18 0x4848⟩], [
      ⟨0, 2, extendPacket18 0x1ca⟩,
      ⟨0, 3, extendPacket18 0x40de⟩,
      ⟨0, 4, extendPacket18 0x40de⟩,
      ⟨0, 5, extendPacket18 0x1ca⟩,
      ⟨1, 2, extendPacket18 0xa20⟩,
      ⟨1, 3, extendPacket18 0x2a8⟩,
      ⟨1, 4, extendPacket18 0x4114⟩,
      ⟨1, 5, extendPacket18 0x4141⟩,
      ⟨2, 3, extendPacket18 0x888⟩,
      ⟨2, 4, extendPacket18 0x499c⟩,
      ⟨2, 5, extendPacket18 0x888⟩]⟩,
    ⟨8, [
      ⟨extendPacket18 0x9b, extendPacket18 0x1b, extendPacket18 0x2805⟩,
      ⟨extendPacket18 0x9c, extendPacket18 0x1c, extendPacket18 0x210c⟩,
      ⟨extendPacket18 0x95, extendPacket18 0x25, extendPacket18 0x909⟩], [
      ⟨0, 1, extendPacket18 0x55⟩,
      ⟨0, 2, extendPacket18 0x19f⟩,
      ⟨0, 3, extendPacket18 0x213f⟩,
      ⟨0, 4, extendPacket18 0x19f⟩,
      ⟨0, 5, extendPacket18 0x408b⟩,
      ⟨1, 2, extendPacket18 0xa20⟩,
      ⟨1, 3, extendPacket18 0x2208⟩,
      ⟨1, 4, extendPacket18 0x4114⟩,
      ⟨1, 5, extendPacket18 0x4141⟩,
      ⟨2, 3, extendPacket18 0x2828⟩,
      ⟨2, 4, extendPacket18 0x499c⟩,
      ⟨2, 5, extendPacket18 0x888⟩]⟩,
    ⟨8, [
      ⟨extendPacket18 0x66, extendPacket18 0x26, extendPacket18 0x348⟩,
      ⟨extendPacket18 0x78, extendPacket18 0x28, extendPacket18 0x2d0⟩,
      ⟨extendPacket18 0x8c, extendPacket18 0x2c, extendPacket18 0x198⟩], [
      ⟨0, 2, extendPacket18 0x362⟩,
      ⟨0, 3, extendPacket18 0x362⟩,
      ⟨1, 2, extendPacket18 0x2a8⟩,
      ⟨1, 4, extendPacket18 0x4141⟩,
      ⟨2, 3, extendPacket18 0x2a8⟩,
      ⟨2, 4, extendPacket18 0x4141⟩,
      ⟨2, 5, extendPacket18 0x55⟩]⟩,
    ⟨8, [
      ⟨extendPacket18 0x37, extendPacket18 0x27, extendPacket18 0x4209⟩,
      ⟨extendPacket18 0x29, extendPacket18 0x29, extendPacket18 0x2211⟩,
      ⟨extendPacket18 0xdd, extendPacket18 0x2d, extendPacket18 0x6018⟩], [
      ⟨0, 1, extendPacket18 0x4141⟩,
      ⟨0, 2, extendPacket18 0x337⟩,
      ⟨0, 3, extendPacket18 0x4223⟩,
      ⟨1, 2, extendPacket18 0x2a8⟩,
      ⟨1, 4, extendPacket18 0x4141⟩,
      ⟨2, 3, extendPacket18 0x2208⟩,
      ⟨2, 4, extendPacket18 0x4141⟩,
      ⟨2, 5, extendPacket18 0x55⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5236

namespace Levine.ChartWalshPrice.SignedPivot4_5236

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet18_ok : packet18.valid 4 5236 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5236 ledger0.rates packet18 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5236

namespace Levine.ChartWalshPrice.SignedPivot4_5236

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block18 : Section.Block 4 5236 := ⟨ledger0, packet18, ⟨packet18_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5236
