import Levine.ChartWalshData.SignedPivot4_798Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot4_798

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 798 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  refine Pivot.valid_cons rate0_1_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_798

namespace Levine.ChartWalshPrice.SignedPivot4_798

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 798 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 8 1 [0xb70073, 0xa90044], 6, ![
    ⟨extendPacket0 0xb20091, extendPacket0 0x22221141⟩,
    ⟨extendPacket0 0xf90008, extendPacket0 0x6fa17f80⟩,
    ⟨extendPacket0 0xd80012, extendPacket0 0x3aa46662⟩,
    ⟨extendPacket0 0x2c00b0, extendPacket0 0x7a84444⟩,
    ⟨extendPacket0 0x4000e4, extendPacket0 0x1303d08⟩,
    ⟨extendPacket0 0xa00080, extendPacket0 0x44404410⟩], [
    ⟨16, [
      ⟨extendPacket0 0x6a0008, extendPacket0 0x50002, extendPacket0 0x18062a80⟩,
      ⟨extendPacket0 0x210012, extendPacket0 0x60004, extendPacket0 0x5052222⟩,
      ⟨extendPacket0 0x2c0019, extendPacket0 0x80023, extendPacket0 0x5280891⟩,
      ⟨extendPacket0 0xd0003, extendPacket0 0xe0025, extendPacket0 0x10890033⟩,
      ⟨extendPacket0 0xb0008, extendPacket0 0x130002, extendPacket0 0x8a20000⟩], [
      ⟨0, 1, extendPacket0 0x12608cf⟩,
      ⟨0, 2, extendPacket0 0x10b601ab⟩,
      ⟨0, 4, extendPacket0 0x1260000⟩,
      ⟨0, 5, extendPacket0 0x1ce⟩,
      ⟨1, 2, extendPacket0 0x1ddc2758⟩,
      ⟨1, 3, extendPacket0 0x5dd0000⟩,
      ⟨1, 4, extendPacket0 0x8880000⟩,
      ⟨1, 5, extendPacket0 0xd9f⟩,
      ⟨2, 3, extendPacket0 0x103b0000⟩,
      ⟨2, 5, extendPacket0 0x4fb⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xb200b0, extendPacket0 0x10008, extendPacket0 0x22224444⟩,
      ⟨extendPacket0 0xf20021, extendPacket0 0x110009, extendPacket0 0x21120505⟩,
      ⟨extendPacket0 0x2a0011, extendPacket0 0x150021, extendPacket0 0x9244141⟩,
      ⟨extendPacket0 0x2700b0, extendPacket0 0x1b0008, extendPacket0 0xa0a0000⟩,
      ⟨extendPacket0 0x600b0, extendPacket0 0x1d0008, extendPacket0 0x1e0000⟩], [
      ⟨0, 1, extendPacket0 0x3164158⟩,
      ⟨0, 2, extendPacket0 0xb20000⟩,
      ⟨0, 3, extendPacket0 0x22850047⟩,
      ⟨0, 4, extendPacket0 0x232e0550⟩,
      ⟨0, 5, extendPacket0 0x47⟩,
      ⟨1, 2, extendPacket0 0x83a0000⟩,
      ⟨1, 3, extendPacket0 0x20384158⟩,
      ⟨1, 4, extendPacket0 0x4703⟩,
      ⟨1, 5, extendPacket0 0x4408⟩,
      ⟨2, 3, extendPacket0 0x91c0000⟩,
      ⟨2, 4, extendPacket0 0xb202c5⟩,
      ⟨3, 4, extendPacket0 0xb20000⟩,
      ⟨4, 5, extendPacket0 0x4581⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x120029, extendPacket0 0x21000b, extendPacket0 0x24420285⟩,
      ⟨extendPacket0 0x1f000b, extendPacket0 0x2f0027, extendPacket0 0x4830483⟩,
      ⟨extendPacket0 0x190022, extendPacket0 0x32002c, extendPacket0 0x20c10606⟩], [
      ⟨0, 1, extendPacket0 0x24c3061c⟩,
      ⟨0, 2, extendPacket0 0xb20047⟩,
      ⟨0, 3, extendPacket0 0xb20047⟩,
      ⟨0, 4, extendPacket0 0x22080000⟩,
      ⟨0, 5, extendPacket0 0x4490047⟩,
      ⟨1, 2, extendPacket0 0x4fb0282⟩,
      ⟨1, 3, extendPacket0 0x40f3049e⟩,
      ⟨1, 4, extendPacket0 0x6cb0000⟩,
      ⟨1, 5, extendPacket0 0x4760282⟩,
      ⟨2, 3, extendPacket0 0x47⟩,
      ⟨3, 5, extendPacket0 0x44370047⟩,
      ⟨4, 5, extendPacket0 0x4490000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_798

namespace Levine.ChartWalshPrice.SignedPivot4_798

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 798 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 798 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_798

namespace Levine.ChartWalshPrice.SignedPivot4_798

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 798 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_798

namespace Levine.ChartWalshPrice.SignedPivot4_798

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

end Levine.ChartWalshPrice.SignedPivot4_798

namespace Levine.ChartWalshPrice.SignedPivot4_798

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 8 0 [0xf3, 0x98], 6, ![
    ⟨extendPacket1 0xb1, extendPacket1 0x1111⟩,
    ⟨extendPacket1 0x64, extendPacket1 0x7918⟩,
    ⟨extendPacket1 0x7a, extendPacket1 0x1882⟩,
    ⟨extendPacket1 0x90, extendPacket1 0x4414⟩,
    ⟨extendPacket1 0xc8, extendPacket1 0x3aa0⟩,
    ⟨extendPacket1 0xa8, extendPacket1 0x3bc0⟩], [
    ⟨16, [
      ⟨extendPacket1 0x21, extendPacket1 0x9, extendPacket1 0x5005⟩,
      ⟨extendPacket1 0x1d, extendPacket1 0x13, extendPacket1 0x40a1⟩,
      ⟨extendPacket1 0x26, extendPacket1 0x2e, extendPacket1 0x1806⟩,
      ⟨extendPacket1 0x1a, extendPacket1 0x34, extendPacket1 0x8a2⟩], [
      ⟨0, 1, extendPacket1 0x5067⟩,
      ⟨0, 2, extendPacket1 0x1094⟩,
      ⟨0, 3, extendPacket1 0x4145⟩,
      ⟨0, 4, extendPacket1 0x1ab⟩,
      ⟨0, 5, extendPacket1 0x1094⟩,
      ⟨1, 2, extendPacket1 0xe2⟩,
      ⟨1, 3, extendPacket1 0x4145⟩,
      ⟨1, 4, extendPacket1 0x4866⟩,
      ⟨2, 3, extendPacket1 0x877⟩,
      ⟨2, 4, extendPacket1 0xe2⟩,
      ⟨3, 5, extendPacket1 0x1d⟩,
      ⟨4, 5, extendPacket1 0x1ab⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x1e, extendPacket1 0x6, extendPacket1 0x208a⟩,
      ⟨extendPacket1 0x19, extendPacket1 0x21, extendPacket1 0x20c1⟩,
      ⟨extendPacket1 0x7, extendPacket1 0x27, extendPacket1 0x4b⟩], [
      ⟨0, 1, extendPacket1 0x3869⟩,
      ⟨0, 2, extendPacket1 0x18e3⟩,
      ⟨1, 2, extendPacket1 0x30e1⟩,
      ⟨1, 5, extendPacket1 0x2068⟩,
      ⟨2, 5, extendPacket1 0xe2⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0xb2, extendPacket1 0x14, extendPacket1 0x2222⟩,
      ⟨extendPacket1 0x3, extendPacket1 0x15, extendPacket1 0x303⟩,
      ⟨extendPacket1 0x25, extendPacket1 0x3b, extendPacket1 0x2d⟩,
      ⟨extendPacket1 0xf4, extendPacket1 0xa, extendPacket1 0x210c⟩], [
      ⟨0, 1, extendPacket1 0x492f⟩,
      ⟨0, 2, extendPacket1 0x923⟩,
      ⟨0, 3, extendPacket1 0x4145⟩,
      ⟨0, 4, extendPacket1 0x260⟩,
      ⟨0, 5, extendPacket1 0x1d⟩,
      ⟨1, 3, extendPacket1 0x2802⟩,
      ⟨1, 4, extendPacket1 0x28fd⟩,
      ⟨1, 5, extendPacket1 0x888⟩,
      ⟨2, 3, extendPacket1 0x888⟩,
      ⟨2, 4, extendPacket1 0x28e0⟩,
      ⟨2, 5, extendPacket1 0x888⟩,
      ⟨3, 4, extendPacket1 0xff⟩,
      ⟨3, 5, extendPacket1 0x1d⟩,
      ⟨4, 5, extendPacket1 0x1ab⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x22, extendPacket1 0x1c, extendPacket1 0x6006⟩,
      ⟨extendPacket1 0x64, extendPacket1 0x2, extendPacket1 0x6018⟩,
      ⟨extendPacket1 0x45, extendPacket1 0xb, extendPacket1 0xc0c⟩,
      ⟨extendPacket1 0xea, extendPacket1 0xc, extendPacket1 0xc12⟩], [
      ⟨0, 1, extendPacket1 0x86a⟩,
      ⟨0, 3, extendPacket1 0x404⟩,
      ⟨1, 2, extendPacket1 0x4011⟩,
      ⟨1, 3, extendPacket1 0x647d⟩,
      ⟨1, 4, extendPacket1 0x6813⟩,
      ⟨2, 3, extendPacket1 0x404⟩,
      ⟨2, 4, extendPacket1 0x2802⟩,
      ⟨3, 4, extendPacket1 0x1d⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x4, extendPacket1 0x32, extendPacket1 0x1818⟩,
      ⟨extendPacket1 0xcb, extendPacket1 0x5, extendPacket1 0x891⟩,
      ⟨extendPacket1 0xaf, extendPacket1 0x7, extendPacket1 0x1089⟩], [
      ⟨0, 1, extendPacket1 0x1d⟩,
      ⟨0, 2, extendPacket1 0x181c⟩,
      ⟨0, 4, extendPacket1 0x1094⟩,
      ⟨0, 5, extendPacket1 0x1094⟩,
      ⟨1, 2, extendPacket1 0x888⟩,
      ⟨1, 4, extendPacket1 0x888⟩,
      ⟨1, 5, extendPacket1 0x888⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_798

namespace Levine.ChartWalshPrice.SignedPivot4_798

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 798 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 798 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_798

namespace Levine.ChartWalshPrice.SignedPivot4_798

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 798 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_798

namespace Levine.ChartWalshPrice.SignedPivot4_798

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

end Levine.ChartWalshPrice.SignedPivot4_798

namespace Levine.ChartWalshPrice.SignedPivot4_798

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 8 0 [0x6e], 7, ![
    ⟨extendPacket2 0x39, extendPacket2 0x2a81⟩,
    ⟨extendPacket2 0x7a, extendPacket2 0x1882⟩,
    ⟨extendPacket2 0xec, extendPacket2 0x4288⟩,
    ⟨extendPacket2 0x10, extendPacket2 0x4⟩,
    ⟨extendPacket2 0x80, extendPacket2 0x4410⟩,
    ⟨extendPacket2 0xc8, extendPacket2 0x3aa0⟩,
    ⟨extendPacket2 0xa8, extendPacket2 0x3bc0⟩], [
    ⟨16, [
      ⟨extendPacket2 0x29, extendPacket2 0x9, extendPacket2 0x2a80⟩,
      ⟨extendPacket2 0x6, extendPacket2 0x1e, extendPacket2 0xa0a⟩,
      ⟨extendPacket2 0xb2, extendPacket2 0x22, extendPacket2 0x2222⟩,
      ⟨extendPacket2 0x24, extendPacket2 0x24, extendPacket2 0x5028⟩,
      ⟨extendPacket2 0x1d, extendPacket2 0x25, extendPacket2 0x5280⟩], [
      ⟨0, 1, extendPacket2 0x3860⟩,
      ⟨0, 2, extendPacket2 0x4890⟩,
      ⟨0, 3, extendPacket2 0x208a⟩,
      ⟨0, 4, extendPacket2 0xa0a⟩,
      ⟨0, 5, extendPacket2 0x208a⟩,
      ⟨1, 2, extendPacket2 0xeb⟩,
      ⟨1, 3, extendPacket2 0xeb⟩,
      ⟨1, 4, extendPacket2 0xeb⟩,
      ⟨1, 5, extendPacket2 0xeb⟩,
      ⟨2, 3, extendPacket2 0xeb⟩,
      ⟨2, 4, extendPacket2 0xeb⟩,
      ⟨2, 5, extendPacket2 0xeb⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x22, extendPacket2 0x3a, extendPacket2 0x4422⟩,
      ⟨extendPacket2 0x28, extendPacket2 0x50, extendPacket2 0x780⟩,
      ⟨extendPacket2 0x11, extendPacket2 0x51, extendPacket2 0x4141⟩,
      ⟨extendPacket2 0x23, extendPacket2 0x63, extendPacket2 0x303⟩,
      ⟨extendPacket2 0x1c, extendPacket2 0x7c, extendPacket2 0x1e0⟩], [
      ⟨0, 1, extendPacket2 0xeb⟩,
      ⟨0, 2, extendPacket2 0x4890⟩,
      ⟨0, 4, extendPacket2 0x269⟩,
      ⟨0, 5, extendPacket2 0x120b⟩,
      ⟨0, 6, extendPacket2 0x1062⟩,
      ⟨1, 3, extendPacket2 0xeb⟩,
      ⟨1, 4, extendPacket2 0x44e3⟩,
      ⟨1, 5, extendPacket2 0x269⟩,
      ⟨1, 6, extendPacket2 0x1ab⟩,
      ⟨2, 5, extendPacket2 0x863⟩,
      ⟨2, 6, extendPacket2 0x140⟩,
      ⟨3, 4, extendPacket2 0x4408⟩,
      ⟨3, 6, extendPacket2 0x140⟩,
      ⟨4, 5, extendPacket2 0x4408⟩,
      ⟨4, 6, extendPacket2 0x45a3⟩,
      ⟨5, 6, extendPacket2 0xeb⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x39, extendPacket2 0x1, extendPacket2 0x2a80⟩,
      ⟨extendPacket2 0x43, extendPacket2 0x3, extendPacket2 0x3003⟩,
      ⟨extendPacket2 0x16, extendPacket2 0x16, extendPacket2 0x1e00⟩,
      ⟨extendPacket2 0x2f, extendPacket2 0x17, extendPacket2 0x483⟩], [
      ⟨0, 1, extendPacket2 0x3860⟩,
      ⟨0, 2, extendPacket2 0x4271⟩,
      ⟨0, 4, extendPacket2 0x4ee9⟩,
      ⟨1, 2, extendPacket2 0x1a83⟩,
      ⟨1, 4, extendPacket2 0x1062⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x8b, extendPacket2 0x23, extendPacket2 0x8a2⟩,
      ⟨extendPacket2 0xa2, extendPacket2 0x2a, extendPacket2 0x2222⟩,
      ⟨extendPacket2 0x7, extendPacket2 0x47, extendPacket2 0x4b00⟩,
      ⟨extendPacket2 0x2e, extendPacket2 0x4e, extendPacket2 0x6180⟩], [
      ⟨0, 1, extendPacket2 0x282⟩,
      ⟨0, 2, extendPacket2 0x6210⟩,
      ⟨0, 3, extendPacket2 0x282⟩,
      ⟨0, 5, extendPacket2 0x3ae2⟩,
      ⟨0, 6, extendPacket2 0x3ba2⟩,
      ⟨1, 2, extendPacket2 0xae1⟩,
      ⟨1, 3, extendPacket2 0xeb⟩,
      ⟨2, 3, extendPacket2 0x40f3⟩,
      ⟨3, 5, extendPacket2 0xeb⟩,
      ⟨3, 6, extendPacket2 0x1ab⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x1b, extendPacket2 0x3b, extendPacket2 0x4830⟩,
      ⟨extendPacket2 0x17, extendPacket2 0x4f, extendPacket2 0x410a⟩,
      ⟨extendPacket2 0x1a, extendPacket2 0x62, extendPacket2 0x8a2⟩,
      ⟨extendPacket2 0xc, extendPacket2 0x74, extendPacket2 0x198⟩], [
      ⟨0, 1, extendPacket2 0x282⟩,
      ⟨0, 2, extendPacket2 0x4018⟩,
      ⟨0, 3, extendPacket2 0x888⟩,
      ⟨0, 4, extendPacket2 0x4890⟩,
      ⟨0, 5, extendPacket2 0x1062⟩,
      ⟨0, 6, extendPacket2 0x19aa⟩,
      ⟨1, 2, extendPacket2 0x429a⟩,
      ⟨1, 3, extendPacket2 0xeb⟩,
      ⟨1, 4, extendPacket2 0x4018⟩,
      ⟨1, 5, extendPacket2 0x282⟩,
      ⟨1, 6, extendPacket2 0x329⟩,
      ⟨2, 3, extendPacket2 0x4018⟩,
      ⟨2, 4, extendPacket2 0x4018⟩,
      ⟨2, 5, extendPacket2 0x4018⟩,
      ⟨3, 4, extendPacket2 0x4018⟩,
      ⟨3, 5, extendPacket2 0xeb⟩,
      ⟨3, 6, extendPacket2 0x1ab⟩,
      ⟨4, 5, extendPacket2 0xeb⟩,
      ⟨4, 6, extendPacket2 0x41b3⟩,
      ⟨5, 6, extendPacket2 0x1ab⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x6c, extendPacket2 0x14, extendPacket2 0x618⟩,
      ⟨extendPacket2 0xd, extendPacket2 0x2d, extendPacket2 0x2a8⟩,
      ⟨extendPacket2 0xb, extendPacket2 0x33, extendPacket2 0x4b0⟩], [
      ⟨0, 2, extendPacket2 0x888⟩,
      ⟨0, 3, extendPacket2 0x282⟩,
      ⟨0, 4, extendPacket2 0x692⟩,
      ⟨0, 5, extendPacket2 0x282⟩,
      ⟨1, 2, extendPacket2 0xae1⟩,
      ⟨1, 4, extendPacket2 0x410⟩,
      ⟨1, 5, extendPacket2 0x269⟩,
      ⟨2, 3, extendPacket2 0xeb⟩,
      ⟨2, 4, extendPacket2 0x4fb⟩,
      ⟨2, 5, extendPacket2 0xeb⟩,
      ⟨3, 5, extendPacket2 0xeb⟩,
      ⟨4, 5, extendPacket2 0x4fb⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x1, extendPacket2 0x59, extendPacket2 0x4411⟩,
      ⟨extendPacket2 0x96, extendPacket2 0x6, extendPacket2 0xa0a⟩,
      ⟨extendPacket2 0xfa, extendPacket2 0x12, extendPacket2 0x4c80⟩,
      ⟨extendPacket2 0xc3, extendPacket2 0x13, extendPacket2 0x2211⟩,
      ⟨extendPacket2 0x55, extendPacket2 0x15, extendPacket2 0x2409⟩,
      ⟨extendPacket2 0x3f, extendPacket2 0x1f, extendPacket2 0x483⟩], [
      ⟨0, 1, extendPacket2 0x326a⟩,
      ⟨0, 2, extendPacket2 0x2208⟩,
      ⟨0, 4, extendPacket2 0x4e02⟩,
      ⟨0, 6, extendPacket2 0x1089⟩,
      ⟨1, 2, extendPacket2 0x269⟩,
      ⟨1, 3, extendPacket2 0xeb⟩,
      ⟨1, 4, extendPacket2 0x40f3⟩,
      ⟨2, 4, extendPacket2 0xeb⟩,
      ⟨2, 6, extendPacket2 0x4890⟩,
      ⟨3, 4, extendPacket2 0x4018⟩,
      ⟨4, 6, extendPacket2 0x410⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0xa, extendPacket2 0x6a, extendPacket2 0x1980⟩,
      ⟨extendPacket2 0x25, extendPacket2 0x7d, extendPacket2 0x909⟩,
      ⟨extendPacket2 0xaf, extendPacket2 0x7, extendPacket2 0x1089⟩], [
      ⟨0, 1, extendPacket2 0xae1⟩,
      ⟨0, 3, extendPacket2 0xeb⟩,
      ⟨0, 4, extendPacket2 0x863⟩,
      ⟨0, 5, extendPacket2 0x1089⟩,
      ⟨0, 6, extendPacket2 0x1ab⟩,
      ⟨1, 2, extendPacket2 0x1089⟩,
      ⟨1, 3, extendPacket2 0x1089⟩,
      ⟨1, 5, extendPacket2 0x1089⟩,
      ⟨1, 6, extendPacket2 0x13a0⟩,
      ⟨2, 3, extendPacket2 0xeb⟩,
      ⟨2, 4, extendPacket2 0xeb⟩,
      ⟨2, 5, extendPacket2 0x888⟩,
      ⟨2, 6, extendPacket2 0x1ab⟩,
      ⟨4, 6, extendPacket2 0x1ab⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_798
