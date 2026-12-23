import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot5_2919Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot5_2919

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
      | 7 => 20
      | 19 => 22
      | 21 => 24
      | 22 => 23
      | _ => 0

abbrev scheme4 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_f6094f9987daf65a

abbrev addr4 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme5 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_eb24167f504fc793

def addr5 : ℕ → ℕ := fun j => match j with
      | 3 => 26
      | 21 => 28
      | _ => 0

abbrev scheme6 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_3c521acf51c3b077

abbrev addr6 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme7 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_da891ff7f578d1f4

abbrev addr7 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme8 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_c93b605b1fd9b2ee

abbrev addr8 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme11 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_acdade51eeec4774

abbrev addr11 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme12 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_58b29b87d57a48ef

abbrev addr12 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme15 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_84cb544e5700dd1c

def addr15 : ℕ → ℕ := fun j => readGuide #[0x20000000250000000000000023000000240000001e0000002200000000] (j % 8)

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

def addr44 : ℕ → ℕ := fun j => match j with
      | 634 => 2
      | 714 => 3
      | _ => 0

abbrev scheme45 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_57e3bb642577d9b2

def addr45 : ℕ → ℕ := fun j => match j with
      | 207 => 4
      | 309 => 6
      | 700 => 8
      | 917 => 10
      | _ => 0

abbrev scheme47 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_1f04745d9d78325c

abbrev addr47 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme48 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_4c79ccf170069607

def addr48 : ℕ → ℕ := fun j => match j with
      | 309 => 12
      | 342 => 14
      | 851 => 15
      | 917 => 13
      | _ => 0

abbrev scheme49 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_44b628e143747b68

def addr49 : ℕ → ℕ := fun j => match j with
      | 634 => 16
      | 929 => 18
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
  | 1 => ⟨5, some ⟨scheme1, [16, 45, 46, 47], addr1⟩⟩
  | 2 => ⟨5, some ⟨scheme2, [22, 48, 46], addr2⟩⟩
  | 3 => ⟨5, some ⟨scheme3, [19, 45, 0, 47], addr3⟩⟩
  | 4 => ⟨5, some ⟨scheme4, [19, 45, 48, 46], addr4⟩⟩
  | 5 => ⟨5, some ⟨scheme5, [0, 48, 18, 45, 23, 47, 49], addr5⟩⟩
  | 6 => ⟨5, some ⟨scheme6, [19, 48, 0, 45], addr6⟩⟩
  | 7 => ⟨5, some ⟨scheme7, [2, 45, 48, 47, 19, 50], addr7⟩⟩
  | 8 => ⟨5, some ⟨scheme8, [0, 45, 48, 46, 50], addr8⟩⟩
  | 11 => ⟨5, some ⟨scheme11, [25, 45, 48, 47, 28], addr11⟩⟩
  | 12 => ⟨5, some ⟨scheme12, [2, 4, 19, 45, 48, 16, 44], addr12⟩⟩
  | 15 => ⟨5, some ⟨scheme15, [19, 0, 45], addr15⟩⟩
  | 16 => ⟨10, some ⟨scheme16, [0, 45, 16, 10, 46, 47, 48, 49, 50, 2, 51, 17, 52, 53], addr16⟩⟩
  | 17 => ⟨10, some ⟨scheme17, [2, 45, 18, 54, 55, 47, 56, 57, 17, 58], addr17⟩⟩
  | 18 => ⟨10, some ⟨scheme18, [0, 45, 19, 57], addr18⟩⟩
  | 19 => ⟨10, some ⟨scheme19, [0, 45, 18, 20, 55, 59, 58, 60, 2, 52, 49, 21, 22, 61], addr19⟩⟩
  | 20 => ⟨10, some ⟨scheme20, [19, 45, 0, 57, 9, 62, 49, 54], addr20⟩⟩
  | 21 => ⟨10, some ⟨scheme21, [18, 45, 1, 59, 55, 54, 47, 57, 62, 58], addr21⟩⟩
  | 22 => ⟨10, some ⟨scheme22, [19, 45, 57], addr22⟩⟩
  | 23 => ⟨10, some ⟨scheme23, [16, 45, 23, 63, 64, 65, 56, 66, 53, 57, 67, 24, 68], addr23⟩⟩
  | 24 => ⟨10, some ⟨scheme24, [19, 45, 54], addr24⟩⟩
  | 26 => ⟨10, some ⟨scheme26, [2, 45, 57, 54, 62, 25, 26, 27, 69, 70], addr26⟩⟩
  | 27 => ⟨10, some ⟨scheme27, [16, 45, 63, 54, 1, 53, 66, 65, 71, 19, 28, 72, 57], addr27⟩⟩
  | 28 => ⟨10, some ⟨scheme28, [19, 45, 54], addr28⟩⟩
  | 29 => ⟨10, some ⟨scheme29, [25, 65, 18, 71, 67], addr29⟩⟩
  | 30 => ⟨10, some ⟨scheme30, [19, 45, 18, 0, 73, 63, 59, 54, 65, 55, 22, 72, 74, 75, 16, 66], addr30⟩⟩
  | 31 => ⟨10, some ⟨scheme31, [19, 65, 25, 76, 71, 45, 77], addr31⟩⟩
  | 32 => ⟨10, some ⟨scheme32, [25, 45], addr32⟩⟩
  | 37 => ⟨10, some ⟨scheme37, [22, 45, 25], addr37⟩⟩
  | 42 => ⟨10, some ⟨scheme42, [25, 45, 16, 2], addr42⟩⟩
  | 44 => ⟨10, some ⟨scheme44, [19, 54, 8, 67, 65, 59, 49, 78, 79, 57, 3, 80, 4, 29, 30, 31, 32, 81, 82, 83], addr44⟩⟩
  | 45 => ⟨10, some ⟨scheme45, [19, 65, 3, 29, 54, 63, 66, 8, 24, 56, 49, 33, 84, 85, 86, 78, 20, 34, 2, 59, 35, 36, 81, 87, 88, 89, 90, 91], addr45⟩⟩
  | 47 => ⟨10, some ⟨scheme47, [19, 8, 65, 54, 9, 59, 82, 37, 38, 92, 93, 94, 95, 57, 34, 25, 3, 32, 78, 39, 7, 40, 96], addr47⟩⟩
  | 48 => ⟨10, some ⟨scheme48, [25, 45, 3, 34, 7, 59, 19, 78, 97, 8, 24, 54, 90, 50, 4, 47, 65, 41, 71, 92], addr48⟩⟩
  | 49 => ⟨10, some ⟨scheme49, [19, 24, 59, 0, 3, 57, 98, 56, 47, 66, 93, 42, 99, 100, 45, 7, 101, 32, 78, 54, 43], addr49⟩⟩
  | 51 => ⟨15, some ⟨scheme51, [0, 45, 46, 47, 1, 2], addr51⟩⟩
  | 52 => ⟨15, some ⟨scheme52, [0, 45, 46, 1, 47, 48, 49], addr52⟩⟩
  | 53 => ⟨15, some ⟨scheme53, [0, 46, 3, 4], addr53⟩⟩
  | 54 => ⟨15, some ⟨scheme54, [3, 45, 46, 4], addr54⟩⟩
  | 55 => ⟨15, some ⟨scheme55, [0, 45, 46, 4], addr55⟩⟩
  | 56 => ⟨15, some ⟨scheme56, [3, 46, 4, 0], addr56⟩⟩
  | 59 => ⟨15, some ⟨scheme59, [0, 46, 3, 48, 4, 5, 6, 50, 51, 52, 53], addr59⟩⟩
  | 60 => ⟨15, some ⟨scheme60, [0, 46, 4, 7, 8, 9, 50, 51, 10, 54], addr60⟩⟩
  | 61 => ⟨15, some ⟨scheme61, [3, 8, 46, 48, 51, 4], addr61⟩⟩
  | 62 => ⟨15, some ⟨scheme62, [3, 48, 46, 51, 52, 8, 4], addr62⟩⟩
  | 65 => ⟨15, some ⟨scheme65, [9, 55, 46, 8, 4, 50, 10, 11, 12, 13, 0, 56, 14, 15], addr65⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x27000000470100004602000045040000440800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004310]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[2, 3, 1, 0, 2, 3, 0, 1, 0, 2, 3, 0, 1, 3], [(8, 7), (6, 4), (4, 6), (6, 4), (3, 1), (3, 0), (2, 1), (2, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot5_2919

namespace Levine.ChartWalshPrice.SignedPivot5_2919

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 2919 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_2919
