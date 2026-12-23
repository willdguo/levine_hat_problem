import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot5_1141Parts.Part016

namespace Levine.ChartWalshPrice.SignedPivot5_1141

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

def addr3 : ℕ → ℕ := fun j => match j with
      | 9 => 8
      | 21 => 9
      | 22 => 16
      | _ => 0

abbrev scheme4 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_f6094f9987daf65a

abbrev addr4 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme5 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_eb24167f504fc793

def addr5 : ℕ → ℕ := fun j => match j with
      | 10 => 24
      | 13 => 8196
      | _ => 0

abbrev scheme7 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_da891ff7f578d1f4

abbrev addr7 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme8 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_c93b605b1fd9b2ee

def addr8 : ℕ → ℕ := fun j => match j with
      | 10 => 32
      | _ => 0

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

abbrev scheme37 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_156fc901446f52dd

abbrev addr37 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme38 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_0e5d3e81884ba53f

abbrev addr38 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme39 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_d1426d0e510d69d4

abbrev addr39 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme40 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_06c677eafbcad22d

abbrev addr40 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme42 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_fda2dabb4b92f0d2

abbrev addr42 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme43 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_96068c40f3e8b8e8

abbrev addr43 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme49 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_44b628e143747b68

abbrev addr49 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme51 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_c1b80de0851c039c

abbrev addr51 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme52 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_7b766df63704c520

abbrev addr52 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme53 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_add71d47759bb606

abbrev addr53 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme55 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_abd5ac363053f609

def addr55 : ℕ → ℕ := fun j => match j with
      | 10335 => 4
      | 14115 => 12
      | _ => 0

abbrev scheme56 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_bb4f27c69104d582

abbrev addr56 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme57 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_5331d0bc661c15cd

abbrev addr57 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme58 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_c8d970f06907a6d5

abbrev addr58 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme61 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_c99a52455e33129b

abbrev addr61 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme65 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_ad93288ab2c11d51

abbrev addr65 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨5, some ⟨scheme1, [8, 17], addr1⟩⟩
  | 2 => ⟨5, some ⟨scheme2, [8, 17, 18], addr2⟩⟩
  | 3 => ⟨5, some ⟨scheme3, [8, 19, 20], addr3⟩⟩
  | 4 => ⟨5, some ⟨scheme4, [8, 19, 16], addr4⟩⟩
  | 5 => ⟨5, some ⟨scheme5, [8, 17, 21], addr5⟩⟩
  | 7 => ⟨5, some ⟨scheme7, [7, 17, 9, 18, 21], addr7⟩⟩
  | 8 => ⟨5, some ⟨scheme8, [8, 19, 0, 21], addr8⟩⟩
  | 13 => ⟨5, some ⟨scheme13, [8, 18], addr13⟩⟩
  | 14 => ⟨5, some ⟨scheme14, [8, 19, 18], addr14⟩⟩
  | 16 => ⟨10, some ⟨scheme16, [8, 17, 18, 19, 9, 20, 21, 22, 23], addr16⟩⟩
  | 17 => ⟨10, some ⟨scheme17, [7, 17, 2, 19, 24, 25, 9], addr17⟩⟩
  | 18 => ⟨10, some ⟨scheme18, [8, 24, 0, 22, 19, 2, 17], addr18⟩⟩
  | 19 => ⟨10, some ⟨scheme19, [8, 17, 7, 19, 18, 26], addr19⟩⟩
  | 20 => ⟨10, some ⟨scheme20, [8, 19, 17, 2, 22, 26, 10, 18, 24, 11, 27, 28], addr20⟩⟩
  | 21 => ⟨10, some ⟨scheme21, [7, 24, 19, 8, 12], addr21⟩⟩
  | 22 => ⟨10, some ⟨scheme22, [8, 17, 7, 19, 13, 22], addr22⟩⟩
  | 23 => ⟨10, some ⟨scheme23, [8, 17, 19, 1, 9, 22], addr23⟩⟩
  | 24 => ⟨10, some ⟨scheme24, [0, 22, 3, 21, 14, 24], addr24⟩⟩
  | 26 => ⟨10, some ⟨scheme26, [8, 19], addr26⟩⟩
  | 27 => ⟨10, some ⟨scheme27, [8, 19, 17, 22], addr27⟩⟩
  | 28 => ⟨10, some ⟨scheme28, [8, 24, 3], addr28⟩⟩
  | 33 => ⟨10, some ⟨scheme33, [7, 19, 24, 0, 4, 23, 29], addr33⟩⟩
  | 34 => ⟨10, some ⟨scheme34, [8, 22, 2, 4, 24, 1, 12, 17, 19, 23, 15], addr34⟩⟩
  | 37 => ⟨10, some ⟨scheme37, [8, 17, 12], addr37⟩⟩
  | 38 => ⟨10, some ⟨scheme38, [8, 19, 17], addr38⟩⟩
  | 39 => ⟨10, some ⟨scheme39, [8, 19, 17, 7, 22, 3], addr39⟩⟩
  | 40 => ⟨10, some ⟨scheme40, [8, 24, 2, 3], addr40⟩⟩
  | 42 => ⟨10, some ⟨scheme42, [8, 22, 0], addr42⟩⟩
  | 43 => ⟨10, some ⟨scheme43, [8, 17, 19, 15, 0, 20], addr43⟩⟩
  | 49 => ⟨10, some ⟨scheme49, [8, 17], addr49⟩⟩
  | 51 => ⟨15, some ⟨scheme51, [0, 17, 1, 2, 18, 19], addr51⟩⟩
  | 52 => ⟨15, some ⟨scheme52, [0, 17, 1, 18, 3, 20], addr52⟩⟩
  | 53 => ⟨15, some ⟨scheme53, [3, 17, 21, 0, 4, 2, 22, 20], addr53⟩⟩
  | 55 => ⟨15, some ⟨scheme55, [3, 0, 17, 20, 23, 1, 22, 5, 6], addr55⟩⟩
  | 56 => ⟨15, some ⟨scheme56, [0, 17, 21, 7], addr56⟩⟩
  | 57 => ⟨15, some ⟨scheme57, [3, 21, 17, 0, 8, 4], addr57⟩⟩
  | 58 => ⟨15, some ⟨scheme58, [8, 17, 21, 20], addr58⟩⟩
  | 61 => ⟨15, some ⟨scheme61, [8, 17, 21, 20, 4, 7], addr61⟩⟩
  | 65 => ⟨15, some ⟨scheme65, [0, 17, 21, 8], addr65⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x8]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[0, 2, 3, 1, 0, 2, 3, 1, 2, 3, 1, 0, 3, 1, 0, 2, 3], [(8, 7), (8, 6), (8, 5), (8, 3), (8, 2), (7, 6), (6, 7), (6, 5), (7, 6), (3, 2), (3, 1), (3, 0), (2, 1), (2, 0), (1, 2), (1, 0), (2, 1), (0, 3), (0, 1), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot5_1141

namespace Levine.ChartWalshPrice.SignedPivot5_1141

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 1141 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_1141
