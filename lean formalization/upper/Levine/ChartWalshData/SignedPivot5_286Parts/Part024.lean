import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot5_286Parts.Part023

namespace Levine.ChartWalshPrice.SignedPivot5_286

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem page14 : Segment checkPage 14 15 :=
  @segment _ 14 1 (by kernel_check_true)

end Levine.ChartWalshPrice.SignedPivot5_286


namespace Levine.ChartWalshPrice.SignedPivot5_286

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem page15 : Segment checkPage 15 16 :=
  @segment _ 15 1 (by kernel_check_true)

end Levine.ChartWalshPrice.SignedPivot5_286


namespace Levine.ChartWalshPrice.SignedPivot5_286

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem full : Pages.Covered 5 lastPlan guard 66 :=
  Pages.covered (rot:=grid4.rotate) layout4.rotate patterns5 layout scheme lastPlan pagePrices guard
    address order split_ok rfl inverse
    (combine (combine (combine (combine page0 page1) (combine page2 page3)) (combine (combine page4 page5) (combine page6 page7))) (combine (combine (combine page8 page9) (combine page10 page11)) (combine (combine page12 page13) (combine page14 page15))))

end Levine.ChartWalshPrice.SignedPivot5_286


namespace Levine.ChartWalshPrice.SignedPivot5_286

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_49e382c51b318264

def addr1 : ℕ → ℕ := fun j => readGuide #[0x2e8000002d8000002f0000000000000a00c00000000000002e000000000] (j % 8)

abbrev scheme2 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_2d927df409d12bf2

def addr2 : ℕ → ℕ := fun j => match j with
      | 15 => 40980
      | 21 => 49156
      | 29 => 760
      | _ => 0

abbrev scheme3 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_5ae4b0a30bebaa97

def addr3 : ℕ → ℕ := fun j => readGuide #[0x31900000000000000000000000000000318000000000000000000000000000000000000031000000000000000000000000000000000000000000000a01d0000030900000301000000000000a01c00000308000003000000a0340000c00c000000000000032000000000] (j % 27)

abbrev scheme4 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_f6094f9987daf65a

def addr4 : ℕ → ℕ := fun j => readGuide #[0xa0240000033800000330000000000000c014000000000000032800000000] (j % 8)

abbrev scheme5 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_eb24167f504fc793

def addr5 : ℕ → ℕ := fun j => readGuide #[0xa0440000000000000000000000000000000000000349000003410000035900000000000003480000034000000358000000000000c0340000035000000000] (j % 17)

abbrev scheme6 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_3c521acf51c3b077

def addr6 : ℕ → ℕ := fun j => readGuide #[0x3710000036000000000000003780000037000000000000003680000e004000000000000c01c000003800000000000000379] (j % 13)

abbrev scheme7 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_da891ff7f578d1f4

def addr7 : ℕ → ℕ := fun j => readGuide #[0x39000000398000003a8000003a00000a004000003880000000000000000000000000000000000000000] (j % 11)

abbrev scheme8 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_c93b605b1fd9b2ee

def addr8 : ℕ → ℕ := fun j => match j with
      | 22 => 944
      | 26 => 945
      | _ => 0

abbrev scheme11 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_acdade51eeec4774

def addr11 : ℕ → ℕ := fun j => readGuide #[0x3c90000a055000003b900000000000003c80000a054000003b80000a04c000003c000000000000000000000000000000000] (j % 13)

abbrev scheme13 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_35f4487630c06014

def addr13 : ℕ → ℕ := fun j => match j with
      | 7 => 41004
      | 11 => 41005
      | 30 => 41020
      | _ => 0

abbrev scheme14 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_723a594ee5f789cb

def addr14 : ℕ → ℕ := fun j => readGuide #[0x3d000000000000003e80000000000000000000003e000000000000003d80000c02c000003f00000c024000003e9] (j % 13)

abbrev scheme16 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_a0da6f2c4ce54321

def addr16 : ℕ → ℕ := fun j => readGuide #[0x4014000060bc000000380000000000000000000000200000000000000018000000400000000000000000000000000000002800006104000000000000000000006024000000000000001000000050000000000000004800000000000000000000000000000030] (j % 26)

abbrev scheme17 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_374ef983d9565a69

def addr17 : ℕ → ℕ := fun j => readGuide #[0x402c0000006800000000000000000000000000000000000000000000607c00000000000040040000606c00000058000060540000601400000060000000000000000000000070] (j % 20)

abbrev scheme18 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_119bb312fbf87acd

def addr18 : ℕ → ℕ := fun j => match j with
      | 870 => 24804
      | _ => 0

abbrev scheme19 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_4c96c981818fb51c

def addr19 : ℕ → ℕ := fun j => readGuide #[0xc100000000000000b0000000c80000000000000000000000980000000000000000000000000000000000000000000000000000009100000080000000c000000000000000900000007800000000000000d8000000000000000000000000000000d0000000000000000000000000000000a80000000000000088000000c90000000000000000000000a0000000b800000000] (j % 39)

abbrev scheme20 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_daded06d489ef055

def addr20 : ℕ → ℕ := fun j => readGuide #[0x1080000000000000100000000e00000000000000000000000f8000000f0000060ec0000011000000000000000e8000000000000000000000000] (j % 15)

abbrev scheme21 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_0d5e2a435eb1064c

def addr21 : ℕ → ℕ := fun j => readGuide #[0x1480000000000000000000001680000000000000000000000000000604c0000011800000160000060cc000000000000400c00000000000000000000401c0000000000000000000001400000000000000000000001700000013800000000000060fc00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000015800000000000000000000000000000180000000000000013000000000000001500000000000000000000000000000000000000000000000000000012800000000000000000000000000000178000000000000000000000120000000000000000000000000] (j % 71)

abbrev scheme22 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_984e5efddf1716ec

def addr22 : ℕ → ℕ := fun j => match j with
      | 303 => 32780
      | 955 => 24708
      | _ => 0

abbrev scheme23 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_353dd0886b3d4990

def addr23 : ℕ → ℕ := fun j => match j with
      | 175 => 32788
      | _ => 0

abbrev scheme24 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_44d4236c8fc4550c

def addr24 : ℕ → ℕ := fun j => match j with
      | 341 => 32804
      | _ => 0

abbrev scheme26 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_e6a351416b162e03

def addr26 : ℕ → ℕ := fun j => readGuide #[0x1b1000001c00000000000000000000001b000000199000060d4000000000000000000000000000000000000000000000000000060f400000000000000000000000000000000000000000000000000000000000000000000018800000000000001a800000190000001a0000001b8000001980000000000000000] (j % 35)

abbrev scheme27 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_1173f9a664dc75cb

def addr27 : ℕ → ℕ := fun j => match j with
      | 333 => 456
      | 341 => 32772
      | 742 => 464
      | _ => 0

abbrev scheme28 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_0dab9aff07dcd58f

def addr28 : ℕ → ℕ := fun j => match j with
      | 215 => 472
      | _ => 0

abbrev scheme33 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_84cf65793e980f1e

def addr33 : ℕ → ℕ := fun j => readGuide #[0x1e8000000000000000000000200000001f8000000000000022000000000000000000000000000000230000000000000000000006044000000000000021800000000000000000000022900000000000001e90000000000000228000060dc000001f0000002380000000000000000000000000000021000000208000040240000603c000001e000000000000000000000605c] (j % 37)

abbrev scheme34 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_694ae238423bcf39

def addr34 : ℕ → ℕ := fun j => match j with
      | 187 => 24604
      | 327 => 24716
      | 331 => 24732
      | _ => 0

abbrev scheme36 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_9b9cc300c232141d

def addr36 : ℕ → ℕ := fun j => match j with
      | 869 => 24620
      | _ => 0

abbrev scheme37 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_156fc901446f52dd

def addr37 : ℕ → ℕ := fun j => match j with
      | 497 => 576
      | 559 => 584
      | 807 => 24580
      | _ => 0

abbrev scheme38 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_0e5d3e81884ba53f

def addr38 : ℕ → ℕ := fun j => match j with
      | 174 => 24748
      | 233 => 592
      | 302 => 24749
      | 357 => 593
      | _ => 0

abbrev scheme39 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_d1426d0e510d69d4

def addr39 : ℕ → ℕ := fun j => readGuide #[0x801c000000000000000000000000000000000000000000000258000002590000600c000002680000801d0000000000000000000060b40000600d00000000000060b50000026000000000] (j % 19)

abbrev scheme40 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_06c677eafbcad22d

def addr40 : ℕ → ℕ := fun j => readGuide #[0x278000000000000027000000000000060c400000000000060c500000271] (j % 8)

abbrev scheme41 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_172027e28ca49665

def addr41 : ℕ → ℕ := fun j => readGuide #[0x290000002a000000000000000000000029100000280000002880000000000006034000002810000029800000000] (j % 12)

abbrev scheme42 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_fda2dabb4b92f0d2

def addr42 : ℕ → ℕ := fun j => readGuide #[0x6074000002b1000002a800000000000002b0000000000000607500000000] (j % 8)

abbrev scheme43 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_96068c40f3e8b8e8

def addr43 : ℕ → ℕ := fun j => readGuide #[0x60a4000002c9000002b800000000000002c0000002c8000002b900000000000002c1000000000000000000000000] (j % 12)

abbrev scheme50 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_c752766b5cd0b0d2

def addr50 : ℕ → ℕ := fun j => readGuide #[0x60950000000000000000000002d0000000000000000000006094000060650000000000006064] (j % 11)

abbrev scheme51 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_c1b80de0851c039c

def addr51 : ℕ → ℕ := fun j => match j with
      | 23946 => 12
      | _ => 0

abbrev scheme52 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_7b766df63704c520

abbrev addr52 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme53 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_add71d47759bb606

def addr53 : ℕ → ℕ := fun j => match j with
      | 27339 => 20
      | 29015 => 8196
      | 29418 => 8204
      | _ => 0

abbrev scheme54 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_cad6dce33412f368

abbrev addr54 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme55 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_abd5ac363053f609

abbrev addr55 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme56 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_bb4f27c69104d582

abbrev addr56 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme57 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_5331d0bc661c15cd

abbrev addr57 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme58 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_c8d970f06907a6d5

abbrev addr58 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme63 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_cb022808c5055314

abbrev addr63 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme64 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_4f46b51953ba5cbd

def addr64 : ℕ → ℕ := fun j => match j with
      | 6669 => 4
      | _ => 0

abbrev scheme65 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_ad93288ab2c11d51

def addr65 : ℕ → ℕ := fun j => match j with
      | 31959 => 8
      | _ => 0

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨5, some ⟨scheme1, [1, 20, 7], addr1⟩⟩
  | 2 => ⟨5, some ⟨scheme2, [1, 20], addr2⟩⟩
  | 3 => ⟨5, some ⟨scheme3, [1, 20], addr3⟩⟩
  | 4 => ⟨5, some ⟨scheme4, [1, 20], addr4⟩⟩
  | 5 => ⟨5, some ⟨scheme5, [1, 20], addr5⟩⟩
  | 6 => ⟨5, some ⟨scheme6, [1, 20, 21], addr6⟩⟩
  | 7 => ⟨5, some ⟨scheme7, [1, 20, 21], addr7⟩⟩
  | 8 => ⟨5, some ⟨scheme8, [1, 20], addr8⟩⟩
  | 11 => ⟨5, some ⟨scheme11, [1, 20], addr11⟩⟩
  | 13 => ⟨5, some ⟨scheme13, [1, 20], addr13⟩⟩
  | 14 => ⟨5, some ⟨scheme14, [1, 21, 20], addr14⟩⟩
  | 16 => ⟨10, some ⟨scheme16, [1, 7, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 16, 32, 33, 34], addr16⟩⟩
  | 17 => ⟨10, some ⟨scheme17, [1, 35, 20, 21, 22, 36, 37, 29, 16, 27, 38], addr17⟩⟩
  | 18 => ⟨10, some ⟨scheme18, [1, 28, 39, 40, 35, 36, 21, 18], addr18⟩⟩
  | 19 => ⟨10, some ⟨scheme19, [1, 28, 20, 39, 36, 41, 11, 34, 22, 21, 42, 23, 29, 43, 44, 45, 46, 47, 48], addr19⟩⟩
  | 20 => ⟨10, some ⟨scheme20, [1, 36, 20, 49, 11, 31, 21, 22, 27, 44, 29, 35, 37, 50, 51, 52, 53], addr20⟩⟩
  | 21 => ⟨10, some ⟨scheme21, [1, 35, 20, 22, 39, 8, 32, 54, 53, 45, 16, 18, 24, 27], addr21⟩⟩
  | 22 => ⟨10, some ⟨scheme22, [1, 35, 45, 20, 36, 22, 55], addr22⟩⟩
  | 23 => ⟨10, some ⟨scheme23, [1, 35, 20, 36, 56], addr23⟩⟩
  | 24 => ⟨10, some ⟨scheme24, [1, 44, 53, 35, 36], addr24⟩⟩
  | 26 => ⟨10, some ⟨scheme26, [1, 20, 27, 11, 45, 32, 21, 22, 42, 57, 5, 56, 36, 58], addr26⟩⟩
  | 27 => ⟨10, some ⟨scheme27, [1, 44, 36, 35, 20, 59], addr27⟩⟩
  | 28 => ⟨10, some ⟨scheme28, [1, 45, 44, 60], addr28⟩⟩
  | 33 => ⟨10, some ⟨scheme33, [1, 35, 20, 32, 11, 36, 61, 62, 49, 37, 13, 16, 39, 27, 19, 63], addr33⟩⟩
  | 34 => ⟨10, some ⟨scheme34, [1, 35, 20, 21, 36, 62, 64, 39, 57], addr34⟩⟩
  | 36 => ⟨10, some ⟨scheme36, [1, 44, 22, 20, 36, 61, 64, 5, 16, 28], addr36⟩⟩
  | 37 => ⟨10, some ⟨scheme37, [1, 35, 20, 21, 36, 32, 62, 65], addr37⟩⟩
  | 38 => ⟨10, some ⟨scheme38, [1, 35, 13, 20, 10, 36, 62, 39, 45], addr38⟩⟩
  | 39 => ⟨10, some ⟨scheme39, [1, 44, 35, 20, 36, 11, 58, 53, 45], addr39⟩⟩
  | 40 => ⟨10, some ⟨scheme40, [1, 28, 20, 16, 61, 36, 66, 11], addr40⟩⟩
  | 41 => ⟨10, some ⟨scheme41, [1, 35, 20, 16, 42, 11, 21, 45, 67, 44, 47, 63, 34, 22], addr41⟩⟩
  | 42 => ⟨10, some ⟨scheme42, [1, 44, 45, 11, 20, 36, 35, 32, 21, 68], addr42⟩⟩
  | 43 => ⟨10, some ⟨scheme43, [1, 20, 35, 11, 36, 6, 69, 70, 71, 32, 21, 61, 72, 5, 22, 44, 62, 57, 73], addr43⟩⟩
  | 50 => ⟨10, some ⟨scheme50, [1, 44, 10, 20, 35, 36, 62, 29, 56], addr50⟩⟩
  | 51 => ⟨15, some ⟨scheme51, [1, 20, 21, 22, 7, 23, 24, 25, 26, 27, 28, 29, 4, 8, 30, 31, 9, 32, 33], addr51⟩⟩
  | 52 => ⟨15, some ⟨scheme52, [1, 22, 10, 21, 23, 26, 34, 35, 36, 37, 24, 11], addr52⟩⟩
  | 53 => ⟨15, some ⟨scheme53, [1, 22, 21, 7, 38, 39, 4, 40, 41, 11, 42, 43, 6, 12, 44, 45, 46], addr53⟩⟩
  | 54 => ⟨15, some ⟨scheme54, [1, 22, 11, 23, 46, 47, 10], addr54⟩⟩
  | 55 => ⟨15, some ⟨scheme55, [1, 46, 11, 22, 5, 23, 48], addr55⟩⟩
  | 56 => ⟨15, some ⟨scheme56, [1, 21, 22, 7, 40, 42, 23, 47, 13, 14, 49, 50, 51, 52, 11, 4], addr56⟩⟩
  | 57 => ⟨15, some ⟨scheme57, [1, 46, 22, 11, 40, 21, 23, 53, 50], addr57⟩⟩
  | 58 => ⟨15, some ⟨scheme58, [1, 46, 26, 54, 40, 22, 21, 11, 55, 36, 56, 15, 57], addr58⟩⟩
  | 63 => ⟨15, some ⟨scheme63, [1, 46, 22, 5, 27, 40, 7], addr63⟩⟩
  | 64 => ⟨15, some ⟨scheme64, [1, 40, 11, 46, 13, 49, 27, 57, 16, 9, 54, 17], addr64⟩⟩
  | 65 => ⟨15, some ⟨scheme65, [1, 46, 10, 22, 7, 21, 23, 36, 5, 40, 30, 52, 58, 11, 4], addr65⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x10005000000470100004602000045040000440800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004310]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[0, 2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3, 0], [(7, 6), (6, 7), (7, 6), (3, 2), (3, 1), (3, 0), (2, 1), (1, 2), (1, 0), (2, 1)]⟩

end Levine.ChartWalshPrice.SignedPivot5_286
