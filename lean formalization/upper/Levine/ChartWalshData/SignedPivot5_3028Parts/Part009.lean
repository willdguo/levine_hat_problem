import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot5_3028Parts.Part008

namespace Levine.ChartWalshPrice.SignedPivot5_3028

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 3028) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_3028


namespace Levine.ChartWalshPrice.SignedPivot5_3028

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot5_3028


namespace Levine.ChartWalshPrice.SignedPivot5_3028

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 5 3028 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot5_3028


namespace Levine.ChartWalshPrice.SignedPivot5_3028

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_49e382c51b318264

def addr1 : ℕ → ℕ := fun j => match j with
      | 4 => 208
      | 19 => 216
      | _ => 0

abbrev scheme2 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_2d927df409d12bf2

def addr2 : ℕ → ℕ := fun j => match j with
      | 13 => 224
      | 27 => 232
      | _ => 0

abbrev scheme3 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_5ae4b0a30bebaa97

def addr3 : ℕ → ℕ := fun j => match j with
      | 27 => 8244
      | 30 => 240
      | _ => 0

abbrev scheme4 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_f6094f9987daf65a

def addr4 : ℕ → ℕ := fun j => match j with
      | 19 => 248
      | _ => 0

abbrev scheme5 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_eb24167f504fc793

def addr5 : ℕ → ℕ := fun j => readGuide #[0x108000000000000201c0000010000000110000000000000201d00000000] (j % 9)

abbrev scheme6 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_3c521acf51c3b077

def addr6 : ℕ → ℕ := fun j => match j with
      | 13 => 8204
      | 23 => 280
      | _ => 0

abbrev scheme7 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_da891ff7f578d1f4

def addr7 : ℕ → ℕ := fun j => readGuide #[0x12800000000000000000000014800002014000001400000013800000120000000000000013000000000] (j % 11)

abbrev scheme8 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_c93b605b1fd9b2ee

def addr8 : ℕ → ℕ := fun j => match j with
      | 1 => 336
      | 7 => 344
      | 22 => 352
      | 25 => 360
      | _ => 0

abbrev scheme11 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_acdade51eeec4774

def addr11 : ℕ → ℕ := fun j => match j with
      | 6 => 368
      | 9 => 376
      | 21 => 8236
      | 30 => 384
      | _ => 0

abbrev scheme13 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_35f4487630c06014

def addr13 : ℕ → ℕ := fun j => match j with
      | 1 => 392
      | 29 => 8228
      | _ => 0

abbrev scheme14 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_723a594ee5f789cb

def addr14 : ℕ → ℕ := fun j => match j with
      | 21 => 8196
      | 30 => 400
      | _ => 0

abbrev scheme16 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_a0da6f2c4ce54321

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme17 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_374ef983d9565a69

def addr17 : ℕ → ℕ := fun j => match j with
      | 964 => 8
      | _ => 0

abbrev scheme18 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_119bb312fbf87acd

def addr18 : ℕ → ℕ := fun j => match j with
      | 995 => 16
      | _ => 0

abbrev scheme19 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_4c96c981818fb51c

abbrev addr19 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme20 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_daded06d489ef055

def addr20 : ℕ → ℕ := fun j => match j with
      | 153 => 24
      | _ => 0

abbrev scheme21 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_0d5e2a435eb1064c

def addr21 : ℕ → ℕ := fun j => match j with
      | 556 => 32
      | 725 => 40
      | _ => 0

abbrev scheme22 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_984e5efddf1716ec

def addr22 : ℕ → ℕ := fun j => match j with
      | 705 => 48
      | 804 => 56
      | 897 => 64
      | _ => 0

abbrev scheme23 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_353dd0886b3d4990

def addr23 : ℕ → ℕ := fun j => match j with
      | 58 => 72
      | _ => 0

abbrev scheme24 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_44d4236c8fc4550c

abbrev addr24 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme26 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_e6a351416b162e03

abbrev addr26 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme27 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_1173f9a664dc75cb

def addr27 : ℕ → ℕ := fun j => match j with
      | 172 => 80
      | 244 => 88
      | 309 => 96
      | _ => 0

abbrev scheme28 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_0dab9aff07dcd58f

def addr28 : ℕ → ℕ := fun j => match j with
      | 127 => 104
      | _ => 0

abbrev scheme33 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_84cf65793e980f1e

def addr33 : ℕ → ℕ := fun j => match j with
      | 227 => 112
      | _ => 0

abbrev scheme34 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_694ae238423bcf39

abbrev addr34 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme36 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_9b9cc300c232141d

def addr36 : ℕ → ℕ := fun j => match j with
      | 631 => 120
      | 636 => 128
      | 986 => 4
      | _ => 0

abbrev scheme37 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_156fc901446f52dd

abbrev addr37 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme38 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_0e5d3e81884ba53f

def addr38 : ℕ → ℕ := fun j => match j with
      | 77 => 136
      | 657 => 144
      | 729 => 152
      | _ => 0

abbrev scheme39 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_d1426d0e510d69d4

def addr39 : ℕ → ℕ := fun j => match j with
      | 669 => 160
      | 882 => 161
      | 893 => 168
      | 946 => 176
      | _ => 0

abbrev scheme40 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_06c677eafbcad22d

abbrev addr40 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme41 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_172027e28ca49665

abbrev addr41 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme42 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_fda2dabb4b92f0d2

abbrev addr42 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme43 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_96068c40f3e8b8e8

def addr43 : ℕ → ℕ := fun j => match j with
      | 139 => 184
      | _ => 0

abbrev scheme50 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_c752766b5cd0b0d2

def addr50 : ℕ → ℕ := fun j => match j with
      | 319 => 192
      | 493 => 200
      | _ => 0

abbrev scheme51 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_c1b80de0851c039c

abbrev addr51 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme52 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_7b766df63704c520

abbrev addr52 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme53 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_add71d47759bb606

abbrev addr53 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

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
  | 3 => ⟨5, some ⟨scheme3, [0, 16], addr3⟩⟩
  | 4 => ⟨5, some ⟨scheme4, [0, 16, 4], addr4⟩⟩
  | 5 => ⟨5, some ⟨scheme5, [0, 16], addr5⟩⟩
  | 6 => ⟨5, some ⟨scheme6, [0, 16], addr6⟩⟩
  | 7 => ⟨5, some ⟨scheme7, [0, 16], addr7⟩⟩
  | 8 => ⟨5, some ⟨scheme8, [0, 16], addr8⟩⟩
  | 11 => ⟨5, some ⟨scheme11, [0, 16], addr11⟩⟩
  | 13 => ⟨5, some ⟨scheme13, [0, 16, 1, 6], addr13⟩⟩
  | 14 => ⟨5, some ⟨scheme14, [0, 16], addr14⟩⟩
  | 16 => ⟨10, some ⟨scheme16, [0, 16, 4, 17, 8], addr16⟩⟩
  | 17 => ⟨10, some ⟨scheme17, [0, 16, 17, 3, 4, 5], addr17⟩⟩
  | 18 => ⟨10, some ⟨scheme18, [0, 17, 18, 19, 20, 16, 21], addr18⟩⟩
  | 19 => ⟨10, some ⟨scheme19, [0, 18, 22, 16, 23, 24, 25], addr19⟩⟩
  | 20 => ⟨10, some ⟨scheme20, [0, 17, 26, 27, 16, 4, 1, 28], addr20⟩⟩
  | 21 => ⟨10, some ⟨scheme21, [0, 16, 27, 3, 29, 21, 13, 30], addr21⟩⟩
  | 22 => ⟨10, some ⟨scheme22, [0, 17, 29, 16, 31, 32, 1, 18, 33, 6, 34, 5, 35, 36], addr22⟩⟩
  | 23 => ⟨10, some ⟨scheme23, [0, 16, 6, 5, 26, 19, 30, 37, 29, 18, 23, 34], addr23⟩⟩
  | 24 => ⟨10, some ⟨scheme24, [0, 23, 5, 29, 19, 38, 18, 21], addr24⟩⟩
  | 26 => ⟨10, some ⟨scheme26, [0, 29, 18, 16, 26, 5, 4, 39, 37, 27], addr26⟩⟩
  | 27 => ⟨10, some ⟨scheme27, [0, 29, 16, 1, 25, 5, 18, 37, 40, 41, 42, 11, 21, 43], addr27⟩⟩
  | 28 => ⟨10, some ⟨scheme28, [0, 4, 5, 29, 17, 36, 19, 16, 6, 18], addr28⟩⟩
  | 33 => ⟨10, some ⟨scheme33, [29, 6, 2, 14, 1, 18, 27, 16, 44, 5, 4, 36], addr33⟩⟩
  | 34 => ⟨10, some ⟨scheme34, [0, 29, 1, 19, 21, 23, 18], addr34⟩⟩
  | 36 => ⟨10, some ⟨scheme36, [0, 29, 16, 5, 1, 3, 44, 18, 15, 19, 36, 45], addr36⟩⟩
  | 37 => ⟨10, some ⟨scheme37, [0, 1, 17, 13, 4], addr37⟩⟩
  | 38 => ⟨10, some ⟨scheme38, [0, 29, 16, 5, 46, 47, 18, 48, 44, 3, 45, 49], addr38⟩⟩
  | 39 => ⟨10, some ⟨scheme39, [0, 16, 1, 50, 35, 47, 51, 52, 53, 26, 20, 29, 27, 17, 54, 55], addr39⟩⟩
  | 40 => ⟨10, some ⟨scheme40, [0, 23, 29, 1], addr40⟩⟩
  | 41 => ⟨10, some ⟨scheme41, [6, 23, 0, 29, 47, 56, 57, 26, 58, 59, 35, 60, 61, 62], addr41⟩⟩
  | 42 => ⟨10, some ⟨scheme42, [0, 16, 61, 8, 13], addr42⟩⟩
  | 43 => ⟨10, some ⟨scheme43, [0, 17, 15, 1, 47, 2, 4, 63], addr43⟩⟩
  | 50 => ⟨10, some ⟨scheme50, [0, 16, 2, 34, 1, 11, 64], addr50⟩⟩
  | 51 => ⟨15, some ⟨scheme51, [0, 16, 17, 1, 2, 3, 18], addr51⟩⟩
  | 52 => ⟨15, some ⟨scheme52, [0, 17, 16, 1, 19, 4, 20, 5, 3], addr52⟩⟩
  | 53 => ⟨15, some ⟨scheme53, [1, 3, 16, 20, 17, 21, 19, 4, 5], addr53⟩⟩
  | 54 => ⟨15, some ⟨scheme54, [0, 3, 1, 19, 16, 20, 22, 6, 7, 18], addr54⟩⟩
  | 55 => ⟨15, some ⟨scheme55, [0, 3, 16, 20, 1, 6, 19, 21, 8, 9], addr55⟩⟩
  | 56 => ⟨15, some ⟨scheme56, [3, 0, 8, 20, 1, 16, 19, 23], addr56⟩⟩
  | 57 => ⟨15, some ⟨scheme57, [0, 1, 16, 19, 2, 10, 8, 20, 4], addr57⟩⟩
  | 58 => ⟨15, some ⟨scheme58, [20, 0, 16, 19, 24, 25, 10, 2, 26, 11, 27], addr58⟩⟩
  | 63 => ⟨15, some ⟨scheme63, [0, 1, 20, 16, 24, 22, 26, 3, 28, 29, 2], addr63⟩⟩
  | 64 => ⟨15, some ⟨scheme64, [0, 1, 20, 16, 5, 19, 24, 28, 26, 12], addr64⟩⟩
  | 65 => ⟨15, some ⟨scheme65, [0, 4, 8, 26, 1, 2, 12, 18], addr65⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x199000000470100004602000045040000440800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004310]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[0, 2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3, 0], [(8, 6), (8, 5), (8, 2), (8, 1), (8, 0), (6, 5), (5, 6), (6, 5), (3, 2), (3, 1), (3, 0), (2, 1), (1, 2), (1, 0), (2, 1)]⟩

end Levine.ChartWalshPrice.SignedPivot5_3028
