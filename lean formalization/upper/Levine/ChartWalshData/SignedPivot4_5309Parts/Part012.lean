import Levine.ChartWalshData.SignedPivot4_5309Parts.Part011

namespace Levine.ChartWalshPrice.SignedPivot4_5309

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet12_ok : packet12.valid 4 5309 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5309 ledger0.rates packet12 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5309

namespace Levine.ChartWalshPrice.SignedPivot4_5309

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block12 : Section.Block 4 5309 := ⟨ledger0, packet12, ⟨packet12_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5309

namespace Levine.ChartWalshPrice.SignedPivot4_5309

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

end Levine.ChartWalshPrice.SignedPivot4_5309

namespace Levine.ChartWalshPrice.SignedPivot4_5309

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket13 := widen 8 0 0

def packet13 : Section.Packet :=
  ⟨0, masks 8 0 [0x79], 7, ![
    ⟨extendPacket13 0x82, extendPacket13 0x2422⟩,
    ⟨extendPacket13 0xd4, extendPacket13 0x2c28⟩,
    ⟨extendPacket13 0xf1, extendPacket13 0x41⟩,
    ⟨extendPacket13 0x80, extendPacket13 0x4244⟩,
    ⟨extendPacket13 0xd0, extendPacket13 0x5450⟩,
    ⟨extendPacket13 0xa8, extendPacket13 0x3c80⟩,
    ⟨extendPacket13 0xe0, extendPacket13 0x5500⟩], [
    ⟨16, [
      ⟨extendPacket13 0xa7, extendPacket13 0x7, extendPacket13 0x4b⟩,
      ⟨extendPacket13 0x2, extendPacket13 0x9, extendPacket13 0x66⟩,
      ⟨extendPacket13 0xd0, extendPacket13 0x10, extendPacket13 0x5050⟩,
      ⟨extendPacket13 0x4, extendPacket13 0x12, extendPacket13 0x78⟩,
      ⟨extendPacket13 0x21, extendPacket13 0x14, extendPacket13 0x4411⟩,
      ⟨extendPacket13 0x50, extendPacket13 0x18, extendPacket13 0x1414⟩], [
      ⟨0, 1, extendPacket13 0x2a⟩,
      ⟨0, 2, extendPacket13 0x7f⟩,
      ⟨0, 3, extendPacket13 0x7f⟩,
      ⟨1, 2, extendPacket13 0x7f⟩,
      ⟨1, 4, extendPacket13 0x7f⟩,
      ⟨2, 4, extendPacket13 0x44db⟩,
      ⟨3, 4, extendPacket13 0x145f⟩]⟩,
    ⟨16, [
      ⟨extendPacket13 0xd4, extendPacket13 0x2, extendPacket13 0x2828⟩,
      ⟨extendPacket13 0xf3, extendPacket13 0xd, extendPacket13 0x6600⟩,
      ⟨extendPacket13 0xf5, extendPacket13 0x16, extendPacket13 0x7800⟩,
      ⟨extendPacket13 0x6, extendPacket13 0x1b, extendPacket13 0xa0a⟩,
      ⟨extendPacket13 0xa8, extendPacket13 0x20, extendPacket13 0x3480⟩,
      ⟨extendPacket13 0x2a, extendPacket13 0x21, extendPacket13 0x8a2⟩], [
      ⟨0, 1, extendPacket13 0x2a⟩,
      ⟨0, 2, extendPacket13 0x5b0⟩,
      ⟨0, 3, extendPacket13 0x61cb⟩,
      ⟨0, 4, extendPacket13 0x314f⟩,
      ⟨0, 5, extendPacket13 0x34aa⟩,
      ⟨1, 2, extendPacket13 0x8a2⟩,
      ⟨1, 3, extendPacket13 0x4b98⟩,
      ⟨1, 4, extendPacket13 0x140a⟩,
      ⟨1, 5, extendPacket13 0xd12⟩,
      ⟨2, 3, extendPacket13 0x4310⟩,
      ⟨2, 4, extendPacket13 0x5084⟩,
      ⟨3, 4, extendPacket13 0x468a⟩,
      ⟨4, 5, extendPacket13 0x140a⟩]⟩,
    ⟨16, [
      ⟨extendPacket13 0xf7, extendPacket13 0x1f, extendPacket13 0x140a⟩,
      ⟨extendPacket13 0xfc, extendPacket13 0x2a, extendPacket13 0x408c⟩,
      ⟨extendPacket13 0xd, extendPacket13 0x2e, extendPacket13 0x2d⟩,
      ⟨extendPacket13 0xfa, extendPacket13 0x31, extendPacket13 0x8a2⟩,
      ⟨extendPacket13 0xe0, extendPacket13 0x40, extendPacket13 0x5500⟩,
      ⟨extendPacket13 0x15, extendPacket13 0x56, extendPacket13 0x909⟩], [
      ⟨0, 1, extendPacket13 0x2a⟩,
      ⟨0, 2, extendPacket13 0x2a⟩,
      ⟨0, 3, extendPacket13 0x59a⟩,
      ⟨0, 5, extendPacket13 0x8a2⟩,
      ⟨0, 6, extendPacket13 0x1420⟩,
      ⟨1, 2, extendPacket13 0x888⟩,
      ⟨1, 3, extendPacket13 0x416b⟩,
      ⟨1, 4, extendPacket13 0x1967⟩,
      ⟨1, 5, extendPacket13 0x8a2⟩,
      ⟨1, 6, extendPacket13 0xd38⟩,
      ⟨2, 3, extendPacket13 0x55⟩,
      ⟨2, 4, extendPacket13 0x11c5⟩,
      ⟨2, 5, extendPacket13 0x55⟩,
      ⟨2, 6, extendPacket13 0x5cf⟩,
      ⟨3, 4, extendPacket13 0x554b⟩,
      ⟨3, 5, extendPacket13 0x44db⟩,
      ⟨4, 5, extendPacket13 0x888⟩,
      ⟨4, 6, extendPacket13 0x554b⟩]⟩,
    ⟨16, [
      ⟨extendPacket13 0xb, extendPacket13 0x35, extendPacket13 0x4092⟩,
      ⟨extendPacket13 0xf8, extendPacket13 0x38, extendPacket13 0xa14⟩,
      ⟨extendPacket13 0x9, extendPacket13 0x3c, extendPacket13 0x285⟩,
      ⟨extendPacket13 0x17, extendPacket13 0x5f, extendPacket13 0x4803⟩], [
      ⟨0, 1, extendPacket13 0xd12⟩,
      ⟨0, 2, extendPacket13 0x5e5⟩,
      ⟨0, 3, extendPacket13 0x59a⟩,
      ⟨0, 4, extendPacket13 0x55⟩,
      ⟨0, 5, extendPacket13 0x59a⟩,
      ⟨0, 6, extendPacket13 0x2a⟩,
      ⟨1, 2, extendPacket13 0x8f7⟩,
      ⟨1, 3, extendPacket13 0x4141⟩,
      ⟨1, 5, extendPacket13 0xd12⟩,
      ⟨1, 6, extendPacket13 0x8a2⟩,
      ⟨2, 3, extendPacket13 0x204⟩,
      ⟨2, 4, extendPacket13 0x59a⟩,
      ⟨2, 5, extendPacket13 0x55⟩,
      ⟨2, 6, extendPacket13 0x55⟩,
      ⟨3, 4, extendPacket13 0x59a⟩,
      ⟨3, 5, extendPacket13 0x44db⟩,
      ⟨3, 6, extendPacket13 0x44db⟩]⟩,
    ⟨16, [
      ⟨extendPacket13 0xfe, extendPacket13 0x23, extendPacket13 0x208a⟩,
      ⟨extendPacket13 0x13, extendPacket13 0x4d, extendPacket13 0x2222⟩,
      ⟨extendPacket13 0x1c, extendPacket13 0x6a, extendPacket13 0x2a8⟩], [
      ⟨0, 1, extendPacket13 0x253a⟩,
      ⟨0, 2, extendPacket13 0x253a⟩,
      ⟨0, 3, extendPacket13 0x276b⟩,
      ⟨0, 4, extendPacket13 0x11c5⟩,
      ⟨0, 5, extendPacket13 0x34aa⟩,
      ⟨0, 6, extendPacket13 0x208a⟩,
      ⟨1, 3, extendPacket13 0x27b⟩,
      ⟨1, 4, extendPacket13 0xd47⟩,
      ⟨1, 6, extendPacket13 0x888⟩,
      ⟨2, 3, extendPacket13 0x4310⟩,
      ⟨2, 4, extendPacket13 0x448e⟩,
      ⟨3, 5, extendPacket13 0x7cb⟩,
      ⟨4, 5, extendPacket13 0xd47⟩,
      ⟨5, 6, extendPacket13 0x888⟩]⟩,
    ⟨8, [
      ⟨extendPacket13 0x1e, extendPacket13 0x63, extendPacket13 0x208a⟩,
      ⟨extendPacket13 0x52, extendPacket13 0x11, extendPacket13 0x3030⟩,
      ⟨extendPacket13 0x86, extendPacket13 0x13, extendPacket13 0x1818⟩,
      ⟨extendPacket13 0x23, extendPacket13 0x1d, extendPacket13 0x33⟩,
      ⟨extendPacket13 0x75, extendPacket13 0x1e, extendPacket13 0x2850⟩,
      ⟨extendPacket13 0x59, extendPacket13 0x24, extendPacket13 0x20c1⟩], [
      ⟨0, 1, extendPacket13 0xd12⟩,
      ⟨0, 2, extendPacket13 0x5cf⟩,
      ⟨0, 3, extendPacket13 0x208a⟩,
      ⟨0, 4, extendPacket13 0x7f⟩,
      ⟨0, 5, extendPacket13 0x59a⟩,
      ⟨0, 6, extendPacket13 0x208a⟩,
      ⟨1, 2, extendPacket13 0x8a2⟩,
      ⟨1, 3, extendPacket13 0x8a2⟩,
      ⟨1, 4, extendPacket13 0x11ef⟩,
      ⟨1, 5, extendPacket13 0x59a⟩,
      ⟨1, 6, extendPacket13 0x888⟩,
      ⟨2, 3, extendPacket13 0x4141⟩,
      ⟨2, 4, extendPacket13 0x4141⟩,
      ⟨2, 5, extendPacket13 0x5cf⟩,
      ⟨5, 6, extendPacket13 0x888⟩]⟩,
    ⟨8, [
      ⟨extendPacket13 0x54, extendPacket13 0xa, extendPacket13 0x6060⟩,
      ⟨extendPacket13 0xa5, extendPacket13 0xe, extendPacket13 0x2805⟩,
      ⟨extendPacket13 0x27, extendPacket13 0xf, extendPacket13 0x4803⟩,
      ⟨extendPacket13 0xa3, extendPacket13 0x15, extendPacket13 0x33⟩,
      ⟨extendPacket13 0xa1, extendPacket13 0x1c, extendPacket13 0x55⟩], [
      ⟨0, 1, extendPacket13 0x8a2⟩,
      ⟨0, 2, extendPacket13 0x20a0⟩,
      ⟨0, 3, extendPacket13 0x416b⟩,
      ⟨0, 4, extendPacket13 0x7f⟩,
      ⟨1, 3, extendPacket13 0x55⟩,
      ⟨2, 3, extendPacket13 0x4141⟩,
      ⟨3, 4, extendPacket13 0x55⟩]⟩,
    ⟨8, [
      ⟨extendPacket13 0x11, extendPacket13 0x44, extendPacket13 0x5500⟩,
      ⟨extendPacket13 0x1a, extendPacket13 0x71, extendPacket13 0x10c2⟩,
      ⟨extendPacket13 0x18, extendPacket13 0x78, extendPacket13 0x780⟩,
      ⟨extendPacket13 0xd6, extendPacket13 0xb, extendPacket13 0x4242⟩], [
      ⟨0, 1, extendPacket13 0xd12⟩,
      ⟨0, 3, extendPacket13 0x468a⟩,
      ⟨0, 4, extendPacket13 0x2a⟩,
      ⟨0, 5, extendPacket13 0x1c82⟩,
      ⟨0, 6, extendPacket13 0x2a⟩,
      ⟨1, 3, extendPacket13 0x4310⟩,
      ⟨1, 4, extendPacket13 0x5e5⟩,
      ⟨1, 6, extendPacket13 0x8a2⟩,
      ⟨2, 4, extendPacket13 0x5084⟩,
      ⟨2, 6, extendPacket13 0x59a⟩,
      ⟨3, 4, extendPacket13 0x7cb⟩,
      ⟨3, 5, extendPacket13 0x7cb⟩,
      ⟨3, 6, extendPacket13 0x4310⟩,
      ⟨4, 5, extendPacket13 0x140a⟩,
      ⟨4, 6, extendPacket13 0x5cf⟩,
      ⟨5, 6, extendPacket13 0xd12⟩]⟩,
    ⟨8, [
      ⟨extendPacket13 0x77, extendPacket13 0x17, extendPacket13 0xc12⟩,
      ⟨extendPacket13 0xd2, extendPacket13 0x19, extendPacket13 0x3030⟩,
      ⟨extendPacket13 0xdb, extendPacket13 0x25, extendPacket13 0x8a2⟩,
      ⟨extendPacket13 0x28, extendPacket13 0x28, extendPacket13 0x3480⟩], [
      ⟨0, 1, extendPacket13 0xd12⟩,
      ⟨0, 2, extendPacket13 0x5b0⟩,
      ⟨0, 3, extendPacket13 0x5b0⟩,
      ⟨0, 4, extendPacket13 0x34aa⟩,
      ⟨0, 5, extendPacket13 0x2db2⟩,
      ⟨1, 4, extendPacket13 0xd12⟩,
      ⟨1, 5, extendPacket13 0xd12⟩,
      ⟨2, 4, extendPacket13 0x59a⟩,
      ⟨2, 5, extendPacket13 0x59a⟩,
      ⟨3, 4, extendPacket13 0x59a⟩,
      ⟨3, 5, extendPacket13 0x59a⟩,
      ⟨4, 5, extendPacket13 0x140a⟩]⟩,
    ⟨8, [
      ⟨extendPacket13 0xf, extendPacket13 0x27, extendPacket13 0x2409⟩,
      ⟨extendPacket13 0x25, extendPacket13 0x6, extendPacket13 0x2409⟩], [
      ⟨0, 1, extendPacket13 0x888⟩,
      ⟨0, 2, extendPacket13 0x55⟩,
      ⟨0, 4, extendPacket13 0x5e5⟩,
      ⟨0, 5, extendPacket13 0x2828⟩,
      ⟨1, 4, extendPacket13 0x8a2⟩,
      ⟨1, 5, extendPacket13 0x2a⟩,
      ⟨2, 5, extendPacket13 0x55⟩,
      ⟨4, 5, extendPacket13 0xd47⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5309

namespace Levine.ChartWalshPrice.SignedPivot4_5309

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet13_ok : packet13.valid 4 5309 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5309 ledger0.rates packet13 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5309

namespace Levine.ChartWalshPrice.SignedPivot4_5309

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block13 : Section.Block 4 5309 := ⟨ledger0, packet13, ⟨packet13_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5309

namespace Levine.ChartWalshPrice.SignedPivot4_5309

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

end Levine.ChartWalshPrice.SignedPivot4_5309

namespace Levine.ChartWalshPrice.SignedPivot4_5309

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket14 := widen 8 0 0

def packet14 : Section.Packet :=
  ⟨0, masks 8 0 [0x9b], 7, ![
    ⟨extendPacket14 0x11, extendPacket14 0x5541⟩,
    ⟨extendPacket14 0xd4, extendPacket14 0x2c28⟩,
    ⟨extendPacket14 0x82, extendPacket14 0x2422⟩,
    ⟨extendPacket14 0x20, extendPacket14 0x144⟩,
    ⟨extendPacket14 0xd0, extendPacket14 0x5450⟩,
    ⟨extendPacket14 0x40, extendPacket14 0x1600⟩,
    ⟨extendPacket14 0xa8, extendPacket14 0x3c80⟩], [
    ⟨16, [
      ⟨extendPacket14 0xd0, extendPacket14 0x10, extendPacket14 0x5050⟩,
      ⟨extendPacket14 0xa8, extendPacket14 0x40, extendPacket14 0x3480⟩,
      ⟨extendPacket14 0x2a, extendPacket14 0x44, extendPacket14 0x8a2⟩,
      ⟨extendPacket14 0xfe, extendPacket14 0x46, extendPacket14 0x208a⟩,
      ⟨extendPacket14 0xa, extendPacket14 0x4c, extendPacket14 0x66⟩,
      ⟨extendPacket14 0x1b, extendPacket14 0x4d, extendPacket14 0x4c80⟩,
      ⟨extendPacket14 0xe, extendPacket14 0x5e, extendPacket14 0x1e⟩], [
      ⟨0, 1, extendPacket14 0x8a2⟩,
      ⟨0, 2, extendPacket14 0x46a0⟩,
      ⟨0, 3, extendPacket14 0x468a⟩,
      ⟨0, 4, extendPacket14 0x5280⟩,
      ⟨0, 6, extendPacket14 0x5280⟩,
      ⟨1, 2, extendPacket14 0x2611⟩,
      ⟨1, 3, extendPacket14 0xe6c⟩,
      ⟨1, 4, extendPacket14 0x7f⟩,
      ⟨1, 6, extendPacket14 0x6b1⟩,
      ⟨2, 4, extendPacket14 0x7f⟩,
      ⟨2, 6, extendPacket14 0x6b1⟩,
      ⟨3, 4, extendPacket14 0x55⟩,
      ⟨3, 6, extendPacket14 0x69b⟩,
      ⟨4, 6, extendPacket14 0x55⟩]⟩,
    ⟨16, [
      ⟨extendPacket14 0x11, extendPacket14 0x1, extendPacket14 0x4141⟩,
      ⟨extendPacket14 0xd4, extendPacket14 0x2, extendPacket14 0x2828⟩,
      ⟨extendPacket14 0x31, extendPacket14 0x9, extendPacket14 0x5005⟩,
      ⟨extendPacket14 0xf4, extendPacket14 0xa, extendPacket14 0x210c⟩,
      ⟨extendPacket14 0x4, extendPacket14 0x12, extendPacket14 0x1860⟩], [
      ⟨0, 1, extendPacket14 0x1394⟩,
      ⟨0, 3, extendPacket14 0x5385⟩,
      ⟨0, 4, extendPacket14 0x12c4⟩,
      ⟨1, 3, extendPacket14 0x20df⟩,
      ⟨1, 4, extendPacket14 0x8a2⟩]⟩,
    ⟨16, [
      ⟨extendPacket14 0xf3, extendPacket14 0x2d, extendPacket14 0x6600⟩,
      ⟨extendPacket14 0xfa, extendPacket14 0x54, extendPacket14 0x4422⟩,
      ⟨extendPacket14 0x1f, extendPacket14 0x5f, extendPacket14 0x208a⟩,
      ⟨extendPacket14 0x3c, extendPacket14 0x62, extendPacket14 0x2a8⟩], [
      ⟨0, 1, extendPacket14 0xe6c⟩,
      ⟨0, 2, extendPacket14 0x2a⟩,
      ⟨0, 3, extendPacket14 0x468a⟩,
      ⟨0, 4, extendPacket14 0x468a⟩,
      ⟨0, 5, extendPacket14 0x468a⟩,
      ⟨0, 6, extendPacket14 0x48cc⟩,
      ⟨1, 2, extendPacket14 0x2a⟩,
      ⟨1, 3, extendPacket14 0x2a⟩,
      ⟨1, 4, extendPacket14 0x266e⟩,
      ⟨1, 5, extendPacket14 0x321b⟩,
      ⟨1, 6, extendPacket14 0x3231⟩,
      ⟨2, 3, extendPacket14 0x2a⟩,
      ⟨2, 5, extendPacket14 0x6b1⟩,
      ⟨2, 6, extendPacket14 0x6b1⟩,
      ⟨3, 5, extendPacket14 0x69b⟩,
      ⟨3, 6, extendPacket14 0x69b⟩,
      ⟨4, 6, extendPacket14 0x6ce⟩,
      ⟨5, 6, extendPacket14 0x69b⟩]⟩,
    ⟨16, [
      ⟨extendPacket14 0xf0, extendPacket14 0x18, extendPacket14 0x4114⟩,
      ⟨extendPacket14 0xe1, extendPacket14 0x19, extendPacket14 0x55⟩,
      ⟨extendPacket14 0x51, extendPacket14 0x21, extendPacket14 0x4141⟩], [
      ⟨0, 3, extendPacket14 0x478f⟩,
      ⟨0, 4, extendPacket14 0x4011⟩,
      ⟨0, 5, extendPacket14 0x4141⟩,
      ⟨3, 4, extendPacket14 0x7cb⟩]⟩,
    ⟨16, [
      ⟨extendPacket14 0x15, extendPacket14 0x13, extendPacket14 0x2828⟩,
      ⟨extendPacket14 0xc2, extendPacket14 0x24, extendPacket14 0x2222⟩,
      ⟨extendPacket14 0x16, extendPacket14 0x26, extendPacket14 0xa0a⟩], [
      ⟨0, 1, extendPacket14 0x2828⟩,
      ⟨1, 2, extendPacket14 0x263b⟩,
      ⟨1, 4, extendPacket14 0x2828⟩,
      ⟨1, 5, extendPacket14 0x3ab9⟩,
      ⟨1, 6, extendPacket14 0x1420⟩,
      ⟨2, 6, extendPacket14 0xe39⟩]⟩,
    ⟨16, [
      ⟨extendPacket14 0x7, extendPacket14 0x27, extendPacket14 0x4242⟩,
      ⟨extendPacket14 0x12, extendPacket14 0x34, extendPacket14 0x4242⟩], [
      ⟨0, 1, extendPacket14 0x46a0⟩,
      ⟨0, 2, extendPacket14 0x2a⟩,
      ⟨0, 4, extendPacket14 0x4044⟩,
      ⟨0, 5, extendPacket14 0x6ce⟩,
      ⟨1, 2, extendPacket14 0xe13⟩,
      ⟨1, 4, extendPacket14 0x6e4⟩,
      ⟨1, 5, extendPacket14 0x1291⟩,
      ⟨1, 6, extendPacket14 0x1420⟩,
      ⟨2, 4, extendPacket14 0x2a⟩,
      ⟨2, 6, extendPacket14 0xe39⟩,
      ⟨4, 5, extendPacket14 0x6ce⟩]⟩,
    ⟨16, [
      ⟨extendPacket14 0x3, extendPacket14 0x35, extendPacket14 0x1212⟩,
      ⟨extendPacket14 0xf7, extendPacket14 0x3f, extendPacket14 0x1212⟩], [
      ⟨0, 1, extendPacket14 0x12c4⟩,
      ⟨0, 3, extendPacket14 0x140a⟩,
      ⟨1, 2, extendPacket14 0xe13⟩,
      ⟨1, 3, extendPacket14 0x6b1⟩,
      ⟨1, 4, extendPacket14 0x55⟩,
      ⟨1, 5, extendPacket14 0x1291⟩,
      ⟨1, 6, extendPacket14 0x1420⟩,
      ⟨2, 3, extendPacket14 0x2a⟩,
      ⟨2, 6, extendPacket14 0xe39⟩,
      ⟨3, 4, extendPacket14 0x69b⟩,
      ⟨3, 5, extendPacket14 0x69b⟩]⟩,
    ⟨16, [
      ⟨extendPacket14 0x1c, extendPacket14 0x6a, extendPacket14 0x780⟩,
      ⟨extendPacket14 0xfd, extendPacket14 0x73, extendPacket14 0x780⟩], [
      ⟨0, 3, extendPacket14 0x150⟩,
      ⟨0, 4, extendPacket14 0x6ce⟩,
      ⟨0, 5, extendPacket14 0x6ce⟩,
      ⟨0, 6, extendPacket14 0x6ce⟩,
      ⟨3, 4, extendPacket14 0x7cb⟩,
      ⟨3, 5, extendPacket14 0x69b⟩,
      ⟨3, 6, extendPacket14 0x69b⟩,
      ⟨4, 5, extendPacket14 0x6ce⟩,
      ⟨4, 6, extendPacket14 0x6ce⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5309

namespace Levine.ChartWalshPrice.SignedPivot4_5309

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet14_ok : packet14.valid 4 5309 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5309 ledger0.rates packet14 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5309

namespace Levine.ChartWalshPrice.SignedPivot4_5309

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block14 : Section.Block 4 5309 := ⟨ledger0, packet14, ⟨packet14_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5309
