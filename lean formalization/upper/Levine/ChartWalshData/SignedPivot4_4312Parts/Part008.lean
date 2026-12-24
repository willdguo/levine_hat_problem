import Levine.ChartWalshData.SignedPivot4_4312Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot4_4312

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 4 4312 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4312 ledger0.rates packet2 = true)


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
def block2 : Section.Block 4 4312 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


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
theorem paid2 : Section.Scores.paid block2 = true :=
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
def extendPacket3 := widen 8 0 0

def packet3 : Section.Packet :=
  ⟨0, masks 8 0 [0x46, 0x3a], 6, ![
    ⟨extendPacket3 0x31, extendPacket3 0x5401⟩,
    ⟨extendPacket3 0xe2, extendPacket3 0x4102⟩,
    ⟨extendPacket3 0x18, extendPacket3 0x7f94⟩,
    ⟨extendPacket3 0x28, extendPacket3 0x7ec0⟩,
    ⟨extendPacket3 0xf4, extendPacket3 0x5f08⟩,
    ⟨extendPacket3 0xa8, extendPacket3 0x5ca0⟩], [
    ⟨16, [
      ⟨extendPacket3 0x28, extendPacket3 0x8, extendPacket3 0x2a80⟩,
      ⟨extendPacket3 0xc5, extendPacket3 0x11, extendPacket3 0x909⟩,
      ⟨extendPacket3 0x16, extendPacket3 0x12, extendPacket3 0xa0a⟩,
      ⟨extendPacket3 0x27, extendPacket3 0x13, extendPacket3 0x4803⟩,
      ⟨extendPacket3 0xe, extendPacket3 0x16, extendPacket3 0x6180⟩], [
      ⟨0, 1, extendPacket3 0x406f⟩,
      ⟨0, 4, extendPacket3 0x10e⟩,
      ⟨1, 2, extendPacket3 0x61c1⟩,
      ⟨1, 4, extendPacket3 0x24c⟩,
      ⟨2, 3, extendPacket3 0x2a80⟩,
      ⟨2, 4, extendPacket3 0x2a80⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x18, extendPacket3 0x4, extendPacket3 0x780⟩,
      ⟨extendPacket3 0x29, extendPacket3 0x5, extendPacket3 0x285⟩,
      ⟨extendPacket3 0x1, extendPacket3 0xd, extendPacket3 0x505⟩], [
      ⟨0, 2, extendPacket3 0x342⟩,
      ⟨0, 3, extendPacket3 0x489⟩,
      ⟨2, 3, extendPacket3 0x10e⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x19, extendPacket3 0x9, extendPacket3 0x20c1⟩,
      ⟨extendPacket3 0xf, extendPacket3 0x1b, extendPacket3 0x3048⟩,
      ⟨extendPacket3 0xcb, extendPacket3 0x7, extendPacket3 0x285⟩,
      ⟨extendPacket3 0xc4, extendPacket3 0x1c, extendPacket3 0x120c⟩], [
      ⟨0, 1, extendPacket3 0x5561⟩,
      ⟨0, 2, extendPacket3 0x12c5⟩,
      ⟨0, 3, extendPacket3 0x408b⟩,
      ⟨0, 4, extendPacket3 0x10e⟩,
      ⟨1, 2, extendPacket3 0x24cd⟩,
      ⟨1, 3, extendPacket3 0x4161⟩,
      ⟨1, 4, extendPacket3 0x24c⟩,
      ⟨2, 3, extendPacket3 0x3a6⟩,
      ⟨2, 4, extendPacket3 0x22ec⟩,
      ⟨3, 4, extendPacket3 0xe4⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x17, extendPacket3 0x1f, extendPacket3 0x4b00⟩,
      ⟨extendPacket3 0xca, extendPacket3 0xa, extendPacket3 0x780⟩,
      ⟨extendPacket3 0xa8, extendPacket3 0x20, extendPacket3 0x4c80⟩], [
      ⟨0, 1, extendPacket3 0x450c⟩,
      ⟨0, 2, extendPacket3 0xa20⟩,
      ⟨0, 3, extendPacket3 0x4402⟩,
      ⟨0, 5, extendPacket3 0x4402⟩,
      ⟨1, 2, extendPacket3 0x49e9⟩,
      ⟨1, 4, extendPacket3 0x4161⟩,
      ⟨2, 3, extendPacket3 0x888⟩,
      ⟨2, 4, extendPacket3 0xa20⟩,
      ⟨2, 5, extendPacket3 0x888⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x26, extendPacket3 0x1e, extendPacket3 0x606⟩,
      ⟨extendPacket3 0xfa, extendPacket3 0x6, extendPacket3 0x606⟩], [
      ⟨0, 3, extendPacket3 0x4402⟩,
      ⟨0, 4, extendPacket3 0x4402⟩,
      ⟨1, 2, extendPacket3 0x2a8⟩,
      ⟨1, 3, extendPacket3 0x408b⟩,
      ⟨1, 4, extendPacket3 0x4223⟩,
      ⟨2, 3, extendPacket3 0x10e⟩,
      ⟨2, 4, extendPacket3 0xe4⟩,
      ⟨3, 4, extendPacket3 0x3a6⟩]⟩]⟩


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
theorem packet3_ok : packet3.valid 4 4312 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4312 ledger0.rates packet3 = true)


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
def block3 : Section.Block 4 4312 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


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
theorem paid3 : Section.Scores.paid block3 = true :=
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
def extendPacket4 := widen 8 0 0

def packet4 : Section.Packet :=
  ⟨0, masks 8 0 [0xb7, 0xeb], 6, ![
    ⟨extendPacket4 0x19, extendPacket4 0x2ac1⟩,
    ⟨extendPacket4 0xca, extendPacket4 0x3fc2⟩,
    ⟨extendPacket4 0x48, extendPacket4 0x7bc4⟩,
    ⟨extendPacket4 0xfc, extendPacket4 0x2088⟩,
    ⟨extendPacket4 0x70, extendPacket4 0x510⟩,
    ⟨extendPacket4 0xa0, extendPacket4 0x2320⟩], [
    ⟨16, [
      ⟨extendPacket4 0x51, extendPacket4 0x5, extendPacket4 0x5005⟩,
      ⟨extendPacket4 0x2f, extendPacket4 0xb, extendPacket4 0x140a⟩,
      ⟨extendPacket4 0x21, extendPacket4 0x15, extendPacket4 0x4411⟩,
      ⟨extendPacket4 0xe, extendPacket4 0x1e, extendPacket4 0x1e⟩], [
      ⟨0, 1, extendPacket4 0x356⟩,
      ⟨0, 2, extendPacket4 0x1fe⟩,
      ⟨0, 3, extendPacket4 0xc8⟩,
      ⟨0, 4, extendPacket4 0x3d9⟩,
      ⟨0, 5, extendPacket4 0x356⟩,
      ⟨1, 2, extendPacket4 0x1177⟩,
      ⟨1, 3, extendPacket4 0x1565⟩,
      ⟨1, 4, extendPacket4 0x412⟩,
      ⟨1, 5, extendPacket4 0x744⟩,
      ⟨2, 3, extendPacket4 0x8f⟩,
      ⟨2, 4, extendPacket4 0x4567⟩,
      ⟨3, 4, extendPacket4 0x1b9⟩,
      ⟨4, 5, extendPacket4 0x703⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x19, extendPacket4 0x1, extendPacket4 0xa41⟩,
      ⟨extendPacket4 0x17, extendPacket4 0x1f, extendPacket4 0x4b⟩,
      ⟨extendPacket4 0x22, extendPacket4 0x26, extendPacket4 0x2222⟩,
      ⟨extendPacket4 0x14, extendPacket4 0x2c, extendPacket4 0x2828⟩], [
      ⟨0, 1, extendPacket4 0x20e7⟩,
      ⟨0, 2, extendPacket4 0xb51⟩,
      ⟨0, 3, extendPacket4 0x8cf⟩,
      ⟨0, 4, extendPacket4 0x8f⟩,
      ⟨0, 5, extendPacket4 0x291e⟩,
      ⟨1, 3, extendPacket4 0x8f⟩,
      ⟨1, 4, extendPacket4 0x47⟩,
      ⟨1, 5, extendPacket4 0x227⟩,
      ⟨3, 4, extendPacket4 0x8f⟩,
      ⟨3, 5, extendPacket4 0x202f⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0xf2, extendPacket4 0x16, extendPacket4 0x4114⟩,
      ⟨extendPacket4 0xd, extendPacket4 0x2d, extendPacket4 0x408c⟩,
      ⟨extendPacket4 0x2c, extendPacket4 0x38, extendPacket4 0x618⟩,
      ⟨extendPacket4 0xca, extendPacket4 0x2, extendPacket4 0x780⟩], [
      ⟨0, 1, extendPacket4 0x2a8⟩,
      ⟨0, 2, extendPacket4 0x4004⟩,
      ⟨0, 3, extendPacket4 0x2208⟩,
      ⟨0, 4, extendPacket4 0x2a8⟩,
      ⟨0, 5, extendPacket4 0x2208⟩,
      ⟨1, 2, extendPacket4 0x4004⟩,
      ⟨1, 3, extendPacket4 0x455⟩,
      ⟨1, 4, extendPacket4 0x455⟩,
      ⟨2, 3, extendPacket4 0x40cc⟩,
      ⟨2, 4, extendPacket4 0x4175⟩,
      ⟨2, 5, extendPacket4 0x4004⟩,
      ⟨3, 4, extendPacket4 0x1b9⟩,
      ⟨3, 5, extendPacket4 0x2196⟩,
      ⟨4, 5, extendPacket4 0x412⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x1a, extendPacket4 0x32, extendPacket4 0x1980⟩,
      ⟨extendPacket4 0x48, extendPacket4 0x4, extendPacket4 0x1980⟩], [
      ⟨0, 1, extendPacket4 0x888⟩,
      ⟨0, 2, extendPacket4 0x888⟩,
      ⟨0, 4, extendPacket4 0xae8⟩,
      ⟨0, 5, extendPacket4 0x888⟩,
      ⟨1, 2, extendPacket4 0x1130⟩,
      ⟨1, 4, extendPacket4 0x1041⟩,
      ⟨1, 5, extendPacket4 0x1414⟩,
      ⟨4, 5, extendPacket4 0x703⟩]⟩]⟩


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
theorem packet4_ok : packet4.valid 4 4312 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4312 ledger0.rates packet4 = true)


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
def block4 : Section.Block 4 4312 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4312
