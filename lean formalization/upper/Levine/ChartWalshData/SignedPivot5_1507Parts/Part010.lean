import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot5_1507Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot5_1507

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
      | 10 => 2
      | 26 => 3
      | _ => 0

abbrev scheme4 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_f6094f9987daf65a

abbrev addr4 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme5 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_eb24167f504fc793

def addr5 : ℕ → ℕ := fun j => match j with
      | 14 => 4
      | 18 => 6
      | 28 => 8
      | 30 => 10
      | _ => 0

abbrev scheme6 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_3c521acf51c3b077

def addr6 : ℕ → ℕ := fun j => match j with
      | 12 => 12
      | 18 => 14
      | 28 => 16
      | 30 => 18
      | _ => 0

abbrev scheme7 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_da891ff7f578d1f4

abbrev addr7 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme8 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_c93b605b1fd9b2ee

abbrev addr8 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme11 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_acdade51eeec4774

def addr11 : ℕ → ℕ := fun j => readGuide #[0x1600000000000000000000001500000014000000000000001900000000000000180000000000000017] (j % 13)

abbrev scheme12 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_58b29b87d57a48ef

abbrev addr12 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme15 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_84cb544e5700dd1c

abbrev addr15 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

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

abbrev scheme29 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_2efab75a173da6d2

abbrev addr29 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme30 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_c8a6a1a7c3b7efdc

abbrev addr30 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme31 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_4df8334e8aad2759

abbrev addr31 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme32 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_d9fe6250e4840066

abbrev addr32 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme37 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_156fc901446f52dd

abbrev addr37 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme42 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_fda2dabb4b92f0d2

abbrev addr42 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme44 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_23957ec2b40e6d98

abbrev addr44 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme45 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_57e3bb642577d9b2

abbrev addr45 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme47 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_1f04745d9d78325c

abbrev addr47 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme48 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_4c79ccf170069607

abbrev addr48 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme49 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_44b628e143747b68

abbrev addr49 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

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

abbrev scheme59 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_752e9947e1b09041

abbrev addr59 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme60 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_56e44372f6c2d7d2

abbrev addr60 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme61 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_c99a52455e33129b

abbrev addr61 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme62 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_03a8f1843ae8d967

abbrev addr62 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme65 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_ad93288ab2c11d51

abbrev addr65 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨5, some ⟨scheme1, [31, 43, 0, 44, 45], addr1⟩⟩
  | 2 => ⟨5, some ⟨scheme2, [0, 43, 36, 37, 46], addr2⟩⟩
  | 3 => ⟨5, some ⟨scheme3, [0, 43, 45, 47], addr3⟩⟩
  | 4 => ⟨5, some ⟨scheme4, [36, 43, 0, 48, 49], addr4⟩⟩
  | 5 => ⟨5, some ⟨scheme5, [43, 0, 3, 25], addr5⟩⟩
  | 6 => ⟨5, some ⟨scheme6, [37, 43, 50], addr6⟩⟩
  | 7 => ⟨5, some ⟨scheme7, [43, 36, 1, 29, 38, 39], addr7⟩⟩
  | 8 => ⟨5, some ⟨scheme8, [43, 0, 25, 51, 52], addr8⟩⟩
  | 11 => ⟨5, some ⟨scheme11, [0, 43, 31], addr11⟩⟩
  | 12 => ⟨5, some ⟨scheme12, [0, 43, 31, 40], addr12⟩⟩
  | 15 => ⟨5, some ⟨scheme15, [0, 43, 28, 41, 42], addr15⟩⟩
  | 16 => ⟨10, some ⟨scheme16, [0, 43, 1, 44, 45], addr16⟩⟩
  | 17 => ⟨10, some ⟨scheme17, [0, 43, 1, 26], addr17⟩⟩
  | 18 => ⟨10, some ⟨scheme18, [0, 43, 46, 28, 47, 29, 48, 30], addr18⟩⟩
  | 19 => ⟨10, some ⟨scheme19, [0, 43, 28, 46], addr19⟩⟩
  | 20 => ⟨10, some ⟨scheme20, [0, 43, 1], addr20⟩⟩
  | 21 => ⟨10, some ⟨scheme21, [25, 43, 3], addr21⟩⟩
  | 22 => ⟨10, some ⟨scheme22, [0, 43, 1, 47, 46], addr22⟩⟩
  | 23 => ⟨10, some ⟨scheme23, [0, 43, 1, 25], addr23⟩⟩
  | 24 => ⟨10, some ⟨scheme24, [0, 43, 46, 49, 30, 16, 47, 50, 51, 48], addr24⟩⟩
  | 26 => ⟨10, some ⟨scheme26, [0, 43, 25, 49, 22, 52], addr26⟩⟩
  | 27 => ⟨10, some ⟨scheme27, [0, 43, 1, 31], addr27⟩⟩
  | 28 => ⟨10, some ⟨scheme28, [0, 43, 53, 32, 33, 54, 51], addr28⟩⟩
  | 29 => ⟨10, some ⟨scheme29, [0, 43, 1, 22, 55, 48], addr29⟩⟩
  | 30 => ⟨10, some ⟨scheme30, [25, 43, 55, 1, 4], addr30⟩⟩
  | 31 => ⟨10, some ⟨scheme31, [0, 43, 46, 55, 4, 17, 34, 56, 57, 51, 28, 48, 58], addr31⟩⟩
  | 32 => ⟨10, some ⟨scheme32, [31, 43, 0, 1, 49, 4, 25], addr32⟩⟩
  | 37 => ⟨10, some ⟨scheme37, [0, 43, 26, 1, 27, 55], addr37⟩⟩
  | 42 => ⟨10, some ⟨scheme42, [0, 43, 27, 28, 49, 55, 26, 53], addr42⟩⟩
  | 44 => ⟨10, some ⟨scheme44, [28, 43, 59, 0, 1, 47], addr44⟩⟩
  | 45 => ⟨10, some ⟨scheme45, [0, 43, 28, 46, 24, 47, 35, 60], addr45⟩⟩
  | 47 => ⟨10, some ⟨scheme47, [31, 43, 28, 61, 59, 47, 62], addr47⟩⟩
  | 48 => ⟨10, some ⟨scheme48, [0, 43, 27, 63, 4, 1, 55, 26, 64, 65, 66, 67], addr48⟩⟩
  | 49 => ⟨10, some ⟨scheme49, [0, 43, 28, 26, 68], addr49⟩⟩
  | 51 => ⟨15, some ⟨scheme51, [0, 43, 1, 44, 2, 45, 46, 47, 48], addr51⟩⟩
  | 52 => ⟨15, some ⟨scheme52, [0, 43, 2, 46, 44, 49, 1, 50], addr52⟩⟩
  | 53 => ⟨15, some ⟨scheme53, [0, 44, 1, 3, 4, 5, 6, 43, 7, 8], addr53⟩⟩
  | 54 => ⟨15, some ⟨scheme54, [0, 48, 43, 6, 9, 44, 49, 1, 46, 51, 45, 52, 10, 50, 11, 12, 13, 14, 15, 53], addr54⟩⟩
  | 55 => ⟨15, some ⟨scheme55, [0, 52, 4, 44, 51, 2, 54, 16, 55, 56, 17, 57, 58, 18], addr55⟩⟩
  | 56 => ⟨15, some ⟨scheme56, [1, 44, 4, 3, 17, 51, 59, 55], addr56⟩⟩
  | 59 => ⟨15, some ⟨scheme59, [0, 50, 46, 60, 44, 19, 3, 55, 2, 58, 4, 20, 48, 51, 52, 59, 21, 61], addr59⟩⟩
  | 60 => ⟨15, some ⟨scheme60, [0, 47, 3, 43, 2, 7, 44, 1, 48, 22, 10, 49, 23, 19, 62, 59, 61], addr60⟩⟩
  | 61 => ⟨15, some ⟨scheme61, [3, 0, 60, 2, 44, 48, 50, 59, 43], addr61⟩⟩
  | 62 => ⟨15, some ⟨scheme62, [0, 50, 61, 24, 56, 44, 2, 49, 48, 25, 63], addr62⟩⟩
  | 65 => ⟨15, some ⟨scheme65, [0, 44, 64, 4, 3, 19, 26, 27, 2, 65, 66, 67], addr65⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x2b]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[2, 3, 1, 0, 2, 3, 0, 1, 0, 2, 3, 0, 1, 3], [(8, 7), (8, 6), (5, 6), (3, 1), (3, 0), (2, 1), (2, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot5_1507

namespace Levine.ChartWalshPrice.SignedPivot5_1507

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 1507 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_1507
