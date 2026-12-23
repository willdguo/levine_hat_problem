import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot5_2297Parts.Part017

namespace Levine.ChartWalshPrice.SignedPivot5_2297

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_49e382c51b318264

def addr1 : ℕ → ℕ := fun j => match j with
      | 1 => 8196
      | 21 => 8
      | _ => 0

abbrev scheme2 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_2d927df409d12bf2

def addr2 : ℕ → ℕ := fun j => match j with
      | 10 => 16
      | 30 => 17
      | _ => 0

abbrev scheme3 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_5ae4b0a30bebaa97

def addr3 : ℕ → ℕ := fun j => match j with
      | 10 => 24
      | 30 => 25
      | _ => 0

abbrev scheme4 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_f6094f9987daf65a

abbrev addr4 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme5 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_eb24167f504fc793

def addr5 : ℕ → ℕ := fun j => match j with
      | 5 => 16388
      | 11 => 16396
      | 12 => 32
      | 13 => 40
      | _ => 0

abbrev scheme8 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_c93b605b1fd9b2ee

abbrev addr8 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme10 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_797975336f1cab39

abbrev addr10 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme12 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_58b29b87d57a48ef

abbrev addr12 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme13 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_35f4487630c06014

abbrev addr13 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme16 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_a0da6f2c4ce54321

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme17 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_374ef983d9565a69

def addr17 : ℕ → ℕ := fun j => match j with
      | 335 => 4
      | _ => 0

abbrev scheme18 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_119bb312fbf87acd

abbrev addr18 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme19 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_4c96c981818fb51c

abbrev addr19 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme21 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_0d5e2a435eb1064c

abbrev addr21 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme23 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_353dd0886b3d4990

abbrev addr23 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme24 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_44d4236c8fc4550c

abbrev addr24 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme25 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_efbc0c7b950541fd

abbrev addr25 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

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
  | 1 => ⟨5, some ⟨scheme1, [2, 5, 35, 36, 37, 38], addr1⟩⟩
  | 2 => ⟨5, some ⟨scheme2, [2, 39, 40, 26, 41, 42], addr2⟩⟩
  | 3 => ⟨5, some ⟨scheme3, [2, 40, 36, 43, 44, 45, 46], addr3⟩⟩
  | 4 => ⟨5, some ⟨scheme4, [2, 39, 0, 43, 40, 47, 48], addr4⟩⟩
  | 5 => ⟨5, some ⟨scheme5, [26, 39, 40, 47, 48, 49], addr5⟩⟩
  | 8 => ⟨5, some ⟨scheme8, [2, 44, 47, 50, 51], addr8⟩⟩
  | 10 => ⟨5, some ⟨scheme10, [2, 51, 46], addr10⟩⟩
  | 12 => ⟨5, some ⟨scheme12, [2, 41, 36, 52, 53], addr12⟩⟩
  | 13 => ⟨5, some ⟨scheme13, [2, 39, 40, 54, 55, 56], addr13⟩⟩
  | 16 => ⟨10, some ⟨scheme16, [2, 35, 1, 36, 37, 0, 23, 24, 38, 39, 40, 8, 41, 42, 43, 25, 44, 45, 46, 47, 48, 49, 50, 51], addr16⟩⟩
  | 17 => ⟨10, some ⟨scheme17, [0, 35, 36, 26, 14, 40, 27, 3, 52, 15, 53, 28, 29, 54, 55, 56], addr17⟩⟩
  | 18 => ⟨10, some ⟨scheme18, [2, 35, 40, 57, 41], addr18⟩⟩
  | 19 => ⟨10, some ⟨scheme19, [2, 40, 35, 58, 43, 45], addr19⟩⟩
  | 21 => ⟨10, some ⟨scheme21, [2, 35, 40, 43, 58, 59, 41, 60, 61], addr21⟩⟩
  | 23 => ⟨10, some ⟨scheme23, [26, 35, 36, 2, 30, 62, 19, 63, 40, 64, 41, 65, 66, 7, 67, 68, 69, 70, 28, 42, 71, 72, 73], addr23⟩⟩
  | 24 => ⟨10, some ⟨scheme24, [2, 40, 43, 35, 41, 44, 31], addr24⟩⟩
  | 25 => ⟨10, some ⟨scheme25, [2, 35, 43, 66, 71, 0], addr25⟩⟩
  | 28 => ⟨10, some ⟨scheme28, [26, 35, 0, 36, 62, 74, 63, 25, 64, 30, 3, 28, 2, 52, 68, 32], addr28⟩⟩
  | 29 => ⟨10, some ⟨scheme29, [2, 40, 35, 0, 37, 70], addr29⟩⟩
  | 30 => ⟨10, some ⟨scheme30, [2, 35, 33, 16, 66, 63, 70, 45, 56], addr30⟩⟩
  | 31 => ⟨10, some ⟨scheme31, [2, 37, 35, 0, 70], addr31⟩⟩
  | 32 => ⟨10, some ⟨scheme32, [2, 44, 16, 35, 41, 49, 70], addr32⟩⟩
  | 33 => ⟨10, some ⟨scheme33, [2, 35, 40, 70, 49, 26], addr33⟩⟩
  | 34 => ⟨10, some ⟨scheme34, [2, 35, 0, 40], addr34⟩⟩
  | 35 => ⟨10, some ⟨scheme35, [2, 35, 34, 57, 40, 41], addr35⟩⟩
  | 36 => ⟨10, some ⟨scheme36, [2, 45, 35, 63, 34], addr36⟩⟩
  | 37 => ⟨10, some ⟨scheme37, [26, 35, 36, 30, 62, 63, 64, 19, 14, 49, 70, 75, 20, 56, 69, 76], addr37⟩⟩
  | 42 => ⟨10, some ⟨scheme42, [2, 40, 70, 16, 35, 41, 42], addr42⟩⟩
  | 43 => ⟨10, some ⟨scheme43, [2, 40, 37, 46], addr43⟩⟩
  | 48 => ⟨10, some ⟨scheme48, [2, 35, 43, 37, 44, 41, 16, 38], addr48⟩⟩
  | 51 => ⟨15, some ⟨scheme51, [0, 35, 1, 36, 37, 38, 39, 40, 2, 3, 4, 41, 42, 5, 6, 43, 44, 45, 46], addr51⟩⟩
  | 52 => ⟨15, some ⟨scheme52, [0, 39, 7, 36, 2, 38, 8, 47, 9, 45, 48, 10, 49, 11, 12, 13, 50], addr52⟩⟩
  | 53 => ⟨15, some ⟨scheme53, [3, 39, 14, 37, 35, 51, 2, 38, 15, 48, 0, 52, 53, 54, 55, 42, 47, 16, 17, 56, 57], addr53⟩⟩
  | 54 => ⟨15, some ⟨scheme54, [3, 39, 41, 14, 17, 0, 37, 16, 58, 38, 7, 59, 52, 18, 19, 40, 60, 61, 20, 62, 6], addr54⟩⟩
  | 55 => ⟨15, some ⟨scheme55, [2, 63, 39, 16, 57], addr55⟩⟩
  | 56 => ⟨15, some ⟨scheme56, [2, 39, 16, 37, 43], addr56⟩⟩
  | 57 => ⟨15, some ⟨scheme57, [2, 49, 39], addr57⟩⟩
  | 59 => ⟨15, some ⟨scheme59, [2, 39, 16, 57, 20], addr59⟩⟩
  | 65 => ⟨15, some ⟨scheme65, [3, 39, 53, 21, 15, 22, 2, 38, 8, 19, 11, 57, 47, 16, 60, 43, 64, 65, 66, 67, 1, 14, 68], addr65⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x2]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[0, 1, 3, 1, 0, 2, 1, 3, 1, 2], [(8, 5), (8, 2), (6, 7), (6, 3), (6, 2), (1, 2), (0, 3)]⟩

end Levine.ChartWalshPrice.SignedPivot5_2297

namespace Levine.ChartWalshPrice.SignedPivot5_2297

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 2297 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_2297
