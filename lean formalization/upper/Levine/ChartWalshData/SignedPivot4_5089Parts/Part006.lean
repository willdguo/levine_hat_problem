import Levine.ChartWalshData.SignedPivot4_5089Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot4_5089

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 5089 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5089 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5089


namespace Levine.ChartWalshPrice.SignedPivot4_5089

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 5089 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5089


namespace Levine.ChartWalshPrice.SignedPivot4_5089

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

end Levine.ChartWalshPrice.SignedPivot4_5089


namespace Levine.ChartWalshPrice.SignedPivot4_5089

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 8 0 [0x62], 7, ![
    ⟨extendPacket2 0x91, extendPacket2 0x4141⟩,
    ⟨extendPacket2 0x74, extendPacket2 0x7368⟩,
    ⟨extendPacket2 0x88, extendPacket2 0x6b80⟩,
    ⟨extendPacket2 0x60, extendPacket2 0xb04⟩,
    ⟨extendPacket2 0xa2, extendPacket2 0x7322⟩,
    ⟨extendPacket2 0x70, extendPacket2 0xb10⟩,
    ⟨extendPacket2 0x80, extendPacket2 0x1400⟩], [
    ⟨16, [
      ⟨extendPacket2 0x47, extendPacket2 0x13, extendPacket2 0x410a⟩,
      ⟨extendPacket2 0x2a, extendPacket2 0x14, extendPacket2 0x8a2⟩,
      ⟨extendPacket2 0x11, extendPacket2 0x41, extendPacket2 0x4141⟩,
      ⟨extendPacket2 0x15, extendPacket2 0x63, extendPacket2 0x909⟩,
      ⟨extendPacket2 0xc, extendPacket2 0x66, extendPacket2 0x1e0⟩], [
      ⟨0, 1, extendPacket2 0x4177⟩,
      ⟨0, 2, extendPacket2 0xa0a⟩,
      ⟨0, 4, extendPacket2 0x413e⟩,
      ⟨0, 5, extendPacket2 0x301⟩,
      ⟨0, 6, extendPacket2 0x4114⟩,
      ⟨1, 2, extendPacket2 0x8f7⟩,
      ⟨1, 4, extendPacket2 0x2a⟩,
      ⟨1, 5, extendPacket2 0x20e9⟩,
      ⟨1, 6, extendPacket2 0x2a⟩,
      ⟨2, 4, extendPacket2 0x8be⟩,
      ⟨2, 5, extendPacket2 0x2981⟩,
      ⟨2, 6, extendPacket2 0x894⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x91, extendPacket2 0x1, extendPacket2 0x4141⟩,
      ⟨extendPacket2 0x88, extendPacket2 0x4, extendPacket2 0x4b00⟩,
      ⟨extendPacket2 0x14, extendPacket2 0xa, extendPacket2 0x4848⟩,
      ⟨extendPacket2 0x1d, extendPacket2 0x27, extendPacket2 0x4209⟩], [
      ⟨0, 1, extendPacket2 0x49⟩,
      ⟨0, 2, extendPacket2 0x301⟩,
      ⟨0, 3, extendPacket2 0x438a⟩,
      ⟨0, 5, extendPacket2 0x43c3⟩,
      ⟨1, 2, extendPacket2 0x90b⟩,
      ⟨1, 3, extendPacket2 0x49⟩,
      ⟨1, 5, extendPacket2 0x348⟩,
      ⟨2, 3, extendPacket2 0x90b⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x81, extendPacket2 0x29, extendPacket2 0x55⟩,
      ⟨extendPacket2 0x8d, extendPacket2 0x4f, extendPacket2 0x2d⟩,
      ⟨extendPacket2 0x84, extendPacket2 0x62, extendPacket2 0x78⟩], [
      ⟨0, 1, extendPacket2 0x2fd⟩,
      ⟨0, 2, extendPacket2 0x301⟩,
      ⟨0, 3, extendPacket2 0x348⟩,
      ⟨0, 5, extendPacket2 0x2d7⟩,
      ⟨0, 6, extendPacket2 0x49⟩,
      ⟨1, 2, extendPacket2 0x2a⟩,
      ⟨1, 3, extendPacket2 0x213f⟩,
      ⟨1, 5, extendPacket2 0x1fc⟩,
      ⟨2, 3, extendPacket2 0x2115⟩,
      ⟨3, 5, extendPacket2 0x19f⟩,
      ⟨3, 6, extendPacket2 0x19f⟩,
      ⟨5, 6, extendPacket2 0x19f⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x85, extendPacket2 0xb, extendPacket2 0x2d⟩,
      ⟨extendPacket2 0xd, extendPacket2 0xf, extendPacket2 0x2d⟩], [
      ⟨0, 2, extendPacket2 0x301⟩,
      ⟨0, 3, extendPacket2 0x348⟩,
      ⟨1, 2, extendPacket2 0x2a⟩,
      ⟨1, 3, extendPacket2 0x20c3⟩,
      ⟨2, 3, extendPacket2 0x2115⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x4, extendPacket2 0x22, extendPacket2 0x78⟩,
      ⟨extendPacket2 0x8c, extendPacket2 0x26, extendPacket2 0x78⟩], [
      ⟨0, 2, extendPacket2 0x348⟩,
      ⟨0, 5, extendPacket2 0x348⟩,
      ⟨1, 2, extendPacket2 0x2a⟩,
      ⟨1, 5, extendPacket2 0x20c3⟩,
      ⟨2, 5, extendPacket2 0x2115⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x5, extendPacket2 0x4b, extendPacket2 0x528⟩,
      ⟨extendPacket2 0x1c, extendPacket2 0x4e, extendPacket2 0x528⟩], [
      ⟨0, 1, extendPacket2 0x16be⟩,
      ⟨0, 2, extendPacket2 0x348⟩,
      ⟨0, 6, extendPacket2 0x140a⟩,
      ⟨1, 2, extendPacket2 0x1469⟩,
      ⟨2, 6, extendPacket2 0x140a⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x19, extendPacket2 0x5, extendPacket2 0x20c1⟩,
      ⟨extendPacket2 0x74, extendPacket2 0x2, extendPacket2 0x6060⟩,
      ⟨extendPacket2 0x6d, extendPacket2 0x7, extendPacket2 0x40a1⟩], [
      ⟨0, 1, extendPacket2 0x2277⟩,
      ⟨0, 2, extendPacket2 0x425c⟩,
      ⟨1, 2, extendPacket2 0x20a0⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5089
