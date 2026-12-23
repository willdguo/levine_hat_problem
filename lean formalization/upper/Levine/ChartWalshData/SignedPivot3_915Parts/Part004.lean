import Levine.ChartWalshData.SignedPivot3_915Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot3_915

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 3 915 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 7 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 7 3 [0x770072007400030071007100720063, 0x390064003a00740072004e003c0075], 5, ![
    ⟨extendPacket0 0x720035003100630004005200310035, extendPacket0 0x21722e79560174337878223256012e79⟩,
    ⟨extendPacket0 0x110068005200680068006400640068, extendPacket0 0x554138802232388038803f783f783880⟩,
    ⟨extendPacket0 0x300012003000500023001100720014, extendPacket0 0x354667203544454307355412172786c⟩,
    ⟨extendPacket0 0x440054004400440050003000300052, extendPacket0 0x3c383c2c3c383c384454035403542232⟩,
    ⟨extendPacket0 0x680060006800600060006800680060, extendPacket0 0x38804700388047004700388038804700⟩], [
    ⟨16, [
      ⟨extendPacket0 0x11002700270003001b00110016000f, extendPacket0 0x20005000b0011000e00040006000b, extendPacket0 0x414148034803122104834141140a0483⟩,
      ⟨extendPacket0 0x270009000b0008000800270001001b, extendPacket0 0xb000b00130012001200070009000f, extendPacket0 0x48030a4108a219800780480314410483⟩,
      ⟨extendPacket0 0x17001b001d0017000c00060017000f, extendPacket0 0xf000f0019001d0013000b000f000b, extendPacket0 0x34840a14209090903480a0a004b0000⟩,
      ⟨extendPacket0 0xb001a001c001c0017000c0016000f, extendPacket0 0x130016001c001e001d00120006000b, extendPacket0 0x8a201e002a802a8004b034800000000⟩,
      ⟨extendPacket0 0xd001300270003001b00110016000f, extendPacket0 0x1e001d000b0011000e00040006000b, extendPacket0 0x2a80303000000000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x4001109a46251828004d004d168d180c⟩,
      ⟨0, 2, extendPacket0 0x3700bc50000002908db401f16931d13⟩,
      ⟨0, 3, extendPacket0 0x9bb13e3088800294cf90243129a0000⟩,
      ⟨0, 4, extendPacket0 0x8960bf1488903004f80021000000000⟩,
      ⟨1, 2, extendPacket0 0x411102190888088b49d700500888⟩,
      ⟨1, 3, extendPacket0 0x400108880eb2088808880888061a0000⟩,
      ⟨1, 4, extendPacket0 0xb86089603000888015e00000000⟩,
      ⟨2, 3, extendPacket0 0x8d141020abb00000530000002130013⟩,
      ⟨2, 4, extendPacket0 0xa920013088803000003000000000000⟩,
      ⟨3, 4, extendPacket0 0x8880303089603004408000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x600120001000b00040017000c0014, extendPacket0 0xd0004000500030001000f00120004, extendPacket0 0xa0a6600144148034848420902a87800⟩,
      ⟨extendPacket0 0x1a0008001600140027001d000d0008, extendPacket0 0x110012000a000c00050016001b0012, extendPacket0 0x8a26600140a48484803420902a87800⟩,
      ⟨extendPacket0 0x1c00120017001f001f0017000c0014, extendPacket0 0x1c0004000f000f000f000f00120004, extendPacket0 0x2a80000004b004b004b000000000000⟩], [
      ⟨0, 1, extendPacket0 0x60410975904004d004d08bc300e⟩,
      ⟨0, 2, extendPacket0 0x21a4c80148051cb08d8400100003300⟩,
      ⟨0, 3, extendPacket0 0x8fb00001699518f00790269061a0000⟩,
      ⟨0, 4, extendPacket0 0x896648200000000000002100888208a⟩,
      ⟨1, 2, extendPacket0 0x6900005a18580003000000005908⟩,
      ⟨1, 3, extendPacket0 0x610181c0000002a0cab0000⟩,
      ⟨1, 4, extendPacket0 0x1e00001801⟩,
      ⟨2, 3, extendPacket0 0x730000005a0000413b400100000000⟩,
      ⟨2, 4, extendPacket0 0xa92420100000000000040010000420a⟩,
      ⟨3, 4, extendPacket0 0x8880000000000000000000008880000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_915


namespace Levine.ChartWalshPrice.SignedPivot3_915

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 3 915 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 915 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_915


namespace Levine.ChartWalshPrice.SignedPivot3_915

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 3 915 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_915


namespace Levine.ChartWalshPrice.SignedPivot3_915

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

end Levine.ChartWalshPrice.SignedPivot3_915
