import Levine.ChartWalshData.SignedPivot4_811Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot4_811

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 811 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 811 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_811


namespace Levine.ChartWalshPrice.SignedPivot4_811

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 811 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_811


namespace Levine.ChartWalshPrice.SignedPivot4_811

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

end Levine.ChartWalshPrice.SignedPivot4_811


namespace Levine.ChartWalshPrice.SignedPivot4_811

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 1 0

def packet2 : Section.Packet :=
  ⟨1, masks 8 1 [0xa800a2], 7, ![
    ⟨extendPacket2 0x3900f1, extendPacket2 0x2a810421⟩,
    ⟨extendPacket2 0x7a00e4, extendPacket2 0x18822908⟩,
    ⟨extendPacket2 0xe40008, extendPacket2 0x29087f80⟩,
    ⟨extendPacket2 0x100010, extendPacket2 0x40004⟩,
    ⟨extendPacket2 0x880072, extendPacket2 0x2f906702⟩,
    ⟨extendPacket2 0xc80040, extendPacket2 0x2ea00130⟩,
    ⟨extendPacket2 0xa000a0, extendPacket2 0x50405040⟩], [
    ⟨16, [
      ⟨extendPacket2 0x1100a4, extendPacket2 0x510022, extendPacket2 0x44112828⟩,
      ⟨extendPacket2 0x2b004c, extendPacket2 0x630046, extendPacket2 0x40a104c8⟩,
      ⟨extendPacket2 0x20026, extendPacket2 0x6a005a, extendPacket2 0x660140a⟩,
      ⟨extendPacket2 0x4002e, extendPacket2 0x74005e, extendPacket2 0x78208a⟩,
      ⟨extendPacket2 0x2d0004, extendPacket2 0x7d0062, extendPacket2 0x2a81860⟩], [
      ⟨0, 1, extendPacket2 0x20390000⟩,
      ⟨0, 2, extendPacket2 0xa0a0000⟩,
      ⟨0, 3, extendPacket2 0x8880000⟩,
      ⟨0, 4, extendPacket2 0x2310000⟩,
      ⟨0, 5, extendPacket2 0xc0b0000⟩,
      ⟨0, 6, extendPacket2 0x4b2⟩,
      ⟨1, 2, extendPacket2 0x31d02110⟩,
      ⟨1, 3, extendPacket2 0x10f12110⟩,
      ⟨1, 4, extendPacket2 0x5282110⟩,
      ⟨1, 5, extendPacket2 0x12c0208a⟩,
      ⟨1, 6, extendPacket2 0x40402998⟩,
      ⟨2, 3, extendPacket2 0x83b15d9⟩,
      ⟨2, 4, extendPacket2 0xb345db⟩,
      ⟨2, 5, extendPacket2 0x9900000⟩,
      ⟨2, 6, extendPacket2 0x10424441⟩,
      ⟨3, 4, extendPacket2 0x4830000⟩,
      ⟨3, 6, extendPacket2 0x10420000⟩,
      ⟨4, 5, extendPacket2 0x59b0000⟩,
      ⟨4, 6, extendPacket2 0x40405198⟩,
      ⟨5, 6, extendPacket2 0x500210c0⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x390011, extendPacket2 0x10061, extendPacket2 0x2a801111⟩,
      ⟨extendPacket2 0x430019, extendPacket2 0x30065, extendPacket2 0x30030891⟩,
      ⟨extendPacket2 0x16000c, extendPacket2 0x160066, extendPacket2 0x1e000198⟩,
      ⟨extendPacket2 0x2f0014, extendPacket2 0x17006a, extendPacket2 0x4831818⟩], [
      ⟨0, 1, extendPacket2 0x12c00da0⟩,
      ⟨0, 2, extendPacket2 0x23110f1⟩,
      ⟨0, 3, extendPacket2 0x4b2⟩,
      ⟨0, 4, extendPacket2 0xe890000⟩,
      ⟨1, 2, extendPacket2 0x38f31ccb⟩,
      ⟨1, 3, extendPacket2 0x888⟩,
      ⟨1, 4, extendPacket2 0x10420000⟩,
      ⟨1, 5, extendPacket2 0x923⟩,
      ⟨2, 3, extendPacket2 0x1443⟩,
      ⟨2, 5, extendPacket2 0x923⟩,
      ⟨3, 5, extendPacket2 0x31⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x6c001d, extendPacket2 0x140007, extendPacket2 0x6181089⟩,
      ⟨extendPacket2 0x50005, extendPacket2 0x2d000b, extendPacket2 0x5280909⟩,
      ⟨extendPacket2 0x30018, extendPacket2 0x33000c, extendPacket2 0x331980⟩,
      ⟨extendPacket2 0x17001d, extendPacket2 0x4f0007, extendPacket2 0x3030000⟩], [
      ⟨0, 1, extendPacket2 0x22080da0⟩,
      ⟨0, 2, extendPacket2 0x83b10f1⟩,
      ⟨0, 3, extendPacket2 0xab90483⟩,
      ⟨0, 4, extendPacket2 0xab90000⟩,
      ⟨0, 5, extendPacket2 0x4830000⟩,
      ⟨0, 6, extendPacket2 0xab90000⟩,
      ⟨1, 2, extendPacket2 0x21921ccb⟩,
      ⟨1, 3, extendPacket2 0xb3019a⟩,
      ⟨1, 4, extendPacket2 0xb30000⟩,
      ⟨1, 5, extendPacket2 0xb30923⟩,
      ⟨1, 6, extendPacket2 0xb30000⟩,
      ⟨2, 3, extendPacket2 0x83b15d9⟩,
      ⟨2, 4, extendPacket2 0x83b0000⟩,
      ⟨2, 5, extendPacket2 0x1ab0923⟩,
      ⟨2, 6, extendPacket2 0x9230000⟩,
      ⟨3, 4, extendPacket2 0x4830000⟩,
      ⟨3, 5, extendPacket2 0xb30000⟩,
      ⟨4, 5, extendPacket2 0x4300000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x290022, extendPacket2 0x90038, extendPacket2 0x2a804422⟩,
      ⟨extendPacket2 0x2c002a, extendPacket2 0x24003c, extendPacket2 0x2a808a2⟩,
      ⟨extendPacket2 0xa4002b, extendPacket2 0x340055, extendPacket2 0x28284c80⟩], [
      ⟨0, 1, extendPacket2 0x912⟩,
      ⟨0, 2, extendPacket2 0x2a8045ea⟩,
      ⟨0, 3, extendPacket2 0x2a800000⟩,
      ⟨0, 4, extendPacket2 0x208a0000⟩,
      ⟨0, 5, extendPacket2 0x22080000⟩,
      ⟨1, 3, extendPacket2 0x912⟩,
      ⟨1, 6, extendPacket2 0x912⟩,
      ⟨2, 3, extendPacket2 0x45db⟩,
      ⟨2, 4, extendPacket2 0x8885002⟩,
      ⟨2, 5, extendPacket2 0x9904cc9⟩,
      ⟨2, 6, extendPacket2 0x483⟩,
      ⟨4, 5, extendPacket2 0x1ab0000⟩,
      ⟨4, 6, extendPacket2 0x5198⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x60015, extendPacket2 0x1e0003, extendPacket2 0xa0a2d00⟩,
      ⟨extendPacket2 0x150008, extendPacket2 0x250004, extendPacket2 0x9092d00⟩,
      ⟨extendPacket2 0x70015, extendPacket2 0x470003, extendPacket2 0x3030000⟩], [
      ⟨0, 1, extendPacket2 0xb32cb0⟩,
      ⟨0, 2, extendPacket2 0x1180528⟩,
      ⟨0, 3, extendPacket2 0x2820000⟩,
      ⟨0, 4, extendPacket2 0x7aa0000⟩,
      ⟨0, 5, extendPacket2 0xc0b0000⟩,
      ⟨0, 6, extendPacket2 0xab90000⟩,
      ⟨1, 2, extendPacket2 0x8882802⟩,
      ⟨1, 3, extendPacket2 0xb30000⟩,
      ⟨1, 4, extendPacket2 0x1ab0000⟩,
      ⟨1, 5, extendPacket2 0x923⟩,
      ⟨1, 6, extendPacket2 0xb30000⟩,
      ⟨2, 3, extendPacket2 0x83b0000⟩,
      ⟨2, 4, extendPacket2 0x8880000⟩,
      ⟨2, 5, extendPacket2 0x1180923⟩,
      ⟨2, 6, extendPacket2 0x9230000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x2a000d, extendPacket2 0x3a000f, extendPacket2 0x19801089⟩,
      ⟨extendPacket2 0x2e002f, extendPacket2 0x4e0037, extendPacket2 0x61801089⟩,
      ⟨extendPacket2 0x28000d, extendPacket2 0x50000f, extendPacket2 0x78000000⟩], [
      ⟨0, 1, extendPacket2 0x220804b2⟩,
      ⟨0, 2, extendPacket2 0x28020528⟩,
      ⟨0, 3, extendPacket2 0x28020483⟩,
      ⟨0, 4, extendPacket2 0x28020519⟩,
      ⟨0, 5, extendPacket2 0x483⟩,
      ⟨1, 2, extendPacket2 0x19610601⟩,
      ⟨1, 3, extendPacket2 0x19a⟩,
      ⟨1, 4, extendPacket2 0x11e90318⟩,
      ⟨1, 5, extendPacket2 0x12c001ab⟩,
      ⟨1, 6, extendPacket2 0x50b10000⟩,
      ⟨2, 3, extendPacket2 0x15d9⟩,
      ⟨2, 4, extendPacket2 0x92315d9⟩,
      ⟨2, 5, extendPacket2 0x99015e8⟩,
      ⟨2, 6, extendPacket2 0x59210000⟩,
      ⟨3, 6, extendPacket2 0x50020000⟩,
      ⟨4, 6, extendPacket2 0x50020000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x130027, extendPacket2 0x3b0033, extendPacket2 0x22220303⟩,
      ⟨extendPacket2 0x120023, extendPacket2 0x620051, extendPacket2 0x22220303⟩], [
      ⟨0, 1, extendPacket2 0x208a0031⟩,
      ⟨0, 2, extendPacket2 0x9900528⟩,
      ⟨0, 3, extendPacket2 0x22080000⟩,
      ⟨0, 4, extendPacket2 0x27200528⟩,
      ⟨0, 5, extendPacket2 0xcb80483⟩,
      ⟨0, 6, extendPacket2 0x22080483⟩,
      ⟨1, 2, extendPacket2 0x21210000⟩,
      ⟨1, 3, extendPacket2 0xb30000⟩,
      ⟨1, 4, extendPacket2 0x1ab0282⟩,
      ⟨1, 5, extendPacket2 0x923⟩,
      ⟨1, 6, extendPacket2 0xb30000⟩,
      ⟨2, 4, extendPacket2 0x519⟩,
      ⟨2, 5, extendPacket2 0x9900f22⟩,
      ⟨2, 6, extendPacket2 0x601⟩,
      ⟨3, 5, extendPacket2 0xb30000⟩,
      ⟨4, 5, extendPacket2 0x1ab01ab⟩,
      ⟨4, 6, extendPacket2 0x19a⟩,
      ⟨5, 6, extendPacket2 0xb30000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_811
