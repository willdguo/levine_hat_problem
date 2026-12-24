import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot5_620Parts.Part014

namespace Levine.ChartWalshPrice.SignedPivot5_620

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_49e382c51b318264

def addr1 : ℕ → ℕ := fun j => match j with
      | 14 => 8
      | _ => 0

abbrev scheme2 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_2d927df409d12bf2

def addr2 : ℕ → ℕ := fun j => match j with
      | 5 => 16
      | 19 => 24
      | _ => 0

abbrev scheme3 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_5ae4b0a30bebaa97

def addr3 : ℕ → ℕ := fun j => match j with
      | 9 => 32
      | 13 => 33
      | _ => 0

abbrev scheme4 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_f6094f9987daf65a

def addr4 : ℕ → ℕ := fun j => match j with
      | 3 => 40
      | 15 => 48
      | _ => 0

abbrev scheme5 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_eb24167f504fc793

def addr5 : ℕ → ℕ := fun j => match j with
      | 10 => 56
      | 14 => 57
      | _ => 0

abbrev scheme6 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_3c521acf51c3b077

def addr6 : ℕ → ℕ := fun j => match j with
      | 3 => 64
      | 10 => 72
      | 14 => 73
      | _ => 0

abbrev scheme7 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_da891ff7f578d1f4

def addr7 : ℕ → ℕ := fun j => match j with
      | 6 => 80
      | 13 => 88
      | 19 => 96
      | 28 => 104
      | _ => 0

abbrev scheme9 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_27c4a59f3b67151c

def addr9 : ℕ → ℕ := fun j => match j with
      | 10 => 112
      | 14 => 113
      | 19 => 120
      | 20 => 128
      | _ => 0

abbrev scheme10 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_797975336f1cab39

def addr10 : ℕ → ℕ := fun j => readGuide #[0x9800000090000000990000009100000088] (j % 6)

abbrev scheme12 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_58b29b87d57a48ef

def addr12 : ℕ → ℕ := fun j => match j with
      | 3 => 160
      | _ => 0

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

abbrev scheme25 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_efbc0c7b950541fd

abbrev addr25 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme27 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_1173f9a664dc75cb

def addr27 : ℕ → ℕ := fun j => match j with
      | 730 => 4
      | _ => 0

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

abbrev scheme46 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_8562b9766fc223f0

abbrev addr46 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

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
  | 1 => ⟨5, some ⟨scheme1, [16, 27, 28, 8, 5, 23, 29, 30, 31, 32, 33], addr1⟩⟩
  | 2 => ⟨5, some ⟨scheme2, [16, 27, 33, 7, 1, 28, 24, 34, 35, 36], addr2⟩⟩
  | 3 => ⟨5, some ⟨scheme3, [16, 27, 28, 33, 37, 38, 39, 40, 41, 42, 43, 44], addr3⟩⟩
  | 4 => ⟨5, some ⟨scheme4, [16, 27, 28, 34, 35, 41, 33, 45], addr4⟩⟩
  | 5 => ⟨5, some ⟨scheme5, [7, 27, 33, 11, 40, 28, 43, 46, 47, 48, 49, 50], addr5⟩⟩
  | 6 => ⟨5, some ⟨scheme6, [16, 51, 36, 52, 2, 33, 28, 53], addr6⟩⟩
  | 7 => ⟨5, some ⟨scheme7, [16, 27, 33, 7, 28, 54, 55, 56], addr7⟩⟩
  | 9 => ⟨5, some ⟨scheme9, [16, 27, 52, 36, 33, 25, 26, 57, 58, 59, 60], addr9⟩⟩
  | 10 => ⟨5, some ⟨scheme10, [16, 27, 46, 50, 0, 41], addr10⟩⟩
  | 12 => ⟨5, some ⟨scheme12, [16, 27, 46, 50, 7, 0, 20], addr12⟩⟩
  | 15 => ⟨5, some ⟨scheme15, [7, 27, 12, 0, 21, 61, 62, 63, 64], addr15⟩⟩
  | 16 => ⟨10, some ⟨scheme16, [7, 27, 1, 28, 29, 30, 31, 32, 8, 33, 34, 35, 36], addr16⟩⟩
  | 17 => ⟨10, some ⟨scheme17, [7, 27, 32, 37, 0, 29, 16, 38, 39, 8, 40], addr17⟩⟩
  | 18 => ⟨10, some ⟨scheme18, [16, 30, 0, 41, 4, 42, 43, 44, 32, 1, 2, 45], addr18⟩⟩
  | 19 => ⟨10, some ⟨scheme19, [16, 30, 43, 0, 32, 46, 41, 47, 27, 48, 49, 50], addr19⟩⟩
  | 20 => ⟨10, some ⟨scheme20, [16, 33, 51, 32, 43, 1, 8, 30, 52, 53, 54, 55], addr20⟩⟩
  | 21 => ⟨10, some ⟨scheme21, [16, 33, 2, 35, 51, 32, 53, 56, 0, 54, 27, 57, 11, 40, 55], addr21⟩⟩
  | 22 => ⟨10, some ⟨scheme22, [16, 30, 0, 32, 51, 58, 28, 59, 60, 41, 61, 62, 63, 2, 31], addr22⟩⟩
  | 23 => ⟨10, some ⟨scheme23, [16, 30, 51, 41, 32, 13, 17, 64, 65, 66, 63, 47, 11, 56], addr23⟩⟩
  | 24 => ⟨10, some ⟨scheme24, [16, 30, 0, 48, 67, 7, 11, 39, 32, 1, 27], addr24⟩⟩
  | 25 => ⟨10, some ⟨scheme25, [16, 30, 34, 13, 37, 31, 46, 18, 0, 68, 69, 27, 17, 53, 33, 51, 28, 64, 70, 71], addr25⟩⟩
  | 27 => ⟨10, some ⟨scheme27, [16, 30, 11, 56, 51, 0, 19, 53, 32, 36, 64, 27, 72, 1, 17, 44, 73], addr27⟩⟩
  | 28 => ⟨10, some ⟨scheme28, [16, 27, 30, 51, 44, 7, 0, 33, 72, 53, 61, 55], addr28⟩⟩
  | 29 => ⟨10, some ⟨scheme29, [16, 30, 66, 51, 41, 44, 7, 32, 45], addr29⟩⟩
  | 30 => ⟨10, some ⟨scheme30, [16, 27, 31, 51, 68, 66, 13, 64, 65, 33, 32, 36, 20, 1, 74], addr30⟩⟩
  | 31 => ⟨10, some ⟨scheme31, [16, 32, 0, 30, 4, 34, 41, 20, 51], addr31⟩⟩
  | 32 => ⟨10, some ⟨scheme32, [16, 27, 30, 51, 75, 7, 2, 28, 59, 44, 72, 32, 56], addr32⟩⟩
  | 37 => ⟨10, some ⟨scheme37, [16, 30, 27, 37, 33, 53, 0, 75, 20, 7], addr37⟩⟩
  | 42 => ⟨10, some ⟨scheme42, [16, 33, 41, 7, 11, 32, 51, 0], addr42⟩⟩
  | 44 => ⟨10, some ⟨scheme44, [16, 30, 75, 32, 21, 59, 51, 12, 7, 28, 56], addr44⟩⟩
  | 45 => ⟨10, some ⟨scheme45, [16, 30, 4, 11, 0, 51, 22, 76, 64, 70, 32, 69, 77, 78, 49, 63, 47, 2, 13, 17, 72, 79, 80, 81], addr45⟩⟩
  | 46 => ⟨10, some ⟨scheme46, [16, 31, 27, 0, 37, 38, 33, 41, 11, 82], addr46⟩⟩
  | 48 => ⟨10, some ⟨scheme48, [16, 30, 32, 20, 41, 0, 33, 7, 27], addr48⟩⟩
  | 49 => ⟨10, some ⟨scheme49, [16, 33, 11, 41, 61, 21, 32, 0, 12], addr49⟩⟩
  | 51 => ⟨15, some ⟨scheme51, [0, 27, 28, 1, 29, 2, 30, 31, 32, 3, 4], addr51⟩⟩
  | 52 => ⟨15, some ⟨scheme52, [1, 31, 29, 30, 4, 33, 34, 35, 5, 27], addr52⟩⟩
  | 53 => ⟨15, some ⟨scheme53, [1, 31, 30, 29, 33, 4, 34, 36, 2, 6], addr53⟩⟩
  | 54 => ⟨15, some ⟨scheme54, [1, 29, 0, 33, 2, 28, 27, 30, 37, 3], addr54⟩⟩
  | 55 => ⟨15, some ⟨scheme55, [0, 7, 29, 4, 30, 33, 36, 31, 8, 38, 9], addr55⟩⟩
  | 56 => ⟨15, some ⟨scheme56, [7, 29, 10, 4, 33, 30, 31, 11, 2, 34, 39, 40, 37, 35], addr56⟩⟩
  | 59 => ⟨15, some ⟨scheme59, [7, 29, 4, 34, 30, 33, 31, 37, 0, 12, 39, 13, 36], addr59⟩⟩
  | 60 => ⟨15, some ⟨scheme60, [7, 30, 39, 27, 2, 31], addr60⟩⟩
  | 61 => ⟨15, some ⟨scheme61, [10, 3, 29, 30, 0, 1, 41, 32, 33, 42], addr61⟩⟩
  | 62 => ⟨15, some ⟨scheme62, [7, 29, 13, 39, 4, 33, 30, 31, 0, 1, 43, 37, 44, 14, 15, 45, 34, 46, 11], addr62⟩⟩
  | 65 => ⟨15, some ⟨scheme65, [10, 0, 30, 11, 7, 43], addr65⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0xa9000000470100004602000045040000440800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004310]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[3, 1, 0, 2, 3, 0, 1, 0, 2, 3, 0, 1, 3], [(6, 7), (3, 2), (2, 3), (2, 1), (2, 0), (3, 2)]⟩

end Levine.ChartWalshPrice.SignedPivot5_620

namespace Levine.ChartWalshPrice.SignedPivot5_620

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 620 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_620
