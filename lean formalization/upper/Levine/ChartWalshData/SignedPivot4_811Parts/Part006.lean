import Levine.ChartWalshData.SignedPivot4_811Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot4_811

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 811 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 811 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_811


namespace Levine.ChartWalshPrice.SignedPivot4_811

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 811 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_811


namespace Levine.ChartWalshPrice.SignedPivot4_811

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid0 : Section.Scores.paid block0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_811


namespace Levine.ChartWalshPrice.SignedPivot4_811

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 8 0 [0x35, 0xa8], 6, ![
    ⟨extendPacket1 0x7a, extendPacket1 0x1882⟩,
    ⟨extendPacket1 0x99, extendPacket1 0x7ac1⟩,
    ⟨extendPacket1 0xb0, extendPacket1 0x5044⟩,
    ⟨extendPacket1 0xe4, extendPacket1 0x2908⟩,
    ⟨extendPacket1 0x88, extendPacket1 0x2f90⟩,
    ⟨extendPacket1 0xc8, extendPacket1 0x2ea0⟩], [
    ⟨16, [
      ⟨extendPacket1 0x11, extendPacket1 0x12, extendPacket1 0x5500⟩,
      ⟨extendPacket1 0xa1, extendPacket1 0x16, extendPacket1 0x505⟩,
      ⟨extendPacket1 0x16, extendPacket1 0x19, extendPacket1 0x140a⟩,
      ⟨extendPacket1 0x2b, extendPacket1 0x23, extendPacket1 0x4422⟩,
      ⟨extendPacket1 0x5, extendPacket1 0x2e, extendPacket1 0x2d⟩], [
      ⟨0, 1, extendPacket1 0x5002⟩,
      ⟨0, 3, extendPacket1 0x111f⟩,
      ⟨0, 4, extendPacket1 0x923⟩,
      ⟨0, 5, extendPacket1 0x83b⟩,
      ⟨1, 3, extendPacket1 0x15d⟩,
      ⟨1, 4, extendPacket1 0x41eb⟩,
      ⟨1, 5, extendPacket1 0x44c3⟩,
      ⟨2, 3, extendPacket1 0x15d⟩,
      ⟨2, 4, extendPacket1 0x4c6⟩,
      ⟨2, 5, extendPacket1 0xf6⟩,
      ⟨3, 4, extendPacket1 0xc0b⟩,
      ⟨3, 5, extendPacket1 0x83b⟩,
      ⟨4, 5, extendPacket1 0x483⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x6c, extendPacket1 0x18, extendPacket1 0x618⟩,
      ⟨extendPacket1 0x2, extendPacket1 0x25, extendPacket1 0x2222⟩,
      ⟨extendPacket1 0x2c, extendPacket1 0x28, extendPacket1 0x528⟩,
      ⟨extendPacket1 0x13, extendPacket1 0x37, extendPacket1 0x2112⟩], [
      ⟨0, 1, extendPacket1 0x208a⟩,
      ⟨0, 2, extendPacket1 0x888⟩,
      ⟨0, 3, extendPacket1 0x2121⟩,
      ⟨0, 4, extendPacket1 0xb3⟩,
      ⟨0, 5, extendPacket1 0x231⟩,
      ⟨1, 2, extendPacket1 0x282⟩,
      ⟨1, 3, extendPacket1 0x282⟩,
      ⟨1, 4, extendPacket1 0x2310⟩,
      ⟨1, 5, extendPacket1 0x282⟩,
      ⟨2, 3, extendPacket1 0x923⟩,
      ⟨2, 4, extendPacket1 0xb3⟩,
      ⟨2, 5, extendPacket1 0xb3⟩,
      ⟨3, 4, extendPacket1 0x118⟩,
      ⟨3, 5, extendPacket1 0x1ab⟩,
      ⟨4, 5, extendPacket1 0x59b⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x29, extendPacket1 0x6, extendPacket1 0x285⟩,
      ⟨extendPacket1 0x7, extendPacket1 0xb, extendPacket1 0x303⟩,
      ⟨extendPacket1 0x2e, extendPacket1 0xd, extendPacket1 0x186⟩], [
      ⟨0, 1, extendPacket1 0x3a87⟩,
      ⟨0, 2, extendPacket1 0x188f⟩,
      ⟨0, 3, extendPacket1 0x28b1⟩,
      ⟨1, 2, extendPacket1 0x1285⟩,
      ⟨1, 3, extendPacket1 0xb57⟩,
      ⟨2, 3, extendPacket1 0x966⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0xa4, extendPacket1 0x38, extendPacket1 0x2828⟩,
      ⟨extendPacket1 0x14, extendPacket1 0x3c, extendPacket1 0x6060⟩,
      ⟨extendPacket1 0x99, extendPacket1 0x2, extendPacket1 0x2a80⟩,
      ⟨extendPacket1 0xe3, extendPacket1 0x3, extendPacket1 0x4242⟩,
      ⟨extendPacket1 0x9e, extendPacket1 0x9, extendPacket1 0x208a⟩], [
      ⟨0, 1, extendPacket1 0x42c2⟩,
      ⟨0, 3, extendPacket1 0x208a⟩,
      ⟨1, 2, extendPacket1 0x60ca⟩,
      ⟨1, 3, extendPacket1 0x6842⟩,
      ⟨1, 4, extendPacket1 0x4040⟩,
      ⟨1, 5, extendPacket1 0x4040⟩,
      ⟨2, 5, extendPacket1 0xb3⟩,
      ⟨3, 4, extendPacket1 0x888⟩,
      ⟨3, 5, extendPacket1 0x888⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_811
