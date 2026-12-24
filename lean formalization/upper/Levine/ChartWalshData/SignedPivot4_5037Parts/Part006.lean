import Levine.ChartWalshData.SignedPivot4_5037Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot4_5037

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 5037 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5037 ledger0.rates packet1 = true)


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
def block1 : Section.Block 4 5037 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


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
theorem paid1 : Section.Scores.paid block1 = true :=
  by kernel_check_true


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
def extendPacket2 := widen 8 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 8 0 [0x2b], 7, ![
    ⟨extendPacket2 0x71, extendPacket2 0x5e01⟩,
    ⟨extendPacket2 0xd4, extendPacket2 0x6628⟩,
    ⟨extendPacket2 0x22, extendPacket2 0x6722⟩,
    ⟨extendPacket2 0x40, extendPacket2 0xa04⟩,
    ⟨extendPacket2 0x50, extendPacket2 0xa10⟩,
    ⟨extendPacket2 0x80, extendPacket2 0x1440⟩,
    ⟨extendPacket2 0xe8, extendPacket2 0x6080⟩], [
    ⟨16, [
      ⟨extendPacket2 0x31, extendPacket2 0x9, extendPacket2 0x5005⟩,
      ⟨extendPacket2 0x3, extendPacket2 0x15, extendPacket2 0x33⟩,
      ⟨extendPacket2 0xe6, extendPacket2 0x1e, extendPacket2 0x1e⟩,
      ⟨extendPacket2 0x14, extendPacket2 0x2a, extendPacket2 0x5028⟩], [
      ⟨0, 1, extendPacket2 0x4ee0⟩,
      ⟨0, 2, extendPacket2 0x21f⟩,
      ⟨0, 3, extendPacket2 0x21f⟩,
      ⟨0, 4, extendPacket2 0x21f⟩,
      ⟨0, 5, extendPacket2 0x569e⟩,
      ⟨1, 2, extendPacket2 0x2a⟩,
      ⟨1, 3, extendPacket2 0x235⟩,
      ⟨1, 4, extendPacket2 0x83f⟩,
      ⟨1, 5, extendPacket2 0x163f⟩,
      ⟨2, 3, extendPacket2 0x21f⟩,
      ⟨3, 4, extendPacket2 0x21f⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xf1, extendPacket2 0x21, extendPacket2 0xa41⟩,
      ⟨extendPacket2 0x17, extendPacket2 0x3f, extendPacket2 0x4b4b⟩,
      ⟨extendPacket2 0x1e, extendPacket2 0x46, extendPacket2 0x410a⟩], [
      ⟨0, 1, extendPacket2 0x2ecb⟩,
      ⟨0, 2, extendPacket2 0xf43⟩,
      ⟨0, 3, extendPacket2 0x4a81⟩,
      ⟨0, 4, extendPacket2 0x4a81⟩,
      ⟨0, 5, extendPacket2 0x4294⟩,
      ⟨0, 6, extendPacket2 0x621e⟩,
      ⟨1, 3, extendPacket2 0x44b⟩,
      ⟨1, 4, extendPacket2 0x44b⟩,
      ⟨1, 5, extendPacket2 0x67e⟩,
      ⟨1, 6, extendPacket2 0x21f⟩,
      ⟨2, 3, extendPacket2 0x102⟩,
      ⟨2, 4, extendPacket2 0x102⟩,
      ⟨2, 5, extendPacket2 0x563⟩,
      ⟨2, 6, extendPacket2 0x102⟩,
      ⟨3, 5, extendPacket2 0x44b⟩,
      ⟨4, 5, extendPacket2 0x44b⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x21, extendPacket2 0x11, extendPacket2 0x4411⟩,
      ⟨extendPacket2 0x90, extendPacket2 0x38, extendPacket2 0x1414⟩,
      ⟨extendPacket2 0xd, extendPacket2 0x4b, extendPacket2 0x5005⟩], [
      ⟨0, 1, extendPacket2 0x7855⟩,
      ⟨0, 3, extendPacket2 0x46df⟩,
      ⟨0, 4, extendPacket2 0x52d5⟩,
      ⟨0, 5, extendPacket2 0x140a⟩,
      ⟨0, 6, extendPacket2 0x725f⟩,
      ⟨1, 3, extendPacket2 0x815⟩,
      ⟨3, 4, extendPacket2 0x21f⟩,
      ⟨3, 5, extendPacket2 0x21f⟩,
      ⟨3, 6, extendPacket2 0x21f⟩,
      ⟨4, 5, extendPacket2 0x21f⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x4, extendPacket2 0x32, extendPacket2 0x5028⟩,
      ⟨extendPacket2 0x3c, extendPacket2 0x42, extendPacket2 0x2a8⟩,
      ⟨extendPacket2 0x1d, extendPacket2 0x53, extendPacket2 0x5280⟩], [
      ⟨0, 1, extendPacket2 0x1e00⟩,
      ⟨0, 5, extendPacket2 0x569e⟩,
      ⟨0, 6, extendPacket2 0x50ca⟩,
      ⟨1, 4, extendPacket2 0x2aaa⟩,
      ⟨1, 5, extendPacket2 0x163f⟩,
      ⟨1, 6, extendPacket2 0x2a⟩,
      ⟨4, 6, extendPacket2 0x208a⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x13, extendPacket2 0xd, extendPacket2 0x303⟩,
      ⟨extendPacket2 0x7, extendPacket2 0x27, extendPacket2 0x303⟩], [
      ⟨0, 1, extendPacket2 0x815⟩,
      ⟨0, 3, extendPacket2 0x44b⟩,
      ⟨0, 5, extendPacket2 0x21f⟩,
      ⟨1, 2, extendPacket2 0x102⟩,
      ⟨1, 3, extendPacket2 0xe41⟩,
      ⟨2, 3, extendPacket2 0x102⟩,
      ⟨2, 5, extendPacket2 0x102⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0xe, extendPacket2 0x5e, extendPacket2 0x186⟩,
      ⟨extendPacket2 0x1a, extendPacket2 0x74, extendPacket2 0x1122⟩,
      ⟨extendPacket2 0x9, extendPacket2 0x79, extendPacket2 0x285⟩,
      ⟨extendPacket2 0x71, extendPacket2 0x1, extendPacket2 0x1e00⟩,
      ⟨extendPacket2 0x94, extendPacket2 0xa, extendPacket2 0xc0c⟩,
      ⟨extendPacket2 0xe5, extendPacket2 0xb, extendPacket2 0x2d⟩], [
      ⟨0, 1, extendPacket2 0x30cb⟩,
      ⟨0, 2, extendPacket2 0x1274⟩,
      ⟨0, 3, extendPacket2 0xa0a⟩,
      ⟨0, 4, extendPacket2 0x1041⟩,
      ⟨0, 5, extendPacket2 0x1615⟩,
      ⟨0, 6, extendPacket2 0x30cb⟩,
      ⟨1, 2, extendPacket2 0x21a2⟩,
      ⟨1, 3, extendPacket2 0x654⟩,
      ⟨1, 4, extendPacket2 0xa20⟩,
      ⟨1, 5, extendPacket2 0x36b5⟩,
      ⟨1, 6, extendPacket2 0x2295⟩,
      ⟨2, 3, extendPacket2 0x337⟩,
      ⟨2, 5, extendPacket2 0x102⟩,
      ⟨2, 6, extendPacket2 0x20a0⟩,
      ⟨3, 5, extendPacket2 0x21f⟩,
      ⟨5, 6, extendPacket2 0x208a⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x22, extendPacket2 0x4, extendPacket2 0x2222⟩,
      ⟨extendPacket2 0x53, extendPacket2 0x5, extendPacket2 0x3003⟩,
      ⟨extendPacket2 0x62, extendPacket2 0xc, extendPacket2 0x2424⟩,
      ⟨extendPacket2 0xf5, extendPacket2 0x13, extendPacket2 0x2211⟩,
      ⟨extendPacket2 0x61, extendPacket2 0x19, extendPacket2 0x1414⟩], [
      ⟨0, 1, extendPacket2 0x235⟩,
      ⟨0, 2, extendPacket2 0x163f⟩,
      ⟨0, 3, extendPacket2 0x125e⟩,
      ⟨0, 4, extendPacket2 0x1041⟩,
      ⟨1, 2, extendPacket2 0x2295⟩,
      ⟨1, 3, extendPacket2 0x2a80⟩,
      ⟨1, 4, extendPacket2 0x2cd4⟩,
      ⟨2, 3, extendPacket2 0x235⟩,
      ⟨3, 4, extendPacket2 0x21f⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x19, extendPacket2 0x61, extendPacket2 0xa41⟩,
      ⟨extendPacket2 0xa, extendPacket2 0x6c, extendPacket2 0x942⟩,
      ⟨extendPacket2 0x87, extendPacket2 0x7, extendPacket2 0x303⟩], [
      ⟨0, 1, extendPacket2 0x815⟩,
      ⟨0, 2, extendPacket2 0xf43⟩,
      ⟨0, 3, extendPacket2 0xa0a⟩,
      ⟨0, 5, extendPacket2 0x44b⟩,
      ⟨0, 6, extendPacket2 0x21f⟩,
      ⟨1, 2, extendPacket2 0x102⟩,
      ⟨1, 3, extendPacket2 0xe41⟩,
      ⟨1, 5, extendPacket2 0x235⟩,
      ⟨2, 3, extendPacket2 0x102⟩,
      ⟨2, 5, extendPacket2 0x563⟩,
      ⟨2, 6, extendPacket2 0x102⟩,
      ⟨3, 5, extendPacket2 0x44b⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5037
