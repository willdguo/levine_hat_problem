import Levine.ChartWalshData.SignedPivot4_1Parts.Part035

namespace Levine.ChartWalshPrice.SignedPivot4_1

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open LocalDoubleCut.Polar.Batch

theorem packet108_ok : packet108.valid 4 1 ledger2.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1 ledger2.rates packet108 = true)

def block108 : Section.Block 4 1 := ⟨ledger2, packet108, ⟨packet108_ok⟩⟩

def extendPacket109 := widen 8 0 0

def packet109 : Section.Packet :=
  ⟨0, masks 8 0 [0x71, 0x6], 6, ![
    ⟨extendPacket109 0x36, extendPacket109 0x1e0a⟩,
    ⟨extendPacket109 0x8, extendPacket109 0x7f80⟩,
    ⟨extendPacket109 0xf1, extendPacket109 0x5421⟩,
    ⟨extendPacket109 0x50, extendPacket109 0x24⟩,
    ⟨extendPacket109 0x60, extendPacket109 0x30⟩,
    ⟨extendPacket109 0x80, extendPacket109 0x140⟩], [
    ⟨16, [
      ⟨extendPacket109 0x36, extendPacket109 0x1, extendPacket109 0x1e00⟩,
      ⟨extendPacket109 0x38, extendPacket109 0x1a, extendPacket109 0x780⟩,
      ⟨extendPacket109 0x17, extendPacket109 0x2d, extendPacket109 0x942⟩,
      ⟨extendPacket109 0x1f, extendPacket109 0x2f, extendPacket109 0x10c2⟩], [
      ⟨0, 1, extendPacket109 0x57c3⟩,
      ⟨0, 2, extendPacket109 0x5880⟩,
      ⟨0, 3, extendPacket109 0x1e00⟩,
      ⟨0, 4, extendPacket109 0x601⟩,
      ⟨0, 5, extendPacket109 0x1801⟩,
      ⟨1, 2, extendPacket109 0x1c0⟩,
      ⟨1, 4, extendPacket109 0x1c0⟩,
      ⟨1, 5, extendPacket109 0x1c0⟩]⟩,
    ⟨16, [
      ⟨extendPacket109 0x21, extendPacket109 0x2c, extendPacket109 0x1144⟩,
      ⟨extendPacket109 0x29, extendPacket109 0x2e, extendPacket109 0x8c4⟩,
      ⟨extendPacket109 0x27, extendPacket109 0x35, extendPacket109 0x942⟩,
      ⟨extendPacket109 0x2f, extendPacket109 0x37, extendPacket109 0x10c2⟩], [
      ⟨0, 1, extendPacket109 0x5dc3⟩,
      ⟨0, 2, extendPacket109 0x4680⟩,
      ⟨0, 3, extendPacket109 0x1801⟩,
      ⟨0, 4, extendPacket109 0x1801⟩,
      ⟨1, 2, extendPacket109 0x634⟩,
      ⟨1, 3, extendPacket109 0x1f5⟩,
      ⟨1, 4, extendPacket109 0x1c0⟩]⟩,
    ⟨16, [
      ⟨extendPacket109 0x8, extendPacket109 0x2, extendPacket109 0x780⟩,
      ⟨extendPacket109 0x6, extendPacket109 0x19, extendPacket109 0x606⟩,
      ⟨extendPacket109 0xe, extendPacket109 0x1b, extendPacket109 0x186⟩], [
      ⟨0, 1, extendPacket109 0x43c3⟩,
      ⟨0, 2, extendPacket109 0x4680⟩,
      ⟨0, 3, extendPacket109 0x601⟩,
      ⟨0, 4, extendPacket109 0x601⟩,
      ⟨1, 2, extendPacket109 0x634⟩,
      ⟨1, 3, extendPacket109 0x1f5⟩,
      ⟨1, 4, extendPacket109 0x1c0⟩]⟩,
    ⟨12, [
      ⟨extendPacket109 0x3e, extendPacket109 0x3, extendPacket109 0x6180⟩,
      ⟨extendPacket109 0x19, extendPacket109 0x36, extendPacket109 0x2a80⟩,
      ⟨extendPacket109 0x88, extendPacket109 0x22, extendPacket109 0x5280⟩,
      ⟨extendPacket109 0x47, extendPacket109 0x25, extendPacket109 0x942⟩,
      ⟨extendPacket109 0x4f, extendPacket109 0x27, extendPacket109 0x10c2⟩], [
      ⟨0, 1, extendPacket109 0x2802⟩,
      ⟨0, 2, extendPacket109 0x5280⟩,
      ⟨0, 4, extendPacket109 0xa00⟩,
      ⟨1, 2, extendPacket109 0x2140⟩,
      ⟨1, 4, extendPacket109 0x2080⟩,
      ⟨1, 5, extendPacket109 0x61c1⟩]⟩]⟩

theorem packet109_ok : packet109.valid 4 1 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1 ledger0.rates packet109 = true)

def block109 : Section.Block 4 1 := ⟨ledger0, packet109, ⟨packet109_ok⟩⟩

def extendPacket110 := widen 8 0 0

def packet110 : Section.Packet :=
  ⟨0, masks 8 0 [0xc1, 0x6], 6, ![
    ⟨extendPacket110 0x36, extendPacket110 0x1e0a⟩,
    ⟨extendPacket110 0x8, extendPacket110 0x7f80⟩,
    ⟨extendPacket110 0x10, extendPacket110 0x4⟩,
    ⟨extendPacket110 0x20, extendPacket110 0x10⟩,
    ⟨extendPacket110 0xb1, extendPacket110 0x5401⟩,
    ⟨extendPacket110 0xc0, extendPacket110 0x160⟩], [
    ⟨8, [
      ⟨extendPacket110 0x36, extendPacket110 0x1, extendPacket110 0x140a⟩,
      ⟨extendPacket110 0x3e, extendPacket110 0x3, extendPacket110 0x410a⟩,
      ⟨extendPacket110 0x2e, extendPacket110 0x7, extendPacket110 0x186⟩,
      ⟨extendPacket110 0x6, extendPacket110 0xd, extendPacket110 0x606⟩,
      ⟨extendPacket110 0xa1, extendPacket110 0x14, extendPacket110 0x5005⟩,
      ⟨extendPacket110 0x89, extendPacket110 0x1e, extendPacket110 0x285⟩], [
      ⟨0, 1, extendPacket110 0x288⟩,
      ⟨0, 2, extendPacket110 0x1400⟩,
      ⟨0, 3, extendPacket110 0x282⟩,
      ⟨0, 4, extendPacket110 0x5280⟩,
      ⟨1, 2, extendPacket110 0x4121⟩,
      ⟨1, 3, extendPacket110 0x282⟩,
      ⟨1, 4, extendPacket110 0x4081⟩,
      ⟨3, 4, extendPacket110 0x483⟩]⟩,
    ⟨8, [
      ⟨extendPacket110 0x26, extendPacket110 0x5, extendPacket110 0x1e00⟩,
      ⟨extendPacket110 0x16, extendPacket110 0x9, extendPacket110 0x1212⟩,
      ⟨extendPacket110 0x28, extendPacket110 0xa, extendPacket110 0x4b00⟩,
      ⟨extendPacket110 0x1e, extendPacket110 0xb, extendPacket110 0x4092⟩,
      ⟨extendPacket110 0x41, extendPacket110 0x3c, extendPacket110 0x550⟩,
      ⟨extendPacket110 0x49, extendPacket110 0x3e, extendPacket110 0x2d0⟩], [
      ⟨0, 1, extendPacket110 0x882⟩,
      ⟨0, 2, extendPacket110 0x1801⟩,
      ⟨0, 3, extendPacket110 0x1e00⟩,
      ⟨0, 4, extendPacket110 0x4680⟩,
      ⟨0, 5, extendPacket110 0x601⟩,
      ⟨1, 2, extendPacket110 0x1a0⟩,
      ⟨1, 4, extendPacket110 0x1a0⟩,
      ⟨1, 5, extendPacket110 0x1c0⟩]⟩,
    ⟨8, [
      ⟨extendPacket110 0x8, extendPacket110 0x2, extendPacket110 0x4c80⟩,
      ⟨extendPacket110 0x87, extendPacket110 0x11, extendPacket110 0x4803⟩,
      ⟨extendPacket110 0x8f, extendPacket110 0x13, extendPacket110 0x483⟩], [
      ⟨0, 1, extendPacket110 0x882⟩,
      ⟨0, 4, extendPacket110 0x4c80⟩,
      ⟨1, 4, extendPacket110 0x4081⟩]⟩,
    ⟨8, [
      ⟨extendPacket110 0x18, extendPacket110 0x6, extendPacket110 0x4c80⟩,
      ⟨extendPacket110 0x47, extendPacket110 0x31, extendPacket110 0x4803⟩,
      ⟨extendPacket110 0x4f, extendPacket110 0x33, extendPacket110 0x483⟩], [
      ⟨0, 1, extendPacket110 0x882⟩,
      ⟨0, 2, extendPacket110 0xc01⟩,
      ⟨0, 4, extendPacket110 0x4c80⟩,
      ⟨0, 5, extendPacket110 0xc01⟩,
      ⟨1, 2, extendPacket110 0x4081⟩,
      ⟨1, 4, extendPacket110 0x4081⟩,
      ⟨1, 5, extendPacket110 0x4081⟩]⟩]⟩

theorem packet110_ok : packet110.valid 4 1 ledger3.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1 ledger3.rates packet110 = true)

def block110 : Section.Block 4 1 := ⟨ledger3, packet110, ⟨packet110_ok⟩⟩

def extendPacket111 := widen 8 0 0

def packet111 : Section.Packet :=
  ⟨0, masks 8 0 [0xf1, 0x6], 6, ![
    ⟨extendPacket111 0x36, extendPacket111 0x1e0a⟩,
    ⟨extendPacket111 0x8, extendPacket111 0x7f80⟩,
    ⟨extendPacket111 0xb1, extendPacket111 0x5401⟩,
    ⟨extendPacket111 0x90, extendPacket111 0x144⟩,
    ⟨extendPacket111 0xa0, extendPacket111 0x150⟩,
    ⟨extendPacket111 0xc0, extendPacket111 0x160⟩], [
    ⟨8, [
      ⟨extendPacket111 0x3e, extendPacket111 0x3, extendPacket111 0x6180⟩,
      ⟨extendPacket111 0xae, extendPacket111 0xb, extendPacket111 0x6006⟩,
      ⟨extendPacket111 0x29, extendPacket111 0xe, extendPacket111 0x2805⟩,
      ⟨extendPacket111 0x1f, extendPacket111 0xf, extendPacket111 0x3003⟩,
      ⟨extendPacket111 0x11, extendPacket111 0x14, extendPacket111 0x1111⟩,
      ⟨extendPacket111 0x19, extendPacket111 0x16, extendPacket111 0x891⟩], [
      ⟨0, 1, extendPacket111 0x3480⟩,
      ⟨0, 2, extendPacket111 0x483⟩,
      ⟨0, 3, extendPacket111 0x19b5⟩,
      ⟨0, 4, extendPacket111 0x1801⟩,
      ⟨1, 2, extendPacket111 0x483⟩,
      ⟨1, 3, extendPacket111 0x6001⟩,
      ⟨1, 4, extendPacket111 0x1b4⟩,
      ⟨2, 3, extendPacket111 0x1b4⟩]⟩,
    ⟨8, [
      ⟨extendPacket111 0x36, extendPacket111 0x1, extendPacket111 0x1e00⟩,
      ⟨extendPacket111 0xa6, extendPacket111 0x9, extendPacket111 0x1806⟩,
      ⟨extendPacket111 0x21, extendPacket111 0xc, extendPacket111 0x505⟩,
      ⟨extendPacket111 0x17, extendPacket111 0xd, extendPacket111 0x303⟩], [
      ⟨0, 2, extendPacket111 0x483⟩,
      ⟨0, 3, extendPacket111 0x1fb4⟩,
      ⟨1, 2, extendPacket111 0x336⟩,
      ⟨2, 3, extendPacket111 0x1b4⟩]⟩,
    ⟨8, [
      ⟨extendPacket111 0x27, extendPacket111 0x15, extendPacket111 0x4209⟩,
      ⟨extendPacket111 0x2f, extendPacket111 0x17, extendPacket111 0x140a⟩,
      ⟨extendPacket111 0x6, extendPacket111 0x19, extendPacket111 0x606⟩,
      ⟨extendPacket111 0x81, extendPacket111 0x1c, extendPacket111 0x5005⟩], [
      ⟨0, 1, extendPacket111 0x553f⟩,
      ⟨0, 2, extendPacket111 0x483⟩,
      ⟨0, 3, extendPacket111 0x1137⟩,
      ⟨1, 2, extendPacket111 0x336⟩,
      ⟨1, 3, extendPacket111 0x4203⟩,
      ⟨2, 3, extendPacket111 0x537⟩]⟩,
    ⟨8, [
      ⟨extendPacket111 0xe, extendPacket111 0x1b, extendPacket111 0x186⟩,
      ⟨extendPacket111 0x89, extendPacket111 0x1e, extendPacket111 0x285⟩,
      ⟨extendPacket111 0x4f, extendPacket111 0x27, extendPacket111 0x483⟩,
      ⟨extendPacket111 0x68, extendPacket111 0x32, extendPacket111 0x780⟩], [
      ⟨0, 2, extendPacket111 0x483⟩,
      ⟨0, 3, extendPacket111 0x537⟩,
      ⟨0, 4, extendPacket111 0x282⟩,
      ⟨0, 5, extendPacket111 0x483⟩,
      ⟨1, 2, extendPacket111 0x336⟩,
      ⟨1, 3, extendPacket111 0x342⟩,
      ⟨1, 4, extendPacket111 0x282⟩,
      ⟨1, 5, extendPacket111 0x342⟩,
      ⟨2, 3, extendPacket111 0x537⟩,
      ⟨2, 4, extendPacket111 0x483⟩,
      ⟨2, 5, extendPacket111 0x483⟩]⟩,
    ⟨8, [
      ⟨extendPacket111 0x71, extendPacket111 0x24, extendPacket111 0x1441⟩,
      ⟨extendPacket111 0x66, extendPacket111 0x29, extendPacket111 0x606⟩,
      ⟨extendPacket111 0x56, extendPacket111 0x31, extendPacket111 0x1212⟩,
      ⟨extendPacket111 0x41, extendPacket111 0x3c, extendPacket111 0x55⟩], [
      ⟨0, 2, extendPacket111 0x1400⟩,
      ⟨0, 3, extendPacket111 0x2f6⟩,
      ⟨0, 4, extendPacket111 0x16f6⟩,
      ⟨2, 3, extendPacket111 0x4f7⟩,
      ⟨2, 4, extendPacket111 0x4f7⟩,
      ⟨3, 4, extendPacket111 0x74⟩]⟩,
    ⟨8, [
      ⟨extendPacket111 0x47, extendPacket111 0x25, extendPacket111 0x4141⟩,
      ⟨extendPacket111 0x6e, extendPacket111 0x2b, extendPacket111 0x186⟩,
      ⟨extendPacket111 0x5e, extendPacket111 0x33, extendPacket111 0x4092⟩,
      ⟨extendPacket111 0x49, extendPacket111 0x3e, extendPacket111 0x55⟩], [
      ⟨0, 1, extendPacket111 0x4135⟩,
      ⟨0, 2, extendPacket111 0x4081⟩,
      ⟨0, 3, extendPacket111 0x537⟩,
      ⟨0, 4, extendPacket111 0x4f7⟩,
      ⟨1, 2, extendPacket111 0x4135⟩,
      ⟨1, 3, extendPacket111 0x1c0⟩,
      ⟨1, 4, extendPacket111 0x4081⟩,
      ⟨2, 3, extendPacket111 0x4f7⟩,
      ⟨2, 4, extendPacket111 0x4f7⟩,
      ⟨3, 4, extendPacket111 0x74⟩]⟩,
    ⟨8, [
      ⟨extendPacket111 0x8, extendPacket111 0x2, extendPacket111 0x4c80⟩,
      ⟨extendPacket111 0x87, extendPacket111 0x5, extendPacket111 0x4803⟩,
      ⟨extendPacket111 0x8f, extendPacket111 0x7, extendPacket111 0x483⟩], [
      ⟨0, 1, extendPacket111 0x882⟩,
      ⟨0, 2, extendPacket111 0x4c80⟩,
      ⟨1, 2, extendPacket111 0x4081⟩]⟩,
    ⟨4, [
      ⟨extendPacket111 0x79, extendPacket111 0x26, extendPacket111 0x2a80⟩,
      ⟨extendPacket111 0x96, extendPacket111 0x11, extendPacket111 0xc12⟩,
      ⟨extendPacket111 0x9e, extendPacket111 0x13, extendPacket111 0x4092⟩,
      ⟨extendPacket111 0xd1, extendPacket111 0x34, extendPacket111 0x4411⟩,
      ⟨extendPacket111 0xd9, extendPacket111 0x36, extendPacket111 0x2211⟩], [
      ⟨0, 1, extendPacket111 0x882⟩,
      ⟨0, 2, extendPacket111 0x4c80⟩,
      ⟨0, 4, extendPacket111 0xa00⟩,
      ⟨0, 5, extendPacket111 0xc01⟩,
      ⟨1, 2, extendPacket111 0x4081⟩,
      ⟨1, 4, extendPacket111 0x2080⟩,
      ⟨1, 5, extendPacket111 0x4081⟩]⟩,
    ⟨4, [
      ⟨extendPacket111 0xc6, extendPacket111 0x39, extendPacket111 0x1806⟩,
      ⟨extendPacket111 0xce, extendPacket111 0x3b, extendPacket111 0x6006⟩,
      ⟨extendPacket111 0xe1, extendPacket111 0x2c, extendPacket111 0x5005⟩,
      ⟨extendPacket111 0xe9, extendPacket111 0x2e, extendPacket111 0x2805⟩], [
      ⟨0, 1, extendPacket111 0x2802⟩,
      ⟨0, 2, extendPacket111 0x5880⟩,
      ⟨0, 4, extendPacket111 0x1801⟩,
      ⟨1, 2, extendPacket111 0x6001⟩,
      ⟨1, 4, extendPacket111 0x6001⟩]⟩,
    ⟨4, [
      ⟨extendPacket111 0xb9, extendPacket111 0x6, extendPacket111 0x2a80⟩,
      ⟨extendPacket111 0xa8, extendPacket111 0x12, extendPacket111 0x5280⟩,
      ⟨extendPacket111 0xe7, extendPacket111 0x35, extendPacket111 0x4803⟩,
      ⟨extendPacket111 0xef, extendPacket111 0x37, extendPacket111 0x3003⟩], [
      ⟨0, 1, extendPacket111 0x2802⟩,
      ⟨0, 2, extendPacket111 0x5280⟩,
      ⟨0, 4, extendPacket111 0xa00⟩,
      ⟨0, 5, extendPacket111 0x1801⟩,
      ⟨1, 2, extendPacket111 0x4081⟩,
      ⟨1, 4, extendPacket111 0x2080⟩,
      ⟨1, 5, extendPacket111 0x6001⟩]⟩,
    ⟨4, [
      ⟨extendPacket111 0x38, extendPacket111 0x1a, extendPacket111 0x4c80⟩,
      ⟨extendPacket111 0x77, extendPacket111 0x3d, extendPacket111 0x4803⟩,
      ⟨extendPacket111 0x7f, extendPacket111 0x3f, extendPacket111 0x483⟩], [
      ⟨0, 1, extendPacket111 0x882⟩,
      ⟨0, 2, extendPacket111 0x4c80⟩,
      ⟨0, 5, extendPacket111 0xc01⟩,
      ⟨1, 2, extendPacket111 0x4081⟩,
      ⟨1, 5, extendPacket111 0x4081⟩]⟩,
    ⟨4, [
      ⟨extendPacket111 0xd7, extendPacket111 0x2d, extendPacket111 0x2d⟩,
      ⟨extendPacket111 0xdf, extendPacket111 0x2f, extendPacket111 0x2d⟩], [
      ⟨0, 1, extendPacket111 0x4408⟩,
      ⟨0, 2, extendPacket111 0x4680⟩,
      ⟨1, 2, extendPacket111 0x601⟩,
      ⟨1, 3, extendPacket111 0x74⟩,
      ⟨1, 5, extendPacket111 0x74⟩]⟩]⟩

theorem packet111_ok : packet111.valid 4 1 ledger2.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1 ledger2.rates packet111 = true)

def block111 : Section.Block 4 1 := ⟨ledger2, packet111, ⟨packet111_ok⟩⟩

def extendPacket112 := widen 8 2 0

def packet112 : Section.Packet :=
  ⟨2, masks 8 2 [0x3000300030003, 0x4900280048004c], 6, ![
    ⟨extendPacket112 0xec006b006b006b, extendPacket112 0x6884c834c834c83⟩,
    ⟨extendPacket112 0x6300ec00ec00e4, extendPacket112 0x3303068806887908⟩,
    ⟨extendPacket112 0x10001000100010, extendPacket112 0x4000400040004⟩,
    ⟨extendPacket112 0x20002800200020, extendPacket112 0x107f9000100010⟩,
    ⟨extendPacket112 0x48004000480048, extendPacket112 0x7fa000207fa07fa0⟩,
    ⟨extendPacket112 0x80008000800080, extendPacket112 0x140014001400140⟩], [
    ⟨8, [
      ⟨extendPacket112 0x63006b006b006b, extendPacket112 0x2000100010001, extendPacket112 0x3300048348030483⟩,
      ⟨extendPacket112 0x8f0028004b008f, extendPacket112 0x3000800090003, extendPacket112 0x4837f8008913003⟩,
      ⟨extendPacket112 0xcc004300cc0048, extendPacket112 0x90009000a0010, extendPacket112 0x618111106181980⟩,
      ⟨extendPacket112 0x43002b00480023, extendPacket112 0xa001100100011, extendPacket112 0x111140a17f802121⟩,
      ⟨extendPacket112 0x4800ac0023002c, extendPacket112 0x10001200110032, extendPacket112 0x780002a821210528⟩,
      ⟨extendPacket112 0x2b000300030047, extendPacket112 0x12001900190033, extendPacket112 0x40a1003300330909⟩,
      ⟨extendPacket112 0x8400840084006b, extendPacket112 0x19001a001a0001, extendPacket112 0x1818282818180000⟩,
      ⟨extendPacket112 0xb006b006b006b, extendPacket112 0x1a000100010001, extendPacket112 0x33000000000000⟩], [
      ⟨0, 1, extendPacket112 0x16230a900e201dea⟩,
      ⟨0, 3, extendPacket112 0x60157ca042a0000⟩,
      ⟨0, 4, extendPacket112 0x888489a67ca05e8⟩,
      ⟨0, 5, extendPacket112 0xca9⟩,
      ⟨1, 3, extendPacket112 0x162220802810000⟩,
      ⟨1, 4, extendPacket112 0x60020281120830a1⟩,
      ⟨3, 4, extendPacket112 0x820201010200000⟩,
      ⟨4, 5, extendPacket112 0xa1⟩]⟩,
    ⟨8, [
      ⟨extendPacket112 0x6800870087004b, extendPacket112 0x18000300030009, extendPacket112 0x1e00420942090891⟩,
      ⟨extendPacket112 0x6c006800680068, extendPacket112 0x21001800180018, extendPacket112 0x780528052800780⟩,
      ⟨extendPacket112 0xf002f004f0003, extendPacket112 0x23002b00330019, extendPacket112 0x1089108910891122⟩,
      ⟨extendPacket112 0x4700870087008c, extendPacket112 0x3300030003001a, extendPacket112 0x909000000000618⟩,
      ⟨extendPacket112 0x68008700870044, extendPacket112 0x1800030003002a, extendPacket112 0x1818⟩,
      ⟨extendPacket112 0x68008700870083, extendPacket112 0x18000300030039, extendPacket112 0x33⟩], [
      ⟨0, 1, extendPacket112 0x12a0429042a01c20⟩,
      ⟨0, 3, extendPacket112 0x480500140880000⟩,
      ⟨0, 4, extendPacket112 0xc084088500101c9⟩,
      ⟨0, 5, extendPacket112 0x480009900a9088b⟩,
      ⟨1, 3, extendPacket112 0x1208120802810000⟩,
      ⟨1, 4, extendPacket112 0x1b49028112081208⟩,
      ⟨1, 5, extendPacket112 0x1208009900a91028⟩,
      ⟨3, 4, extendPacket112 0x888108910890000⟩,
      ⟨3, 5, extendPacket112 0x108900000000⟩,
      ⟨4, 5, extendPacket112 0x8880000108900a1⟩]⟩,
    ⟨4, [
      ⟨extendPacket112 0x1b001700130013, extendPacket112 0x1e0027001d001d, extendPacket112 0x4b00a0a03302222⟩,
      ⟨extendPacket112 0x1f0044006c0064, extendPacket112 0x27002a00220022, extendPacket112 0x1089484803483048⟩,
      ⟨extendPacket112 0x4c00830007000f, extendPacket112 0x29003900230023, extendPacket112 0x550003309090483⟩,
      ⟨extendPacket112 0x40004004c000c, extendPacket112 0x39003a002a003a, extendPacket112 0x78007801980660⟩,
      ⟨extendPacket112 0x53003b00040067, extendPacket112 0xe0015003a003b, extendPacket112 0x111140a100780909⟩,
      ⟨extendPacket112 0x1b00bc005b0058, extendPacket112 0x1e0016000d0014, extendPacket112 0x2a808911980⟩], [
      ⟨0, 1, extendPacket112 0x17e9489a00a9296a⟩,
      ⟨0, 2, extendPacket112 0x6a94803082100a2⟩,
      ⟨0, 3, extendPacket112 0xa84a1b08210c0b⟩,
      ⟨0, 4, extendPacket112 0x6a94012022806a3⟩,
      ⟨0, 5, extendPacket112 0x48040110821082a⟩,
      ⟨1, 2, extendPacket112 0x348000002813941⟩,
      ⟨1, 3, extendPacket112 0x1021081102812028⟩,
      ⟨1, 4, extendPacket112 0x3e002810b6933e9⟩,
      ⟨1, 5, extendPacket112 0x1021021802813000⟩,
      ⟨2, 4, extendPacket112 0xa8000001600220⟩,
      ⟨3, 4, extendPacket112 0x1c901c90000⟩,
      ⟨3, 5, extendPacket112 0x1600168⟩,
      ⟨4, 5, extendPacket112 0x1610150016003e9⟩]⟩,
    ⟨4, [
      ⟨extendPacket112 0x2f0013001700ac, extendPacket112 0x2b001d00270012, extendPacket112 0x10c20303414102a8⟩,
      ⟨extendPacket112 0x67006c0024001f, extendPacket112 0x3b002200320027, extendPacket112 0x9420348484820c1⟩,
      ⟨extendPacket112 0x580007006f001c, extendPacket112 0x140023003b003e, extendPacket112 0x19800942108901e0⟩,
      ⟨extendPacket112 0x2f006f005800e4, extendPacket112 0x2b003b00140002, extendPacket112 0x108919807800⟩,
      ⟨extendPacket112 0x2f0038001700c7, extendPacket112 0x2b000c00270013, extendPacket112 0x198000004209⟩,
      ⟨extendPacket112 0x2f001300170078, extendPacket112 0x2b001d0027001c, extendPacket112 0x1980⟩], [
      ⟨0, 1, extendPacket112 0x12a0088b088829c8⟩,
      ⟨0, 2, extendPacket112 0x88b48a90829⟩,
      ⟨0, 3, extendPacket112 0x1b4a00a90888⟩,
      ⟨0, 4, extendPacket112 0xbc0009a50014a81⟩,
      ⟨0, 5, extendPacket112 0x28109db09e80941⟩,
      ⟨1, 2, extendPacket112 0x1140028100003000⟩,
      ⟨1, 3, extendPacket112 0x1140120800a91140⟩,
      ⟨1, 4, extendPacket112 0x1b4a021811401140⟩,
      ⟨1, 5, extendPacket112 0x1208028100002801⟩,
      ⟨2, 3, extendPacket112 0x108900000000⟩,
      ⟨2, 4, extendPacket112 0x8880000114000a1⟩,
      ⟨2, 5, extendPacket112 0x1600000⟩,
      ⟨3, 4, extendPacket112 0x8881140108900a1⟩,
      ⟨3, 5, extendPacket112 0x108900000168⟩,
      ⟨4, 5, extendPacket112 0x941000011400168⟩]⟩]⟩

theorem packet112_ok : packet112.valid 4 1 ledger2.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1 ledger2.rates packet112 = true)

def block112 : Section.Block 4 1 := ⟨ledger2, packet112, ⟨packet112_ok⟩⟩

def extendPacket113 := widen 8 3 0

def packet113 : Section.Packet :=
  ⟨3, masks 8 3 [0x30003000300030003000300030003, 0xdd00dd00dc00bc00f900bd00780079], 6, ![
    ⟨extendPacket113 0x630063006b006b00ec0063006300e4, extendPacket113 0x330333034c834c830688330333037908⟩,
    ⟨extendPacket113 0xec00ec00ec00ec006b00ec00e4006b, extendPacket113 0x6880688068806884c83068879084c83⟩,
    ⟨extendPacket113 0x180018001800180018001800180018, extendPacket113 0x7f847f847f847f847f847f847f847f84⟩,
    ⟨extendPacket113 0x200020002000280028002800280028, extendPacket113 0x10001000107f907f907f907f907f90⟩,
    ⟨extendPacket113 0x480048004800400048004000480048, extendPacket113 0x7fa07fa07fa000207fa000207fa07fa0⟩,
    ⟨extendPacket113 0x880088008800880088008800800080, extendPacket113 0x7ec07ec07ec07ec07ec07ec001400140⟩], [
    ⟨8, [
      ⟨extendPacket113 0x630063006b006b004800630063006b, extendPacket113 0x10001000100010010000100010002, extendPacket113 0x33003300480304834b00030333000483⟩,
      ⟨extendPacket113 0x8f008f00180018000b004b0018008f, extendPacket113 0x3000300040004001a000900040003, extendPacket113 0x48304837f807f800033089107803003⟩,
      ⟨extendPacket113 0x180018004b00430064002300cc00cc, extendPacket113 0x400040009000900210011000a0009, extendPacket113 0x78007800089111114848212106180618⟩,
      ⟨extendPacket113 0x43004300cc002b001700ac00ac00ac, extendPacket113 0x90009000a00110027001200120011, extendPacket113 0x11111111061840a1004b02a802a802a8⟩,
      ⟨extendPacket113 0xcc00cc002300ac004c000b00840084, extendPacket113 0xa000a0011001200290019001a0019, extendPacket113 0x6180618212102a80198003330303030⟩,
      ⟨extendPacket113 0x2b002b00030003002c00840063006b, extendPacket113 0x110011001900190031001a00010002, extendPacket113 0x40a140a10033003302a8282800000000⟩,
      ⟨extendPacket113 0xb000b00840084004800630063006b, extendPacket113 0x190019001a001a0010000100010002, extendPacket113 0x330033181828280000000000000000⟩,
      ⟨extendPacket113 0x840084006b006b004800630063006b, extendPacket113 0x1a001a000100010010000100010002, extendPacket113 0x18181818000000000000000000000000⟩], [
      ⟨0, 1, extendPacket113 0x166716670e640ad44a7f22d430003483⟩,
      ⟨0, 2, extendPacket113 0x708870886e885e8801c9088803480000⟩,
      ⟨0, 3, extendPacket113 0x1260126046e094200fd208a33483888⟩,
      ⟨0, 4, extendPacket113 0x108a108a094248de00fd011633483888⟩,
      ⟨0, 5, extendPacket113 0x281000000000000⟩,
      ⟨1, 2, extendPacket113 0x941094113c123c10003094104800000⟩,
      ⟨1, 3, extendPacket113 0x6010601028101c9013701c901c90c08⟩,
      ⟨1, 4, extendPacket113 0x1c901c901c902814937028101c90888⟩,
      ⟨1, 5, extendPacket113 0x4a7f000000000000⟩,
      ⟨2, 3, extendPacket113 0x8880888108931c901c9000004800281⟩,
      ⟨2, 4, extendPacket113 0x4800480031c9208901c9088800000281⟩,
      ⟨2, 5, extendPacket113 0x1c9000000000000⟩,
      ⟨3, 4, extendPacket113 0xec00ec00ed00dd00fd00dc00b400b5⟩,
      ⟨3, 5, extendPacket113 0x134000000000000⟩,
      ⟨4, 5, extendPacket113 0x134000000000000⟩]⟩,
    ⟨8, [
      ⟨extendPacket113 0x13001300680068006b006800280028, extendPacket113 0x1d001d001800180002001800080008, extendPacket113 0x30033003550055004c80330055005280⟩,
      ⟨extendPacket113 0x2c002c001b001b0018004c001b0013, extendPacket113 0x320032001d001d0004002a001d001e, extendPacket113 0x2a802a8048304837800019804830303⟩,
      ⟨extendPacket113 0x830083006400640043002f00640064, extendPacket113 0x39003900220022000a002b00220021, extendPacket113 0x22222222484848481111108948484848⟩,
      ⟨extendPacket113 0x6f006f00170017002300830007000f, extendPacket113 0x3b003b002700270012003900230023, extendPacket113 0x10891089094209422121221109421089⟩,
      ⟨extendPacket113 0x130013002f004f008c0068001f0017, extendPacket113 0x1d001d002b00330019001800270027, extendPacket113 0x1089108904b0000010890942⟩], [
      ⟨0, 1, extendPacket113 0x132d132d408b408b04801089197f19cb⟩,
      ⟨0, 2, extendPacket113 0x300330031fc91fc900000000140a0941⟩,
      ⟨0, 3, extendPacket113 0x4066408b05b400dc11435940⟩,
      ⟨0, 4, extendPacket113 0xec00ec408b405605b4131d00030941⟩,
      ⟨0, 5, extendPacket113 0x3003300342e742d700003394034b5001⟩,
      ⟨1, 2, extendPacket113 0x114011407800000001c90281⟩,
      ⟨1, 3, extendPacket113 0x26d026d00ed000000fd01154141088b⟩,
      ⟨1, 4, extendPacket113 0x1250125000000dd00fd02810000088b⟩,
      ⟨1, 5, extendPacket113 0x5001017f⟩,
      ⟨2, 3, extendPacket113 0x1c911401140000001c90000⟩,
      ⟨2, 4, extendPacket113 0x114001c92140000004800281⟩,
      ⟨2, 5, extendPacket113 0x1140114000000000028101c9⟩,
      ⟨3, 4, extendPacket113 0xec00ec0000000000fd00dc00000000⟩]⟩,
    ⟨8, [
      ⟨extendPacket113 0x480048008700870013008f00480018, extendPacket113 0x10001000030003001e000300100004, extendPacket113 0x19801980420942093003108907803300⟩,
      ⟨extendPacket113 0x700070048002800880018004c0043, extendPacket113 0x2300230010000800200004002a000a, extendPacket113 0x9090909528052802a80198005501212⟩,
      ⟨extendPacket113 0x1f001f000f000f00270007002f0023, extendPacket113 0x27002700230023002b0023002b0012, extendPacket113 0x10891089108910890a0a0909004b2121⟩,
      ⟨extendPacket113 0x48004800870087006f008f002c000b, extendPacket113 0x10001000030003003b00030032001a, extendPacket113 0x1089000002a80033⟩,
      ⟨extendPacket113 0x480048008700870013008f00830018, extendPacket113 0x10001000030003001e000300390004, extendPacket113 0x330000⟩], [
      ⟨0, 1, extendPacket113 0x1140114042e442d40af71140034b3000⟩,
      ⟨0, 2, extendPacket113 0x1801180112081208114019c800003941⟩,
      ⟨0, 3, extendPacket113 0x40880281000000b41801⟩,
      ⟨0, 4, extendPacket113 0x114011404088000001c9000000b72140⟩,
      ⟨0, 5, extendPacket113 0x11ac11ac028102810000011503480000⟩,
      ⟨1, 2, extendPacket113 0x8880888180118012143000004800bc0⟩,
      ⟨1, 3, extendPacket113 0x28108880000017d0941⟩,
      ⟨1, 4, extendPacket113 0x281000001ca0000017d01ca⟩,
      ⟨1, 5, extendPacket113 0x88808880003088800000000⟩,
      ⟨2, 3, extendPacket113 0x10892089000004800281⟩,
      ⟨2, 4, extendPacket113 0x8880888108900002089000004800000⟩,
      ⟨2, 5, extendPacket113 0x8880888108910893000088804800000⟩,
      ⟨3, 4, extendPacket113 0xb400b5⟩]⟩,
    ⟨8, [
      ⟨extendPacket113 0x680068002c004c0087002800870048, extendPacket113 0x1800180032002a0003000800030010, extendPacket113 0x1980198001e001984209198048030780⟩,
      ⟨extendPacket113 0x270027004700270028001f004b004c, extendPacket113 0x2b002b0033002b0008002700090029, extendPacket113 0x9090909094209095280108908910550⟩,
      ⟨extendPacket113 0x4f004f008b008b000f0047002b002c, extendPacket113 0x330033003900390023003300110031, extendPacket113 0x1089108908a208911089090940a102a8⟩,
      ⟨extendPacket113 0x680068002c004c0087002800030004, extendPacket113 0x1800180032002a0003000800190039, extendPacket113 0x330078⟩], [
      ⟨0, 1, extendPacket113 0x11401140028200dd42f4114000030480⟩,
      ⟨0, 2, extendPacket113 0x8880888000000001801180100000281⟩,
      ⟨0, 3, extendPacket113 0x10651065086601140281114001ca01c9⟩,
      ⟨0, 4, extendPacket113 0x1c901c9012408550000011501ca0000⟩,
      ⟨0, 5, extendPacket113 0x11ac11ac026c00000888119c00000000⟩,
      ⟨1, 2, extendPacket113 0x9410941094109411208088800000000⟩,
      ⟨1, 3, extendPacket113 0xec00ec000001144088000009410480⟩,
      ⟨1, 4, extendPacket113 0x1c901c901240000000000dc41410480⟩,
      ⟨1, 5, extendPacket113 0x281000000000480⟩,
      ⟨2, 3, extendPacket113 0x1089088800000000⟩,
      ⟨2, 4, extendPacket113 0x8880888000000000000088800000000⟩,
      ⟨2, 5, extendPacket113 0x8880888000000001089088800000281⟩,
      ⟨3, 4, extendPacket113 0xed00dd0000000000b400b5⟩,
      ⟨4, 5, extendPacket113 0x1c9⟩]⟩,
    ⟨4, [
      ⟨extendPacket113 0x8800880088008800470013004f0027, extendPacket113 0x200020002000200033001d0033002b, extendPacket113 0x1e001e002a80528009093300004b4803⟩,
      ⟨extendPacket113 0x7b007b000c0024000400880004006f, extendPacket113 0x50005003a003200390020003a003b, extendPacket113 0x48304830348484818182a807800208a⟩,
      ⟨extendPacket113 0xaf00af0067000c001c000c006700d4, extendPacket113 0xb000b003b003a003d003a003b000d, extendPacket113 0x10891089094202d00198019809426018⟩,
      ⟨extendPacket113 0xb700b700f400c400c400c40053005b, extendPacket113 0xf000f0006000a0009000a000d000e, extendPacket113 0xa0a0a0a210c18181818181811110891⟩,
      ⟨extendPacket113 0x88008800bf0088005b001300d40027, extendPacket113 0x200020000f0020000e001d000e002b, extendPacket113 0x18600000891000060180000⟩], [
      ⟨0, 1, extendPacket113 0x166716670ae4480000fd1140103d617d⟩,
      ⟨0, 2, extendPacket113 0xa090a0903a6000001c9334839416889⟩,
      ⟨0, 3, extendPacket113 0x120b120b0888088800fd220800b700b5⟩,
      ⟨0, 4, extendPacket113 0x942480001c9300031c92089⟩,
      ⟨0, 5, extendPacket113 0x1208120800ee0888088822083235683c⟩,
      ⟨1, 2, extendPacket113 0xc080c0829c811400a090000408801c9⟩,
      ⟨1, 3, extendPacket113 0x26c034808750000017d017c⟩,
      ⟨1, 4, extendPacket113 0x348025c01c9025d408801ca⟩,
      ⟨1, 5, extendPacket113 0x48004800888088802810888403c00b5⟩,
      ⟨2, 3, extendPacket113 0x88808880124108901c9088800000000⟩,
      ⟨2, 4, extendPacket113 0x1089000000000000⟩,
      ⟨2, 5, extendPacket113 0x8880888208910891089088802810000⟩,
      ⟨3, 4, extendPacket113 0xdd000000dc00000000⟩,
      ⟨3, 5, extendPacket113 0xdd0000011501c90000⟩]⟩]⟩

end Levine.ChartWalshPrice.SignedPivot4_1
