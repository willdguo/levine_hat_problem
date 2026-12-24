import Levine.ChartWalshData.SignedPivot4_4596Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_4596

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 4596 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 8 1 [0x190016], 7, ![
    ⟨extendPacket0 0xc200a1, extendPacket0 0x78224011⟩,
    ⟨extendPacket0 0xbc0052, extendPacket0 0x12a86c32⟩,
    ⟨extendPacket0 0x310068, extendPacket0 0x54017480⟩,
    ⟨extendPacket0 0x800080, extendPacket0 0x14041404⟩,
    ⟨extendPacket0 0x400040, extendPacket0 0xa400a40⟩,
    ⟨extendPacket0 0x600060, extendPacket0 0xb000b00⟩,
    ⟨extendPacket0 0xf800d4, extendPacket0 0x60906628⟩], [
    ⟨16, [
      ⟨extendPacket0 0x20086, extendPacket0 0x190042, extendPacket0 0x660a0a⟩,
      ⟨extendPacket0 0x1e0027, extendPacket0 0x230043, extendPacket0 0x410a4803⟩,
      ⟨extendPacket0 0x1100bc, extendPacket0 0x340044, extendPacket0 0x550002a8⟩,
      ⟨extendPacket0 0xa0001d, extendPacket0 0x380045, extendPacket0 0x11441089⟩,
      ⟨extendPacket0 0x1c0014, extendPacket0 0x3a0058, extendPacket0 0x5285028⟩], [
      ⟨0, 1, extendPacket0 0x2a49e3⟩,
      ⟨0, 2, extendPacket0 0x443c1097⟩,
      ⟨0, 3, extendPacket0 0x42f4098⟩,
      ⟨0, 4, extendPacket0 0x435b4098⟩,
      ⟨0, 5, extendPacket0 0x13470000⟩,
      ⟨0, 6, extendPacket0 0x2a⟩,
      ⟨1, 2, extendPacket0 0x47741d71⟩,
      ⟨1, 3, extendPacket0 0x2a1419⟩,
      ⟨1, 4, extendPacket0 0xa0a049d⟩,
      ⟨1, 5, extendPacket0 0xa200000⟩,
      ⟨1, 6, extendPacket0 0x348⟩,
      ⟨2, 3, extendPacket0 0x140a140a⟩,
      ⟨2, 4, extendPacket0 0x1e00⟩,
      ⟨2, 5, extendPacket0 0x17420000⟩,
      ⟨3, 5, extendPacket0 0x4050000⟩,
      ⟨3, 6, extendPacket0 0x2a⟩,
      ⟨4, 5, extendPacket0 0x3480000⟩,
      ⟨4, 6, extendPacket0 0x2a⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x910009, extendPacket0 0x3c001d, extendPacket0 0x41410891⟩,
      ⟨extendPacket0 0x49001a, extendPacket0 0x4c0036, extendPacket0 0x20941980⟩,
      ⟨extendPacket0 0x900a0, extendPacket0 0x5c0038, extendPacket0 0x551144⟩,
      ⟨extendPacket0 0x240001, extendPacket0 0x620039, extendPacket0 0x78000055⟩,
      ⟨extendPacket0 0x180009, extendPacket0 0x68001d, extendPacket0 0x19800000⟩], [
      ⟨0, 1, extendPacket0 0x79d40000⟩,
      ⟨0, 2, extendPacket0 0x6404049d⟩,
      ⟨0, 3, extendPacket0 0x7d49048e⟩,
      ⟨0, 4, extendPacket0 0x501c0942⟩,
      ⟨0, 5, extendPacket0 0x301d0013⟩,
      ⟨0, 6, extendPacket0 0x50840000⟩,
      ⟨1, 2, extendPacket0 0x3d00dcc⟩,
      ⟨1, 3, extendPacket0 0x3480⟩,
      ⟨1, 4, extendPacket0 0xa920000⟩,
      ⟨1, 5, extendPacket0 0xa920dcc⟩,
      ⟨2, 3, extendPacket0 0x3480⟩,
      ⟨2, 4, extendPacket0 0x140a0a0a⟩,
      ⟨2, 5, extendPacket0 0x134707c6⟩,
      ⟨2, 6, extendPacket0 0x100f0000⟩,
      ⟨3, 4, extendPacket0 0x4050a0a⟩,
      ⟨3, 5, extendPacket0 0x348⟩,
      ⟨4, 5, extendPacket0 0x3480000⟩,
      ⟨4, 6, extendPacket0 0x3d00000⟩,
      ⟨5, 6, extendPacket0 0x3480000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x860068, extendPacket0 0x430004, extendPacket0 0xa0a3480⟩,
      ⟨extendPacket0 0x290021, extendPacket0 0x6c0009, extendPacket0 0x2851414⟩,
      ⟨extendPacket0 0x1a0049, extendPacket0 0x71000d, extendPacket0 0x10c22094⟩,
      ⟨extendPacket0 0x260068, extendPacket0 0x7b0004, extendPacket0 0x18060000⟩,
      ⟨extendPacket0 0x170068, extendPacket0 0x7f0004, extendPacket0 0x4b0000⟩], [
      ⟨0, 1, extendPacket0 0x43c32404⟩,
      ⟨0, 2, extendPacket0 0x42f1084⟩,
      ⟨0, 3, extendPacket0 0x4d540000⟩,
      ⟨0, 4, extendPacket0 0xa0a0000⟩,
      ⟨0, 5, extendPacket0 0xa0a0000⟩,
      ⟨1, 2, extendPacket0 0x54ab1419⟩,
      ⟨1, 3, extendPacket0 0x49d3480⟩,
      ⟨1, 4, extendPacket0 0x9da0000⟩,
      ⟨1, 5, extendPacket0 0xa0a0000⟩,
      ⟨2, 3, extendPacket0 0x501c1084⟩,
      ⟨2, 4, extendPacket0 0x74d0000⟩,
      ⟨3, 4, extendPacket0 0x74d0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xbc0028, extendPacket0 0x20014, extendPacket0 0x2a83480⟩,
      ⟨extendPacket0 0x220008, extendPacket0 0x290024, extendPacket0 0x6060780⟩,
      ⟨extendPacket0 0x2d0013, extendPacket0 0x3e002b, extendPacket0 0x2d3300⟩,
      ⟨extendPacket0 0xb0028, extendPacket0 0x450014, extendPacket0 0x4830000⟩], [
      ⟨0, 1, extendPacket0 0x2a802404⟩,
      ⟨0, 2, extendPacket0 0x42f140a⟩,
      ⟨0, 3, extendPacket0 0x42f0000⟩,
      ⟨0, 5, extendPacket0 0x2a0348⟩,
      ⟨0, 6, extendPacket0 0x2a0000⟩,
      ⟨1, 2, extendPacket0 0x49d2404⟩,
      ⟨1, 3, extendPacket0 0x74d3480⟩,
      ⟨1, 4, extendPacket0 0x2a2404⟩,
      ⟨1, 5, extendPacket0 0xa0a274c⟩,
      ⟨1, 6, extendPacket0 0x20a00000⟩,
      ⟨2, 3, extendPacket0 0x405140a⟩,
      ⟨2, 4, extendPacket0 0x4051084⟩,
      ⟨2, 5, extendPacket0 0x40513cc⟩,
      ⟨2, 6, extendPacket0 0x4050000⟩,
      ⟨3, 4, extendPacket0 0x4050000⟩,
      ⟨3, 5, extendPacket0 0x348⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xd0029, extendPacket0 0xe002d, extendPacket0 0x10890285⟩,
      ⟨extendPacket0 0xf0006, extendPacket0 0x17004a, extendPacket0 0x10890606⟩,
      ⟨extendPacket0 0xd000f, extendPacket0 0xe0057, extendPacket0 0x483⟩], [
      ⟨0, 1, extendPacket0 0x9849e3⟩,
      ⟨0, 2, extendPacket0 0x4050000⟩,
      ⟨0, 3, extendPacket0 0x5419049d⟩,
      ⟨0, 4, extendPacket0 0xa19⟩,
      ⟨0, 5, extendPacket0 0x13⟩,
      ⟨0, 6, extendPacket0 0x40a1⟩,
      ⟨1, 2, extendPacket0 0xde6⟩,
      ⟨1, 3, extendPacket0 0x9804b7⟩,
      ⟨1, 4, extendPacket0 0x980a33⟩,
      ⟨1, 5, extendPacket0 0xa19⟩,
      ⟨1, 6, extendPacket0 0x4a81⟩,
      ⟨2, 3, extendPacket0 0x4013048e⟩,
      ⟨2, 4, extendPacket0 0x100f0e84⟩,
      ⟨2, 5, extendPacket0 0x48e⟩,
      ⟨2, 6, extendPacket0 0x4a4⟩,
      ⟨3, 5, extendPacket0 0x48e⟩,
      ⟨3, 6, extendPacket0 0x4a4⟩,
      ⟨4, 5, extendPacket0 0xa0a⟩,
      ⟨4, 6, extendPacket0 0xa20⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x2f0081, extendPacket0 0x270031, extendPacket0 0x30034141⟩,
      ⟨extendPacket0 0x130067, extendPacket0 0x2d0053, extendPacket0 0x3003004b⟩,
      ⟨extendPacket0 0x2f0047, extendPacket0 0x270063, extendPacket0 0x410a⟩], [
      ⟨0, 1, extendPacket0 0x201240a1⟩,
      ⟨0, 2, extendPacket0 0x14200000⟩,
      ⟨0, 3, extendPacket0 0x740b0000⟩,
      ⟨0, 4, extendPacket0 0x4098⟩,
      ⟨0, 5, extendPacket0 0x13⟩,
      ⟨0, 6, extendPacket0 0x40a1⟩,
      ⟨1, 2, extendPacket0 0x10250000⟩,
      ⟨1, 4, extendPacket0 0x35b⟩,
      ⟨1, 5, extendPacket0 0x35b⟩,
      ⟨2, 3, extendPacket0 0x40130000⟩,
      ⟨4, 5, extendPacket0 0x348⟩,
      ⟨4, 6, extendPacket0 0x348⟩,
      ⟨5, 6, extendPacket0 0x348⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x6001b, extendPacket0 0x4b000f, extendPacket0 0x18184422⟩,
      ⟨extendPacket0 0x40012, extendPacket0 0x520012, extendPacket0 0x18184422⟩], [
      ⟨0, 1, extendPacket0 0x53cc002a⟩,
      ⟨0, 2, extendPacket0 0x14204416⟩,
      ⟨0, 3, extendPacket0 0x1d484098⟩,
      ⟨0, 4, extendPacket0 0x1a054098⟩,
      ⟨0, 6, extendPacket0 0x980000⟩,
      ⟨1, 2, extendPacket0 0x50361433⟩,
      ⟨1, 3, extendPacket0 0x981433⟩,
      ⟨1, 4, extendPacket0 0x9804b7⟩,
      ⟨3, 6, extendPacket0 0x980000⟩,
      ⟨4, 6, extendPacket0 0x980000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4596


namespace Levine.ChartWalshPrice.SignedPivot4_4596

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 4596 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4596 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4596


namespace Levine.ChartWalshPrice.SignedPivot4_4596

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 4596 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4596


namespace Levine.ChartWalshPrice.SignedPivot4_4596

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

end Levine.ChartWalshPrice.SignedPivot4_4596
