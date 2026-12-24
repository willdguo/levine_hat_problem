import Levine.ChartWalshData.SignedPivot5_569Parts.Part012

namespace Levine.ChartWalshPrice.SignedPivot5_569

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 9 0 0

def packet3 : Section.Packet :=
  ⟨0, masks 9 0 [0xd3], 8, ![
    ⟨extendPacket3 0xf1, extendPacket3 0x5641⟩,
    ⟨extendPacket3 0x124, extendPacket3 0x4068⟩,
    ⟨extendPacket3 0x1c8, extendPacket3 0x4480⟩,
    ⟨extendPacket3 0x12, extendPacket3 0x6662⟩,
    ⟨extendPacket3 0x20, extendPacket3 0x10⟩,
    ⟨extendPacket3 0x90, extendPacket3 0x244⟩,
    ⟨extendPacket3 0xc0, extendPacket3 0x300⟩,
    ⟨extendPacket3 0x100, extendPacket3 0x3800⟩], [
    ⟨16, [
      ⟨extendPacket3 0xec, extendPacket3 0x6, extendPacket3 0x4c8⟩,
      ⟨extendPacket3 0x1d, extendPacket3 0x7, extendPacket3 0x2a8⟩,
      ⟨extendPacket3 0x12, extendPacket3 0x8, extendPacket3 0x660⟩], [
      ⟨0, 1, extendPacket3 0x7ae⟩,
      ⟨0, 2, extendPacket3 0x784⟩,
      ⟨0, 3, extendPacket3 0x784⟩,
      ⟨1, 2, extendPacket3 0x65⟩,
      ⟨1, 3, extendPacket3 0x65⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0xe3, extendPacket3 0x9, extendPacket3 0x3003⟩,
      ⟨extendPacket3 0x3d, extendPacket3 0x17, extendPacket3 0x1221⟩,
      ⟨extendPacket3 0x32, extendPacket3 0x18, extendPacket3 0x2222⟩], [
      ⟨0, 1, extendPacket3 0x1b63⟩,
      ⟨0, 2, extendPacket3 0x1b49⟩,
      ⟨0, 3, extendPacket3 0x334b⟩,
      ⟨0, 4, extendPacket3 0x1801⟩,
      ⟨1, 2, extendPacket3 0x65⟩,
      ⟨1, 3, extendPacket3 0x65⟩,
      ⟨3, 4, extendPacket3 0x2802⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0xc3, extendPacket3 0x19, extendPacket3 0x3003⟩,
      ⟨extendPacket3 0xde, extendPacket3 0x1e, extendPacket3 0x208a⟩,
      ⟨extendPacket3 0x2f, extendPacket3 0x1f, extendPacket3 0x1089⟩], [
      ⟨0, 1, extendPacket3 0x5c09⟩,
      ⟨0, 2, extendPacket3 0x58c5⟩,
      ⟨0, 3, extendPacket3 0x2802⟩,
      ⟨1, 2, extendPacket3 0x4447⟩,
      ⟨1, 3, extendPacket3 0x2802⟩,
      ⟨2, 3, extendPacket3 0x2802⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0xf, extendPacket3 0xf, extendPacket3 0x1441⟩,
      ⟨extendPacket3 0xd1, extendPacket3 0x11, extendPacket3 0x1441⟩], [
      ⟨0, 1, extendPacket3 0x58c5⟩,
      ⟨0, 2, extendPacket3 0x5c09⟩,
      ⟨0, 3, extendPacket3 0x1ccd⟩,
      ⟨0, 4, extendPacket3 0x1ccd⟩,
      ⟨1, 2, extendPacket3 0x4447⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x61, extendPacket3 0x21, extendPacket3 0x5005⟩,
      ⟨extendPacket3 0x8d, extendPacket3 0x27, extendPacket3 0x5005⟩], [
      ⟨0, 1, extendPacket3 0x1f85⟩,
      ⟨0, 2, extendPacket3 0x1801⟩,
      ⟨1, 2, extendPacket3 0x4447⟩,
      ⟨1, 5, extendPacket3 0x307⟩,
      ⟨2, 5, extendPacket3 0x4f⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_569

namespace Levine.ChartWalshPrice.SignedPivot5_569

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 5 569 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 569 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_569

namespace Levine.ChartWalshPrice.SignedPivot5_569

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 5 569 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_569
