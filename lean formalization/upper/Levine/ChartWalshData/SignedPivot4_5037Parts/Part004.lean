import Levine.ChartWalshData.SignedPivot4_5037Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_5037

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_1_ok : Section.Common.valid 4 5037 exterior0 rate0_1 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 5037 exterior0 rate0_1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5037


namespace Levine.ChartWalshPrice.SignedPivot4_5037

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0, rate0_1]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5037


namespace Levine.ChartWalshPrice.SignedPivot4_5037

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 5037 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  refine Pivot.valid_cons rate0_1_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5037


namespace Levine.ChartWalshPrice.SignedPivot4_5037

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 5037 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0x22], 7, ![
    ⟨extendPacket0 0x91, extendPacket0 0x4101⟩,
    ⟨extendPacket0 0xd4, extendPacket0 0x6628⟩,
    ⟨extendPacket0 0x8, extendPacket0 0x7f80⟩,
    ⟨extendPacket0 0x40, extendPacket0 0xa04⟩,
    ⟨extendPacket0 0x22, extendPacket0 0x6722⟩,
    ⟨extendPacket0 0x50, extendPacket0 0xa10⟩,
    ⟨extendPacket0 0x80, extendPacket0 0x1440⟩], [
    ⟨16, [
      ⟨extendPacket0 0x2a, extendPacket0 0x14, extendPacket0 0x8a2⟩,
      ⟨extendPacket0 0x81, extendPacket0 0x29, extendPacket0 0x4114⟩,
      ⟨extendPacket0 0xe6, extendPacket0 0x3a, extendPacket0 0x1e⟩,
      ⟨extendPacket0 0x11, extendPacket0 0x41, extendPacket0 0x5500⟩,
      ⟨extendPacket0 0x14, extendPacket0 0x4a, extendPacket0 0x1860⟩,
      ⟨extendPacket0 0x1c, extendPacket0 0x4e, extendPacket0 0x4c8⟩], [
      ⟨0, 1, extendPacket0 0x654⟩,
      ⟨0, 2, extendPacket0 0x125e⟩,
      ⟨0, 3, extendPacket0 0x4396⟩,
      ⟨0, 5, extendPacket0 0x4396⟩,
      ⟨1, 2, extendPacket0 0x29e⟩,
      ⟨1, 3, extendPacket0 0xc74⟩,
      ⟨1, 4, extendPacket0 0x2a⟩,
      ⟨1, 5, extendPacket0 0x29e⟩,
      ⟨1, 6, extendPacket0 0x54ab⟩,
      ⟨2, 3, extendPacket0 0x1aca⟩,
      ⟨2, 4, extendPacket0 0x8be⟩,
      ⟨2, 6, extendPacket0 0xddd⟩,
      ⟨3, 4, extendPacket0 0x29e⟩,
      ⟨4, 5, extendPacket0 0x29e⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x19, extendPacket0 0x45, extendPacket0 0xa41⟩,
      ⟨extendPacket0 0x4, extendPacket0 0x62, extendPacket0 0x1818⟩,
      ⟨extendPacket0 0xc, extendPacket0 0x66, extendPacket0 0x618⟩,
      ⟨extendPacket0 0x90, extendPacket0 0x68, extendPacket0 0x1414⟩,
      ⟨extendPacket0 0x1, extendPacket0 0x69, extendPacket0 0x55⟩], [
      ⟨0, 1, extendPacket0 0x4396⟩,
      ⟨0, 2, extendPacket0 0x481f⟩,
      ⟨0, 3, extendPacket0 0x31d⟩,
      ⟨0, 5, extendPacket0 0x31d⟩,
      ⟨0, 6, extendPacket0 0x4108⟩,
      ⟨1, 2, extendPacket0 0x4108⟩,
      ⟨1, 5, extendPacket0 0xec0⟩,
      ⟨1, 6, extendPacket0 0x5481⟩,
      ⟨2, 3, extendPacket0 0x1143⟩,
      ⟨2, 5, extendPacket0 0x917⟩,
      ⟨2, 6, extendPacket0 0x549⟩,
      ⟨3, 6, extendPacket0 0x4ca⟩,
      ⟨5, 6, extendPacket0 0x4ca⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x8, extendPacket0 0x4, extendPacket0 0x1980⟩,
      ⟨extendPacket0 0x5, extendPacket0 0xb, extendPacket0 0x909⟩,
      ⟨extendPacket0 0xd, extendPacket0 0xf, extendPacket0 0x1089⟩], [
      ⟨0, 2, extendPacket0 0x19d7⟩,
      ⟨0, 3, extendPacket0 0x4108⟩,
      ⟨1, 2, extendPacket0 0x13dd⟩,
      ⟨1, 3, extendPacket0 0x4a81⟩,
      ⟨2, 3, extendPacket0 0x1aca⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x15, extendPacket0 0x23, extendPacket0 0x909⟩,
      ⟨extendPacket0 0x1d, extendPacket0 0x27, extendPacket0 0x1089⟩,
      ⟨extendPacket0 0x18, extendPacket0 0x2c, extendPacket0 0x1980⟩], [
      ⟨0, 2, extendPacket0 0x19d7⟩,
      ⟨0, 3, extendPacket0 0x4108⟩,
      ⟨1, 2, extendPacket0 0x13dd⟩,
      ⟨1, 3, extendPacket0 0x4a81⟩,
      ⟨2, 3, extendPacket0 0x1aca⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x9, extendPacket0 0x6d, extendPacket0 0x2a80⟩,
      ⟨extendPacket0 0xd4, extendPacket0 0x2, extendPacket0 0x6600⟩,
      ⟨extendPacket0 0xdc, extendPacket0 0x6, extendPacket0 0x1980⟩,
      ⟨extendPacket0 0xd1, extendPacket0 0x9, extendPacket0 0x4b00⟩,
      ⟨extendPacket0 0x94, extendPacket0 0xa, extendPacket0 0xc0c⟩,
      ⟨extendPacket0 0x9c, extendPacket0 0xe, extendPacket0 0x120c⟩], [
      ⟨0, 1, extendPacket0 0x2214⟩,
      ⟨0, 2, extendPacket0 0x4396⟩,
      ⟨0, 5, extendPacket0 0x4108⟩,
      ⟨1, 2, extendPacket0 0x6b88⟩,
      ⟨1, 3, extendPacket0 0x6ec1⟩,
      ⟨1, 5, extendPacket0 0x6001⟩,
      ⟨1, 6, extendPacket0 0x2214⟩,
      ⟨2, 3, extendPacket0 0x19d7⟩,
      ⟨2, 5, extendPacket0 0xb89⟩,
      ⟨2, 6, extendPacket0 0x894⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x48, extendPacket0 0xc, extendPacket0 0x3480⟩,
      ⟨extendPacket0 0xb3, extendPacket0 0x11, extendPacket0 0x2222⟩,
      ⟨extendPacket0 0x6a, extendPacket0 0x1c, extendPacket0 0x10a4⟩,
      ⟨extendPacket0 0xfb, extendPacket0 0x1d, extendPacket0 0x285⟩,
      ⟨extendPacket0 0x2f, extendPacket0 0x1f, extendPacket0 0x483⟩], [
      ⟨0, 1, extendPacket0 0x2777⟩,
      ⟨0, 3, extendPacket0 0x29e⟩,
      ⟨1, 2, extendPacket0 0x2a80⟩,
      ⟨1, 3, extendPacket0 0x2a80⟩,
      ⟨1, 4, extendPacket0 0x25c3⟩,
      ⟨2, 4, extendPacket0 0x10ea⟩,
      ⟨3, 4, extendPacket0 0x2a⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x22, extendPacket0 0x10, extendPacket0 0x4422⟩,
      ⟨extendPacket0 0x62, extendPacket0 0x18, extendPacket0 0x2424⟩,
      ⟨extendPacket0 0xf3, extendPacket0 0x19, extendPacket0 0x2805⟩,
      ⟨extendPacket0 0x27, extendPacket0 0x1b, extendPacket0 0x4803⟩], [
      ⟨0, 1, extendPacket0 0x62b5⟩,
      ⟨0, 3, extendPacket0 0x29e⟩,
      ⟨0, 4, extendPacket0 0x2a⟩,
      ⟨1, 2, extendPacket0 0x917⟩,
      ⟨1, 3, extendPacket0 0x4441⟩,
      ⟨1, 4, extendPacket0 0x183⟩,
      ⟨3, 4, extendPacket0 0x2a⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0xfe, extendPacket0 0x16, extendPacket0 0x2a80⟩,
      ⟨extendPacket0 0xc1, extendPacket0 0x21, extendPacket0 0x4b00⟩,
      ⟨extendPacket0 0x84, extendPacket0 0x22, extendPacket0 0x6018⟩,
      ⟨extendPacket0 0x8c, extendPacket0 0x26, extendPacket0 0x198⟩], [
      ⟨0, 2, extendPacket0 0x4b02⟩,
      ⟨1, 2, extendPacket0 0x631c⟩,
      ⟨1, 4, extendPacket0 0x2214⟩,
      ⟨1, 5, extendPacket0 0x2a80⟩,
      ⟨2, 4, extendPacket0 0x894⟩,
      ⟨2, 5, extendPacket0 0x894⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x45, extendPacket0 0x3, extendPacket0 0x2409⟩,
      ⟨extendPacket0 0x99, extendPacket0 0x5, extendPacket0 0x3480⟩,
      ⟨extendPacket0 0x4d, extendPacket0 0x7, extendPacket0 0x1089⟩], [
      ⟨0, 1, extendPacket0 0x4396⟩,
      ⟨0, 2, extendPacket0 0x4215⟩,
      ⟨1, 2, extendPacket0 0x7588⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5037
