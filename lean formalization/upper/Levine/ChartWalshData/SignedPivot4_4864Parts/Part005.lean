import Levine.ChartWalshData.SignedPivot4_4864Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_4864

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 4864 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4864 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4864


namespace Levine.ChartWalshPrice.SignedPivot4_4864

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 4864 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4864


namespace Levine.ChartWalshPrice.SignedPivot4_4864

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

end Levine.ChartWalshPrice.SignedPivot4_4864


namespace Levine.ChartWalshPrice.SignedPivot4_4864

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 2 0

def packet2 : Section.Packet :=
  ⟨2, masks 8 2 [0xcf003600d200cd], 7, ![
    ⟨extendPacket2 0x71007100710022, extendPacket2 0x5201520152016722⟩,
    ⟨extendPacket2 0x82002200940071, extendPacket2 0x3e22672220285201⟩,
    ⟨extendPacket2 0x94000800080094, extendPacket2 0x20287f807f802028⟩,
    ⟨extendPacket2 0xe00040008200e0, extendPacket2 0x5f0406043e225f04⟩,
    ⟨extendPacket2 0xf000f000e000f0, extendPacket2 0x5f105f105f045f10⟩,
    ⟨extendPacket2 0xc00094005000c0, extendPacket2 0x5e40202806105e40⟩,
    ⟨extendPacket2 0xa800c000c000a8, extendPacket2 0x26805e405e402680⟩], [
    ⟨16, [
      ⟨extendPacket2 0x16003100160091, extendPacket2 0x60009000a000a, extendPacket2 0x1e005005140a0505⟩,
      ⟨extendPacket2 0x91001b001b0015, extendPacket2 0x9000f001d0016, extendPacket2 0x505480348032121⟩,
      ⟨extendPacket2 0x13004600210002, extendPacket2 0xb003200210029, extendPacket2 0x3300181844112424⟩,
      ⟨extendPacket2 0x5000600460091, extendPacket2 0xd003a002a000a, extendPacket2 0x2805001e18180000⟩], [
      ⟨0, 1, extendPacket2 0x4ad4560320a02560⟩,
      ⟨0, 2, extendPacket2 0x10574803690d2361⟩,
      ⟨0, 3, extendPacket2 0x128054d440ef2b35⟩,
      ⟨0, 4, extendPacket2 0x120641412361⟩,
      ⟨0, 5, extendPacket2 0x120644132d34⟩,
      ⟨0, 6, extendPacket2 0x1656000000000000⟩,
      ⟨1, 2, extendPacket2 0x60109420c1002d7⟩,
      ⟨1, 3, extendPacket2 0x4dc143bc02d702d7⟩,
      ⟨1, 4, extendPacket2 0x942000003c1⟩,
      ⟨1, 5, extendPacket2 0x19202fd0000⟩,
      ⟨1, 6, extendPacket2 0x3220000000000000⟩,
      ⟨2, 3, extendPacket2 0x2d7094205520000⟩,
      ⟨2, 4, extendPacket2 0x9420a110000⟩,
      ⟨2, 5, extendPacket2 0x9421e000000⟩,
      ⟨2, 6, extendPacket2 0x2277000000000000⟩,
      ⟨3, 4, extendPacket2 0x2d703530000⟩,
      ⟨3, 5, extendPacket2 0x2fd02fd0116⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x2a00f600080005, extendPacket2 0x42002a0004000e, extendPacket2 0x8a2410a2d000909⟩,
      ⟨extendPacket2 0x3c001500910007, extendPacket2 0x44003100110027, extendPacket2 0x2a8212105050909⟩,
      ⟨extendPacket2 0x19001d00050005, extendPacket2 0x6100350013000e, extendPacket2 0xa41420928050000⟩,
      ⟨extendPacket2 0xf001200080005, extendPacket2 0x6700520004000e, extendPacket2 0x4b222200000000⟩], [
      ⟨0, 1, extendPacket2 0x4cff708802d703c1⟩,
      ⟨0, 2, extendPacket2 0x2fd41412d1e225d⟩,
      ⟨0, 3, extendPacket2 0x968⟩,
      ⟨0, 4, extendPacket2 0x420400000000⟩,
      ⟨0, 5, extendPacket2 0x2a0000013c⟩,
      ⟨0, 6, extendPacket2 0x1656000000006220⟩,
      ⟨1, 2, extendPacket2 0x2a3a5c2b350000⟩,
      ⟨1, 3, extendPacket2 0x416b000003c1⟩,
      ⟨1, 4, extendPacket2 0x36f21240000⟩,
      ⟨1, 5, extendPacket2 0x4afe036f00000601⟩,
      ⟨1, 6, extendPacket2 0x12802aa700004656⟩,
      ⟨2, 3, extendPacket2 0x379002a⟩,
      ⟨2, 4, extendPacket2 0xf430000⟩,
      ⟨2, 5, extendPacket2 0x2fd21180000002a⟩,
      ⟨2, 6, extendPacket2 0x2d7000000002277⟩,
      ⟨3, 4, extendPacket2 0x3790000⟩,
      ⟨3, 5, extendPacket2 0x2a00000a83⟩,
      ⟨4, 5, extendPacket2 0x2a00000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x30008001e0012, extendPacket2 0x130004000e0031, extendPacket2 0x33002a80410a4242⟩,
      ⟨extendPacket2 0x15002a000d0017, extendPacket2 0x1500060017003f, extendPacket2 0x2d0008a242094242⟩,
      ⟨extendPacket2 0x6001300130012, extendPacket2 0x1e000b00190031, extendPacket2 0x1e00222203030000⟩], [
      ⟨0, 1, extendPacket2 0x4ad4247602fd4656⟩,
      ⟨0, 2, extendPacket2 0x1280000003534057⟩,
      ⟨0, 3, extendPacket2 0x128046d240ef4803⟩,
      ⟨0, 4, extendPacket2 0x42120000⟩,
      ⟨0, 5, extendPacket2 0xb95⟩,
      ⟨0, 6, extendPacket2 0x1656000000000000⟩,
      ⟨1, 2, extendPacket2 0x2aa721240000⟩,
      ⟨1, 3, extendPacket2 0x4dc16073208a0000⟩,
      ⟨1, 4, extendPacket2 0x2a0000⟩,
      ⟨1, 5, extendPacket2 0x4d6⟩,
      ⟨1, 6, extendPacket2 0x3220000000000000⟩,
      ⟨2, 3, extendPacket2 0x3c3000022770000⟩,
      ⟨2, 4, extendPacket2 0x3530000⟩,
      ⟨2, 5, extendPacket2 0x2d7⟩,
      ⟨2, 6, extendPacket2 0x2277000000000000⟩,
      ⟨3, 4, extendPacket2 0x2a0000⟩,
      ⟨3, 5, extendPacket2 0x3c1⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4864
