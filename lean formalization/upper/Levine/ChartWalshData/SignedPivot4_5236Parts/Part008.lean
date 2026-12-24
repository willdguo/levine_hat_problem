import Levine.ChartWalshData.SignedPivot4_5236Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot4_5236

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 4 5236 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5236 ledger0.rates packet2 = true)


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
def block2 : Section.Block 4 5236 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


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
theorem paid2 : Section.Scores.paid block2 = true :=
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
def extendPacket3 := widen 8 0 0

def packet3 : Section.Packet :=
  ⟨0, masks 8 0 [0xc6, 0x58], 6, ![
    ⟨extendPacket3 0x19, extendPacket3 0x2ac1⟩,
    ⟨extendPacket3 0xa2, extendPacket3 0x4102⟩,
    ⟨extendPacket3 0x20, extendPacket3 0x144⟩,
    ⟨extendPacket3 0x38, extendPacket3 0x7ed0⟩,
    ⟨extendPacket3 0xbc, extendPacket3 0x2088⟩,
    ⟨extendPacket3 0xc8, extendPacket3 0x4da0⟩], [
    ⟨16, [
      ⟨extendPacket3 0x19, extendPacket3 0x1, extendPacket3 0x20c1⟩,
      ⟨extendPacket3 0x1e, extendPacket3 0x12, extendPacket3 0x208a⟩,
      ⟨extendPacket3 0x7, extendPacket3 0x13, extendPacket3 0x4b⟩], [
      ⟨0, 1, extendPacket3 0x21d3⟩,
      ⟨0, 4, extendPacket3 0x2019⟩,
      ⟨0, 5, extendPacket3 0x2186⟩,
      ⟨2, 4, extendPacket3 0x173⟩,
      ⟨4, 5, extendPacket3 0x2186⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x1, extendPacket3 0xd, extendPacket3 0x55⟩,
      ⟨extendPacket3 0x6, extendPacket3 0x1e, extendPacket3 0x1e⟩,
      ⟨extendPacket3 0x1f, extendPacket3 0x1f, extendPacket3 0x4b⟩], [
      ⟨0, 1, extendPacket3 0x4067⟩,
      ⟨0, 2, extendPacket3 0x126⟩,
      ⟨0, 3, extendPacket3 0x4032⟩,
      ⟨0, 4, extendPacket3 0xb9⟩,
      ⟨0, 5, extendPacket3 0x2186⟩,
      ⟨1, 2, extendPacket3 0x55⟩,
      ⟨1, 3, extendPacket3 0x55⟩,
      ⟨2, 4, extendPacket3 0x126⟩,
      ⟨3, 4, extendPacket3 0x55⟩,
      ⟨4, 5, extendPacket3 0x2186⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0xa5, extendPacket3 0x11, extendPacket3 0xa41⟩,
      ⟨extendPacket3 0x6a, extendPacket3 0x22, extendPacket3 0x8a2⟩,
      ⟨extendPacket3 0x4a, extendPacket3 0x26, extendPacket3 0x66⟩,
      ⟨extendPacket3 0x39, extendPacket3 0x5, extendPacket3 0x285⟩], [
      ⟨0, 1, extendPacket3 0x888⟩,
      ⟨0, 2, extendPacket3 0x2fd⟩,
      ⟨0, 4, extendPacket3 0xa75⟩,
      ⟨0, 5, extendPacket3 0x888⟩,
      ⟨1, 2, extendPacket3 0x4067⟩,
      ⟨2, 3, extendPacket3 0x408b⟩,
      ⟨2, 5, extendPacket3 0xec⟩]⟩]⟩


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
theorem packet3_ok : packet3.valid 4 5236 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5236 ledger0.rates packet3 = true)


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
def block3 : Section.Block 4 5236 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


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
theorem paid3 : Section.Scores.paid block3 = true :=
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
def extendPacket4 := widen 8 0 0

def packet4 : Section.Packet :=
  ⟨0, masks 8 0 [0x36, 0x79], 6, ![
    ⟨extendPacket4 0xe2, extendPacket4 0x5502⟩,
    ⟨extendPacket4 0xa5, extendPacket4 0xa49⟩,
    ⟨extendPacket4 0xd4, extendPacket4 0x4a4c⟩,
    ⟨extendPacket4 0x30, extendPacket4 0x150⟩,
    ⟨extendPacket4 0x48, extendPacket4 0x6b80⟩,
    ⟨extendPacket4 0x80, extendPacket4 0x2620⟩], [
    ⟨16, [
      ⟨extendPacket4 0xa5, extendPacket4 0x2, extendPacket4 0xa41⟩,
      ⟨extendPacket4 0x41, extendPacket4 0xe, extendPacket4 0x4141⟩,
      ⟨extendPacket4 0x48, extendPacket4 0x10, extendPacket4 0x6180⟩,
      ⟨extendPacket4 0x13, extendPacket4 0x27, extendPacket4 0x2121⟩,
      ⟨extendPacket4 0x15, extendPacket4 0x2a, extendPacket4 0x909⟩,
      ⟨extendPacket4 0x1c, extendPacket4 0x34, extendPacket4 0x2a8⟩], [
      ⟨0, 1, extendPacket4 0x4119⟩,
      ⟨0, 2, extendPacket4 0x4119⟩,
      ⟨0, 4, extendPacket4 0x6311⟩,
      ⟨0, 5, extendPacket4 0x2a5⟩,
      ⟨1, 2, extendPacket4 0x2a8⟩,
      ⟨1, 3, extendPacket4 0x888⟩,
      ⟨1, 4, extendPacket4 0x2208⟩,
      ⟨1, 5, extendPacket4 0xa20⟩,
      ⟨2, 3, extendPacket4 0x4141⟩,
      ⟨2, 4, extendPacket4 0x20a0⟩,
      ⟨4, 5, extendPacket4 0x20a0⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x47, extendPacket4 0x3, extendPacket4 0x4b⟩,
      ⟨extendPacket4 0xf, extendPacket4 0x13, extendPacket4 0x4b⟩], [
      ⟨0, 1, extendPacket4 0x2a8⟩,
      ⟨0, 2, extendPacket4 0x4119⟩,
      ⟨0, 4, extendPacket4 0x4223⟩,
      ⟨1, 4, extendPacket4 0x55⟩,
      ⟨2, 4, extendPacket4 0x4119⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x6, extendPacket4 0xd, extendPacket4 0x1e⟩,
      ⟨extendPacket4 0x4e, extendPacket4 0x1d, extendPacket4 0x1e⟩], [
      ⟨0, 1, extendPacket4 0x2a8⟩,
      ⟨0, 2, extendPacket4 0x4119⟩,
      ⟨0, 4, extendPacket4 0x4223⟩,
      ⟨1, 4, extendPacket4 0x58⟩,
      ⟨2, 4, extendPacket4 0x4114⟩,
      ⟨3, 4, extendPacket4 0x55⟩]⟩]⟩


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
theorem packet4_ok : packet4.valid 4 5236 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5236 ledger0.rates packet4 = true)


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
def block4 : Section.Block 4 5236 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5236
