import Levine.ChartWalshData.SignedPivot3_1491Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot3_1491

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 7 0 0

def packet4 : Section.Packet :=
  ⟨0, masks 7 0 [0x37], 6, ![
    ⟨extendPacket4 0x11, extendPacket4 0x5501⟩,
    ⟨extendPacket4 0x52, extendPacket4 0x4e12⟩,
    ⟨extendPacket4 0x8, extendPacket4 0x7f80⟩,
    ⟨extendPacket4 0x30, extendPacket4 0x544⟩,
    ⟨extendPacket4 0x64, extendPacket4 0x5548⟩,
    ⟨extendPacket4 0x40, extendPacket4 0x2820⟩], [
    ⟨16, [
      ⟨extendPacket4 0x19, extendPacket4 0x5, extendPacket4 0x2a80⟩,
      ⟨extendPacket4 0xe, extendPacket4 0x1e, extendPacket4 0x6180⟩,
      ⟨extendPacket4 0x3, extendPacket4 0x23, extendPacket4 0x303⟩,
      ⟨extendPacket4 0xb, extendPacket4 0x27, extendPacket4 0x4803⟩], [
      ⟨0, 1, extendPacket4 0x780⟩,
      ⟨0, 2, extendPacket4 0x23af⟩,
      ⟨0, 3, extendPacket4 0x502⟩,
      ⟨0, 4, extendPacket4 0x4106⟩,
      ⟨0, 5, extendPacket4 0x4106⟩,
      ⟨1, 2, extendPacket4 0x282⟩,
      ⟨1, 3, extendPacket4 0x4589⟩,
      ⟨1, 5, extendPacket4 0x2a80⟩,
      ⟨2, 3, extendPacket4 0x20a0⟩,
      ⟨2, 4, extendPacket4 0x20a0⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x11, extendPacket4 0x1, extendPacket4 0x5500⟩,
      ⟨extendPacket4 0x21, extendPacket4 0x9, extendPacket4 0x5005⟩,
      ⟨extendPacket4 0x45, extendPacket4 0x19, extendPacket4 0x505⟩], [
      ⟨0, 3, extendPacket4 0x4448⟩,
      ⟨0, 4, extendPacket4 0x4c3⟩,
      ⟨3, 4, extendPacket4 0x1104⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x2c, extendPacket4 0x34, extendPacket4 0x2a8⟩,
      ⟨extendPacket4 0x5, extendPacket4 0x39, extendPacket4 0x2d⟩,
      ⟨extendPacket4 0xd, extendPacket4 0x3d, extendPacket4 0x285⟩], [
      ⟨0, 1, extendPacket4 0xa20⟩,
      ⟨0, 2, extendPacket4 0x48f⟩,
      ⟨0, 3, extendPacket4 0x144a⟩,
      ⟨0, 4, extendPacket4 0x4c⟩,
      ⟨0, 5, extendPacket4 0xda0⟩,
      ⟨1, 2, extendPacket4 0x2d00⟩,
      ⟨1, 3, extendPacket4 0xda0⟩,
      ⟨1, 5, extendPacket4 0x2c8d⟩,
      ⟨2, 3, extendPacket4 0x2ce⟩,
      ⟨2, 4, extendPacket4 0x4c⟩,
      ⟨2, 5, extendPacket4 0x92f⟩,
      ⟨3, 4, extendPacket4 0x1089⟩,
      ⟨3, 5, extendPacket4 0x8a2⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x8, extendPacket4 0x4, extendPacket4 0x1e00⟩,
      ⟨extendPacket4 0x6, extendPacket4 0x1a, extendPacket4 0x1e00⟩], [
      ⟨0, 1, extendPacket4 0x1104⟩,
      ⟨0, 2, extendPacket4 0x1406⟩,
      ⟨0, 3, extendPacket4 0x5002⟩,
      ⟨0, 4, extendPacket4 0x1406⟩,
      ⟨1, 2, extendPacket4 0xa20⟩,
      ⟨1, 3, extendPacket4 0x4fa9⟩,
      ⟨1, 4, extendPacket4 0xa20⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x52, extendPacket4 0x2, extendPacket4 0xc12⟩,
      ⟨extendPacket4 0x43, extendPacket4 0x3, extendPacket4 0x303⟩,
      ⟨extendPacket4 0x4b, extendPacket4 0x7, extendPacket4 0x4411⟩,
      ⟨extendPacket4 0x62, extendPacket4 0xa, extendPacket4 0x4b00⟩], [
      ⟨0, 1, extendPacket4 0x12⟩,
      ⟨0, 2, extendPacket4 0x4209⟩,
      ⟨0, 3, extendPacket4 0x502⟩,
      ⟨1, 2, extendPacket4 0x510⟩,
      ⟨1, 3, extendPacket4 0x4fa9⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x73, extendPacket4 0xb, extendPacket4 0x1806⟩,
      ⟨extendPacket4 0x38, extendPacket4 0xc, extendPacket4 0x2a80⟩,
      ⟨extendPacket4 0x29, extendPacket4 0xd, extendPacket4 0x2244⟩,
      ⟨extendPacket4 0x6a, extendPacket4 0xe, extendPacket4 0x10c2⟩], [
      ⟨0, 1, extendPacket4 0x8a2⟩,
      ⟨0, 2, extendPacket4 0x3326⟩,
      ⟨0, 3, extendPacket4 0x414a⟩,
      ⟨1, 2, extendPacket4 0x8a2⟩,
      ⟨1, 3, extendPacket4 0x4245⟩,
      ⟨2, 3, extendPacket4 0x30f⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1491


namespace Levine.ChartWalshPrice.SignedPivot3_1491

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 3 1491 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 1491 ledger0.rates packet4 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1491


namespace Levine.ChartWalshPrice.SignedPivot3_1491

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block4 : Section.Block 3 1491 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1491


namespace Levine.ChartWalshPrice.SignedPivot3_1491

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid4 : Section.Scores.paid block4 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1491
