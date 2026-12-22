import Levine.ChartWalshData.SignedPivot4_3439Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_3439

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives

open LocalDoubleCut.Polar.Batch

def exterior0 : PhysicalCutMasks.Exterior.Certificate :=
  ⟨0x100010001000100010001000100010001000100010001000100010001, 0x40000000380000003800000030000000380000003000000030000000280000003000000028000000380000003000000038000000300000001800000038000000380000004000000038000000300000003800000030000000380000001800000028000000300000003800000030000000380000003000000028000000300000004000000030000000280000002800000028000000280000003000000020000000300000002000000028000000280000002800000028000000200000003000000040000000400000003000000030000000300000003000000040000000100000003000000030000000300000003000000030000000300000003000000030000000380000003800000038000000380000003000000030000000300000003000000030000000300000004000000018000000380000003800000028000000280000003000000030000000280000003800000030000000200000002800000028000000280000002800000030000000200000003800000028000000200000002000000040000000380000003000000038000000280000003000000038000000300000003800000030000000380000001800000030000000380000003000000028000000380000003000000020000000380000002800000020000000300000002800000030000000280000002800000020000000300000002800000028000000200000004000000040000000400000001000000038000000380000003800000038000000380000003800000038000000380000003000000030000000300000003000000038000000380000003000000020000000380000002800000030000000300000003000000030000000280000003800000030000000200000002800000028000000380000003000000038000000200000003000000038000000300000002800000030000000280000003000000038000000280000003000000028000000200000003800000030000000300000002800000038000000300000003000000028000000300000002800000028000000400000003000000028000000280000001800000038000000300000003000000028000000300000002800000028000000400000003800000030000000300000002800000030000000280000002800000018000000380000004000000038000000300000003800000030000000380000004000000038000000400000003800000030000000380000003000000038000000100000004000000030000000380000003800000038000000380000003000000040000000400000003000000038000000380000003800000038000000300000001000000040000000400000004000000040000000400000004000000040000000400000004000000040000000400000004000000040000000400000004000000000⟩

def planes0 : List ℕ := [0x0, 0x0, 0x0, 0x696babaa3c3c0000f01f33cc5ab599660ff0cc33a55a99679697aaaa3c3c0000, 0x7ebfbf7d42813dffffdcd82877fed2881fffebd8eeb4ee89e8e9bebf7e7f0000, 0x7ffdbeff7fff3cffffcfffff7fefffff0fffffffffffffeefefebebe7e7e0000, 0x800040008000c2000020000080000000e000000000000010010041408180fffe]

theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 3439) exterior0 = true :=
  by kernel_check_true

theorem planes0_ok : Section.scoreCheck 4 exterior0 planes0 = true :=
  by kernel_check_true

def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x2028000200000800000002000000000000000000808000080020, 0x8000000000000000000800000000000000000000000000048440000000, 0x200000020000200000000000000020000000000000000040400002020, 0x8000002000000000000000000000000000000000000000901040002020, 0x200000008000000000000000000000000000000000000101000000000, 0x2020000000000000000000000080020, 0x0, 0x800000000000000000000000000800008000100, 0x2001000200000000000002100000000000000000008040080000, 0x200000000000000000000000000020000000000000000108400402040, 0x8000000009000200000800000000100000000000000000100408400140, 0x200002000000000000000000000000000000000000000041008400140, 0x8000000021000000000000000000100000000000000000841000402040, 0x2000000000000000000000000080000, 0x29000000000000000000120000000000000000000048000100]

theorem rate0_0_ok : Section.Common.valid 4 3439 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 3439 exterior0 rate0_0 = true)

def rates0 : Section.Rates := [rate0_0]

theorem rates0_ok : rates0.all (Section.Common.valid 4 3439 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl

def ledger0 : Section.Ledger 4 3439 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [], 8, ![
    ⟨extendPacket0 0xf1, extendPacket0 0xa01⟩,
    ⟨extendPacket0 0x62, extendPacket0 0x6102⟩,
    ⟨extendPacket0 0x74, extendPacket0 0x7f08⟩,
    ⟨extendPacket0 0x8, extendPacket0 0x7f80⟩,
    ⟨extendPacket0 0x40, extendPacket0 0x704⟩,
    ⟨extendPacket0 0xc0, extendPacket0 0x5f20⟩,
    ⟨extendPacket0 0x50, extendPacket0 0x710⟩,
    ⟨extendPacket0 0xe0, extendPacket0 0x5f40⟩], [
    ⟨16, [
      ⟨extendPacket0 0xe7, extendPacket0 0x7, extendPacket0 0x140a⟩,
      ⟨extendPacket0 0xc0, extendPacket0 0x20, extendPacket0 0x5500⟩,
      ⟨extendPacket0 0x27, extendPacket0 0x27, extendPacket0 0x303⟩,
      ⟨extendPacket0 0x71, extendPacket0 0x31, extendPacket0 0x4224⟩,
      ⟨extendPacket0 0x5, extendPacket0 0x35, extendPacket0 0x2d⟩], [
      ⟨0, 1, extendPacket0 0x43e9⟩,
      ⟨0, 2, extendPacket0 0x1414⟩,
      ⟨0, 4, extendPacket0 0x8e9⟩,
      ⟨1, 2, extendPacket0 0x16e9⟩,
      ⟨1, 4, extendPacket0 0x6060⟩,
      ⟨1, 5, extendPacket0 0x303⟩,
      ⟨2, 4, extendPacket0 0x2a9e⟩,
      ⟨2, 5, extendPacket0 0x15ea⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x8, extendPacket0 0x8, extendPacket0 0x4c80⟩,
      ⟨extendPacket0 0x9b, extendPacket0 0xb, extendPacket0 0x483⟩,
      ⟨extendPacket0 0x1e, extendPacket0 0xe, extendPacket0 0x410a⟩,
      ⟨extendPacket0 0xcd, extendPacket0 0x1d, extendPacket0 0x909⟩], [
      ⟨0, 1, extendPacket0 0x303⟩,
      ⟨0, 2, extendPacket0 0xdeb⟩,
      ⟨0, 3, extendPacket0 0x1fe⟩,
      ⟨0, 4, extendPacket0 0x8e9⟩,
      ⟨1, 2, extendPacket0 0x46eb⟩,
      ⟨1, 3, extendPacket0 0x2fd⟩,
      ⟨1, 4, extendPacket0 0x2389⟩,
      ⟨2, 4, extendPacket0 0x208a⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x2f, extendPacket0 0x2f, extendPacket0 0x1089⟩,
      ⟨extendPacket0 0x1b, extendPacket0 0x3b, extendPacket0 0x4c80⟩,
      ⟨extendPacket0 0xc3, extendPacket0 0x43, extendPacket0 0x4411⟩,
      ⟨extendPacket0 0x24, extendPacket0 0x44, extendPacket0 0x1818⟩], [
      ⟨0, 1, extendPacket0 0xa14⟩,
      ⟨0, 2, extendPacket0 0x19ff⟩,
      ⟨0, 3, extendPacket0 0x917⟩,
      ⟨0, 4, extendPacket0 0xbea⟩,
      ⟨0, 5, extendPacket0 0x917⟩,
      ⟨0, 6, extendPacket0 0x2fd⟩,
      ⟨1, 2, extendPacket0 0x10e8⟩,
      ⟨1, 3, extendPacket0 0x4114⟩,
      ⟨1, 4, extendPacket0 0x6060⟩,
      ⟨1, 5, extendPacket0 0x629d⟩,
      ⟨1, 6, extendPacket0 0x4114⟩,
      ⟨2, 3, extendPacket0 0x15ea⟩,
      ⟨2, 4, extendPacket0 0x2e62⟩,
      ⟨2, 5, extendPacket0 0x349e⟩,
      ⟨2, 6, extendPacket0 0x1ffe⟩,
      ⟨3, 4, extendPacket0 0x8e9⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xd, extendPacket0 0x3d, extendPacket0 0x120c⟩,
      ⟨extendPacket0 0x2c, extendPacket0 0x4c, extendPacket0 0x618⟩,
      ⟨extendPacket0 0xe1, extendPacket0 0x51, extendPacket0 0xa14⟩,
      ⟨extendPacket0 0x6, extendPacket0 0x56, extendPacket0 0x1e00⟩], [
      ⟨0, 1, extendPacket0 0xa14⟩,
      ⟨0, 2, extendPacket0 0x1afc⟩,
      ⟨0, 4, extendPacket0 0xbea⟩,
      ⟨0, 6, extendPacket0 0x1fe⟩,
      ⟨1, 2, extendPacket0 0x1414⟩,
      ⟨1, 4, extendPacket0 0x2389⟩,
      ⟨1, 5, extendPacket0 0x2389⟩,
      ⟨2, 3, extendPacket0 0x1414⟩,
      ⟨2, 4, extendPacket0 0x2c9f⟩,
      ⟨2, 5, extendPacket0 0x329f⟩,
      ⟨2, 6, extendPacket0 0x1afc⟩,
      ⟨3, 4, extendPacket0 0x917⟩,
      ⟨3, 6, extendPacket0 0x917⟩,
      ⟨4, 5, extendPacket0 0x917⟩,
      ⟨4, 6, extendPacket0 0x1fe⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x74, extendPacket0 0x4, extendPacket0 0x5500⟩,
      ⟨extendPacket0 0xb1, extendPacket0 0x11, extendPacket0 0x505⟩,
      ⟨extendPacket0 0xc5, extendPacket0 0x15, extendPacket0 0x5005⟩], [
      ⟨0, 1, extendPacket0 0x4114⟩,
      ⟨0, 2, extendPacket0 0x1717⟩,
      ⟨0, 4, extendPacket0 0xbea⟩,
      ⟨1, 4, extendPacket0 0x6060⟩,
      ⟨2, 4, extendPacket0 0x3f74⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x16, extendPacket0 0x6, extendPacket0 0x1e00⟩,
      ⟨extendPacket0 0x22, extendPacket0 0x12, extendPacket0 0x606⟩,
      ⟨extendPacket0 0x2a, extendPacket0 0x1a, extendPacket0 0x1806⟩], [
      ⟨0, 2, extendPacket0 0xa14⟩,
      ⟨0, 3, extendPacket0 0xa14⟩,
      ⟨1, 3, extendPacket0 0x303⟩,
      ⟨1, 4, extendPacket0 0x2389⟩,
      ⟨2, 3, extendPacket0 0x1215⟩,
      ⟨2, 4, extendPacket0 0x3663⟩,
      ⟨3, 4, extendPacket0 0x917⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x13, extendPacket0 0x33, extendPacket0 0x2121⟩,
      ⟨extendPacket0 0x79, extendPacket0 0x39, extendPacket0 0x2121⟩], [
      ⟨0, 1, extendPacket0 0x2fd⟩,
      ⟨0, 3, extendPacket0 0x303⟩,
      ⟨0, 4, extendPacket0 0xbea⟩,
      ⟨1, 3, extendPacket0 0x2174⟩,
      ⟨1, 4, extendPacket0 0x2389⟩,
      ⟨1, 5, extendPacket0 0x2174⟩,
      ⟨2, 3, extendPacket0 0x303⟩,
      ⟨2, 4, extendPacket0 0x2b60⟩,
      ⟨3, 5, extendPacket0 0x2174⟩]⟩]⟩

theorem packet0_ok : packet0.valid 4 3439 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3439 ledger0.rates packet0 = true)

def block0 : Section.Block 4 3439 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩

theorem paid0 : Section.Scores.paid block0 = true :=
  by kernel_check_true

def packets : List (Section.Scores.Priced 4 3439) := [⟨block0, ⟨paid0⟩⟩]

def guard := Section.Scores.guard packets

theorem guard_ok : Pivot.Spaces.Safe 4 3439 guard :=
  Section.Scores.safe patterns4 packets


end Representatives
end Levine.ChartWalshPrice.SignedPivot4_3439
