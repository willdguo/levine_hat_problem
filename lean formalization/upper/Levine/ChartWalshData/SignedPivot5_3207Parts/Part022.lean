import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot5_3207Parts.Part021

namespace Levine.ChartWalshPrice.SignedPivot5_3207

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_49e382c51b318264

def addr1 : ℕ → ℕ := fun j => readGuide #[0x4004000000000000000000000000000000000000405c0000400c00000020000000000000405d0000400500000000] (j % 15)

abbrev scheme2 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_2d927df409d12bf2

abbrev addr2 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme3 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_5ae4b0a30bebaa97

def addr3 : ℕ → ℕ := fun j => match j with
      | 23 => 24580
      | _ => 0

abbrev scheme4 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_f6094f9987daf65a

def addr4 : ℕ → ℕ := fun j => match j with
      | 3 => 24596
      | 14 => 32796
      | 21 => 32780
      | 27 => 24628
      | _ => 0

abbrev scheme5 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_eb24167f504fc793

def addr5 : ℕ → ℕ := fun j => readGuide #[0x601c00000000000080140000602c00004014000000000000000000000000000000000000000000004024] (j % 11)

abbrev scheme8 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_c93b605b1fd9b2ee

def addr8 : ℕ → ℕ := fun j => match j with
      | 21 => 16444
      | _ => 0

abbrev scheme10 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_797975336f1cab39

def addr10 : ℕ → ℕ := fun j => readGuide #[0x300000000000004044000080040000404c0000401c0000002800000000] (j % 10)

abbrev scheme12 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_58b29b87d57a48ef

def addr12 : ℕ → ℕ := fun j => match j with
      | 1 => 16468
      | 11 => 16436
      | 26 => 24612
      | _ => 0

abbrev scheme13 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_35f4487630c06014

def addr13 : ℕ → ℕ := fun j => match j with
      | 7 => 24588
      | 9 => 56
      | 11 => 16428
      | 18 => 64
      | _ => 0

abbrev scheme16 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_a0da6f2c4ce54321

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme17 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_374ef983d9565a69

def addr17 : ℕ → ℕ := fun j => match j with
      | 340 => 44
      | 468 => 20
      | 475 => 36
      | _ => 0

abbrev scheme18 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_119bb312fbf87acd

def addr18 : ℕ → ℕ := fun j => match j with
      | 675 => 84
      | _ => 0

abbrev scheme19 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_4c96c981818fb51c

abbrev addr19 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme21 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_0d5e2a435eb1064c

abbrev addr21 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme23 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_353dd0886b3d4990

abbrev addr23 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme24 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_44d4236c8fc4550c

def addr24 : ℕ → ℕ := fun j => match j with
      | 675 => 60
      | _ => 0

abbrev scheme25 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_efbc0c7b950541fd

abbrev addr25 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme28 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_0dab9aff07dcd58f

def addr28 : ℕ → ℕ := fun j => match j with
      | 714 => 1
      | _ => 0

abbrev scheme29 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_2efab75a173da6d2

def addr29 : ℕ → ℕ := fun j => match j with
      | 702 => 52
      | _ => 0

abbrev scheme30 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_c8a6a1a7c3b7efdc

def addr30 : ℕ → ℕ := fun j => match j with
      | 422 => 4
      | 702 => 68
      | _ => 0

abbrev scheme31 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_4df8334e8aad2759

def addr31 : ℕ → ℕ := fun j => readGuide #[0x80000000c000000100000004c00000018] (j % 6)

abbrev scheme32 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_d9fe6250e4840066

def addr32 : ℕ → ℕ := fun j => match j with
      | 169 => 8196
      | 293 => 8204
      | 453 => 28
      | _ => 0

abbrev scheme33 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_84cf65793e980f1e

abbrev addr33 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme34 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_694ae238423bcf39

abbrev addr34 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme35 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_072e2370826cd158

abbrev addr35 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme36 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_9b9cc300c232141d

abbrev addr36 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme37 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_156fc901446f52dd

abbrev addr37 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme42 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_fda2dabb4b92f0d2

abbrev addr42 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme43 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_96068c40f3e8b8e8

abbrev addr43 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme48 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_4c79ccf170069607

abbrev addr48 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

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

abbrev scheme59 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_752e9947e1b09041

abbrev addr59 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme65 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_ad93288ab2c11d51

abbrev addr65 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨5, some ⟨scheme1, [33, 35, 53, 54, 55, 56], addr1⟩⟩
  | 2 => ⟨5, some ⟨scheme2, [14, 2, 53, 8, 54, 55], addr2⟩⟩
  | 3 => ⟨5, some ⟨scheme3, [33, 7, 53, 5, 14, 27, 54, 55, 57, 58, 59], addr3⟩⟩
  | 4 => ⟨5, some ⟨scheme4, [20, 53, 18, 57, 59, 54, 60, 61, 62], addr4⟩⟩
  | 5 => ⟨5, some ⟨scheme5, [33, 30, 53, 63, 57, 59, 62, 54, 64], addr5⟩⟩
  | 8 => ⟨5, some ⟨scheme8, [33, 63, 36, 20, 53, 59, 54, 65, 66], addr8⟩⟩
  | 10 => ⟨5, some ⟨scheme10, [20, 53, 14, 64, 59, 62, 55, 66, 67], addr10⟩⟩
  | 12 => ⟨5, some ⟨scheme12, [20, 8, 53, 25, 54, 55, 66], addr12⟩⟩
  | 13 => ⟨5, some ⟨scheme13, [20, 7, 53, 58, 54, 55], addr13⟩⟩
  | 16 => ⟨10, some ⟨scheme16, [7, 53, 0, 1, 54, 55, 56, 2, 57, 11, 58, 59, 60], addr16⟩⟩
  | 17 => ⟨10, some ⟨scheme17, [7, 53, 61, 55, 12, 13, 11, 57, 60, 14, 15, 16, 17], addr17⟩⟩
  | 18 => ⟨10, some ⟨scheme18, [0, 53, 7, 61, 62, 18, 19, 63, 54, 20, 21, 64, 22, 23, 24, 65], addr18⟩⟩
  | 19 => ⟨10, some ⟨scheme19, [20, 62, 61, 25, 1, 26, 27, 28, 7, 53, 66, 5, 21], addr19⟩⟩
  | 21 => ⟨10, some ⟨scheme21, [20, 53, 0, 62, 66, 54, 29, 30, 31, 61, 67, 25, 4, 32], addr21⟩⟩
  | 23 => ⟨10, some ⟨scheme23, [20, 53, 61, 56, 33, 68, 11, 60, 69, 34, 67, 35], addr23⟩⟩
  | 24 => ⟨10, some ⟨scheme24, [0, 53, 20, 57, 63, 36, 67, 54, 37, 38, 60, 34, 4], addr24⟩⟩
  | 25 => ⟨10, some ⟨scheme25, [20, 53, 62, 34, 59, 39, 40, 70, 61, 7, 71, 69], addr25⟩⟩
  | 28 => ⟨10, some ⟨scheme28, [20, 53, 61, 25, 39, 11, 65, 71, 41, 42], addr28⟩⟩
  | 29 => ⟨10, some ⟨scheme29, [20, 53, 8, 61, 25, 71, 37, 54, 64, 72, 7, 62, 43, 34, 18, 73], addr29⟩⟩
  | 30 => ⟨10, some ⟨scheme30, [20, 53, 37, 61, 54, 72, 71, 25, 67, 64, 44, 8, 7, 34, 45, 74], addr30⟩⟩
  | 31 => ⟨10, some ⟨scheme31, [20, 62, 8, 61, 65, 69, 7, 75, 71, 25, 53, 54, 72, 1, 37, 42, 74, 63, 46, 76], addr31⟩⟩
  | 32 => ⟨10, some ⟨scheme32, [20, 71, 8, 61, 7, 69, 72, 47, 77, 78, 74, 53, 48, 60, 63, 49, 79, 80, 81], addr32⟩⟩
  | 33 => ⟨10, some ⟨scheme33, [20, 61, 53, 69, 7, 34, 67], addr33⟩⟩
  | 34 => ⟨10, some ⟨scheme34, [20, 61, 53, 69, 15, 18, 34], addr34⟩⟩
  | 35 => ⟨10, some ⟨scheme35, [20, 53, 61, 29, 69, 67, 50, 82, 7, 27], addr35⟩⟩
  | 36 => ⟨10, some ⟨scheme36, [20, 61, 53, 65, 7, 34, 71, 67, 56], addr36⟩⟩
  | 37 => ⟨10, some ⟨scheme37, [20, 54, 8, 72, 56, 7, 69, 11, 71, 51, 78, 74, 61, 52], addr37⟩⟩
  | 42 => ⟨10, some ⟨scheme42, [14, 57, 6, 65, 8, 2, 7, 37, 35, 69, 54, 71, 78], addr42⟩⟩
  | 43 => ⟨10, some ⟨scheme43, [27, 53, 59, 57, 20, 65, 54, 71, 69, 7], addr43⟩⟩
  | 48 => ⟨10, some ⟨scheme48, [20, 54, 8, 59, 62, 7, 69, 71, 76], addr48⟩⟩
  | 51 => ⟨15, some ⟨scheme51, [0, 53, 54, 1, 55, 2, 3, 4], addr51⟩⟩
  | 52 => ⟨15, some ⟨scheme52, [0, 53, 54, 1, 55, 5, 56, 6, 7], addr52⟩⟩
  | 53 => ⟨15, some ⟨scheme53, [7, 54, 6, 55, 8, 57, 58, 5, 59], addr53⟩⟩
  | 54 => ⟨15, some ⟨scheme54, [7, 55, 8, 54, 58, 6, 9, 60, 61], addr54⟩⟩
  | 55 => ⟨15, some ⟨scheme55, [0, 55, 6, 1, 54, 58, 7, 4, 2, 62], addr55⟩⟩
  | 56 => ⟨15, some ⟨scheme56, [0, 55, 6, 7, 58, 61, 54, 5], addr56⟩⟩
  | 57 => ⟨15, some ⟨scheme57, [1, 55, 6, 7, 63, 5, 61], addr57⟩⟩
  | 59 => ⟨15, some ⟨scheme59, [1, 55, 8, 63, 57, 7, 64, 61], addr59⟩⟩
  | 65 => ⟨15, some ⟨scheme65, [7, 8, 2, 55, 5, 6, 63, 65, 66, 0, 61, 10], addr65⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0xa005000000470100004602000045040000440800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004310]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[0, 1, 3, 1, 0, 2, 1, 3, 1, 2], [(8, 7), (8, 5), (8, 4), (8, 2), (6, 7), (6, 5), (6, 4), (6, 3), (6, 2), (5, 4), (4, 5), (5, 4), (1, 2), (0, 3)]⟩

end Levine.ChartWalshPrice.SignedPivot5_3207

namespace Levine.ChartWalshPrice.SignedPivot5_3207

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 3207 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_3207
