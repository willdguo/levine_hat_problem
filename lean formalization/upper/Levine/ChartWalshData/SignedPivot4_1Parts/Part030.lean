import Levine.ChartWalshData.SignedPivot4_1Parts.Part029

namespace Levine.ChartWalshPrice.SignedPivot4_1

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open LocalDoubleCut.Polar.Batch

theorem packet78_ok : packet78.valid 4 1 ledger2.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1 ledger2.rates packet78 = true)

def block78 : Section.Block 4 1 := ⟨ledger2, packet78, ⟨packet78_ok⟩⟩

def extendPacket79 := widen 8 0 0

def packet79 : Section.Packet :=
  ⟨0, masks 8 0 [0xc3, 0xc5, 0xb9], 5, ![
    ⟨extendPacket79 0xb1, extendPacket79 0x5401⟩,
    ⟨extendPacket79 0x18, extendPacket79 0x7f84⟩,
    ⟨extendPacket79 0x28, extendPacket79 0x7f90⟩,
    ⟨extendPacket79 0xbe, extendPacket79 0x60ca⟩,
    ⟨extendPacket79 0xc8, extendPacket79 0x7ee0⟩], [
    ⟨8, [
      ⟨extendPacket79 0x99, extendPacket79 0x5, extendPacket79 0x2211⟩,
      ⟨extendPacket79 0x81, extendPacket79 0x7, extendPacket79 0x4411⟩,
      ⟨extendPacket79 0x96, extendPacket79 0xc, extendPacket79 0x618⟩,
      ⟨extendPacket79 0x8e, extendPacket79 0xe, extendPacket79 0x6018⟩], [
      ⟨0, 1, extendPacket79 0x2681⟩,
      ⟨0, 3, extendPacket79 0x44b4⟩,
      ⟨1, 3, extendPacket79 0x2208⟩]⟩,
    ⟨8, [
      ⟨extendPacket79 0x79, extendPacket79 0x11, extendPacket79 0xa41⟩,
      ⟨extendPacket79 0x51, extendPacket79 0x15, extendPacket79 0x1441⟩,
      ⟨extendPacket79 0x76, extendPacket79 0x18, extendPacket79 0x1e00⟩], [
      ⟨0, 1, extendPacket79 0x4e02⟩,
      ⟨0, 2, extendPacket79 0x1083⟩,
      ⟨0, 3, extendPacket79 0x50b4⟩,
      ⟨1, 2, extendPacket79 0x483⟩,
      ⟨1, 3, extendPacket79 0x4fa0⟩,
      ⟨2, 3, extendPacket79 0x1c0⟩]⟩,
    ⟨8, [
      ⟨extendPacket79 0x49, extendPacket79 0x17, extendPacket79 0x2094⟩,
      ⟨extendPacket79 0x6e, extendPacket79 0x1a, extendPacket79 0x6006⟩,
      ⟨extendPacket79 0x5e, extendPacket79 0x1c, extendPacket79 0x4092⟩], [
      ⟨0, 1, extendPacket79 0x6434⟩,
      ⟨0, 2, extendPacket79 0x44b4⟩,
      ⟨1, 2, extendPacket79 0x24b5⟩,
      ⟨1, 3, extendPacket79 0x2036⟩,
      ⟨2, 3, extendPacket79 0xb6⟩]⟩,
    ⟨8, [
      ⟨extendPacket79 0xf, extendPacket79 0x9, extendPacket79 0x4b⟩,
      ⟨extendPacket79 0x17, extendPacket79 0xb, extendPacket79 0x4b⟩], [
      ⟨0, 1, extendPacket79 0x4081⟩,
      ⟨0, 3, extendPacket79 0x44b4⟩,
      ⟨1, 3, extendPacket79 0x446a⟩]⟩,
    ⟨8, [
      ⟨extendPacket79 0x18, extendPacket79 0x2, extendPacket79 0x4b00⟩,
      ⟨extendPacket79 0x27, extendPacket79 0xd, extendPacket79 0x4b00⟩], [
      ⟨0, 1, extendPacket79 0x4fa0⟩,
      ⟨0, 2, extendPacket79 0x4402⟩,
      ⟨0, 3, extendPacket79 0x44b4⟩,
      ⟨1, 2, extendPacket79 0xf21⟩,
      ⟨1, 3, extendPacket79 0xf21⟩]⟩,
    ⟨8, [
      ⟨extendPacket79 0x28, extendPacket79 0x4, extendPacket79 0x5500⟩,
      ⟨extendPacket79 0x61, extendPacket79 0x13, extendPacket79 0x5500⟩], [
      ⟨0, 1, extendPacket79 0x15a2⟩,
      ⟨0, 2, extendPacket79 0x5002⟩,
      ⟨0, 3, extendPacket79 0x44b4⟩,
      ⟨0, 4, extendPacket79 0x5002⟩,
      ⟨1, 2, extendPacket79 0x521⟩,
      ⟨1, 3, extendPacket79 0x4460⟩,
      ⟨1, 4, extendPacket79 0x543⟩]⟩]⟩

theorem packet79_ok : packet79.valid 4 1 ledger1.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1 ledger1.rates packet79 = true)

def block79 : Section.Block 4 1 := ⟨ledger1, packet79, ⟨packet79_ok⟩⟩

def extendPacket80 := widen 8 0 0

def packet80 : Section.Packet :=
  ⟨0, masks 8 0 [0x3, 0x94, 0xd8], 5, ![
    ⟨extendPacket80 0x6b, extendPacket80 0x4c83⟩,
    ⟨extendPacket80 0x90, extendPacket80 0x144⟩,
    ⟨extendPacket80 0x20, extendPacket80 0x10⟩,
    ⟨extendPacket80 0x48, extendPacket80 0x7fa0⟩,
    ⟨extendPacket80 0xe4, extendPacket80 0x7908⟩], [
    ⟨4, [
      ⟨extendPacket80 0x4b, extendPacket80 0x5, extendPacket80 0x891⟩,
      ⟨extendPacket80 0x48, extendPacket80 0x8, extendPacket80 0x780⟩,
      ⟨extendPacket80 0x3, extendPacket80 0xd, extendPacket80 0x1111⟩,
      ⟨extendPacket80 0x8c, extendPacket80 0x1c, extendPacket80 0x618⟩,
      ⟨extendPacket80 0xc4, extendPacket80 0x14, extendPacket80 0x1818⟩], [
      ⟨0, 2, extendPacket80 0x480⟩,
      ⟨0, 3, extendPacket80 0x1089⟩,
      ⟨0, 4, extendPacket80 0xd24⟩,
      ⟨2, 3, extendPacket80 0x30c⟩,
      ⟨3, 4, extendPacket80 0x1208⟩]⟩,
    ⟨4, [
      ⟨extendPacket80 0x23, extendPacket80 0x9, extendPacket80 0x1221⟩,
      ⟨extendPacket80 0xac, extendPacket80 0x18, extendPacket80 0x2a8⟩,
      ⟨extendPacket80 0x68, extendPacket80 0xc, extendPacket80 0x1e00⟩,
      ⟨extendPacket80 0x6b, extendPacket80 0x1, extendPacket80 0x4c80⟩,
      ⟨extendPacket80 0xc7, extendPacket80 0x19, extendPacket80 0x4209⟩], [
      ⟨0, 2, extendPacket80 0xc08⟩,
      ⟨0, 3, extendPacket80 0x5ca8⟩,
      ⟨0, 4, extendPacket80 0x4029⟩,
      ⟨2, 3, extendPacket80 0x1208⟩,
      ⟨3, 4, extendPacket80 0xa1⟩]⟩]⟩

theorem packet80_ok : packet80.valid 4 1 ledger4.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1 ledger4.rates packet80 = true)

def block80 : Section.Block 4 1 := ⟨ledger4, packet80, ⟨packet80_ok⟩⟩

def extendPacket81 := widen 8 0 0

def packet81 : Section.Packet :=
  ⟨0, masks 8 0 [0xc1, 0x6, 0xa8], 5, ![
    ⟨extendPacket81 0x3e, extendPacket81 0x618a⟩,
    ⟨extendPacket81 0x10, extendPacket81 0x4⟩,
    ⟨extendPacket81 0x28, extendPacket81 0x7f90⟩,
    ⟨extendPacket81 0xb1, extendPacket81 0x5401⟩,
    ⟨extendPacket81 0xc8, extendPacket81 0x7ee0⟩], [
    ⟨8, [
      ⟨extendPacket81 0x3e, extendPacket81 0x1, extendPacket81 0x410a⟩,
      ⟨extendPacket81 0x2e, extendPacket81 0x3, extendPacket81 0x186⟩,
      ⟨extendPacket81 0x28, extendPacket81 0x4, extendPacket81 0x3480⟩,
      ⟨extendPacket81 0x6, extendPacket81 0x7, extendPacket81 0x1e⟩,
      ⟨extendPacket81 0x89, extendPacket81 0xe, extendPacket81 0x2094⟩,
      ⟨extendPacket81 0x8f, extendPacket81 0x9, extendPacket81 0x483⟩,
      ⟨extendPacket81 0xa1, extendPacket81 0xa, extendPacket81 0x5005⟩], [
      ⟨0, 1, extendPacket81 0x6119⟩,
      ⟨0, 2, extendPacket81 0x43b⟩,
      ⟨0, 3, extendPacket81 0x60b3⟩,
      ⟨1, 2, extendPacket81 0x1400⟩,
      ⟨1, 3, extendPacket81 0x431⟩,
      ⟨2, 3, extendPacket81 0x14b2⟩]⟩,
    ⟨4, [
      ⟨extendPacket81 0xa7, extendPacket81 0xd, extendPacket81 0xa0a⟩,
      ⟨extendPacket81 0xde, extendPacket81 0x15, extendPacket81 0x6018⟩,
      ⟨extendPacket81 0x79, extendPacket81 0x18, extendPacket81 0x2a80⟩,
      ⟨extendPacket81 0x51, extendPacket81 0x1c, extendPacket81 0x4411⟩,
      ⟨extendPacket81 0x6f, extendPacket81 0x1d, extendPacket81 0x483⟩], [
      ⟨0, 2, extendPacket81 0x2eb1⟩,
      ⟨0, 3, extendPacket81 0x60b9⟩,
      ⟨0, 4, extendPacket81 0xa⟩,
      ⟨2, 3, extendPacket81 0xb2⟩,
      ⟨2, 4, extendPacket81 0xa00⟩]⟩,
    ⟨4, [
      ⟨extendPacket81 0x16, extendPacket81 0x5, extendPacket81 0xa0a⟩,
      ⟨extendPacket81 0x38, extendPacket81 0x6, extendPacket81 0x780⟩,
      ⟨extendPacket81 0x47, extendPacket81 0x19, extendPacket81 0x909⟩,
      ⟨extendPacket81 0x9f, extendPacket81 0xb, extendPacket81 0x483⟩], [
      ⟨0, 1, extendPacket81 0x112⟩,
      ⟨0, 2, extendPacket81 0x7ab⟩,
      ⟨0, 3, extendPacket81 0x1aa⟩,
      ⟨0, 4, extendPacket81 0x118⟩,
      ⟨1, 2, extendPacket81 0x601⟩,
      ⟨1, 3, extendPacket81 0x431⟩,
      ⟨2, 3, extendPacket81 0x882⟩,
      ⟨2, 4, extendPacket81 0xc01⟩,
      ⟨3, 4, extendPacket81 0x483⟩]⟩,
    ⟨4, [
      ⟨extendPacket81 0xe6, extendPacket81 0x13, extendPacket81 0x1860⟩,
      ⟨extendPacket81 0xc8, extendPacket81 0x10, extendPacket81 0x6060⟩,
      ⟨extendPacket81 0x57, extendPacket81 0x1b, extendPacket81 0x4803⟩,
      ⟨extendPacket81 0x7f, extendPacket81 0x1f, extendPacket81 0x3003⟩], [
      ⟨0, 1, extendPacket81 0x6001⟩,
      ⟨0, 2, extendPacket81 0x2403⟩,
      ⟨0, 3, extendPacket81 0x6430⟩,
      ⟨0, 4, extendPacket81 0x60⟩,
      ⟨1, 4, extendPacket81 0x60⟩,
      ⟨2, 3, extendPacket81 0x1801⟩]⟩,
    ⟨4, [
      ⟨extendPacket81 0x41, extendPacket81 0x1e, extendPacket81 0x4411⟩,
      ⟨extendPacket81 0x99, extendPacket81 0xc, extendPacket81 0x2211⟩,
      ⟨extendPacket81 0xd8, extendPacket81 0x12, extendPacket81 0x6600⟩], [
      ⟨0, 1, extendPacket81 0x2080⟩,
      ⟨0, 2, extendPacket81 0x6600⟩,
      ⟨0, 3, extendPacket81 0x6430⟩,
      ⟨0, 4, extendPacket81 0x2310⟩,
      ⟨1, 2, extendPacket81 0x6b3⟩,
      ⟨1, 3, extendPacket81 0x431⟩,
      ⟨2, 3, extendPacket81 0x282⟩,
      ⟨2, 4, extendPacket81 0x713⟩,
      ⟨3, 4, extendPacket81 0x483⟩]⟩]⟩

theorem packet81_ok : packet81.valid 4 1 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1 ledger0.rates packet81 = true)

def block81 : Section.Block 4 1 := ⟨ledger0, packet81, ⟨packet81_ok⟩⟩

def extendPacket82 := widen 8 0 0

def packet82 : Section.Packet :=
  ⟨0, masks 8 0 [0xb1, 0x6, 0xd8], 5, ![
    ⟨extendPacket82 0x3e, extendPacket82 0x618a⟩,
    ⟨extendPacket82 0xb1, extendPacket82 0x5401⟩,
    ⟨extendPacket82 0x90, extendPacket82 0x144⟩,
    ⟨extendPacket82 0x48, extendPacket82 0x7fa0⟩,
    ⟨extendPacket82 0xa8, extendPacket82 0x7ed0⟩], [
    ⟨8, [
      ⟨extendPacket82 0x3e, extendPacket82 0x1, extendPacket82 0x6180⟩,
      ⟨extendPacket82 0x8f, extendPacket82 0x3, extendPacket82 0x483⟩,
      ⟨extendPacket82 0xae, extendPacket82 0x5, extendPacket82 0x6006⟩,
      ⟨extendPacket82 0x21, extendPacket82 0x6, extendPacket82 0x505⟩], [
      ⟨0, 1, extendPacket82 0x483⟩,
      ⟨0, 2, extendPacket82 0x6127⟩,
      ⟨1, 2, extendPacket82 0x517⟩]⟩,
    ⟨8, [
      ⟨extendPacket82 0x76, extendPacket82 0x9, extendPacket82 0xa0a⟩,
      ⟨extendPacket82 0x69, extendPacket82 0xe, extendPacket82 0x285⟩,
      ⟨extendPacket82 0x19, extendPacket82 0x12, extendPacket82 0x891⟩,
      ⟨extendPacket82 0x6, extendPacket82 0x15, extendPacket82 0x1e⟩], [
      ⟨0, 1, extendPacket82 0x194⟩,
      ⟨0, 2, extendPacket82 0x411f⟩,
      ⟨0, 3, extendPacket82 0x4b1f⟩,
      ⟨0, 4, extendPacket82 0x411f⟩,
      ⟨1, 2, extendPacket82 0x4115⟩,
      ⟨1, 3, extendPacket82 0x4a81⟩,
      ⟨1, 4, extendPacket82 0x4033⟩,
      ⟨2, 3, extendPacket82 0x316⟩,
      ⟨2, 4, extendPacket82 0x194⟩,
      ⟨3, 4, extendPacket82 0x882⟩]⟩,
    ⟨8, [
      ⟨extendPacket82 0x89, extendPacket82 0x16, extendPacket82 0x2094⟩,
      ⟨extendPacket82 0x51, extendPacket82 0x1a, extendPacket82 0x1111⟩,
      ⟨extendPacket82 0x6f, extendPacket82 0x1b, extendPacket82 0x3003⟩,
      ⟨extendPacket82 0x4e, extendPacket82 0x1d, extendPacket82 0x186⟩], [
      ⟨0, 1, extendPacket82 0x1083⟩,
      ⟨0, 2, extendPacket82 0x21a6⟩,
      ⟨0, 3, extendPacket82 0x2080⟩,
      ⟨1, 2, extendPacket82 0x126⟩,
      ⟨2, 3, extendPacket82 0x54⟩,
      ⟨2, 4, extendPacket82 0xb2⟩,
      ⟨3, 4, extendPacket82 0x54⟩]⟩,
    ⟨8, [
      ⟨extendPacket82 0x1f, extendPacket82 0x7, extendPacket82 0x483⟩,
      ⟨extendPacket82 0x48, extendPacket82 0x8, extendPacket82 0x780⟩,
      ⟨extendPacket82 0x27, extendPacket82 0x13, extendPacket82 0x303⟩], [
      ⟨0, 2, extendPacket82 0xb2⟩,
      ⟨0, 3, extendPacket82 0x4714⟩,
      ⟨0, 4, extendPacket82 0x41a7⟩,
      ⟨1, 2, extendPacket82 0x543⟩,
      ⟨1, 3, extendPacket82 0x4680⟩,
      ⟨1, 4, extendPacket82 0x4067⟩,
      ⟨3, 4, extendPacket82 0x282⟩]⟩,
    ⟨4, [
      ⟨extendPacket82 0xc1, extendPacket82 0x1e, extendPacket82 0x5005⟩,
      ⟨extendPacket82 0xc7, extendPacket82 0xb, extendPacket82 0xa0a⟩,
      ⟨extendPacket82 0xd8, extendPacket82 0xc, extendPacket82 0x2244⟩,
      ⟨extendPacket82 0x57, extendPacket82 0xf, extendPacket82 0x4b⟩,
      ⟨extendPacket82 0xa8, extendPacket82 0x10, extendPacket82 0x7800⟩], [
      ⟨0, 1, extendPacket82 0x4115⟩,
      ⟨0, 2, extendPacket82 0x208a⟩,
      ⟨0, 3, extendPacket82 0x2a80⟩,
      ⟨0, 4, extendPacket82 0x61c1⟩,
      ⟨1, 2, extendPacket82 0x5124⟩,
      ⟨1, 3, extendPacket82 0x5a02⟩,
      ⟨1, 4, extendPacket82 0x4067⟩,
      ⟨2, 3, extendPacket82 0x282⟩,
      ⟨2, 4, extendPacket82 0x126⟩,
      ⟨3, 4, extendPacket82 0x882⟩]⟩,
    ⟨4, [
      ⟨extendPacket82 0xe6, extendPacket82 0xd, extendPacket82 0x1806⟩,
      ⟨extendPacket82 0x96, extendPacket82 0x11, extendPacket82 0x1818⟩,
      ⟨extendPacket82 0xb7, extendPacket82 0x17, extendPacket82 0x1e⟩], [
      ⟨0, 1, extendPacket82 0xa⟩,
      ⟨0, 2, extendPacket82 0x41f9⟩,
      ⟨0, 3, extendPacket82 0x4397⟩,
      ⟨0, 4, extendPacket82 0x43c3⟩,
      ⟨1, 2, extendPacket82 0x5056⟩,
      ⟨1, 3, extendPacket82 0x5002⟩,
      ⟨1, 4, extendPacket82 0x5056⟩,
      ⟨2, 3, extendPacket82 0x916⟩,
      ⟨2, 4, extendPacket82 0x194⟩,
      ⟨3, 4, extendPacket82 0x882⟩]⟩]⟩

theorem packet82_ok : packet82.valid 4 1 ledger2.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1 ledger2.rates packet82 = true)

def block82 : Section.Block 4 1 := ⟨ledger2, packet82, ⟨packet82_ok⟩⟩

def extendPacket83 := widen 8 1 0

def packet83 : Section.Packet :=
  ⟨1, masks 8 1 [0xe100e1, 0xe400e4, 0xba005a], 5, ![
    ⟨extendPacket83 0xda00da, extendPacket83 0x18821882⟩,
    ⟨extendPacket83 0x180018, extendPacket83 0x7f847f84⟩,
    ⟨extendPacket83 0x5d0055, extendPacket83 0x52892d09⟩,
    ⟨extendPacket83 0xa000a0, extendPacket83 0x1500150⟩,
    ⟨extendPacket83 0xc800c8, extendPacket83 0x7ee07ee0⟩], [
    ⟨8, [
      ⟨extendPacket83 0x180018, extendPacket83 0x20002, extendPacket83 0x7f802d00⟩,
      ⟨extendPacket83 0x5d0055, extendPacket83 0x40004, extendPacket83 0x10890909⟩,
      ⟨extendPacket83 0x87008f, extendPacket83 0x50005, extendPacket83 0x48030483⟩,
      ⟨extendPacket83 0x45004d, extendPacket83 0x60006, extendPacket83 0x5050285⟩,
      ⟨extendPacket83 0x27002f, extendPacket83 0xd000d, extendPacket83 0x4b004b⟩,
      ⟨extendPacket83 0x120012, extendPacket83 0x110011, extendPacket83 0x22222222⟩,
      ⟨extendPacket83 0xa000a, extendPacket83 0x130013, extendPacket83 0x660066⟩], [
      ⟨0, 1, extendPacket83 0x78a72797⟩,
      ⟨0, 2, extendPacket83 0x12ac011c⟩,
      ⟨0, 3, extendPacket83 0xa700a6⟩,
      ⟨1, 2, extendPacket83 0x4c270f95⟩,
      ⟨1, 4, extendPacket83 0x23652364⟩,
      ⟨2, 3, extendPacket83 0x16d0009⟩,
      ⟨2, 4, extendPacket83 0xd6⟩,
      ⟨3, 4, extendPacket83 0x1c301c3⟩]⟩,
    ⟨4, [
      ⟨extendPacket83 0x4f007a, extendPacket83 0x150009, extendPacket83 0x4c80942⟩,
      ⟨extendPacket83 0x8d0062, extendPacket83 0x16000b, extendPacket83 0x2856006⟩,
      ⟨extendPacket83 0x5700f5, extendPacket83 0x17000c, extendPacket83 0x4b2850⟩,
      ⟨extendPacket83 0xc200ed, extendPacket83 0x3000e, extendPacket83 0x6064114⟩], [
      ⟨0, 1, extendPacket83 0x1146826⟩,
      ⟨0, 2, extendPacket83 0xa030000⟩,
      ⟨0, 3, extendPacket83 0x1640165⟩,
      ⟨0, 4, extendPacket83 0xd70000⟩,
      ⟨1, 2, extendPacket83 0xe2e6826⟩,
      ⟨1, 3, extendPacket83 0x530⟩,
      ⟨1, 4, extendPacket83 0x6d60000⟩,
      ⟨2, 3, extendPacket83 0x540⟩]⟩,
    ⟨4, [
      ⟨extendPacket83 0x2d0047, extendPacket83 0x1e0015, extendPacket83 0x2850a0a⟩,
      ⟨extendPacket83 0x9f0085, extendPacket83 0x70016, extendPacket83 0x30030c0c⟩,
      ⟨extendPacket83 0x7a00c2, extendPacket83 0x90003, extendPacket83 0x10c20606⟩,
      ⟨extendPacket83 0xb80047, extendPacket83 0xa0015, extendPacket83 0x22440000⟩], [
      ⟨0, 1, extendPacket83 0x33320596⟩,
      ⟨0, 2, extendPacket83 0x1a83082e⟩,
      ⟨0, 3, extendPacket83 0x11430165⟩,
      ⟨0, 4, extendPacket83 0xd6⟩,
      ⟨1, 2, extendPacket83 0x2b940f9c⟩,
      ⟨1, 3, extendPacket83 0x20830540⟩,
      ⟨1, 4, extendPacket83 0x25506d7⟩,
      ⟨2, 3, extendPacket83 0x1c30540⟩,
      ⟨2, 4, extendPacket83 0xd700d6⟩]⟩,
    ⟨4, [
      ⟨extendPacket83 0x62005f, extendPacket83 0xb0017, extendPacket83 0x606208a⟩,
      ⟨extendPacket83 0xe50097, extendPacket83 0xe0007, extendPacket83 0x28050a0a⟩,
      ⟨extendPacket83 0x3f00b8, extendPacket83 0xf000a, extendPacket83 0x4832a80⟩,
      ⟨extendPacket83 0xc8005f, extendPacket83 0x100017, extendPacket83 0x2a800000⟩], [
      ⟨0, 1, extendPacket83 0xaa42201⟩,
      ⟨0, 2, extendPacket83 0xa70994⟩,
      ⟨0, 3, extendPacket83 0x88109e4⟩,
      ⟨0, 4, extendPacket83 0x88100d6⟩,
      ⟨1, 2, extendPacket83 0x2c2623b2⟩,
      ⟨1, 3, extendPacket83 0x22012741⟩,
      ⟨1, 4, extendPacket83 0x22012140⟩,
      ⟨2, 3, extendPacket83 0x540⟩,
      ⟨2, 4, extendPacket83 0x1ca⟩]⟩]⟩

end Levine.ChartWalshPrice.SignedPivot4_1
