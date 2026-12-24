import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot5_1603Parts.Part010

namespace Levine.ChartWalshPrice.SignedPivot5_1603

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 1603) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_1603


namespace Levine.ChartWalshPrice.SignedPivot5_1603

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot5_1603


namespace Levine.ChartWalshPrice.SignedPivot5_1603

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 5 1603 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot5_1603


namespace Levine.ChartWalshPrice.SignedPivot5_1603

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_49e382c51b318264

abbrev addr1 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme2 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_2d927df409d12bf2

abbrev addr2 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme3 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_5ae4b0a30bebaa97

def addr3 : ℕ → ℕ := fun j => readGuide #[0x601400000100000000000000000000000000000000f900000108000000f8000001110000000000000110] (j % 13)

abbrev scheme4 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_f6094f9987daf65a

abbrev addr4 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme5 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_eb24167f504fc793

def addr5 : ℕ → ℕ := fun j => readGuide #[0x11900000000000001180000600c00000120000000000000601c] (j % 7)

abbrev scheme6 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_3c521acf51c3b077

def addr6 : ℕ → ℕ := fun j => match j with
      | 15 => 24580
      | 19 => 296
      | 21 => 297
      | _ => 0

abbrev scheme7 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_da891ff7f578d1f4

def addr7 : ℕ → ℕ := fun j => match j with
      | 10 => 304
      | _ => 0

abbrev scheme8 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_c93b605b1fd9b2ee

abbrev addr8 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme11 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_acdade51eeec4774

abbrev addr11 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme13 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_35f4487630c06014

abbrev addr13 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme14 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_723a594ee5f789cb

def addr14 : ℕ → ℕ := fun j => match j with
      | 17 => 312
      | 26 => 320
      | 28 => 321
      | _ => 0

abbrev scheme16 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_a0da6f2c4ce54321

def addr16 : ℕ → ℕ := fun j => match j with
      | 226 => 8
      | 380 => 8220
      | 411 => 16396
      | 845 => 8196
      | _ => 0

abbrev scheme17 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_374ef983d9565a69

def addr17 : ℕ → ℕ := fun j => match j with
      | 699 => 8212
      | _ => 0

abbrev scheme18 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_119bb312fbf87acd

abbrev addr18 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme19 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_4c96c981818fb51c

def addr19 : ℕ → ℕ := fun j => readGuide #[0x18000000000000000000000011000000000000001000000020000000000000200c00000000] (j % 10)

abbrev scheme20 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_daded06d489ef055

def addr20 : ℕ → ℕ := fun j => match j with
      | 87 => 40
      | 887 => 16428
      | _ => 0

abbrev scheme21 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_0d5e2a435eb1064c

def addr21 : ℕ → ℕ := fun j => match j with
      | 471 => 8236
      | 670 => 48
      | 976 => 56
      | _ => 0

abbrev scheme22 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_984e5efddf1716ec

abbrev addr22 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme23 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_353dd0886b3d4990

def addr23 : ℕ → ℕ := fun j => match j with
      | 730 => 64
      | _ => 0

abbrev scheme24 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_44d4236c8fc4550c

abbrev addr24 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme26 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_e6a351416b162e03

def addr26 : ℕ → ℕ := fun j => readGuide #[0x403400000000000000490000000000000069000000000000006800000000000000000000401c000000000000000000000060000000000000005000000058000000000000000000000048] (j % 23)

abbrev scheme27 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_1173f9a664dc75cb

abbrev addr27 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme28 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_0dab9aff07dcd58f

abbrev addr28 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme33 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_84cf65793e980f1e

def addr33 : ℕ → ℕ := fun j => match j with
      | 95 => 16388
      | 159 => 16389
      | 494 => 16420
      | 717 => 112
      | _ => 0

abbrev scheme34 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_694ae238423bcf39

abbrev addr34 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme36 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_9b9cc300c232141d

abbrev addr36 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme37 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_156fc901446f52dd

abbrev addr37 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme38 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_0e5d3e81884ba53f

abbrev addr38 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme39 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_d1426d0e510d69d4

abbrev addr39 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme40 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_06c677eafbcad22d

def addr40 : ℕ → ℕ := fun j => match j with
      | 386 => 120
      | 676 => 128
      | _ => 0

abbrev scheme41 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_172027e28ca49665

def addr41 : ℕ → ℕ := fun j => readGuide #[0x8800000099000000980000000000002024000000a000000000000000000000000000000090000000000000000000000000] (j % 13)

abbrev scheme42 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_fda2dabb4b92f0d2

def addr42 : ℕ → ℕ := fun j => match j with
      | 246 => 168
      | _ => 0

abbrev scheme43 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_96068c40f3e8b8e8

def addr43 : ℕ → ℕ := fun j => readGuide #[0xd9000000e0000000b000000000000000d000000000000040140000000000000000000000d8000000c9000000c000000000000000b9000000b10000000000000000000000c8000000b8] (j % 19)

abbrev scheme50 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_c752766b5cd0b0d2

def addr50 : ℕ → ℕ := fun j => match j with
      | 458 => 232
      | 546 => 240
      | 565 => 241
      | _ => 0

abbrev scheme51 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_c1b80de0851c039c

abbrev addr51 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme52 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_7b766df63704c520

abbrev addr52 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme53 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_add71d47759bb606

def addr53 : ℕ → ℕ := fun j => match j with
      | 4733 => 12
      | 15997 => 4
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

abbrev addr64 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme65 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_ad93288ab2c11d51

abbrev addr65 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨5, some ⟨scheme1, [0, 16], addr1⟩⟩
  | 2 => ⟨5, some ⟨scheme2, [0, 16], addr2⟩⟩
  | 3 => ⟨5, some ⟨scheme3, [0, 17], addr3⟩⟩
  | 4 => ⟨5, some ⟨scheme4, [0, 18], addr4⟩⟩
  | 5 => ⟨5, some ⟨scheme5, [0, 18], addr5⟩⟩
  | 6 => ⟨5, some ⟨scheme6, [0, 18], addr6⟩⟩
  | 7 => ⟨5, some ⟨scheme7, [0, 18], addr7⟩⟩
  | 8 => ⟨5, some ⟨scheme8, [0, 16], addr8⟩⟩
  | 11 => ⟨5, some ⟨scheme11, [0, 18], addr11⟩⟩
  | 13 => ⟨5, some ⟨scheme13, [0, 16], addr13⟩⟩
  | 14 => ⟨5, some ⟨scheme14, [0, 17, 19], addr14⟩⟩
  | 16 => ⟨10, some ⟨scheme16, [0, 16, 17, 18, 19, 20, 11, 21], addr16⟩⟩
  | 17 => ⟨10, some ⟨scheme17, [0, 16, 21], addr17⟩⟩
  | 18 => ⟨10, some ⟨scheme18, [0, 16], addr18⟩⟩
  | 19 => ⟨10, some ⟨scheme19, [0, 16, 22, 23, 24, 18, 25, 26, 27, 28], addr19⟩⟩
  | 20 => ⟨10, some ⟨scheme20, [0, 16, 23, 27, 17, 29], addr20⟩⟩
  | 21 => ⟨10, some ⟨scheme21, [0, 16, 25, 30, 31, 23, 21, 32], addr21⟩⟩
  | 22 => ⟨10, some ⟨scheme22, [0, 16], addr22⟩⟩
  | 23 => ⟨10, some ⟨scheme23, [0, 16], addr23⟩⟩
  | 24 => ⟨10, some ⟨scheme24, [0, 16], addr24⟩⟩
  | 26 => ⟨10, some ⟨scheme26, [0, 16, 23, 18, 6, 27, 12], addr26⟩⟩
  | 27 => ⟨10, some ⟨scheme27, [0, 16], addr27⟩⟩
  | 28 => ⟨10, some ⟨scheme28, [0, 16], addr28⟩⟩
  | 33 => ⟨10, some ⟨scheme33, [0, 16, 13, 33, 12, 22, 24, 34, 35, 36], addr33⟩⟩
  | 34 => ⟨10, some ⟨scheme34, [0, 16], addr34⟩⟩
  | 36 => ⟨10, some ⟨scheme36, [0, 16, 37], addr36⟩⟩
  | 37 => ⟨10, some ⟨scheme37, [0, 16], addr37⟩⟩
  | 38 => ⟨10, some ⟨scheme38, [0, 16, 6, 23, 20, 30, 38, 3, 39, 40], addr38⟩⟩
  | 39 => ⟨10, some ⟨scheme39, [0, 16, 30, 23], addr39⟩⟩
  | 40 => ⟨10, some ⟨scheme40, [0, 16, 30, 14, 4, 41], addr40⟩⟩
  | 41 => ⟨10, some ⟨scheme41, [0, 16, 22, 14, 30, 23, 25, 3, 33, 42, 43], addr41⟩⟩
  | 42 => ⟨10, some ⟨scheme42, [0, 16, 20, 23, 3, 15], addr42⟩⟩
  | 43 => ⟨10, some ⟨scheme43, [0, 23, 22, 16, 14, 30, 44, 11, 7], addr43⟩⟩
  | 50 => ⟨10, some ⟨scheme50, [0, 16, 14, 23, 22], addr50⟩⟩
  | 51 => ⟨15, some ⟨scheme51, [0, 16, 17, 18, 1, 2], addr51⟩⟩
  | 52 => ⟨15, some ⟨scheme52, [0, 16, 17, 1, 3, 19, 20], addr52⟩⟩
  | 53 => ⟨15, some ⟨scheme53, [0, 16, 17, 19, 21, 22, 23, 2, 4, 24], addr53⟩⟩
  | 54 => ⟨15, some ⟨scheme54, [0, 22, 16, 5], addr54⟩⟩
  | 55 => ⟨15, some ⟨scheme55, [0, 16, 17, 6, 19, 1, 21, 24, 4, 20], addr55⟩⟩
  | 56 => ⟨15, some ⟨scheme56, [0, 16, 17, 19, 25, 1, 24, 26, 27, 28], addr56⟩⟩
  | 57 => ⟨15, some ⟨scheme57, [0, 17, 16, 7, 19, 29, 27], addr57⟩⟩
  | 58 => ⟨15, some ⟨scheme58, [0, 16, 17, 6, 19, 8, 25, 29, 9, 1, 7, 21, 20], addr58⟩⟩
  | 63 => ⟨15, some ⟨scheme63, [0, 16, 21, 6, 17, 19, 30], addr63⟩⟩
  | 64 => ⟨15, some ⟨scheme64, [0, 16, 27, 1, 17, 31], addr64⟩⟩
  | 65 => ⟨15, some ⟨scheme65, [0, 16, 17, 1, 27, 19, 7, 24, 32, 26, 10], addr65⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x0]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[0, 2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3, 0], [(6, 5), (5, 6), (6, 5), (3, 2), (3, 1), (3, 0), (2, 1), (1, 2), (1, 0), (2, 1)]⟩

end Levine.ChartWalshPrice.SignedPivot5_1603
