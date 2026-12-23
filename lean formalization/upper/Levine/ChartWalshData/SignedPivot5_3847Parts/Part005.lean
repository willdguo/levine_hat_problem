import Levine.ChartWalshData.SignedPivot5_3847Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot5_3847

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 3847 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3847


namespace Levine.ChartWalshPrice.SignedPivot5_3847

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 3847 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 9 2 [0x720132013200c2, 0x14d011900190035], 7, ![
    ⟨extendPacket0 0x13100bc00bc0111, extendPacket0 0x4052ea82ea80441⟩,
    ⟨extendPacket0 0x1b4007100710108, extendPacket0 0x28500150012e80⟩,
    ⟨extendPacket0 0x220022002200c0, extendPacket0 0x6622662266222c04⟩,
    ⟨extendPacket0 0x150015001d80030, extendPacket0 0x5410541002900050⟩,
    ⟨extendPacket0 0x16000c000c00142, extendPacket0 0x54402c042c043262⟩,
    ⟨extendPacket0 0x800080008000d4, extendPacket0 0x2900290029005468⟩,
    ⟨extendPacket0 0x10801e801600100, extendPacket0 0x2e8002c054405100⟩], [
    ⟨16, [
      ⟨extendPacket0 0x51002200220108, extendPacket0 0x11000400040002, extendPacket0 0x5005660044222a80⟩,
      ⟨extendPacket0 0x10101bf000d0019, extendPacket0 0x19000f00130003, extendPacket0 0x554c80108920c1⟩,
      ⟨extendPacket0 0x184007c003c0029, extendPacket0 0x1a00110021000b, extendPacket0 0x7802a805280891⟩,
      ⟨extendPacket0 0x5000d017a01f8, extendPacket0 0x230013002c000e, extendPacket0 0x505002d409202d0⟩,
      ⟨extendPacket0 0x17b01e101b70108, extendPacket0 0x55001a002f0002, extendPacket0 0x1806280511110000⟩,
      ⟨extendPacket0 0x9002200220108, extendPacket0 0x59000400040002, extendPacket0 0x891000000000000⟩,
      ⟨extendPacket0 0x2b002200220108, extendPacket0 0x5d000400040002, extendPacket0 0x4b0000000000000⟩,
      ⟨extendPacket0 0x1e002200220108, extendPacket0 0x66000400040002, extendPacket0 0x410a000000000000⟩], [
      ⟨0, 1, extendPacket0 0x531fd090c2802⟩,
      ⟨0, 2, extendPacket0 0x257e67810df00000⟩,
      ⟨0, 3, extendPacket0 0x54d43cc50994005b⟩,
      ⟨0, 4, extendPacket0 0x10552eb400980000⟩,
      ⟨0, 5, extendPacket0 0x2187000004fc0000⟩,
      ⟨0, 6, extendPacket0 0x5000000000000⟩,
      ⟨1, 2, extendPacket0 0x44ab000010410282⟩,
      ⟨1, 3, extendPacket0 0x4f9440d10d90a06⟩,
      ⟨1, 4, extendPacket0 0x4f9000010410000⟩,
      ⟨1, 5, extendPacket0 0x2a0000194d0000⟩,
      ⟨1, 6, extendPacket0 0x2a000000000000⟩,
      ⟨2, 3, extendPacket0 0x31f800004043005b⟩,
      ⟨2, 4, extendPacket0 0x44ab0d3800000000⟩,
      ⟨2, 5, extendPacket0 0x67ab0000494f0000⟩,
      ⟨2, 6, extendPacket0 0x2cd1000000000000⟩,
      ⟨3, 4, extendPacket0 0x90c00000000⟩,
      ⟨3, 5, extendPacket0 0x28020000090c0000⟩,
      ⟨3, 6, extendPacket0 0x5002000000000000⟩,
      ⟨5, 6, extendPacket0 0x2300000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x850172007c0172, extendPacket0 0x3000c00110018, extendPacket0 0x2d222202a82222⟩,
      ⟨extendPacket0 0x22002f002f01b2, extendPacket0 0x400170017001c, extendPacket0 0x4422240904831806⟩,
      ⟨extendPacket0 0x6101b201e40014, extendPacket0 0x9001c00290024, extendPacket0 0x5005060605282828⟩,
      ⟨extendPacket0 0x172003c0031000d, extendPacket0 0xc002100320027, extendPacket0 0x121205280505120c⟩,
      ⟨extendPacket0 0x1b1003101770172, extendPacket0 0x210032003f0018, extendPacket0 0x505050506060000⟩,
      ⟨extendPacket0 0x270172007c0172, extendPacket0 0x27000c00110018, extendPacket0 0x303000000000000⟩,
      ⟨extendPacket0 0x1770172007c0172, extendPacket0 0x2f000c00110018, extendPacket0 0x1e000000000000⟩], [
      ⟨0, 1, extendPacket0 0x6c0f1f810654⟩,
      ⟨0, 2, extendPacket0 0x2ad4039000004d6⟩,
      ⟨0, 3, extendPacket0 0x54d128020d680000⟩,
      ⟨0, 4, extendPacket0 0x2a48090c1120⟩,
      ⟨0, 5, extendPacket0 0x90c0b3c002a⟩,
      ⟨0, 6, extendPacket0 0x14250000⟩,
      ⟨1, 2, extendPacket0 0x27f9101110412204⟩,
      ⟨1, 3, extendPacket0 0x4f9000000002e0d⟩,
      ⟨1, 4, extendPacket0 0x41e00003f5c⟩,
      ⟨1, 5, extendPacket0 0x21a8491f494f2e0d⟩,
      ⟨2, 3, extendPacket0 0x502814250282048d⟩,
      ⟨2, 4, extendPacket0 0x41e046404d6⟩,
      ⟨2, 5, extendPacket0 0xb284039404304a7⟩,
      ⟨2, 6, extendPacket0 0x4d01000014250000⟩,
      ⟨3, 4, extendPacket0 0x90c044e1120⟩,
      ⟨3, 5, extendPacket0 0x4d30000090c0000⟩,
      ⟨3, 6, extendPacket0 0x4603000000000000⟩,
      ⟨4, 5, extendPacket0 0x90c0d421120⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x12017f001e0024, extendPacket0 0x1c001f0025002c, extendPacket0 0x660208a61801818⟩,
      ⟨extendPacket0 0x134001e0013003d, extendPacket0 0x2200250036002f, extendPacket0 0x2828410a33001089⟩,
      ⟨extendPacket0 0x17001301ba01bf, extendPacket0 0x3f0036003c003b, extendPacket0 0x4b030340920891⟩,
      ⟨extendPacket0 0x108017600260024, extendPacket0 0x400045004d002c, extendPacket0 0x2a80424212120000⟩,
      ⟨extendPacket0 0x1b01bb001e0024, extendPacket0 0x4500460025002c, extendPacket0 0x48320c100000000⟩], [
      ⟨0, 1, extendPacket0 0x4f90b8e7a300654⟩,
      ⟨0, 2, extendPacket0 0x4078028202820c09⟩,
      ⟨0, 3, extendPacket0 0x448121ec00b204d6⟩,
      ⟨0, 4, extendPacket0 0x4d32aaa2a3213f9⟩,
      ⟨0, 5, extendPacket0 0x4d30f580fc0002a⟩,
      ⟨0, 6, extendPacket0 0x4d321c602820000⟩,
      ⟨1, 2, extendPacket0 0x2a000050280e8b⟩,
      ⟨1, 3, extendPacket0 0x2a000050020654⟩,
      ⟨1, 4, extendPacket0 0x4f94013500219a4⟩,
      ⟨1, 5, extendPacket0 0x2802491f590e002a⟩,
      ⟨1, 6, extendPacket0 0x40db50020000⟩,
      ⟨2, 3, extendPacket0 0x282002a02a8005b⟩,
      ⟨2, 4, extendPacket0 0x2824039002a02d9⟩,
      ⟨2, 5, extendPacket0 0x2a000040430000⟩,
      ⟨2, 6, extendPacket0 0x282028250020000⟩,
      ⟨3, 4, extendPacket0 0x9802d9⟩,
      ⟨3, 5, extendPacket0 0x980000⟩,
      ⟨3, 6, extendPacket0 0x980000⟩,
      ⟨4, 5, extendPacket0 0x4d30d120d420000⟩,
      ⟨5, 6, extendPacket0 0x2802000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3847


namespace Levine.ChartWalshPrice.SignedPivot5_3847

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 3847 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 3847 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3847


namespace Levine.ChartWalshPrice.SignedPivot5_3847

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 3847 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3847
