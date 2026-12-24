import Levine.ChartWalshData.SignedPivot4_3301Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_3301

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3301


namespace Levine.ChartWalshPrice.SignedPivot4_3301

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 3301 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3301


namespace Levine.ChartWalshPrice.SignedPivot4_3301

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 3301 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [], 8, ![
    ⟨extendPacket0 0xf1, extendPacket0 0x4a01⟩,
    ⟨extendPacket0 0x62, extendPacket0 0x6002⟩,
    ⟨extendPacket0 0x74, extendPacket0 0x7e08⟩,
    ⟨extendPacket0 0x8, extendPacket0 0x7f80⟩,
    ⟨extendPacket0 0x40, extendPacket0 0x604⟩,
    ⟨extendPacket0 0xc0, extendPacket0 0x1f20⟩,
    ⟨extendPacket0 0x50, extendPacket0 0x610⟩,
    ⟨extendPacket0 0xe0, extendPacket0 0x1f40⟩], [
    ⟨16, [
      ⟨extendPacket0 0x1e, extendPacket0 0xe, extendPacket0 0x410a⟩,
      ⟨extendPacket0 0x56, extendPacket0 0x16, extendPacket0 0x1806⟩,
      ⟨extendPacket0 0x80, extendPacket0 0x30, extendPacket0 0x924⟩,
      ⟨extendPacket0 0x5, extendPacket0 0x35, extendPacket0 0x2d⟩,
      ⟨extendPacket0 0xd, extendPacket0 0x3d, extendPacket0 0x5005⟩], [
      ⟨0, 1, extendPacket0 0xa14⟩,
      ⟨0, 2, extendPacket0 0x1afc⟩,
      ⟨0, 3, extendPacket0 0x4477⟩,
      ⟨0, 4, extendPacket0 0xee8⟩,
      ⟨0, 5, extendPacket0 0x4862⟩,
      ⟨1, 2, extendPacket0 0x10e8⟩,
      ⟨1, 3, extendPacket0 0x416b⟩,
      ⟨1, 4, extendPacket0 0x4276⟩,
      ⟨2, 3, extendPacket0 0x1108⟩,
      ⟨2, 4, extendPacket0 0x2fd⟩,
      ⟨2, 5, extendPacket0 0x10e8⟩,
      ⟨3, 4, extendPacket0 0xa14⟩,
      ⟨3, 5, extendPacket0 0x31d⟩,
      ⟨4, 5, extendPacket0 0x31d⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x22, extendPacket0 0x12, extendPacket0 0x6006⟩,
      ⟨extendPacket0 0x46, extendPacket0 0x46, extendPacket0 0x1818⟩,
      ⟨extendPacket0 0x72, extendPacket0 0x52, extendPacket0 0x6006⟩,
      ⟨extendPacket0 0x6, extendPacket0 0x56, extendPacket0 0x1818⟩], [
      ⟨0, 4, extendPacket0 0xee8⟩,
      ⟨0, 6, extendPacket0 0x468a⟩,
      ⟨1, 6, extendPacket0 0x208a⟩,
      ⟨2, 4, extendPacket0 0x10e8⟩,
      ⟨4, 6, extendPacket0 0x2fd⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x85, extendPacket0 0x5, extendPacket0 0x2409⟩,
      ⟨extendPacket0 0x16, extendPacket0 0x6, extendPacket0 0x140a⟩,
      ⟨extendPacket0 0x2f, extendPacket0 0x2f, extendPacket0 0x3003⟩], [
      ⟨0, 1, extendPacket0 0x2277⟩,
      ⟨0, 2, extendPacket0 0x349e⟩,
      ⟨0, 3, extendPacket0 0x31d⟩,
      ⟨0, 5, extendPacket0 0x31d⟩,
      ⟨1, 2, extendPacket0 0x4fc⟩,
      ⟨1, 3, extendPacket0 0x2277⟩,
      ⟨1, 5, extendPacket0 0x208a⟩,
      ⟨2, 3, extendPacket0 0x1215⟩,
      ⟨2, 5, extendPacket0 0x1215⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x8, extendPacket0 0x8, extendPacket0 0x3300⟩,
      ⟨extendPacket0 0x27, extendPacket0 0x27, extendPacket0 0x303⟩,
      ⟨extendPacket0 0x13, extendPacket0 0x33, extendPacket0 0x3003⟩], [
      ⟨0, 2, extendPacket0 0x7415⟩,
      ⟨0, 3, extendPacket0 0x476a⟩,
      ⟨0, 4, extendPacket0 0x8e9⟩,
      ⟨1, 2, extendPacket0 0x5063⟩,
      ⟨1, 3, extendPacket0 0x631c⟩,
      ⟨1, 4, extendPacket0 0x208a⟩,
      ⟨2, 3, extendPacket0 0x1215⟩,
      ⟨2, 4, extendPacket0 0x1801⟩,
      ⟨2, 5, extendPacket0 0x3182⟩,
      ⟨3, 5, extendPacket0 0x31d⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x2a, extendPacket0 0x1a, extendPacket0 0x1980⟩,
      ⟨extendPacket0 0x24, extendPacket0 0x44, extendPacket0 0x1818⟩,
      ⟨extendPacket0 0x2c, extendPacket0 0x4c, extendPacket0 0x198⟩], [
      ⟨0, 1, extendPacket0 0xa14⟩,
      ⟨0, 2, extendPacket0 0xa14⟩,
      ⟨0, 3, extendPacket0 0xf08⟩,
      ⟨0, 5, extendPacket0 0x4396⟩,
      ⟨0, 6, extendPacket0 0xee8⟩,
      ⟨1, 2, extendPacket0 0x1215⟩,
      ⟨1, 3, extendPacket0 0x1e0⟩,
      ⟨1, 5, extendPacket0 0x6001⟩,
      ⟨2, 3, extendPacket0 0x10e8⟩,
      ⟨2, 4, extendPacket0 0x1801⟩,
      ⟨2, 5, extendPacket0 0x2397⟩,
      ⟨2, 6, extendPacket0 0x1801⟩,
      ⟨3, 4, extendPacket0 0x1e0⟩,
      ⟨3, 6, extendPacket0 0xbf4⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x1b, extendPacket0 0x3b, extendPacket0 0x4422⟩,
      ⟨extendPacket0 0xa1, extendPacket0 0x41, extendPacket0 0x4411⟩,
      ⟨extendPacket0 0x3, extendPacket0 0x63, extendPacket0 0x33⟩], [
      ⟨0, 1, extendPacket0 0x2fd⟩,
      ⟨0, 3, extendPacket0 0x51c⟩,
      ⟨0, 4, extendPacket0 0xee8⟩,
      ⟨0, 5, extendPacket0 0x31d⟩,
      ⟨1, 2, extendPacket0 0x601⟩,
      ⟨1, 3, extendPacket0 0x4276⟩,
      ⟨1, 4, extendPacket0 0x408b⟩,
      ⟨1, 5, extendPacket0 0x6001⟩,
      ⟨1, 6, extendPacket0 0x4276⟩,
      ⟨2, 3, extendPacket0 0x601⟩,
      ⟨2, 4, extendPacket0 0x601⟩,
      ⟨2, 5, extendPacket0 0x601⟩,
      ⟨2, 6, extendPacket0 0x601⟩,
      ⟨3, 4, extendPacket0 0x909⟩,
      ⟨3, 5, extendPacket0 0x2277⟩,
      ⟨4, 5, extendPacket0 0x1e0⟩,
      ⟨5, 6, extendPacket0 0x2fd⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x18, extendPacket0 0x58, extendPacket0 0x1980⟩,
      ⟨extendPacket0 0x15, extendPacket0 0x65, extendPacket0 0x909⟩,
      ⟨extendPacket0 0x1d, extendPacket0 0x6d, extendPacket0 0x1089⟩], [
      ⟨0, 2, extendPacket0 0x1e00⟩,
      ⟨0, 3, extendPacket0 0xdf5⟩,
      ⟨0, 5, extendPacket0 0xa14⟩,
      ⟨2, 3, extendPacket0 0x2fd⟩,
      ⟨2, 4, extendPacket0 0x1801⟩,
      ⟨2, 5, extendPacket0 0x3182⟩,
      ⟨3, 4, extendPacket0 0x1e0⟩,
      ⟨3, 5, extendPacket0 0x2397⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3301


namespace Levine.ChartWalshPrice.SignedPivot4_3301

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 3301 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3301 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3301
