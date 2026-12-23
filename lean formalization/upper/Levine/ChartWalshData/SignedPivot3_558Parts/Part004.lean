import Levine.ChartWalshData.SignedPivot3_558Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot3_558

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 3 558 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 7 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 7 3 [0x760076005200530024001400720016, 0x78007800240025001800280078002a], 5, ![
    ⟨extendPacket0 0x510051005100610019002900510029, extendPacket0 0x77617761776176312ac12b9177612b91⟩,
    ⟨extendPacket0 0x2a002a00080008005a006a0034005a, extendPacket0 0x18a218a27f807f803bd23a8279283bd2⟩,
    ⟨extendPacket0 0x6000600012001200180028002a0028, extendPacket0 0x23642364667266727f947ec418a27ec4⟩,
    ⟨extendPacket0 0x30003000500050007c007c0030007c, extendPacket0 0x1500150223422342488248801502488⟩,
    ⟨extendPacket0 0x7c007c007400740040004000600040, extendPacket0 0x248824885b085b082220222023642220⟩], [
    ⟨16, [
      ⟨extendPacket0 0x2a002a000800080043004300040001, extendPacket0 0x200020002000200030003000a0005, extendPacket0 0x8a208a2550055001111111178001441⟩,
      ⟨extendPacket0 0x3100310012001200180001001b000f, extendPacket0 0x5000500040004000400050015000b, extendPacket0 0x50055005424260601980055048031441⟩,
      ⟨extendPacket0 0x1b001b00430031001a0016001f0001, extendPacket0 0x70007000500090012000a001f0005, extendPacket0 0x4c804c801111500508a2140a30030000⟩,
      ⟨extendPacket0 0x1a001a000100420003001700040001, extendPacket0 0xa000a0009000c0013000f000a0005, extendPacket0 0x11221122055044440033004b00000000⟩,
      ⟨extendPacket0 0x10001001300150043004300040001, extendPacket0 0xd000d000d001100030003000a0005, extendPacket0 0x5050505030321210000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x5de45de45508560e199e1116407300c9⟩,
      ⟨0, 2, extendPacket0 0x1320132506624340c92059379180459⟩,
      ⟨0, 3, extendPacket0 0x142d142d062b141d2604008f40090483⟩,
      ⟨0, 4, extendPacket0 0x23a7286b000070200000⟩,
      ⟨1, 2, extendPacket0 0x18f918f900000000110000cb091714d0⟩,
      ⟨1, 3, extendPacket0 0x270027000000000000148508251040⟩,
      ⟨1, 4, extendPacket0 0x3070055000008700000⟩,
      ⟨2, 3, extendPacket0 0x2700270072005500000448002f0483⟩,
      ⟨3, 4, extendPacket0 0x2287000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x70007001a001a001900420005001a, extendPacket0 0x130013000600060001000600130012, extendPacket0 0x909090908a2112220c14444050508a2⟩,
      ⟨extendPacket0 0x1c001c0009001d000100030001001b, extendPacket0 0x140014000b00130005001300190017, extendPacket0 0x780078008c4122144442222050508a2⟩,
      ⟨extendPacket0 0x1d001d00420007000200020005001a, extendPacket0 0x190019000c00150016001600130012, extendPacket0 0x10891089444403036006666600000000⟩,
      ⟨extendPacket0 0x60006001b001a001b00420005001a, extendPacket0 0x1e001e000f00060017000600130012, extendPacket0 0x1e001e00442200000483000000000000⟩], [
      ⟨0, 1, extendPacket0 0x1be91be94ce40307202f100604010046⟩,
      ⟨0, 2, extendPacket0 0x132013200720027642734aa00000afa⟩,
      ⟨0, 3, extendPacket0 0x62b062b00160000260406a404010000⟩,
      ⟨0, 4, extendPacket0 0x1236004302a800000234⟩,
      ⟨1, 2, extendPacket0 0x18f918f908b9120644c4048300000013⟩,
      ⟨1, 3, extendPacket0 0x8250825089e0000000006a401670000⟩,
      ⟨1, 4, extendPacket0 0x4090409000003070055000000550055⟩,
      ⟨2, 3, extendPacket0 0x2700000000000000000000⟩,
      ⟨2, 4, extendPacket0 0x17441e46e400000261⟩,
      ⟨3, 4, extendPacket0 0x8a008a0000000022870000002f0000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_558


namespace Levine.ChartWalshPrice.SignedPivot3_558

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 3 558 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 558 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_558


namespace Levine.ChartWalshPrice.SignedPivot3_558

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 3 558 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_558


namespace Levine.ChartWalshPrice.SignedPivot3_558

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

end Levine.ChartWalshPrice.SignedPivot3_558
