import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot5_1917Parts.Part016

namespace Levine.ChartWalshPrice.SignedPivot5_1917

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_49e382c51b318264

abbrev addr1 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme2 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_2d927df409d12bf2

def addr2 : ℕ → ℕ := fun j => match j with
      | 29 => 4
      | _ => 0

abbrev scheme3 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_5ae4b0a30bebaa97

def addr3 : ℕ → ℕ := fun j => match j with
      | 5 => 1
      | 10 => 8
      | 12 => 9
      | 25 => 8204
      | _ => 0

abbrev scheme4 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_f6094f9987daf65a

abbrev addr4 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme5 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_eb24167f504fc793

def addr5 : ℕ → ℕ := fun j => match j with
      | 26 => 16
      | 28 => 17
      | 31 => 8196
      | _ => 0

abbrev scheme6 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_3c521acf51c3b077

abbrev addr6 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme7 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_da891ff7f578d1f4

abbrev addr7 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme8 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_c93b605b1fd9b2ee

abbrev addr8 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme11 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_acdade51eeec4774

abbrev addr11 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme13 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_35f4487630c06014

abbrev addr13 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme14 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_723a594ee5f789cb

abbrev addr14 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme16 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_a0da6f2c4ce54321

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme17 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_374ef983d9565a69

abbrev addr17 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme18 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_119bb312fbf87acd

abbrev addr18 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme19 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_4c96c981818fb51c

abbrev addr19 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme20 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_daded06d489ef055

abbrev addr20 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme21 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_0d5e2a435eb1064c

abbrev addr21 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme22 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_984e5efddf1716ec

abbrev addr22 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme23 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_353dd0886b3d4990

abbrev addr23 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme24 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_44d4236c8fc4550c

abbrev addr24 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme26 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_e6a351416b162e03

abbrev addr26 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme27 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_1173f9a664dc75cb

abbrev addr27 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme28 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_0dab9aff07dcd58f

abbrev addr28 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme33 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_84cf65793e980f1e

abbrev addr33 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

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

abbrev addr40 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme41 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_172027e28ca49665

abbrev addr41 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme42 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_fda2dabb4b92f0d2

abbrev addr42 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme43 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_96068c40f3e8b8e8

abbrev addr43 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme50 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_c752766b5cd0b0d2

abbrev addr50 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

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
  | 1 => ⟨5, some ⟨scheme1, [11, 15, 1], addr1⟩⟩
  | 2 => ⟨5, some ⟨scheme2, [1, 15, 16, 17], addr2⟩⟩
  | 3 => ⟨5, some ⟨scheme3, [11, 0, 18], addr3⟩⟩
  | 4 => ⟨5, some ⟨scheme4, [11, 10, 16, 19], addr4⟩⟩
  | 5 => ⟨5, some ⟨scheme5, [12, 16, 5, 17, 19, 20], addr5⟩⟩
  | 6 => ⟨5, some ⟨scheme6, [11, 16, 19, 14], addr6⟩⟩
  | 7 => ⟨5, some ⟨scheme7, [12, 19, 0, 17, 20], addr7⟩⟩
  | 8 => ⟨5, some ⟨scheme8, [14, 16, 1, 15], addr8⟩⟩
  | 11 => ⟨5, some ⟨scheme11, [14, 15, 21], addr11⟩⟩
  | 13 => ⟨5, some ⟨scheme13, [11, 19, 22], addr13⟩⟩
  | 14 => ⟨5, some ⟨scheme14, [11, 16, 14, 17, 19, 20], addr14⟩⟩
  | 16 => ⟨10, some ⟨scheme16, [1, 15, 0, 10, 16, 17, 18, 2], addr16⟩⟩
  | 17 => ⟨10, some ⟨scheme17, [10, 15, 0, 16, 19, 20, 21, 5, 6], addr17⟩⟩
  | 18 => ⟨10, some ⟨scheme18, [10, 15, 0, 22, 23], addr18⟩⟩
  | 19 => ⟨10, some ⟨scheme19, [0, 16, 11, 24, 25, 26, 27, 28, 29, 30, 31, 32], addr19⟩⟩
  | 20 => ⟨10, some ⟨scheme20, [10, 27, 0, 16, 33, 17, 24, 34, 19], addr20⟩⟩
  | 21 => ⟨10, some ⟨scheme21, [11, 27, 5, 0, 32, 21, 31, 12, 15, 35], addr21⟩⟩
  | 22 => ⟨10, some ⟨scheme22, [11, 15, 36, 16, 37], addr22⟩⟩
  | 23 => ⟨10, some ⟨scheme23, [1, 15, 36, 0, 22, 12, 27, 4, 33], addr23⟩⟩
  | 24 => ⟨10, some ⟨scheme24, [11, 15, 1, 38, 39, 40, 4], addr24⟩⟩
  | 26 => ⟨10, some ⟨scheme26, [10, 16, 1, 4, 33, 8, 36, 41, 42, 37, 2, 43, 18, 30, 15, 44, 45, 46, 47], addr26⟩⟩
  | 27 => ⟨10, some ⟨scheme27, [1, 15, 12, 16], addr27⟩⟩
  | 28 => ⟨10, some ⟨scheme28, [11, 15, 0, 16], addr28⟩⟩
  | 33 => ⟨10, some ⟨scheme33, [11, 15, 6, 16, 48, 31, 4, 29, 32, 43, 33, 27, 49, 50], addr33⟩⟩
  | 34 => ⟨10, some ⟨scheme34, [11, 27, 12, 51], addr34⟩⟩
  | 36 => ⟨10, some ⟨scheme36, [11, 15], addr36⟩⟩
  | 37 => ⟨10, some ⟨scheme37, [1, 15, 16], addr37⟩⟩
  | 38 => ⟨10, some ⟨scheme38, [11, 31, 1, 0, 34, 4, 15, 36, 49, 27], addr38⟩⟩
  | 39 => ⟨10, some ⟨scheme39, [12, 15, 16], addr39⟩⟩
  | 40 => ⟨10, some ⟨scheme40, [11, 31, 16, 13], addr40⟩⟩
  | 41 => ⟨10, some ⟨scheme41, [11, 15, 16, 5, 21, 36, 31, 24], addr41⟩⟩
  | 42 => ⟨10, some ⟨scheme42, [11, 27, 13, 16, 0], addr42⟩⟩
  | 43 => ⟨10, some ⟨scheme43, [11, 27, 16, 0, 36, 29, 31], addr43⟩⟩
  | 50 => ⟨10, some ⟨scheme50, [11, 15, 23, 36], addr50⟩⟩
  | 51 => ⟨15, some ⟨scheme51, [0, 15, 16, 17, 18], addr51⟩⟩
  | 52 => ⟨15, some ⟨scheme52, [0, 1, 16, 2, 19, 20, 21, 3], addr52⟩⟩
  | 53 => ⟨15, some ⟨scheme53, [1, 4, 15, 19, 0, 22, 5, 21, 17, 6, 7], addr53⟩⟩
  | 54 => ⟨15, some ⟨scheme54, [1, 0, 16], addr54⟩⟩
  | 55 => ⟨15, some ⟨scheme55, [1, 19, 0, 21, 23, 17], addr55⟩⟩
  | 56 => ⟨15, some ⟨scheme56, [0, 19, 22, 5], addr56⟩⟩
  | 57 => ⟨15, some ⟨scheme57, [0, 16, 19, 23], addr57⟩⟩
  | 58 => ⟨15, some ⟨scheme58, [1, 16, 0, 8, 21, 19, 2, 22, 9, 24], addr58⟩⟩
  | 63 => ⟨15, some ⟨scheme63, [1, 19, 17, 0, 4, 22, 9, 23], addr63⟩⟩
  | 64 => ⟨15, some ⟨scheme64, [0, 19, 22], addr64⟩⟩
  | 65 => ⟨15, some ⟨scheme65, [0, 22, 19, 8], addr65⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x0]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[0, 2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3, 0], [(6, 5), (5, 6), (6, 5), (3, 2), (3, 1), (3, 0), (2, 1), (1, 2), (1, 0), (2, 1)]⟩

end Levine.ChartWalshPrice.SignedPivot5_1917

namespace Levine.ChartWalshPrice.SignedPivot5_1917

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 1917 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_1917
