import Levine.ChartWalshData.SignedPivot4_4529Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_4529

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives

open LocalDoubleCut.Polar.Batch

def fill := widen 8 0 0

def blocks := masks 8 0 [
  ]

def casesByBlock : System 3 :=
  ⟨![
  ⟨fill 0x52, fill 0x6032⟩,
  ⟨fill 0x84, fill 0x3a38⟩,
  ⟨fill 0x68, fill 0x7880⟩], [
  ⟨0, 1, fill 0x6dc0⟩,
  ⟨0, 2, fill 0x281c⟩,
  ⟨1, 2, fill 0x6556⟩]⟩

theorem noGraph : casesByBlock.test 4 4529 0 blocks = true := by kernel_check_true

def blockGate (a b : ℕ) := decide (a < 1) && (lane 8 a blocks == b)

theorem blockGate_ok : Pivot.Spaces.Safe 4 4529 blockGate :=
  LocalDoubleCut.Polar.Batch.safe patterns4 casesByBlock noGraph

open LocalDoubleCut.Polar.Batch

def exterior0 : PhysicalCutMasks.Exterior.Certificate :=
  ⟨0x100010001000100010001000100010001000100010001000100010001, 0x40000000300000004000000030000000380000003800000038000000380000003800000038000000380000003800000040000000300000001000000030000000300000003000000038000000280000003000000030000000380000002800000028000000380000003000000030000000380000002800000020000000200000003800000028000000300000003000000028000000380000003000000030000000380000002800000030000000300000003800000028000000200000002000000038000000380000003800000038000000300000004000000040000000300000003800000038000000380000003800000040000000300000003000000010000000400000002000000028000000280000003000000030000000280000002800000028000000280000003000000030000000280000002800000020000000200000004000000030000000300000003000000038000000380000003800000028000000280000003800000038000000380000003000000030000000300000001800000038000000280000002800000028000000300000003000000020000000300000002800000028000000380000002800000030000000200000002000000020000000380000003800000030000000300000003800000038000000300000003000000028000000380000004000000030000000380000002800000030000000180000003800000028000000300000002000000030000000300000002800000028000000300000002000000028000000380000002800000028000000200000002000000038000000380000003800000028000000380000003800000038000000280000003000000030000000300000004000000030000000300000003000000018000000300000003000000030000000200000003000000030000000200000003000000030000000200000003000000030000000300000002000000020000000200000003000000040000000380000002800000038000000380000003000000030000000300000003000000038000000380000003800000028000000300000001800000038000000280000003800000028000000380000002800000028000000380000003000000030000000300000003000000030000000300000002000000020000000380000003800000040000000300000004000000030000000380000003800000030000000400000003800000038000000380000003800000030000000100000004000000030000000380000003800000038000000380000003000000040000000400000003000000038000000380000003800000038000000300000001000000040000000400000004000000040000000400000004000000040000000400000004000000040000000400000004000000040000000400000004000000000⟩

def planes0 : List ℕ := [0x0, 0x0, 0x0, 0xff033ccccccf0f033cc0ff1f0f0cccdc33cff0100003c3dff00c33c3c3c0000, 0x5ff7ee78b7b8f9f70c307e7f8d28ff5bac90eeefedb8affba9fcd7bf7e7f0000, 0x5ff5fffffffff9f67fff7ffeffffffdeffffffeeffffbffeffffd7be7e7e0000, 0xa00800000000060880008000000000200000001000004000000028408180fffe]

theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 4529) exterior0 = true :=
  by kernel_check_true

theorem planes0_ok : Section.scoreCheck 4 exterior0 planes0 = true :=
  by kernel_check_true

def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x200800000000000000000000000000000000000000880a200808, 0x40c000000000044000000000000000000000000000000040000008c080c0800, 0x10000000000040000000000000000400000000000000040000000400000000, 0x2040000000000000000000000000000000000000108000300010, 0x420000000000048000000000000000000000000000000000000100000000810, 0x43c0000000000040000000000000004000000000000000000001000083c080c, 0x2000004, 0x40000000000200000000100000000000000000000000000000010000e000100, 0x8000000000000000000000000000000000000000004280000, 0x400000000000400000000000000000000000000000000000010840004000c, 0x418000000000000000001000000000400000000000000000000100408200104, 0x2000000000000000000000000000000000010000000000000000800c200010, 0x2008000001000000000000000100000000000000000804180118, 0x14000000000004000001000000000400000100000000040000000802040100, 0x428000000000000000000000000000000000100000000040000008008100000]

theorem rate0_0_ok : Section.Common.valid 4 4529 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 4529 exterior0 rate0_0 = true)

def rates0 : Section.Rates := [rate0_0]

theorem rates0_ok : rates0.all (Section.Common.valid 4 4529 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl

def ledger0 : Section.Ledger 4 4529 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 8 1 [0x720016, 0x64006a], 3, ![
    ⟨extendPacket0 0x10001, extendPacket0 0x55555555⟩,
    ⟨extendPacket0 0x8000e, extendPacket0 0x7f80619e⟩,
    ⟨extendPacket0 0x120014, extendPacket0 0x6672786c⟩], [
    ⟨16, [
      ⟨extendPacket0 0x130015, extendPacket0 0x50005, extendPacket0 0x11220c21⟩,
      ⟨extendPacket0 0x1a001b, extendPacket0 0x60007, extendPacket0 0x19800c21⟩,
      ⟨extendPacket0 0x1b0015, extendPacket0 0x70005, extendPacket0 0x8a20000⟩], [
      ⟨0, 1, extendPacket0 0x3d920e4d⟩,
      ⟨0, 2, extendPacket0 0x2580001e⟩,
      ⟨1, 2, extendPacket0 0x5330e74⟩]⟩]⟩

theorem packet0_ok : packet0.valid 4 4529 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4529 ledger0.rates packet0 = true)

def block0 : Section.Block 4 4529 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩

theorem paid0 : Section.Scores.paid block0 = true :=
  by kernel_check_true

def extendPacket1 := widen 8 2 0

def packet1 : Section.Packet :=
  ⟨2, masks 8 2 [0xa400a40064006a], 7, ![
    ⟨extendPacket1 0xf100f100f100f1, extendPacket1 0x1001100110011001⟩,
    ⟨extendPacket1 0x52005200920084, extendPacket1 0x6032603224323a38⟩,
    ⟨extendPacket1 0xa800a800680052, extendPacket1 0x3c803c8078806032⟩,
    ⟨extendPacket1 0x10001000100010, extendPacket1 0x14001400140014⟩,
    ⟨extendPacket1 0x84008400440080, extendPacket1 0x3a383a387e384240⟩,
    ⟨extendPacket1 0x40004000600060, extendPacket1 0x640064007000700⟩,
    ⟨extendPacket1 0xa000a0008000a8, extendPacket1 0x4300430042403c80⟩], [
    ⟨16, [
      ⟨extendPacket1 0xa800a800fa0027, extendPacket1 0x4000400060007, extendPacket1 0x3480348044224803⟩,
      ⟨extendPacket1 0xfa00fa000b0042, extendPacket1 0x600060007000c, extendPacket1 0x4b004b000336006⟩,
      ⟨extendPacket1 0x2c002c008200c6, extendPacket1 0x140014000a000e, extendPacket1 0x61806182424001e⟩,
      ⟨extendPacket1 0xcd00cd00270004, extendPacket1 0x1d001d00130012, extendPacket1 0x1089108942091818⟩,
      ⟨extendPacket1 0x19001900c60023, extendPacket1 0x250025001a0015, extendPacket1 0x20c120c1001e3003⟩,
      ⟨extendPacket1 0x2000200f20027, extendPacket1 0x2a002a00220007, extendPacket1 0x660066022220000⟩], [
      ⟨0, 1, extendPacket1 0x20942094002a3895⟩,
      ⟨0, 2, extendPacket1 0x5041405c⟩,
      ⟨0, 3, extendPacket1 0x1089108900000000⟩,
      ⟨0, 4, extendPacket1 0x13df13df13df1089⟩,
      ⟨0, 5, extendPacket1 0x13c113c100000000⟩,
      ⟨1, 2, extendPacket1 0x20a020a00514585d⟩,
      ⟨1, 3, extendPacket1 0x25aa20be⟩,
      ⟨1, 4, extendPacket1 0x209420940642388b⟩,
      ⟨1, 5, extendPacket1 0x37c037c26e20000⟩,
      ⟨2, 3, extendPacket1 0x4c004c000004068⟩,
      ⟨2, 4, extendPacket1 0x23c223c25041001e⟩,
      ⟨2, 5, extendPacket1 0x34c334c300000000⟩,
      ⟨3, 4, extendPacket1 0x2a002a001e0000⟩,
      ⟨3, 5, extendPacket1 0x348034800000000⟩,
      ⟨4, 5, extendPacket1 0x796079606420000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0xb000b002c00f5, extendPacket1 0x7000700140013, extendPacket1 0x33003302a84830⟩,
      ⟨extendPacket1 0x42004200cd0014, extendPacket1 0xa000a001d001a, extendPacket1 0x6006600610895028⟩,
      ⟨extendPacket1 0x27002700030015, extendPacket1 0x13001300230023, extendPacket1 0x4209420912210909⟩,
      ⟨extendPacket1 0xc600c6002c00c3, extendPacket1 0x1a001a00140025, extendPacket1 0x1e001e00001111⟩,
      ⟨extendPacket1 0x120012002c00f5, extendPacket1 0x22002200140013, extendPacket1 0x2222222200000000⟩], [
      ⟨0, 1, extendPacket1 0x61a261a210bd10bd⟩,
      ⟨0, 2, extendPacket1 0x30033003108950d5⟩,
      ⟨0, 3, extendPacket1 0x10890000⟩,
      ⟨0, 4, extendPacket1 0x13df13df13df0000⟩,
      ⟨0, 5, extendPacket1 0x10890000⟩,
      ⟨1, 2, extendPacket1 0x2a002a00342094⟩,
      ⟨1, 3, extendPacket1 0x6188618820a01089⟩,
      ⟨1, 4, extendPacket1 0x410241020520181f⟩,
      ⟨1, 5, extendPacket1 0x20be20be06681d9f⟩,
      ⟨1, 6, extendPacket1 0x2514⟩,
      ⟨2, 3, extendPacket1 0x208a4068⟩,
      ⟨2, 4, extendPacket1 0x1457145703560000⟩,
      ⟨2, 5, extendPacket1 0x580⟩,
      ⟨2, 6, extendPacket1 0x2514⟩,
      ⟨3, 4, extendPacket1 0x1e001e002a0000⟩,
      ⟨4, 5, extendPacket1 0x796079606420000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x1b001b006800c2, extendPacket1 0xf000f0004001c, extendPacket1 0x4422442278002222⟩,
      ⟨extendPacket1 0xf300f3001b00f4, extendPacket1 0x2b002b000f002a, extendPacket1 0x442244224c802424⟩,
      ⟨extendPacket1 0x1b001b00080022, extendPacket1 0xf000f0024002c, extendPacket1 0x34800606⟩], [
      ⟨0, 1, extendPacket1 0x25800000⟩,
      ⟨0, 2, extendPacket1 0x68ca0000⟩,
      ⟨1, 2, extendPacket1 0x4136413640c863b4⟩,
      ⟨1, 3, extendPacket1 0x25800034⟩,
      ⟨1, 4, extendPacket1 0xbc063b4⟩,
      ⟨1, 5, extendPacket1 0x61a261a226c82676⟩,
      ⟨2, 3, extendPacket1 0x68ca0034⟩,
      ⟨2, 4, extendPacket1 0x35603560000001e⟩,
      ⟨2, 5, extendPacket1 0x27022702108906d6⟩]⟩]⟩

theorem packet1_ok : packet1.valid 4 4529 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4529 ledger0.rates packet1 = true)

def block1 : Section.Block 4 4529 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩

theorem paid1 : Section.Scores.paid block1 = true :=
  by kernel_check_true

def packets : List (Section.Scores.Priced 4 4529) := [⟨block0, ⟨paid0⟩⟩, ⟨block1, ⟨paid1⟩⟩]

def signedGate := Section.Scores.guard packets

theorem signedGate_ok : Pivot.Spaces.Safe 4 4529 signedGate :=
  Section.Scores.safe patterns4 packets

def route := Pivot.Spaces.alternate blockGate signedGate

theorem route_ok : Pivot.Spaces.Safe 4 4529 route :=
  Pivot.Spaces.Safe.alternate blockGate_ok signedGate_ok

def tickets : Array (Pivot.Ticket 4 4529) := #[]

def prices := Pivot.Spaces.alternate route (Pivot.paidMask tickets)

def guard := prices

theorem guard_ok : Pivot.Spaces.Safe 4 4529 guard :=
  Pivot.Spaces.Safe.alternate route_ok (Pivot.paidMask_safe patterns4 tickets)


end Representatives
end Levine.ChartWalshPrice.SignedPivot4_4529
