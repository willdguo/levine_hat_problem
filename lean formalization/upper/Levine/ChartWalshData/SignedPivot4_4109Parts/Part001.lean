import Levine.ChartWalshData.SignedPivot4_4109Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_4109

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives

open LocalDoubleCut.Polar.Batch

def exterior0 : PhysicalCutMasks.Exterior.Certificate :=
  ⟨0x100010001000100010001000100010001000100010001000100010001, 0x40000000300000004000000030000000300000003000000030000000300000003000000030000000300000003000000040000000300000001000000030000000300000003000000038000000280000002800000028000000300000002000000020000000300000002800000028000000380000002800000020000000200000004000000030000000380000002800000018000000300000003800000028000000300000003000000028000000280000003000000030000000280000002800000040000000300000003000000030000000280000002800000038000000280000003000000030000000180000003000000038000000280000002800000028000000400000003800000038000000180000003000000038000000380000003000000030000000380000003800000030000000300000002800000028000000300000004000000038000000300000002800000038000000300000003800000030000000300000003800000030000000380000003800000018000000280000003000000040000000280000003000000028000000300000003800000030000000280000003000000028000000300000003800000030000000280000001800000028000000380000003000000030000000280000003000000038000000380000002000000028000000300000003000000038000000300000002800000028000000200000004000000038000000380000003000000038000000300000001800000038000000300000002800000038000000300000003800000030000000300000002800000038000000400000003800000030000000380000003000000028000000300000002800000030000000380000003000000038000000300000003800000018000000400000003800000030000000280000002800000030000000280000003000000030000000280000003000000028000000280000003000000038000000180000004000000038000000280000003000000030000000280000002800000030000000300000002800000028000000300000003000000028000000380000001800000038000000380000003800000028000000300000003000000030000000400000003800000038000000380000002800000030000000300000003000000018000000380000003800000030000000300000003800000028000000300000004000000038000000380000003000000030000000380000002800000030000000180000004000000030000000380000003800000038000000380000003000000040000000400000003000000038000000380000003800000038000000300000001000000040000000400000004000000040000000400000004000000040000000400000004000000040000000400000004000000040000000400000004000000000⟩

def planes0 : List ℕ := [0x0, 0x0, 0x0, 0x3c3c3b330f2f76665a5e555796966b69aaab5a5b6667f0f1cccd3c3c0000, 0x5ff7e2486ecc72f87ff96ffd2ebaee787fbebd7f65a7599beeeffafb7e7f0000, 0x5ff5ffff77ff7fdf6fff7ffb7ffdffff7dffbffe7ffe7ffefefefefe7e7e0000, 0xa00800008000800080008000800000008000400080008000010001008180fffe]

theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 4109) exterior0 = true :=
  by kernel_check_true

theorem planes0_ok : Section.scoreCheck 4 exterior0 planes0 = true :=
  by kernel_check_true

def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x20002000000000000000000000000000000002a008a00, 0x4488000000000000000000000000000000400000000000000000000000408040, 0x80000000000000000010000000000000010200000000000000000000000240, 0x500000000000000000001000000000000040000000000000000000002050a040, 0x10200000000000000000000000240, 0x1408000000000000000200020000000000000000000000000000000008102810, 0x2008210, 0x5000000000000000000010000000000000000200000000000000000002000800, 0x0, 0x1080000000000000000200020000000000010000000000000000000420000004, 0x488000000000000000000000000000000400000000000000000000408400004, 0x10000000000000010000008000010, 0x200020000000000400000000000000010000000502010, 0x4000000000000000000000000000000000000200000000000010000402000004, 0x408000000000000000010000000000000000000000000000010000420102804]

theorem rate0_0_ok : Section.Common.valid 4 4109 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 4109 exterior0 rate0_0 = true)

def rates0 : Section.Rates := [rate0_0]

theorem rates0_ok : rates0.all (Section.Common.valid 4 4109 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl

def ledger0 : Section.Ledger 4 4109 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [], 8, ![
    ⟨extendPacket0 0xf1, extendPacket0 0x1801⟩,
    ⟨extendPacket0 0x22, extendPacket0 0x6602⟩,
    ⟨extendPacket0 0x34, extendPacket0 0x7808⟩,
    ⟨extendPacket0 0x88, extendPacket0 0x3880⟩,
    ⟨extendPacket0 0x40, extendPacket0 0xa24⟩,
    ⟨extendPacket0 0x50, extendPacket0 0xa30⟩,
    ⟨extendPacket0 0x60, extendPacket0 0xa40⟩,
    ⟨extendPacket0 0x80, extendPacket0 0x4700⟩], [
    ⟨16, [
      ⟨extendPacket0 0x22, extendPacket0 0x2, extendPacket0 0x6600⟩,
      ⟨extendPacket0 0x34, extendPacket0 0x4, extendPacket0 0x7800⟩,
      ⟨extendPacket0 0xb1, extendPacket0 0x11, extendPacket0 0x1221⟩,
      ⟨extendPacket0 0x1b, extendPacket0 0x1b, extendPacket0 0xc21⟩], [
      ⟨0, 1, extendPacket0 0x2d55⟩,
      ⟨0, 2, extendPacket0 0x1854⟩,
      ⟨0, 3, extendPacket0 0x2857⟩,
      ⟨0, 4, extendPacket0 0x1b02⟩,
      ⟨1, 2, extendPacket0 0x6180⟩,
      ⟨1, 3, extendPacket0 0x654⟩,
      ⟨1, 4, extendPacket0 0x660⟩,
      ⟨3, 4, extendPacket0 0x362⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x6, extendPacket0 0x36, extendPacket0 0x1e⟩,
      ⟨extendPacket0 0x69, extendPacket0 0x39, extendPacket0 0x2094⟩,
      ⟨extendPacket0 0x19, extendPacket0 0x49, extendPacket0 0x20c1⟩,
      ⟨extendPacket0 0xf, extendPacket0 0x4f, extendPacket0 0x4b⟩], [
      ⟨0, 1, extendPacket0 0xb8b⟩,
      ⟨0, 2, extendPacket0 0x8dd⟩,
      ⟨0, 4, extendPacket0 0x1b36⟩,
      ⟨0, 5, extendPacket0 0x34⟩,
      ⟨1, 2, extendPacket0 0x2b01⟩,
      ⟨1, 3, extendPacket0 0x6a0b⟩,
      ⟨1, 4, extendPacket0 0x20be⟩,
      ⟨1, 5, extendPacket0 0x20be⟩,
      ⟨1, 6, extendPacket0 0x2857⟩,
      ⟨2, 3, extendPacket0 0x695d⟩,
      ⟨2, 4, extendPacket0 0x13df⟩,
      ⟨2, 5, extendPacket0 0x8dd⟩,
      ⟨2, 6, extendPacket0 0x8dd⟩,
      ⟨3, 4, extendPacket0 0x8dd⟩,
      ⟨3, 5, extendPacket0 0x8dd⟩,
      ⟨3, 6, extendPacket0 0xb8b⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xf7, extendPacket0 0x37, extendPacket0 0x606⟩,
      ⟨extendPacket0 0xac, extendPacket0 0x3c, extendPacket0 0x408c⟩,
      ⟨extendPacket0 0xfe, extendPacket0 0x4e, extendPacket0 0x208a⟩,
      ⟨extendPacket0 0x2, extendPacket0 0x52, extendPacket0 0x6600⟩], [
      ⟨0, 1, extendPacket0 0x502⟩,
      ⟨0, 4, extendPacket0 0x356⟩,
      ⟨1, 2, extendPacket0 0x4408⟩,
      ⟨1, 3, extendPacket0 0x49d7⟩,
      ⟨1, 4, extendPacket0 0x20be⟩,
      ⟨1, 5, extendPacket0 0x476a⟩,
      ⟨1, 6, extendPacket0 0x4f83⟩,
      ⟨2, 3, extendPacket0 0x2857⟩,
      ⟨2, 4, extendPacket0 0x8e9⟩,
      ⟨2, 5, extendPacket0 0x8e9⟩,
      ⟨2, 6, extendPacket0 0xb8b⟩,
      ⟨3, 4, extendPacket0 0xbbf⟩,
      ⟨3, 5, extendPacket0 0x8e9⟩,
      ⟨3, 6, extendPacket0 0xb8b⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xa1, extendPacket0 0x21, extendPacket0 0x1221⟩,
      ⟨extendPacket0 0x4, extendPacket0 0x64, extendPacket0 0x1860⟩,
      ⟨extendPacket0 0x70, extendPacket0 0x70, extendPacket0 0xa14⟩,
      ⟨extendPacket0 0x9, extendPacket0 0x79, extendPacket0 0x55⟩], [
      ⟨0, 1, extendPacket0 0x23dc⟩,
      ⟨0, 2, extendPacket0 0x1854⟩,
      ⟨0, 3, extendPacket0 0x2857⟩,
      ⟨0, 4, extendPacket0 0x13df⟩,
      ⟨0, 5, extendPacket0 0x34⟩,
      ⟨0, 6, extendPacket0 0x13df⟩,
      ⟨1, 2, extendPacket0 0x2b01⟩,
      ⟨1, 3, extendPacket0 0x2b01⟩,
      ⟨2, 3, extendPacket0 0x2857⟩,
      ⟨2, 4, extendPacket0 0x1860⟩,
      ⟨2, 6, extendPacket0 0x356⟩,
      ⟨3, 4, extendPacket0 0x34⟩,
      ⟨3, 5, extendPacket0 0x34⟩,
      ⟨3, 6, extendPacket0 0x356⟩,
      ⟨4, 6, extendPacket0 0x362⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x16, extendPacket0 0x6, extendPacket0 0x140a⟩,
      ⟨extendPacket0 0xd, extendPacket0 0x1d, extendPacket0 0x5028⟩,
      ⟨extendPacket0 0xfa, extendPacket0 0x2a, extendPacket0 0x4422⟩], [
      ⟨0, 1, extendPacket0 0x79d4⟩,
      ⟨0, 2, extendPacket0 0x208a⟩,
      ⟨0, 3, extendPacket0 0x1854⟩,
      ⟨0, 4, extendPacket0 0x1860⟩,
      ⟨1, 2, extendPacket0 0x6c5f⟩,
      ⟨1, 3, extendPacket0 0x6c5f⟩,
      ⟨1, 4, extendPacket0 0x4a81⟩,
      ⟨1, 5, extendPacket0 0x476a⟩,
      ⟨2, 3, extendPacket0 0x695d⟩,
      ⟨2, 4, extendPacket0 0x8e9⟩,
      ⟨4, 5, extendPacket0 0x362⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xfc, extendPacket0 0x1c, extendPacket0 0x2a8⟩,
      ⟨extendPacket0 0xb, extendPacket0 0x2b, extendPacket0 0x40a1⟩,
      ⟨extendPacket0 0x1d, extendPacket0 0x2d, extendPacket0 0x4209⟩], [
      ⟨0, 1, extendPacket0 0x2b01⟩,
      ⟨0, 2, extendPacket0 0x8dd⟩,
      ⟨0, 3, extendPacket0 0x208a⟩,
      ⟨0, 4, extendPacket0 0x1860⟩,
      ⟨1, 2, extendPacket0 0x6180⟩,
      ⟨1, 3, extendPacket0 0x6180⟩,
      ⟨1, 4, extendPacket0 0x8e9⟩,
      ⟨2, 3, extendPacket0 0x6180⟩,
      ⟨2, 4, extendPacket0 0x1089⟩,
      ⟨2, 5, extendPacket0 0x8e9⟩,
      ⟨3, 4, extendPacket0 0x8e9⟩,
      ⟨3, 5, extendPacket0 0x8e9⟩,
      ⟨4, 5, extendPacket0 0x362⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x76, extendPacket0 0x46, extendPacket0 0x140a⟩,
      ⟨extendPacket0 0xf3, extendPacket0 0x53, extendPacket0 0x4422⟩,
      ⟨extendPacket0 0x14, extendPacket0 0x54, extendPacket0 0x5028⟩], [
      ⟨0, 1, extendPacket0 0x5f0a⟩,
      ⟨0, 4, extendPacket0 0x362⟩,
      ⟨1, 2, extendPacket0 0x475e⟩,
      ⟨1, 4, extendPacket0 0xdeb⟩,
      ⟨2, 4, extendPacket0 0x13eb⟩]⟩]⟩

theorem packet0_ok : packet0.valid 4 4109 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4109 ledger0.rates packet0 = true)

def block0 : Section.Block 4 4109 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩

theorem paid0 : Section.Scores.paid block0 = true :=
  by kernel_check_true

def packets : List (Section.Scores.Priced 4 4109) := [⟨block0, ⟨paid0⟩⟩]

def guard := Section.Scores.guard packets

theorem guard_ok : Pivot.Spaces.Safe 4 4109 guard :=
  Section.Scores.safe patterns4 packets


end Representatives
end Levine.ChartWalshPrice.SignedPivot4_4109
