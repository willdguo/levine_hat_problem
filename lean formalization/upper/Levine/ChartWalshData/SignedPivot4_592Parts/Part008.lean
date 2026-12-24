import Levine.ChartWalshData.SignedPivot4_592Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot4_592

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 4 592 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 592 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_592

namespace Levine.ChartWalshPrice.SignedPivot4_592

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 4 592 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_592

namespace Levine.ChartWalshPrice.SignedPivot4_592

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid2 : Section.Scores.paid block2 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_592

namespace Levine.ChartWalshPrice.SignedPivot4_592

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 8 2 0

def packet3 : Section.Packet :=
  ⟨2, masks 8 2 [0x2d00260028006b], 7, ![
    ⟨extendPacket3 0xfa005100390031, extendPacket3 0x3c8254412a815501⟩,
    ⟨extendPacket3 0x3100f200fa00ac, extendPacket3 0x550143023c822388⟩,
    ⟨extendPacket3 0xa4000800ac00fa, extendPacket3 0x5c087f8023883c82⟩,
    ⟨extendPacket3 0x10001000100010, extendPacket3 0x4000400040004⟩,
    ⟨extendPacket3 0x4000a400400048, extendPacket3 0x1105c0801107e90⟩,
    ⟨extendPacket3 0x68004000680060, extendPacket3 0x7ec001107ec00140⟩,
    ⟨extendPacket3 0x80008000800080, extendPacket3 0x2420242024202420⟩], [
    ⟨16, [
      ⟨extendPacket3 0x700410041000e, extendPacket3 0x2700090029001e, extendPacket3 0x34844445005410a⟩,
      ⟨extendPacket3 0x49004e002e0028, extendPacket3 0x2a001e002e0030, extendPacket3 0x285408c408c6180⟩,
      ⟨extendPacket3 0x90011007a0019, extendPacket3 0x3a002100420031, extendPacket3 0x55441108a220c1⟩,
      ⟨extendPacket3 0x6a0009006a004f, extendPacket3 0x49002d004a0037, extendPacket3 0x180600551806004b⟩,
      ⟨extendPacket3 0x64001e0005000e, extendPacket3 0x540036004d001e, extendPacket3 0x18184092002d0000⟩,
      ⟨extendPacket3 0x2a00060041000e, extendPacket3 0x59003a0029001e, extendPacket3 0x186001e00000000⟩], [
      ⟨0, 1, extendPacket3 0x88800003260602b⟩,
      ⟨0, 2, extendPacket3 0x1ca8446300cb408b⟩,
      ⟨0, 3, extendPacket3 0x180104a908884158⟩,
      ⟨0, 4, extendPacket3 0x1c6a442200000000⟩,
      ⟨0, 5, extendPacket3 0x6e940ca408b4422⟩,
      ⟨0, 6, extendPacket3 0x8880000206b0000⟩,
      ⟨1, 2, extendPacket3 0x84a442204a90000⟩,
      ⟨1, 3, extendPacket3 0x1920462009a⟩,
      ⟨1, 4, extendPacket3 0x11145b000000000⟩,
      ⟨1, 5, extendPacket3 0x420952800149⟩,
      ⟨1, 6, extendPacket3 0x30290000⟩,
      ⟨2, 3, extendPacket3 0x1920000009a⟩,
      ⟨2, 4, extendPacket3 0x57a053b00000000⟩,
      ⟨2, 5, extendPacket3 0x6e90282408b057a⟩,
      ⟨2, 6, extendPacket3 0x84a000004a90000⟩,
      ⟨3, 4, extendPacket3 0x111000000000000⟩,
      ⟨3, 5, extendPacket3 0x240000000000000⟩,
      ⟨3, 6, extendPacket3 0x4620000⟩,
      ⟨4, 5, extendPacket3 0x1d304a900000000⟩,
      ⟨4, 6, extendPacket3 0x111000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x31004900950067, extendPacket3 0x2000d00050007, extendPacket3 0x550020c109094803⟩,
      ⟨extendPacket3 0x5e005e0051001e, extendPacket3 0x5001600210016, extendPacket3 0x208a208a14414092⟩,
      ⟨extendPacket3 0x6f001700070069, extendPacket3 0x7001b00270019, extendPacket3 0x3003004b03480891⟩,
      ⟨extendPacket3 0x71004900280067, extendPacket3 0x12000d00300007, extendPacket3 0x441100001e000000⟩,
      ⟨extendPacket3 0x1e004900950067, extendPacket3 0x15000d00050007, extendPacket3 0x198000000000000⟩], [
      ⟨0, 1, extendPacket3 0x2c4301d312c00433⟩,
      ⟨0, 2, extendPacket3 0x14206dd90ac101d3⟩,
      ⟨0, 3, extendPacket3 0x442200000149⟩,
      ⟨0, 4, extendPacket3 0x5b84ceb0a0a4011⟩,
      ⟨0, 5, extendPacket3 0xc210000⟩,
      ⟨1, 2, extendPacket3 0xc21648207f809c1⟩,
      ⟨1, 3, extendPacket3 0x408b000001d3⟩,
      ⟨1, 4, extendPacket3 0x453345b014200433⟩,
      ⟨1, 5, extendPacket3 0x2490000⟩,
      ⟨2, 3, extendPacket3 0x20a000000888⟩,
      ⟨2, 4, extendPacket3 0x57a259b00000812⟩,
      ⟨2, 5, extendPacket3 0x57a0000⟩,
      ⟨3, 4, extendPacket3 0x4a90000009a⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x21005100390031, extendPacket3 0xa000100010001, extendPacket3 0x550014412a805500⟩,
      ⟨extendPacket3 0x4e000f006f0051, extendPacket3 0xd001700070021, extendPacket3 0x208a004b34801441⟩,
      ⟨extendPacket3 0x2f001600460007, extendPacket3 0x170032000e0027, extendPacket3 0x3003140a1e004141⟩,
      ⟨extendPacket3 0x61005100390031, extendPacket3 0x1a000100010001, extendPacket3 0x4411000000000000⟩,
      ⟨extendPacket3 0xe005100390031, extendPacket3 0x1d000100010001, extendPacket3 0x198000000000000⟩], [
      ⟨0, 1, extendPacket3 0x2c4315f33c084011⟩,
      ⟨0, 2, extendPacket3 0x14204d7922224011⟩,
      ⟨0, 3, extendPacket3 0x344200000a0a0000⟩,
      ⟨0, 4, extendPacket3 0x31fa58cb00000000⟩,
      ⟨0, 5, extendPacket3 0x500200005002⟩,
      ⟨1, 2, extendPacket3 0xc2144220ac10000⟩,
      ⟨1, 3, extendPacket3 0x46b000014200000⟩,
      ⟨1, 4, extendPacket3 0x415845b000000000⟩,
      ⟨1, 5, extendPacket3 0x408b000001d3⟩,
      ⟨2, 4, extendPacket3 0x57a053b00000000⟩,
      ⟨2, 5, extendPacket3 0x5e0⟩,
      ⟨4, 5, extendPacket3 0x4a900000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x95000800290021, extendPacket3 0x6000400090009, extendPacket3 0x9094b002a805500⟩,
      ⟨extendPacket3 0x28000700160041, extendPacket3 0x30001300160029, extendPacket3 0x19804b001e001441⟩,
      ⟨extendPacket3 0x190008002f0017, extendPacket3 0x3200040017002f, extendPacket3 0x891000034804141⟩,
      ⟨extendPacket3 0x66000800290021, extendPacket3 0x3d000400090009, extendPacket3 0x1818000000000000⟩], [
      ⟨0, 1, extendPacket3 0x5b846a03c084011⟩,
      ⟨0, 2, extendPacket3 0x10894d3822224011⟩,
      ⟨0, 3, extendPacket3 0x180100002aaa0000⟩,
      ⟨0, 4, extendPacket3 0xd3044222aaa0000⟩,
      ⟨0, 5, extendPacket3 0xc21000000005002⟩,
      ⟨1, 2, extendPacket3 0x46b0f310ac10000⟩,
      ⟨1, 3, extendPacket3 0x57a000000000000⟩,
      ⟨1, 4, extendPacket3 0x111031000000000⟩,
      ⟨1, 5, extendPacket3 0x1110000000001d3⟩,
      ⟨2, 3, extendPacket3 0x46b000000000000⟩,
      ⟨2, 4, extendPacket3 0x57a0c2100000000⟩,
      ⟨2, 5, extendPacket3 0x4a90000000005e0⟩,
      ⟨3, 4, extendPacket3 0x111000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x68001800690046, extendPacket3 0x20000c0019000e, extendPacket3 0x1e001e0008911e00⟩,
      ⟨extendPacket3 0x26004600110048, extendPacket3 0x2d001a00310010, extendPacket3 0x1e001e0011111e00⟩,
      ⟨extendPacket3 0x680018002a0046, extendPacket3 0x20000c005a000e, extendPacket3 0x19800000⟩], [
      ⟨0, 1, extendPacket3 0x14201ca81420⟩,
      ⟨0, 2, extendPacket3 0x5ce1500209901420⟩,
      ⟨0, 3, extendPacket3 0x1ca8000000cb1420⟩,
      ⟨0, 4, extendPacket3 0x500200001420⟩,
      ⟨0, 5, extendPacket3 0x4209000004a90000⟩,
      ⟨0, 6, extendPacket3 0x8880000⟩,
      ⟨1, 2, extendPacket3 0x4e2809900a90⟩,
      ⟨1, 3, extendPacket3 0x10890282⟩,
      ⟨1, 4, extendPacket3 0x46a000000282⟩,
      ⟨1, 5, extendPacket3 0x10890000⟩,
      ⟨1, 6, extendPacket3 0x10890000⟩,
      ⟨2, 3, extendPacket3 0x888⟩,
      ⟨2, 4, extendPacket3 0xc2100000888⟩,
      ⟨2, 5, extendPacket3 0x282000000000000⟩,
      ⟨2, 6, extendPacket3 0x1d30000⟩,
      ⟨3, 4, extendPacket3 0x1180000⟩,
      ⟨3, 5, extendPacket3 0x282000000000000⟩,
      ⟨4, 5, extendPacket3 0x1180000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x24001f0006002f, extendPacket3 0x44001f001e0017, extendPacket3 0x5028004b1e00140a⟩,
      ⟨extendPacket3 0x6d004700680026, extendPacket3 0x6e00330020002e, extendPacket3 0x5028004b1e00140a⟩], [
      ⟨0, 1, extendPacket3 0x584800000888009a⟩,
      ⟨0, 2, extendPacket3 0x44e044630282009a⟩,
      ⟨0, 3, extendPacket3 0x142044630a0a1420⟩,
      ⟨0, 4, extendPacket3 0x44220a0a1420⟩,
      ⟨0, 5, extendPacket3 0x142044630a0a1420⟩,
      ⟨0, 6, extendPacket3 0x1089000000000000⟩,
      ⟨1, 2, extendPacket3 0x84a44221ee106b1⟩,
      ⟨1, 3, extendPacket3 0x4422408b1420009a⟩,
      ⟨1, 4, extendPacket3 0x45b0142004a9⟩,
      ⟨1, 5, extendPacket3 0x4422408b1420009a⟩,
      ⟨1, 6, extendPacket3 0x1420000000000000⟩,
      ⟨2, 3, extendPacket3 0x46b00000000009a⟩,
      ⟨2, 4, extendPacket3 0x53b00000282⟩,
      ⟨2, 5, extendPacket3 0x4a900000000009a⟩,
      ⟨3, 4, extendPacket3 0x4a900000000⟩,
      ⟨3, 6, extendPacket3 0x46b000000000000⟩,
      ⟨4, 5, extendPacket3 0x4a900000000⟩,
      ⟨5, 6, extendPacket3 0x4a9000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_592

namespace Levine.ChartWalshPrice.SignedPivot4_592

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 4 592 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 592 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_592

namespace Levine.ChartWalshPrice.SignedPivot4_592

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 4 592 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_592

namespace Levine.ChartWalshPrice.SignedPivot4_592

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid3 : Section.Scores.paid block3 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_592

namespace Levine.ChartWalshPrice.SignedPivot4_592

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 8 0 0

def packet4 : Section.Packet :=
  ⟨0, masks 8 0 [0x47], 7, ![
    ⟨extendPacket4 0x51, extendPacket4 0x5441⟩,
    ⟨extendPacket4 0xf2, extendPacket4 0x4302⟩,
    ⟨extendPacket4 0x8, extendPacket4 0x7f80⟩,
    ⟨extendPacket4 0x10, extendPacket4 0x4⟩,
    ⟨extendPacket4 0x20, extendPacket4 0x50⟩,
    ⟨extendPacket4 0xc4, extendPacket4 0x5d48⟩,
    ⟨extendPacket4 0x80, extendPacket4 0x2420⟩], [
    ⟨16, [
      ⟨extendPacket4 0x49, extendPacket4 0xd, extendPacket4 0x285⟩,
      ⟨extendPacket4 0x71, extendPacket4 0x11, extendPacket4 0x4411⟩,
      ⟨extendPacket4 0x28, extendPacket4 0x14, extendPacket4 0x780⟩,
      ⟨extendPacket4 0x61, extendPacket4 0x19, extendPacket4 0x5005⟩,
      ⟨extendPacket4 0x6f, extendPacket4 0x27, extendPacket4 0x1089⟩,
      ⟨extendPacket4 0x2e, extendPacket4 0x2e, extendPacket4 0x186⟩,
      ⟨extendPacket4 0x6, extendPacket4 0x3a, extendPacket4 0x1e⟩], [
      ⟨0, 1, extendPacket4 0x1771⟩,
      ⟨0, 2, extendPacket4 0x5578⟩,
      ⟨0, 3, extendPacket4 0x5002⟩,
      ⟨0, 4, extendPacket4 0x10d0⟩,
      ⟨0, 5, extendPacket4 0x505b⟩,
      ⟨1, 2, extendPacket4 0x4422⟩,
      ⟨1, 3, extendPacket4 0x308⟩,
      ⟨1, 4, extendPacket4 0x2db⟩,
      ⟨1, 5, extendPacket4 0x4101⟩,
      ⟨2, 4, extendPacket4 0x18a⟩,
      ⟨2, 5, extendPacket4 0x59⟩,
      ⟨3, 4, extendPacket4 0x59⟩,
      ⟨3, 5, extendPacket4 0x59⟩,
      ⟨4, 5, extendPacket4 0x59⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x41, extendPacket4 0x9, extendPacket4 0x5005⟩,
      ⟨extendPacket4 0x69, extendPacket4 0x1d, extendPacket4 0x285⟩,
      ⟨extendPacket4 0x85, extendPacket4 0x29, extendPacket4 0x909⟩,
      ⟨extendPacket4 0x1e, extendPacket4 0x36, extendPacket4 0x410a⟩,
      ⟨extendPacket4 0x2b, extendPacket4 0x47, extendPacket4 0x483⟩,
      ⟨extendPacket4 0x6a, extendPacket4 0x4e, extendPacket4 0x1806⟩,
      ⟨extendPacket4 0x42, extendPacket4 0x5a, extendPacket4 0x606⟩], [
      ⟨0, 1, extendPacket4 0x57a3⟩,
      ⟨0, 2, extendPacket4 0x5c7a⟩,
      ⟨0, 3, extendPacket4 0x447b⟩,
      ⟨0, 4, extendPacket4 0x4a9⟩,
      ⟨0, 5, extendPacket4 0x408b⟩,
      ⟨0, 6, extendPacket4 0x1089⟩,
      ⟨1, 2, extendPacket4 0xea3⟩,
      ⟨1, 4, extendPacket4 0x4101⟩,
      ⟨1, 5, extendPacket4 0x18a⟩,
      ⟨1, 6, extendPacket4 0x282⟩,
      ⟨2, 3, extendPacket4 0x18a⟩,
      ⟨2, 4, extendPacket4 0x18a⟩,
      ⟨2, 5, extendPacket4 0x95b⟩,
      ⟨2, 6, extendPacket4 0x888⟩,
      ⟨3, 5, extendPacket4 0x59⟩,
      ⟨4, 5, extendPacket4 0x18a⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x18, extendPacket4 0xc, extendPacket4 0x5500⟩,
      ⟨extendPacket4 0x95, extendPacket4 0x21, extendPacket4 0x909⟩,
      ⟨extendPacket4 0x67, extendPacket4 0x23, extendPacket4 0x4803⟩,
      ⟨extendPacket4 0x16, extendPacket4 0x32, extendPacket4 0x140a⟩], [
      ⟨0, 1, extendPacket4 0x505b⟩,
      ⟨0, 2, extendPacket4 0x1420⟩,
      ⟨0, 3, extendPacket4 0x1420⟩,
      ⟨0, 4, extendPacket4 0x1420⟩,
      ⟨0, 5, extendPacket4 0x15aa⟩,
      ⟨1, 2, extendPacket4 0x4d20⟩,
      ⟨1, 3, extendPacket4 0x4101⟩,
      ⟨1, 4, extendPacket4 0x18a⟩,
      ⟨1, 5, extendPacket4 0x4158⟩,
      ⟨4, 5, extendPacket4 0x18a⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x51, extendPacket4 0x1, extendPacket4 0x1441⟩,
      ⟨extendPacket4 0xe, extendPacket4 0x3e, extendPacket4 0x208a⟩,
      ⟨extendPacket4 0x23, extendPacket4 0x43, extendPacket4 0x3003⟩,
      ⟨extendPacket4 0x4c, extendPacket4 0x64, extendPacket4 0x4c8⟩], [
      ⟨0, 1, extendPacket4 0x1103⟩,
      ⟨0, 2, extendPacket4 0x212a⟩,
      ⟨0, 3, extendPacket4 0x40d2⟩,
      ⟨0, 5, extendPacket4 0x4f0⟩,
      ⟨0, 6, extendPacket4 0x1089⟩,
      ⟨1, 2, extendPacket4 0x18a⟩,
      ⟨1, 3, extendPacket4 0x408b⟩,
      ⟨1, 4, extendPacket4 0x18a⟩,
      ⟨1, 5, extendPacket4 0x18a⟩,
      ⟨1, 6, extendPacket4 0x18a⟩,
      ⟨2, 3, extendPacket4 0x20a0⟩,
      ⟨2, 4, extendPacket4 0x20a0⟩,
      ⟨2, 5, extendPacket4 0x2173⟩,
      ⟨2, 6, extendPacket4 0x2583⟩,
      ⟨3, 5, extendPacket4 0x59⟩,
      ⟨4, 5, extendPacket4 0x18a⟩,
      ⟨5, 6, extendPacket4 0x59⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x7a, extendPacket4 0x46, extendPacket4 0x8a2⟩,
      ⟨extendPacket4 0x3, extendPacket4 0x53, extendPacket4 0x3003⟩,
      ⟨extendPacket4 0x44, extendPacket4 0x60, extendPacket4 0x2828⟩,
      ⟨extendPacket4 0x1d, extendPacket4 0x65, extendPacket4 0x1089⟩], [
      ⟨0, 1, extendPacket4 0x54ab⟩,
      ⟨0, 2, extendPacket4 0x34d9⟩,
      ⟨0, 4, extendPacket4 0x1089⟩,
      ⟨0, 5, extendPacket4 0x54ab⟩,
      ⟨0, 6, extendPacket4 0x40d2⟩,
      ⟨1, 2, extendPacket4 0x29a2⟩,
      ⟨1, 4, extendPacket4 0x18a⟩,
      ⟨1, 5, extendPacket4 0x4101⟩,
      ⟨1, 6, extendPacket4 0x45a8⟩,
      ⟨2, 4, extendPacket4 0x212a⟩,
      ⟨2, 5, extendPacket4 0x29fb⟩,
      ⟨2, 6, extendPacket4 0x523⟩,
      ⟨5, 6, extendPacket4 0x4f0⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x8, extendPacket4 0x4, extendPacket4 0x1e00⟩,
      ⟨extendPacket4 0x26, extendPacket4 0x2a, extendPacket4 0x1e00⟩], [
      ⟨0, 1, extendPacket4 0x10d0⟩,
      ⟨0, 2, extendPacket4 0x1420⟩,
      ⟨0, 3, extendPacket4 0x1420⟩,
      ⟨0, 5, extendPacket4 0x1420⟩,
      ⟨1, 2, extendPacket4 0xf29⟩,
      ⟨1, 3, extendPacket4 0x308⟩,
      ⟨1, 5, extendPacket4 0x351⟩,
      ⟨2, 3, extendPacket4 0x902⟩,
      ⟨2, 5, extendPacket4 0x902⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x47, extendPacket4 0x33, extendPacket4 0x4b⟩,
      ⟨extendPacket4 0x4f, extendPacket4 0x37, extendPacket4 0x4b⟩], [
      ⟨0, 1, extendPacket4 0x45a8⟩,
      ⟨0, 2, extendPacket4 0x4101⟩,
      ⟨1, 2, extendPacket4 0x4422⟩,
      ⟨2, 5, extendPacket4 0x59⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_592

namespace Levine.ChartWalshPrice.SignedPivot4_592

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 4 592 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 592 ledger0.rates packet4 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_592

namespace Levine.ChartWalshPrice.SignedPivot4_592

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block4 : Section.Block 4 592 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_592
