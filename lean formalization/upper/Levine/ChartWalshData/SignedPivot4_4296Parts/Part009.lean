import Levine.ChartWalshData.SignedPivot4_4296Parts.Part008

namespace Levine.ChartWalshPrice.SignedPivot4_4296

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet5_ok : packet5.valid 4 4296 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4296 ledger0.rates packet5 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4296


namespace Levine.ChartWalshPrice.SignedPivot4_4296

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block5 : Section.Block 4 4296 := ⟨ledger0, packet5, ⟨packet5_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4296


namespace Levine.ChartWalshPrice.SignedPivot4_4296

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid5 : Section.Scores.paid block5 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4296


namespace Levine.ChartWalshPrice.SignedPivot4_4296

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket6 := widen 8 0 0

def packet6 : Section.Packet :=
  ⟨0, masks 8 0 [], 8, ![
    ⟨extendPacket6 0x31, extendPacket6 0x5401⟩,
    ⟨extendPacket6 0x82, extendPacket6 0x7602⟩,
    ⟨extendPacket6 0x94, extendPacket6 0x6808⟩,
    ⟨extendPacket6 0x8, extendPacket6 0x7f80⟩,
    ⟨extendPacket6 0x60, extendPacket6 0x504⟩,
    ⟨extendPacket6 0x20, extendPacket6 0x140⟩,
    ⟨extendPacket6 0x70, extendPacket6 0x510⟩,
    ⟨extendPacket6 0xc0, extendPacket6 0x1420⟩], [
    ⟨16, [
      ⟨extendPacket6 0x27, extendPacket6 0x7, extendPacket6 0x4803⟩,
      ⟨extendPacket6 0x2f, extendPacket6 0xf, extendPacket6 0x3003⟩,
      ⟨extendPacket6 0x51, extendPacket6 0x11, extendPacket6 0x5005⟩,
      ⟨extendPacket6 0xc5, extendPacket6 0x15, extendPacket6 0x2805⟩], [
      ⟨0, 1, extendPacket6 0x7220⟩,
      ⟨0, 2, extendPacket6 0x7415⟩,
      ⟨0, 3, extendPacket6 0x1221⟩,
      ⟨0, 4, extendPacket6 0x5028⟩,
      ⟨1, 2, extendPacket6 0x635⟩,
      ⟨1, 3, extendPacket6 0x2802⟩,
      ⟨2, 3, extendPacket6 0x356⟩,
      ⟨2, 4, extendPacket6 0x29d6⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x1e, extendPacket6 0xe, extendPacket6 0x208a⟩,
      ⟨extendPacket6 0xcd, extendPacket6 0x1d, extendPacket6 0x4209⟩,
      ⟨extendPacket6 0x7, extendPacket6 0x27, extendPacket6 0x4803⟩,
      ⟨extendPacket6 0x28, extendPacket6 0x28, extendPacket6 0x2a80⟩], [
      ⟨0, 1, extendPacket6 0x408b⟩,
      ⟨0, 2, extendPacket6 0x888⟩,
      ⟨0, 3, extendPacket6 0x4209⟩,
      ⟨0, 4, extendPacket6 0x408b⟩,
      ⟨0, 5, extendPacket6 0x408b⟩,
      ⟨1, 2, extendPacket6 0x888⟩,
      ⟨1, 3, extendPacket6 0x208a⟩,
      ⟨1, 4, extendPacket6 0x2208⟩,
      ⟨1, 5, extendPacket6 0x208a⟩,
      ⟨2, 3, extendPacket6 0x2a80⟩,
      ⟨2, 4, extendPacket6 0x208a⟩,
      ⟨3, 5, extendPacket6 0x282⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x11, extendPacket6 0x21, extendPacket6 0x5500⟩,
      ⟨extendPacket6 0xf, extendPacket6 0x2f, extendPacket6 0x483⟩,
      ⟨extendPacket6 0x71, extendPacket6 0x31, extendPacket6 0x5005⟩,
      ⟨extendPacket6 0xca, extendPacket6 0x3a, extendPacket6 0x186⟩], [
      ⟨0, 1, extendPacket6 0x6283⟩,
      ⟨0, 2, extendPacket6 0x6001⟩,
      ⟨0, 3, extendPacket6 0x7e1⟩,
      ⟨0, 4, extendPacket6 0x549f⟩,
      ⟨1, 2, extendPacket6 0x4e36⟩,
      ⟨1, 3, extendPacket6 0x95c⟩,
      ⟨1, 4, extendPacket6 0x4b7⟩,
      ⟨2, 3, extendPacket6 0x282⟩,
      ⟨3, 4, extendPacket6 0x1d4⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x41, extendPacket6 0x41, extendPacket6 0x1111⟩,
      ⟨extendPacket6 0xc3, extendPacket6 0x43, extendPacket6 0x303⟩,
      ⟨extendPacket6 0xfa, extendPacket6 0x4a, extendPacket6 0xc12⟩,
      ⟨extendPacket6 0x18, extendPacket6 0x58, extendPacket6 0x1e00⟩], [
      ⟨0, 1, extendPacket6 0x6283⟩,
      ⟨0, 2, extendPacket6 0x64b6⟩,
      ⟨0, 3, extendPacket6 0x1414⟩,
      ⟨0, 4, extendPacket6 0x15c0⟩,
      ⟨0, 6, extendPacket6 0x1d4⟩,
      ⟨1, 2, extendPacket6 0x4cb4⟩,
      ⟨1, 3, extendPacket6 0x356⟩,
      ⟨1, 4, extendPacket6 0x2208⟩,
      ⟨1, 6, extendPacket6 0x635⟩,
      ⟨2, 4, extendPacket6 0x2802⟩,
      ⟨3, 6, extendPacket6 0x635⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0xe, extendPacket6 0x5e, extendPacket6 0x198⟩,
      ⟨extendPacket6 0x61, extendPacket6 0x61, extendPacket6 0x5050⟩,
      ⟨extendPacket6 0xcc, extendPacket6 0x6c, extendPacket6 0x198⟩,
      ⟨extendPacket6 0x1, extendPacket6 0x71, extendPacket6 0x5050⟩], [
      ⟨0, 4, extendPacket6 0x5028⟩,
      ⟨1, 2, extendPacket6 0x888⟩,
      ⟨1, 3, extendPacket6 0x888⟩,
      ⟨1, 4, extendPacket6 0x2208⟩,
      ⟨1, 5, extendPacket6 0x2208⟩,
      ⟨1, 6, extendPacket6 0x1d4⟩,
      ⟨2, 4, extendPacket6 0x208a⟩,
      ⟨2, 5, extendPacket6 0x208a⟩,
      ⟨3, 4, extendPacket6 0x282⟩,
      ⟨3, 5, extendPacket6 0x282⟩,
      ⟨4, 5, extendPacket6 0x563⟩,
      ⟨5, 6, extendPacket6 0x4b7⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0xc4, extendPacket6 0x64, extendPacket6 0x4848⟩,
      ⟨extendPacket6 0x26, extendPacket6 0x76, extendPacket6 0x1e⟩,
      ⟨extendPacket6 0x17, extendPacket6 0x77, extendPacket6 0x4803⟩,
      ⟨extendPacket6 0x9, extendPacket6 0x79, extendPacket6 0x55⟩], [
      ⟨0, 1, extendPacket6 0x6283⟩,
      ⟨0, 2, extendPacket6 0x2cb5⟩,
      ⟨0, 3, extendPacket6 0x635⟩,
      ⟨0, 4, extendPacket6 0x443c⟩,
      ⟨0, 5, extendPacket6 0x1d4⟩,
      ⟨0, 6, extendPacket6 0x1d4⟩,
      ⟨1, 2, extendPacket6 0xebd⟩,
      ⟨1, 4, extendPacket6 0x635⟩,
      ⟨1, 5, extendPacket6 0x635⟩,
      ⟨1, 6, extendPacket6 0x635⟩,
      ⟨2, 3, extendPacket6 0x356⟩,
      ⟨2, 4, extendPacket6 0x95c⟩,
      ⟨2, 5, extendPacket6 0x1d4⟩,
      ⟨2, 6, extendPacket6 0x1d4⟩,
      ⟨3, 4, extendPacket6 0x356⟩,
      ⟨3, 5, extendPacket6 0x356⟩,
      ⟨3, 6, extendPacket6 0x635⟩,
      ⟨4, 5, extendPacket6 0x563⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x19, extendPacket6 0x29, extendPacket6 0xa41⟩,
      ⟨extendPacket6 0xc2, extendPacket6 0x32, extendPacket6 0x4242⟩,
      ⟨extendPacket6 0xcb, extendPacket6 0x4b, extendPacket6 0x4803⟩], [
      ⟨0, 1, extendPacket6 0x6283⟩,
      ⟨0, 2, extendPacket6 0x64b6⟩,
      ⟨0, 3, extendPacket6 0x443c⟩,
      ⟨0, 4, extendPacket6 0x45e8⟩,
      ⟨0, 5, extendPacket6 0x415f⟩,
      ⟨0, 6, extendPacket6 0x408b⟩,
      ⟨1, 2, extendPacket6 0x4cb4⟩,
      ⟨1, 3, extendPacket6 0x356⟩,
      ⟨1, 4, extendPacket6 0x282⟩,
      ⟨1, 5, extendPacket6 0x276b⟩,
      ⟨1, 6, extendPacket6 0x208a⟩,
      ⟨2, 5, extendPacket6 0x2802⟩,
      ⟨2, 6, extendPacket6 0x2802⟩,
      ⟨3, 4, extendPacket6 0x563⟩,
      ⟨3, 5, extendPacket6 0x356⟩,
      ⟨4, 5, extendPacket6 0x563⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x21, extendPacket6 0x51, extendPacket6 0x1414⟩,
      ⟨extendPacket6 0x6, extendPacket6 0x56, extendPacket6 0x1e00⟩,
      ⟨extendPacket6 0x29, extendPacket6 0x59, extendPacket6 0xa14⟩], [
      ⟨0, 1, extendPacket6 0x361c⟩,
      ⟨0, 2, extendPacket6 0x3c16⟩,
      ⟨1, 2, extendPacket6 0x2a80⟩,
      ⟨1, 3, extendPacket6 0x2208⟩,
      ⟨1, 4, extendPacket6 0x7e1⟩,
      ⟨1, 6, extendPacket6 0x7e1⟩,
      ⟨2, 3, extendPacket6 0x2802⟩,
      ⟨3, 4, extendPacket6 0x635⟩,
      ⟨3, 6, extendPacket6 0x635⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x16, extendPacket6 0x6, extendPacket6 0x1e00⟩,
      ⟨extendPacket6 0x8, extendPacket6 0x8, extendPacket6 0x1e00⟩], [
      ⟨0, 1, extendPacket6 0x1414⟩,
      ⟨0, 2, extendPacket6 0x1414⟩,
      ⟨0, 3, extendPacket6 0x1414⟩,
      ⟨1, 2, extendPacket6 0x2a80⟩,
      ⟨1, 3, extendPacket6 0x2208⟩,
      ⟨2, 3, extendPacket6 0x2802⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4296
