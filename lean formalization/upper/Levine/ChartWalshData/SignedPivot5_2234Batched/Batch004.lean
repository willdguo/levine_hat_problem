import Levine.ChartWalshData.SignedPivot5_2234Batched.Batch003

namespace Levine.ChartWalshPrice.SignedPivot5_2234

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid1 : Section.Scores.paid block1 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2234

namespace Levine.ChartWalshPrice.SignedPivot5_2234

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 9 1 0

def packet2 : Section.Packet :=
  ⟨1, masks 9 1 [0xf600d3], 3, ![
    ⟨extendPacket2 0x10003, extendPacket2 0x55553333⟩,
    ⟨extendPacket2 0x60008, extendPacket2 0x1e1e7f80⟩,
    ⟨extendPacket2 0x80011, extendPacket2 0x7f805551⟩], [
    ⟨16, [
      ⟨extendPacket2 0x10011, extendPacket2 0x10004, extendPacket2 0x50054411⟩,
      ⟨extendPacket2 0x60012, extendPacket2 0x20005, extendPacket2 0x18064422⟩,
      ⟨extendPacket2 0x90019, extendPacket2 0x50006, extendPacket2 0x28050891⟩,
      ⟨extendPacket2 0xe001a, extendPacket2 0x60007, extendPacket2 0x600608a2⟩], [
      ⟨0, 1, extendPacket2 0x4c8049fa⟩,
      ⟨0, 2, extendPacket2 0x74350784⟩,
      ⟨1, 2, extendPacket2 0x3c360307⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x70003, extendPacket2 0x30001, extendPacket2 0x48033003⟩,
      ⟨extendPacket2 0x80008, extendPacket2 0x40002, extendPacket2 0x78007800⟩,
      ⟨extendPacket2 0xf000b, extendPacket2 0x70003, extendPacket2 0x30034803⟩], [
      ⟨0, 1, extendPacket2 0x4c80390e⟩,
      ⟨0, 2, extendPacket2 0x74354b04⟩,
      ⟨1, 2, extendPacket2 0x3c360307⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2234

namespace Levine.ChartWalshPrice.SignedPivot5_2234

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 5 2234 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 2234 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2234

namespace Levine.ChartWalshPrice.SignedPivot5_2234

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 5 2234 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2234

namespace Levine.ChartWalshPrice.SignedPivot5_2234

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

end Levine.ChartWalshPrice.SignedPivot5_2234

namespace Levine.ChartWalshPrice.SignedPivot5_2234

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 9 0 0

def packet3 : Section.Packet :=
  ⟨0, masks 9 0 [0x1c3], 3, ![
    ⟨extendPacket3 0x1a0, extendPacket3 0x7a50⟩,
    ⟨extendPacket3 0x136, extendPacket3 0x464a⟩,
    ⟨extendPacket3 0x1ce, extendPacket3 0x1abe⟩], [
    ⟨8, [
      ⟨extendPacket3 0x96, extendPacket3 0x3, extendPacket3 0x1818⟩,
      ⟨extendPacket3 0x1ce, extendPacket3 0x4, extendPacket3 0x1818⟩], [
      ⟨0, 1, extendPacket3 0x1222⟩,
      ⟨0, 2, extendPacket3 0x5f5b⟩,
      ⟨1, 2, extendPacket3 0x6a59⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2234
