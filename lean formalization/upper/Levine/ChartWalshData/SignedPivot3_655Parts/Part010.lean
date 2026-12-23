import Levine.ChartWalshData.SignedPivot3_655Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot3_655

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket6 := widen 7 0 0

def packet6 : Section.Packet :=
  ⟨0, masks 7 0 [0x2c], 6, ![
    ⟨extendPacket6 0x11, extendPacket6 0x5541⟩,
    ⟨extendPacket6 0x42, extendPacket6 0x6002⟩,
    ⟨extendPacket6 0x5c, extendPacket6 0x188⟩,
    ⟨extendPacket6 0x68, extendPacket6 0x7884⟩,
    ⟨extendPacket6 0x28, extendPacket6 0x7ee0⟩,
    ⟨extendPacket6 0x78, extendPacket6 0x7890⟩], [
    ⟨16, [
      ⟨extendPacket6 0x40, extendPacket6 0x18, extendPacket6 0x660⟩,
      ⟨extendPacket6 0x13, extendPacket6 0x1b, extendPacket6 0x303⟩,
      ⟨extendPacket6 0x1c, extendPacket6 0x1c, extendPacket6 0x528⟩,
      ⟨extendPacket6 0x3, extendPacket6 0x33, extendPacket6 0x33⟩,
      ⟨extendPacket6 0xc, extendPacket6 0x34, extendPacket6 0x78⟩], [
      ⟨0, 2, extendPacket6 0x15c0⟩,
      ⟨0, 3, extendPacket6 0x41e3⟩,
      ⟨0, 4, extendPacket6 0x220⟩,
      ⟨0, 5, extendPacket6 0x415f⟩,
      ⟨1, 2, extendPacket6 0x1b5⟩,
      ⟨1, 3, extendPacket6 0x408b⟩,
      ⟨1, 4, extendPacket6 0x220⟩,
      ⟨1, 5, extendPacket6 0x4037⟩,
      ⟨2, 3, extendPacket6 0x1908⟩,
      ⟨2, 5, extendPacket6 0x93d⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x11, extendPacket6 0x1, extendPacket6 0x4141⟩,
      ⟨extendPacket6 0x1e, extendPacket6 0x6, extendPacket6 0x410a⟩,
      ⟨extendPacket6 0x2, extendPacket6 0x1a, extendPacket6 0x66⟩,
      ⟨extendPacket6 0xd, extendPacket6 0x1d, extendPacket6 0x2d⟩], [
      ⟨0, 1, extendPacket6 0x6060⟩,
      ⟨0, 2, extendPacket6 0x115d⟩,
      ⟨0, 3, extendPacket6 0x61d5⟩,
      ⟨0, 4, extendPacket6 0x41e3⟩,
      ⟨1, 2, extendPacket6 0x413e⟩,
      ⟨1, 3, extendPacket6 0x4037⟩,
      ⟨1, 4, extendPacket6 0x4037⟩,
      ⟨2, 3, extendPacket6 0x113c⟩,
      ⟨2, 4, extendPacket6 0x168⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0xf, extendPacket6 0x7, extendPacket6 0x3003⟩,
      ⟨extendPacket6 0x1, extendPacket6 0x29, extendPacket6 0x5005⟩,
      ⟨extendPacket6 0x52, extendPacket6 0x2a, extendPacket6 0x6006⟩], [
      ⟨0, 1, extendPacket6 0x510b⟩,
      ⟨0, 2, extendPacket6 0x1035⟩,
      ⟨0, 3, extendPacket6 0x30bf⟩,
      ⟨0, 5, extendPacket6 0x1089⟩,
      ⟨1, 2, extendPacket6 0x2183⟩,
      ⟨1, 3, extendPacket6 0x2036⟩,
      ⟨1, 5, extendPacket6 0x208a⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x1d, extendPacket6 0x35, extendPacket6 0x5280⟩,
      ⟨extendPacket6 0x68, extendPacket6 0x8, extendPacket6 0x7800⟩,
      ⟨extendPacket6 0x28, extendPacket6 0x10, extendPacket6 0x2a80⟩], [
      ⟨0, 2, extendPacket6 0x5002⟩,
      ⟨0, 3, extendPacket6 0x1180⟩,
      ⟨0, 4, extendPacket6 0x131c⟩,
      ⟨0, 5, extendPacket6 0x516a⟩,
      ⟨1, 3, extendPacket6 0x6001⟩,
      ⟨1, 4, extendPacket6 0x6001⟩,
      ⟨2, 3, extendPacket6 0x981⟩,
      ⟨2, 4, extendPacket6 0x395⟩,
      ⟨2, 5, extendPacket6 0x981⟩,
      ⟨3, 4, extendPacket6 0x888⟩,
      ⟨4, 5, extendPacket6 0x241⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x1f, extendPacket6 0x2f, extendPacket6 0x4b⟩,
      ⟨extendPacket6 0x67, extendPacket6 0xf, extendPacket6 0x4b⟩], [
      ⟨0, 1, extendPacket6 0x6108⟩,
      ⟨0, 3, extendPacket6 0x208a⟩,
      ⟨0, 5, extendPacket6 0x41e3⟩,
      ⟨1, 2, extendPacket6 0x1b5⟩,
      ⟨1, 5, extendPacket6 0x408b⟩,
      ⟨2, 5, extendPacket6 0x109⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_655


namespace Levine.ChartWalshPrice.SignedPivot3_655

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet6_ok : packet6.valid 3 655 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 655 ledger0.rates packet6 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_655


namespace Levine.ChartWalshPrice.SignedPivot3_655

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block6 : Section.Block 3 655 := ⟨ledger0, packet6, ⟨packet6_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_655


namespace Levine.ChartWalshPrice.SignedPivot3_655

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid6 : Section.Scores.paid block6 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_655
