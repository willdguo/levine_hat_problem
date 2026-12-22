import Levine.ChartWalshData.SignedPivot4_3858Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_3858

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives

open LocalDoubleCut.Polar.Batch

def exterior0 : PhysicalCutMasks.Exterior.Certificate :=
  ⟨0x100010001000100010001000100010001000100010001000100010001, 0x38000000400000003800000030000000380000003000000028000000300000003800000018000000380000003000000038000000300000002800000030000000280000004000000030000000280000003000000028000000280000002000000028000000200000003000000028000000300000002800000028000000200000003800000040000000300000002800000028000000300000003000000028000000380000001800000030000000280000002800000030000000300000002800000038000000400000002800000030000000300000002800000030000000280000003800000018000000280000003000000030000000280000003000000028000000300000003000000030000000300000003000000020000000200000003000000030000000200000003000000020000000300000003000000020000000200000003000000040000000380000003800000038000000280000003000000030000000300000003000000038000000280000003800000038000000300000001800000038000000380000003000000030000000280000002800000030000000300000003800000028000000300000002000000028000000380000003000000020000000380000003800000028000000380000003000000020000000300000003000000038000000280000002800000028000000300000003000000030000000200000003800000040000000380000001800000030000000380000003000000038000000380000003000000038000000300000003000000028000000300000002800000038000000400000003000000028000000380000003000000030000000380000003800000030000000300000003800000038000000180000003000000028000000380000003000000030000000280000003000000038000000280000003000000038000000200000003000000038000000300000002800000028000000200000003800000040000000380000003000000038000000400000003800000030000000380000003000000038000000400000003800000030000000380000001000000038000000380000003800000028000000300000003000000030000000400000003800000038000000380000002800000030000000300000003000000018000000380000003800000030000000300000003800000028000000300000004000000038000000380000003000000030000000380000002800000030000000180000004000000030000000380000003800000038000000380000003000000040000000400000003000000038000000380000003800000038000000300000001000000040000000400000004000000040000000400000004000000040000000400000004000000040000000400000004000000040000000400000004000000000⟩

def planes0 : List ℕ := [0x0, 0x0, 0x0, 0xaaea969699d9a5e500003c3dccccf0f0b5a5999d9696aaaaf0f1cccd3c3c0000, 0xbdfd2828a6e69adaf9acbbeff3a6db8ebffaaffeedb8bbefeeeffafb7e7f0000, 0xbfbfbfffbfbfbfbfffffbffeffffffffafffbffbffffbbeefefefefe7e7e0000, 0x400040004000400000004000000000004000400000004410010001008180fffe]

theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 3858) exterior0 = true :=
  by kernel_check_true

theorem planes0_ok : Section.scoreCheck 4 exterior0 planes0 = true :=
  by kernel_check_true

def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0xa8a80000000028280000, 0x4000000000000000000000088c80000000008080044, 0x4000000000000000000000020600000000000000044, 0x1000000000000010000000a0e00000000020204050, 0x100000000000001000000008480000000000004050, 0x28280000000020200014, 0x80800000000000000014, 0x4000000000000001000000001000000040028000000, 0x4000000000000001000000001000000040000280100, 0x400080100, 0x408200000, 0x40008200000, 0x40020080100, 0x100000000000000000000001000000000400084100, 0x100000000000000000000001000000000428004000]

theorem rate0_0_ok : Section.Common.valid 4 3858 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 3858 exterior0 rate0_0 = true)

def rates0 : Section.Rates := [rate0_0]

theorem rates0_ok : rates0.all (Section.Common.valid 4 3858 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl

def ledger0 : Section.Ledger 4 3858 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0xf1, 0x76], 3, ![
    ⟨extendPacket0 0x6, extendPacket0 0x1e1e⟩,
    ⟨extendPacket0 0x8, extendPacket0 0x7f80⟩,
    ⟨extendPacket0 0x13, extendPacket0 0x3327⟩], [
    ⟨16, [
      ⟨extendPacket0 0x15, extendPacket0 0x5, extendPacket0 0xc21⟩,
      ⟨extendPacket0 0x1b, extendPacket0 0x6, extendPacket0 0x4c80⟩,
      ⟨extendPacket0 0x1d, extendPacket0 0x7, extendPacket0 0x40a1⟩], [
      ⟨0, 1, extendPacket0 0x4fe2⟩,
      ⟨0, 2, extendPacket0 0x780⟩,
      ⟨1, 2, extendPacket0 0x66b⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x8, extendPacket0 0x2, extendPacket0 0x3300⟩,
      ⟨extendPacket0 0x13, extendPacket0 0x4, extendPacket0 0x3300⟩], [
      ⟨0, 1, extendPacket0 0x1103⟩,
      ⟨0, 2, extendPacket0 0x1980⟩,
      ⟨1, 2, extendPacket0 0x2b52⟩]⟩]⟩

theorem packet0_ok : packet0.valid 4 3858 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3858 ledger0.rates packet0 = true)

def block0 : Section.Block 4 3858 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩

theorem paid0 : Section.Scores.paid block0 = true :=
  by kernel_check_true

def extendPacket1 := widen 8 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 8 0 [0x11], 7, ![
    ⟨extendPacket1 0x62, extendPacket1 0x6002⟩,
    ⟨extendPacket1 0xa4, extendPacket1 0x6038⟩,
    ⟨extendPacket1 0x48, extendPacket1 0x7980⟩,
    ⟨extendPacket1 0xb1, extendPacket1 0x4d01⟩,
    ⟨extendPacket1 0x80, extendPacket1 0x1824⟩,
    ⟨extendPacket1 0x40, extendPacket1 0x600⟩,
    ⟨extendPacket1 0xa0, extendPacket1 0x1840⟩], [
    ⟨16, [
      ⟨extendPacket1 0x6c, extendPacket1 0x16, extendPacket1 0x198⟩,
      ⟨extendPacket1 0xe, extendPacket1 0x17, extendPacket1 0x6018⟩,
      ⟨extendPacket1 0x1b, extendPacket1 0x1d, extendPacket1 0x483⟩,
      ⟨extendPacket1 0x22, extendPacket1 0x21, extendPacket1 0x6600⟩,
      ⟨extendPacket1 0x13, extendPacket1 0x39, extendPacket1 0x303⟩], [
      ⟨0, 1, extendPacket1 0x6019⟩,
      ⟨0, 2, extendPacket1 0x208a⟩,
      ⟨0, 3, extendPacket1 0x6180⟩,
      ⟨0, 4, extendPacket1 0x6001⟩,
      ⟨0, 5, extendPacket1 0x408b⟩,
      ⟨1, 2, extendPacket1 0x181⟩,
      ⟨2, 3, extendPacket1 0x6781⟩,
      ⟨2, 5, extendPacket1 0x210b⟩,
      ⟨3, 5, extendPacket1 0x601⟩,
      ⟨4, 5, extendPacket1 0x601⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0xa4, extendPacket1 0x2, extendPacket1 0x6018⟩,
      ⟨extendPacket1 0x48, extendPacket1 0x4, extendPacket1 0x6180⟩,
      ⟨extendPacket1 0x46, extendPacket1 0x13, extendPacket1 0x1e⟩,
      ⟨extendPacket1 0xaa, extendPacket1 0x15, extendPacket1 0x186⟩], [
      ⟨0, 1, extendPacket1 0x40bf⟩,
      ⟨0, 2, extendPacket1 0x49cf⟩,
      ⟨0, 4, extendPacket1 0x8e9⟩,
      ⟨1, 2, extendPacket1 0x2863⟩,
      ⟨1, 4, extendPacket1 0x8dd⟩,
      ⟨2, 4, extendPacket1 0x1ad⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x2a, extendPacket1 0x5, extendPacket1 0x1980⟩,
      ⟨extendPacket1 0x15, extendPacket1 0xa, extendPacket1 0x909⟩,
      ⟨extendPacket1 0x1d, extendPacket1 0x2e, extendPacket1 0x1089⟩], [
      ⟨0, 1, extendPacket1 0x6001⟩,
      ⟨0, 2, extendPacket1 0x7981⟩,
      ⟨1, 2, extendPacket1 0x388b⟩,
      ⟨1, 3, extendPacket1 0x6180⟩,
      ⟨1, 5, extendPacket1 0x208a⟩,
      ⟨2, 3, extendPacket1 0x7981⟩,
      ⟨2, 5, extendPacket1 0x31cf⟩,
      ⟨3, 5, extendPacket1 0x181⟩]⟩]⟩

theorem packet1_ok : packet1.valid 4 3858 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3858 ledger0.rates packet1 = true)

def block1 : Section.Block 4 3858 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩

theorem paid1 : Section.Scores.paid block1 = true :=
  by kernel_check_true

def extendPacket2 := widen 8 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 8 0 [0x61], 7, ![
    ⟨extendPacket2 0x62, extendPacket2 0x6002⟩,
    ⟨extendPacket2 0x74, extendPacket2 0x7e08⟩,
    ⟨extendPacket2 0x8, extendPacket2 0x7f80⟩,
    ⟨extendPacket2 0x80, extendPacket2 0x1824⟩,
    ⟨extendPacket2 0xb1, extendPacket2 0x4d01⟩,
    ⟨extendPacket2 0x90, extendPacket2 0x1830⟩,
    ⟨extendPacket2 0xe0, extendPacket2 0x1e40⟩], [
    ⟨16, [
      ⟨extendPacket2 0x6, extendPacket2 0x2b, extendPacket2 0x1e⟩,
      ⟨extendPacket2 0x2, extendPacket2 0x49, extendPacket2 0x66⟩,
      ⟨extendPacket2 0x4, extendPacket2 0x62, extendPacket2 0x78⟩], [
      ⟨0, 1, extendPacket2 0x408b⟩,
      ⟨0, 2, extendPacket2 0x349⟩,
      ⟨0, 4, extendPacket2 0x6180⟩,
      ⟨0, 5, extendPacket2 0x20be⟩,
      ⟨0, 6, extendPacket2 0x2242⟩,
      ⟨1, 3, extendPacket2 0x2fc⟩,
      ⟨1, 4, extendPacket2 0x6600⟩,
      ⟨1, 5, extendPacket2 0x2242⟩,
      ⟨1, 6, extendPacket2 0x4c9⟩,
      ⟨2, 6, extendPacket2 0x210b⟩,
      ⟨3, 5, extendPacket2 0x34⟩,
      ⟨3, 6, extendPacket2 0x2fc⟩,
      ⟨4, 6, extendPacket2 0x780⟩,
      ⟨5, 6, extendPacket2 0x2fc⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x45, extendPacket2 0x1a, extendPacket2 0x2d⟩,
      ⟨extendPacket2 0x4d, extendPacket2 0x1e, extendPacket2 0x2d⟩], [
      ⟨1, 2, extendPacket2 0x548⟩,
      ⟨1, 4, extendPacket2 0x780⟩,
      ⟨2, 3, extendPacket2 0x34⟩,
      ⟨2, 4, extendPacket2 0x601⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x43, extendPacket2 0x31, extendPacket2 0x33⟩,
      ⟨extendPacket2 0x4b, extendPacket2 0x35, extendPacket2 0x33⟩], [
      ⟨0, 1, extendPacket2 0x6001⟩,
      ⟨0, 2, extendPacket2 0x210b⟩,
      ⟨0, 4, extendPacket2 0x6180⟩,
      ⟨1, 2, extendPacket2 0x2443⟩,
      ⟨1, 4, extendPacket2 0x6600⟩,
      ⟨2, 4, extendPacket2 0x601⟩,
      ⟨2, 5, extendPacket2 0x34⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x47, extendPacket2 0x53, extendPacket2 0x4b⟩,
      ⟨extendPacket2 0x4f, extendPacket2 0x57, extendPacket2 0x4b⟩], [
      ⟨0, 1, extendPacket2 0x6001⟩,
      ⟨0, 2, extendPacket2 0x210b⟩,
      ⟨0, 4, extendPacket2 0x6180⟩,
      ⟨1, 2, extendPacket2 0x270a⟩,
      ⟨1, 4, extendPacket2 0x6180⟩,
      ⟨1, 6, extendPacket2 0x601⟩,
      ⟨2, 4, extendPacket2 0x601⟩,
      ⟨2, 6, extendPacket2 0x349⟩,
      ⟨4, 6, extendPacket2 0x780⟩]⟩]⟩

theorem packet2_ok : packet2.valid 4 3858 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3858 ledger0.rates packet2 = true)

def block2 : Section.Block 4 3858 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩

theorem paid2 : Section.Scores.paid block2 = true :=
  by kernel_check_true

def packets : List (Section.Scores.Priced 4 3858) := [⟨block0, ⟨paid0⟩⟩, ⟨block1, ⟨paid1⟩⟩, ⟨block2, ⟨paid2⟩⟩]

def guard := Section.Scores.guard packets

theorem guard_ok : Pivot.Spaces.Safe 4 3858 guard :=
  Section.Scores.safe patterns4 packets


end Representatives
end Levine.ChartWalshPrice.SignedPivot4_3858
