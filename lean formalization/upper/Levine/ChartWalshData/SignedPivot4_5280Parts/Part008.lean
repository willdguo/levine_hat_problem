import Levine.ChartWalshData.SignedPivot4_5280Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot4_5280

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 4 5280 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5280 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5280

namespace Levine.ChartWalshPrice.SignedPivot4_5280

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 4 5280 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5280

namespace Levine.ChartWalshPrice.SignedPivot4_5280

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

end Levine.ChartWalshPrice.SignedPivot4_5280

namespace Levine.ChartWalshPrice.SignedPivot4_5280

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 8 0 0

def packet3 : Section.Packet :=
  ⟨0, masks 8 0 [0x53, 0x35], 6, ![
    ⟨extendPacket3 0x11, extendPacket3 0x5541⟩,
    ⟨extendPacket3 0x8, extendPacket3 0x7f80⟩,
    ⟨extendPacket3 0xc2, extendPacket3 0x1222⟩,
    ⟨extendPacket3 0x80, extendPacket3 0x6004⟩,
    ⟨extendPacket3 0x70, extendPacket3 0x1510⟩,
    ⟨extendPacket3 0xd4, extendPacket3 0xc28⟩], [
    ⟨16, [
      ⟨extendPacket3 0x8, extendPacket3 0x2, extendPacket3 0x780⟩,
      ⟨extendPacket3 0x7, extendPacket3 0x25, extendPacket3 0x303⟩,
      ⟨extendPacket3 0xf, extendPacket3 0x27, extendPacket3 0x483⟩], [
      ⟨0, 1, extendPacket3 0x191⟩,
      ⟨0, 2, extendPacket3 0x7a0⟩,
      ⟨0, 5, extendPacket3 0x522⟩,
      ⟨1, 2, extendPacket3 0x282⟩,
      ⟨1, 5, extendPacket3 0x282⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x11, extendPacket3 0x1, extendPacket3 0x1441⟩,
      ⟨extendPacket3 0x19, extendPacket3 0x3, extendPacket3 0xa41⟩,
      ⟨extendPacket3 0xd3, extendPacket3 0x5, extendPacket3 0x4242⟩,
      ⟨extendPacket3 0xca, extendPacket3 0x6, extendPacket3 0x4c80⟩,
      ⟨extendPacket3 0xdb, extendPacket3 0x7, extendPacket3 0x10c2⟩], [
      ⟨0, 1, extendPacket3 0x5e85⟩,
      ⟨0, 2, extendPacket3 0x1688⟩,
      ⟨1, 2, extendPacket3 0xa0a⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x16, extendPacket3 0x24, extendPacket3 0x140a⟩,
      ⟨extendPacket3 0x1e, extendPacket3 0x26, extendPacket3 0x208a⟩,
      ⟨extendPacket3 0x42, extendPacket3 0xc, extendPacket3 0x2222⟩,
      ⟨extendPacket3 0xa3, extendPacket3 0x15, extendPacket3 0x1221⟩,
      ⟨extendPacket3 0xab, extendPacket3 0x17, extendPacket3 0x483⟩], [
      ⟨0, 1, extendPacket3 0x7689⟩,
      ⟨0, 2, extendPacket3 0x1102⟩,
      ⟨0, 3, extendPacket3 0x6190⟩,
      ⟨0, 4, extendPacket3 0x140a⟩,
      ⟨0, 5, extendPacket3 0x1420⟩,
      ⟨1, 2, extendPacket3 0x1128⟩,
      ⟨1, 3, extendPacket3 0x6312⟩,
      ⟨1, 4, extendPacket3 0x282⟩,
      ⟨1, 5, extendPacket3 0x20ae⟩,
      ⟨2, 3, extendPacket3 0x2a⟩,
      ⟨2, 4, extendPacket3 0x2a⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x91, extendPacket3 0x9, extendPacket3 0x505⟩,
      ⟨extendPacket3 0x88, extendPacket3 0xa, extendPacket3 0x780⟩,
      ⟨extendPacket3 0x99, extendPacket3 0xb, extendPacket3 0x285⟩], [
      ⟨0, 1, extendPacket3 0x678b⟩,
      ⟨0, 3, extendPacket3 0x6190⟩,
      ⟨1, 3, extendPacket3 0x4114⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x53, extendPacket3 0xd, extendPacket3 0x66⟩,
      ⟨extendPacket3 0x5b, extendPacket3 0xf, extendPacket3 0x66⟩], [
      ⟨0, 1, extendPacket3 0x6040⟩,
      ⟨0, 3, extendPacket3 0x6190⟩,
      ⟨1, 2, extendPacket3 0x2a⟩,
      ⟨1, 3, extendPacket3 0x4114⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0xe1, extendPacket3 0x19, extendPacket3 0x55⟩,
      ⟨extendPacket3 0xe9, extendPacket3 0x1b, extendPacket3 0x55⟩], [
      ⟨0, 1, extendPacket3 0x6353⟩,
      ⟨0, 2, extendPacket3 0x1380⟩,
      ⟨0, 3, extendPacket3 0x6190⟩,
      ⟨0, 4, extendPacket3 0x1102⟩,
      ⟨1, 3, extendPacket3 0x4114⟩,
      ⟨1, 4, extendPacket3 0x313⟩,
      ⟨2, 4, extendPacket3 0x1380⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5280

namespace Levine.ChartWalshPrice.SignedPivot4_5280

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 4 5280 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5280 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5280

namespace Levine.ChartWalshPrice.SignedPivot4_5280

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 4 5280 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5280

namespace Levine.ChartWalshPrice.SignedPivot4_5280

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

end Levine.ChartWalshPrice.SignedPivot4_5280

namespace Levine.ChartWalshPrice.SignedPivot4_5280

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 8 0 0

def packet4 : Section.Packet :=
  ⟨0, masks 8 0 [0x53, 0xf5], 6, ![
    ⟨extendPacket4 0xb1, extendPacket4 0x3401⟩,
    ⟨extendPacket4 0x8, extendPacket4 0x7f80⟩,
    ⟨extendPacket4 0xc2, extendPacket4 0x1222⟩,
    ⟨extendPacket4 0xf0, extendPacket4 0x7514⟩,
    ⟨extendPacket4 0xd4, extendPacket4 0xc28⟩,
    ⟨extendPacket4 0xa0, extendPacket4 0x6140⟩], [
    ⟨16, [
      ⟨extendPacket4 0xf8, extendPacket4 0xa, extendPacket4 0xa14⟩,
      ⟨extendPacket4 0x16, extendPacket4 0x14, extendPacket4 0xa0a⟩,
      ⟨extendPacket4 0xe1, extendPacket4 0x29, extendPacket4 0x55⟩,
      ⟨extendPacket4 0x7, extendPacket4 0x35, extendPacket4 0x4b⟩], [
      ⟨0, 1, extendPacket4 0x3042⟩,
      ⟨0, 2, extendPacket4 0x1087⟩,
      ⟨0, 3, extendPacket4 0x55d⟩,
      ⟨0, 4, extendPacket4 0x48d⟩,
      ⟨0, 5, extendPacket4 0x258c⟩,
      ⟨1, 2, extendPacket4 0x1b49⟩,
      ⟨1, 3, extendPacket4 0xf57⟩,
      ⟨1, 4, extendPacket4 0xf43⟩,
      ⟨1, 5, extendPacket4 0x2101⟩,
      ⟨2, 5, extendPacket4 0x1ee⟩,
      ⟨3, 5, extendPacket4 0x55d⟩,
      ⟨4, 5, extendPacket4 0x1ee⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x41, extendPacket4 0x9, extendPacket4 0x4114⟩,
      ⟨extendPacket4 0x1e, extendPacket4 0x16, extendPacket4 0x6180⟩,
      ⟨extendPacket4 0x50, extendPacket4 0x28, extendPacket4 0x1414⟩,
      ⟨extendPacket4 0xf, extendPacket4 0x37, extendPacket4 0x3480⟩], [
      ⟨0, 1, extendPacket4 0x54ce⟩,
      ⟨0, 2, extendPacket4 0x1420⟩,
      ⟨0, 3, extendPacket4 0x141e⟩,
      ⟨0, 4, extendPacket4 0x1420⟩,
      ⟨0, 5, extendPacket4 0x258c⟩,
      ⟨1, 2, extendPacket4 0x4100⟩,
      ⟨1, 3, extendPacket4 0x4100⟩,
      ⟨1, 4, extendPacket4 0x4100⟩,
      ⟨1, 5, extendPacket4 0x48d⟩,
      ⟨3, 5, extendPacket4 0x14⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x8, extendPacket4 0x2, extendPacket4 0x4b00⟩,
      ⟨extendPacket4 0x11, extendPacket4 0x21, extendPacket4 0x4141⟩,
      ⟨extendPacket4 0x19, extendPacket4 0x23, extendPacket4 0xa41⟩], [
      ⟨0, 1, extendPacket4 0x6a0b⟩,
      ⟨0, 5, extendPacket4 0x258c⟩,
      ⟨1, 5, extendPacket4 0x6f42⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x73, extendPacket4 0x5, extendPacket4 0x2222⟩,
      ⟨extendPacket4 0x7b, extendPacket4 0x7, extendPacket4 0x8a2⟩,
      ⟨extendPacket4 0x49, extendPacket4 0xb, extendPacket4 0x2a80⟩], [
      ⟨0, 1, extendPacket4 0x3042⟩,
      ⟨0, 2, extendPacket4 0x2448⟩,
      ⟨0, 3, extendPacket4 0x3042⟩,
      ⟨1, 2, extendPacket4 0x1fee⟩,
      ⟨1, 3, extendPacket4 0x888⟩,
      ⟨2, 3, extendPacket4 0x13c1⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5280

namespace Levine.ChartWalshPrice.SignedPivot4_5280

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 4 5280 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5280 ledger0.rates packet4 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5280

namespace Levine.ChartWalshPrice.SignedPivot4_5280

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block4 : Section.Block 4 5280 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5280
