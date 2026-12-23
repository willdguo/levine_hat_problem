import Levine.ChartWalshData.SignedPivot3_79Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot3_79

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 3 79 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_79


namespace Levine.ChartWalshPrice.SignedPivot3_79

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

end Levine.ChartWalshPrice.SignedPivot3_79


namespace Levine.ChartWalshPrice.SignedPivot3_79

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 7 1 0

def packet2 : Section.Packet :=
  ⟨1, masks 7 1 [0x440042], 6, ![
    ⟨extendPacket2 0x310031, extendPacket2 0x55015501⟩,
    ⟨extendPacket2 0x120024, extendPacket2 0x66627828⟩,
    ⟨extendPacket2 0x80008, extendPacket2 0x7f807f80⟩,
    ⟨extendPacket2 0x100010, extendPacket2 0x40004⟩,
    ⟨extendPacket2 0x200020, extendPacket2 0x500050⟩,
    ⟨extendPacket2 0x640052, extendPacket2 0x76086842⟩], [
    ⟨16, [
      ⟨extendPacket2 0x310015, extendPacket2 0x10003, extendPacket2 0x55000909⟩,
      ⟨extendPacket2 0x120008, extendPacket2 0x20004, extendPacket2 0x42421980⟩,
      ⟨extendPacket2 0x1a001d, extendPacket2 0x60007, extendPacket2 0x10c21089⟩,
      ⟨extendPacket2 0x210015, extendPacket2 0x90003, extendPacket2 0x5050000⟩,
      ⟨extendPacket2 0x20015, extendPacket2 0xa0003, extendPacket2 0x660000⟩,
      ⟨extendPacket2 0x290015, extendPacket2 0xd0003, extendPacket2 0x2850000⟩,
      ⟨extendPacket2 0xa0015, extendPacket2 0xe0003, extendPacket2 0x660000⟩], [
      ⟨0, 1, extendPacket2 0x52881982⟩,
      ⟨0, 2, extendPacket2 0x10890181⟩,
      ⟨1, 2, extendPacket2 0x2a8088a⟩,
      ⟨1, 3, extendPacket2 0x6010000⟩,
      ⟨2, 3, extendPacket2 0x1810000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x230005, extendPacket2 0x3000b, extendPacket2 0x3030909⟩,
      ⟨extendPacket2 0x80018, extendPacket2 0x4000c, extendPacket2 0x7801980⟩,
      ⟨extendPacket2 0x2b000d, extendPacket2 0x7000f, extendPacket2 0x4831089⟩], [
      ⟨0, 1, extendPacket2 0x7801982⟩,
      ⟨0, 2, extendPacket2 0x1810181⟩,
      ⟨1, 2, extendPacket2 0x28a088a⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x180011, extendPacket2 0xc0011, extendPacket2 0x19801111⟩,
      ⟨extendPacket2 0x110028, extendPacket2 0x110014, extendPacket2 0x11111980⟩,
      ⟨extendPacket2 0x190019, extendPacket2 0x150015, extendPacket2 0x8910891⟩], [
      ⟨0, 1, extendPacket2 0x7805002⟩,
      ⟨0, 2, extendPacket2 0x1f890181⟩,
      ⟨0, 3, extendPacket2 0x11080000⟩,
      ⟨0, 4, extendPacket2 0x11080000⟩,
      ⟨0, 5, extendPacket2 0x4980⟩,
      ⟨1, 2, extendPacket2 0x5581803⟩,
      ⟨1, 5, extendPacket2 0x4801⟩,
      ⟨2, 3, extendPacket2 0x8800000⟩,
      ⟨2, 4, extendPacket2 0x8d20052⟩,
      ⟨2, 5, extendPacket2 0x959⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_79


namespace Levine.ChartWalshPrice.SignedPivot3_79

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 3 79 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 79 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_79
