import Levine.ChartWalshData.SignedPivot4_2598Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_2598

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 2598 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2598


namespace Levine.ChartWalshPrice.SignedPivot4_2598

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 2598 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 4 0

def packet0 : Section.Packet :=
  ⟨4, masks 8 4 [0xf200f200f200f200f200f200f200560071003600f20032003400f200f200d4, 0xad00ad00ad00ad00ad00ad00ad002b001c002b00c800dd00290064001c0029], 6, ![
    ⟨extendPacket0 0x31003100310031003100310031007100e20071003100b9008200f100f9002a, extendPacket0 0x5505550555055505550555055505500148225001550501814d627b05048519a2⟩,
    ⟨extendPacket0 0x3400340034003400340034003400e2003400e2003400340071000800340071, extendPacket0 0x78287828782878287828782878284822782848227828782850017f8078285001⟩,
    ⟨extendPacket0 0xe200e200e200e200e200e200e200800079004000e200e2004000e200e200e8, extendPacket0 0x48224822482248224822482248222b042f8105044822482205044822482251c4⟩,
    ⟨extendPacket0 0x50005000500050005000500050003c005800f8009800f800f80034009800fc, extendPacket0 0x51005100510051005100510051007a87a9051d0549051d051d07828549029a8⟩,
    ⟨extendPacket0 0xa000a000a000a000a000a000a000500060005400a800880054006000600050, extendPacket0 0x2b402b402b402b402b402b402b40051005407d6854c054847d68054005400510⟩,
    ⟨extendPacket0 0xc800c800c800c800c800c800c800a8008000c000c000c000c0009000c000c0, extendPacket0 0x518051805180518051805180518054c02b042e002e002e002e002b102e002e00⟩], [
    ⟨16, [
      ⟨extendPacket0 0x310031003100310031003100310013003400310034003400310008001b00b3, extendPacket0 0x1000100010001000100010001000700020005000200020006000200050007, extendPacket0 0x5500550055005500550055005500300328285005282828285005078004831860⟩,
      ⟨extendPacket0 0x34003400340034003400340034003c00ba001a0005001a00b30013002f0014, extendPacket0 0x200020002000200020002000200080009000a0003000c000700050007000c, extendPacket0 0x50285028502850285028502850280528303010c2090908a21806030304831860⟩,
      ⟨extendPacket0 0x500050005000500050005000500bc002100b80022002e000b001b001b00b3, extendPacket0 0x3000300030003000300030003000c000c000c0024000e000b000700050007, extendPacket0 0x9090909090909090909090909092828111144442222208a4803048300000000⟩,
      ⟨extendPacket0 0xb200b200b200b200b200b200b200210015002b0013003400310008001b00b3, extendPacket0 0xc000c000c000c000c000c000c0011000e000f002500020006000200050007, extendPacket0 0xc120c120c120c120c120c120c12111109090483030300000000000000000000⟩,
      ⟨extendPacket0 0x2300230023002300230023002300b2003400310034003400310008001b00b3, extendPacket0 0x1d001d001d001d001d001d001d001200020005000200020006000200050007, extendPacket0 0x330033003300330033003300330c1200000000000000000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x599959995999599959995999599918473830401b470b000040410bdb06515aac⟩,
      ⟨0, 2, extendPacket0 0x43b043b043b043b043b043b043b38430000560e510300000b4e034000004041⟩,
      ⟨0, 3, extendPacket0 0x411041104110411041104110411000008351089000000001d03000000000a20⟩,
      ⟨0, 4, extendPacket0 0x411041104110411041104110411115d00000000000000000000078000000000⟩,
      ⟨0, 5, extendPacket0 0xb0b00000000594800000000⟩,
      ⟨1, 2, extendPacket0 0x860086008600860086008600860280209cb470b7220782a401b0d8a500200ca⟩,
      ⟨1, 3, extendPacket0 0x8600860086008600860086008600544208c516c000068894041000040a10000⟩,
      ⟨1, 4, extendPacket0 0x91a00000000000000000000000000000000⟩,
      ⟨1, 5, extendPacket0 0x247300000000144900000000⟩,
      ⟨2, 3, extendPacket0 0x2828101806c400005028074a000050281043⟩,
      ⟨2, 4, extendPacket0 0x2a002a002a002a002a002a002a000000000000000000000000000000000000⟩,
      ⟨2, 5, extendPacket0 0x49c100000000⟩,
      ⟨3, 4, extendPacket0 0x411041104110411041104110411054400000626000000000000000000000000⟩,
      ⟨4, 5, extendPacket0 0x78000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2598


namespace Levine.ChartWalshPrice.SignedPivot4_2598

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 2598 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2598 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2598


namespace Levine.ChartWalshPrice.SignedPivot4_2598

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 2598 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2598
