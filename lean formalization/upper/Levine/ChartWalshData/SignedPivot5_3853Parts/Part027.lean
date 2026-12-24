import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot5_3853Parts.Part026

namespace Levine.ChartWalshPrice.SignedPivot5_3853

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_49e382c51b318264

def addr1 : ℕ → ℕ := fun j => match j with
      | 14 => 65640
      | 24 => 65768
      | 26 => 65720
      | 30 => 65641
      | _ => 0

abbrev scheme2 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_2d927df409d12bf2

def addr2 : ℕ → ℕ := fun j => match j with
      | 5 => 65576
      | 21 => 65577
      | _ => 0

abbrev scheme3 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_5ae4b0a30bebaa97

def addr3 : ℕ → ℕ := fun j => readGuide #[0x1401800000000000100780000000000010079000100380001000800000000] (j % 9)

abbrev scheme6 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_3c521acf51c3b077

def addr6 : ℕ → ℕ := fun j => readGuide #[0x1008a000100c80001400800000000000180080001008800000000] (j % 7)

abbrev scheme7 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_da891ff7f578d1f4

def addr7 : ℕ → ℕ := fun j => match j with
      | 18 => 114712
      | 24 => 65688
      | _ => 0

abbrev scheme8 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_c93b605b1fd9b2ee

def addr8 : ℕ → ℕ := fun j => match j with
      | 7 => 65752
      | 30 => 114696
      | _ => 0

abbrev scheme10 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_797975336f1cab39

def addr10 : ℕ → ℕ := fun j => match j with
      | 2 => 65704
      | 5 => 65624
      | 7 => 65608
      | 31 => 65626
      | _ => 0

abbrev scheme12 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_58b29b87d57a48ef

def addr12 : ℕ → ℕ := fun j => readGuide #[0x100180001c0280001001a0000000000000022000000000000002000000000] (j % 8)

abbrev scheme16 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_a0da6f2c4ce54321

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme18 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_119bb312fbf87acd

def addr18 : ℕ → ℕ := fun j => match j with
      | 245 => 16440
      | 509 => 16442
      | 741 => 16441
      | 1005 => 16443
      | _ => 0

abbrev scheme19 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_4c96c981818fb51c

def addr19 : ℕ → ℕ := fun j => readGuide #[0x80080000401b0000401a0000000000004019000040180000800a00000000] (j % 9)

abbrev scheme20 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_daded06d489ef055

def addr20 : ℕ → ℕ := fun j => match j with
      | 245 => 49160
      | 419 => 16
      | 741 => 49161
      | 931 => 17
      | _ => 0

abbrev scheme22 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_984e5efddf1716ec

abbrev addr22 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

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

def addr31 : ℕ → ℕ := fun j => match j with
      | 178 => 16424
      | 402 => 16392
      | 1010 => 16426
      | _ => 0

abbrev scheme32 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_d9fe6250e4840066

abbrev addr32 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme37 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_156fc901446f52dd

abbrev addr37 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme38 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_0e5d3e81884ba53f

abbrev addr38 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme39 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_d1426d0e510d69d4

abbrev addr39 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme51 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_c1b80de0851c039c

abbrev addr51 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme52 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_7b766df63704c520

abbrev addr52 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme53 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_add71d47759bb606

abbrev addr53 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme54 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_cad6dce33412f368

def addr54 : ℕ → ℕ := fun j => match j with
      | 5722 => 8
      | 32346 => 9
      | _ => 0

abbrev scheme55 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_abd5ac363053f609

abbrev addr55 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme56 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_bb4f27c69104d582

abbrev addr56 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme58 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_c8d970f06907a6d5

abbrev addr58 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme63 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_cb022808c5055314

abbrev addr63 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨5, some ⟨scheme1, [31, 74, 75, 54], addr1⟩⟩
  | 2 => ⟨5, some ⟨scheme2, [31, 75, 74, 56, 54], addr2⟩⟩
  | 3 => ⟨5, some ⟨scheme3, [31, 74, 75], addr3⟩⟩
  | 6 => ⟨5, some ⟨scheme6, [31, 54, 3, 74, 75], addr6⟩⟩
  | 7 => ⟨5, some ⟨scheme7, [31, 74, 75], addr7⟩⟩
  | 8 => ⟨5, some ⟨scheme8, [31, 74, 2, 76, 54], addr8⟩⟩
  | 10 => ⟨5, some ⟨scheme10, [31, 76, 72], addr10⟩⟩
  | 12 => ⟨5, some ⟨scheme12, [31, 76, 73, 77, 78], addr12⟩⟩
  | 16 => ⟨10, some ⟨scheme16, [2, 74, 12, 75, 76, 31, 7, 77, 78, 79, 80, 81, 82, 83, 3, 84, 85], addr16⟩⟩
  | 18 => ⟨10, some ⟨scheme18, [0, 3, 84, 86, 87, 88, 18, 89, 7, 12, 32, 33, 90, 91, 92, 93, 94, 95, 96], addr18⟩⟩
  | 19 => ⟨10, some ⟨scheme19, [0, 74, 3, 2, 6, 84, 97, 98, 34, 99, 13, 86, 100, 95, 93, 101, 102, 103, 82, 87, 35, 104, 105, 106, 107, 25, 17, 85, 36, 37, 108, 109, 110, 111, 112, 113], addr19⟩⟩
  | 20 => ⟨10, some ⟨scheme20, [2, 74, 3, 102, 103, 93, 99, 101, 38, 39, 86, 75, 114, 13, 18, 78, 115, 116], addr20⟩⟩
  | 22 => ⟨10, some ⟨scheme22, [0, 74, 84, 3, 111, 81, 107, 2, 98, 40, 117, 99, 87, 41, 118, 119, 82, 101, 104, 76, 97, 42, 43, 44, 45, 46, 120, 121, 122, 4, 90, 47, 123, 85, 86, 124, 125, 126, 94, 92, 112, 93, 48, 49, 50, 51, 52, 53, 127, 128, 129, 130, 131, 132, 133, 134], addr22⟩⟩
  | 23 => ⟨10, some ⟨scheme23, [31, 75, 2, 74, 90, 93, 135, 136, 7, 99, 0, 92], addr23⟩⟩
  | 24 => ⟨10, some ⟨scheme24, [31, 74, 84, 32, 89, 54, 90, 75, 2, 103, 137, 138], addr24⟩⟩
  | 25 => ⟨10, some ⟨scheme25, [31, 75, 2, 118, 137, 84, 54, 74, 139, 140, 97, 90, 111, 141, 81, 87], addr25⟩⟩
  | 28 => ⟨10, some ⟨scheme28, [31, 74, 2, 137, 76, 111, 55, 54, 142, 56, 143], addr28⟩⟩
  | 29 => ⟨10, some ⟨scheme29, [31, 75, 2, 86, 74, 46, 90, 99, 143, 3, 54, 78], addr29⟩⟩
  | 30 => ⟨10, some ⟨scheme30, [2, 74, 76, 137, 0, 103, 98, 77, 140, 123, 144, 31, 86, 125, 109, 102, 75, 57, 58], addr30⟩⟩
  | 31 => ⟨10, some ⟨scheme31, [0, 3, 74, 142, 31, 93, 84, 10, 114, 132, 56, 92, 103, 106, 59, 60, 145, 146, 147, 148, 149, 111, 137, 76, 138, 98, 97, 100, 126, 61, 62, 63, 64, 65, 66, 150, 151], addr31⟩⟩
  | 32 => ⟨10, some ⟨scheme32, [31, 74, 2, 63, 142, 102, 146, 137, 9, 81, 118, 109, 75, 67, 103, 86, 143], addr32⟩⟩
  | 37 => ⟨10, some ⟨scheme37, [54, 74, 31, 76, 92, 7, 137, 142, 91, 89, 102, 111, 103, 85, 2, 87, 84, 152], addr37⟩⟩
  | 38 => ⟨10, some ⟨scheme38, [0, 3, 75, 93, 114, 18, 142, 68, 153, 2, 110, 90, 148, 84, 69, 154, 155, 76, 111, 7, 17, 150, 138], addr38⟩⟩
  | 39 => ⟨10, some ⟨scheme39, [54, 74, 2, 3, 114, 142, 156, 31, 83, 70, 71, 76, 92, 103, 49, 77], addr39⟩⟩
  | 51 => ⟨15, some ⟨scheme51, [0, 74, 75, 1, 76, 2, 77, 3, 78, 4, 79, 80, 81, 82, 83, 84, 5, 6, 85, 86, 87, 88, 7, 89, 90, 91], addr51⟩⟩
  | 52 => ⟨15, some ⟨scheme52, [0, 2, 76, 86, 92], addr52⟩⟩
  | 53 => ⟨15, some ⟨scheme53, [2, 7, 78, 74, 92], addr53⟩⟩
  | 54 => ⟨15, some ⟨scheme54, [3, 80, 83, 2, 93, 8, 76, 86, 9, 78, 94, 10, 11, 4, 12, 95, 96, 13, 97, 14, 15, 98], addr54⟩⟩
  | 55 => ⟨15, some ⟨scheme55, [0, 3, 76, 93, 2, 5, 16, 79, 17, 18, 1, 19, 92, 99], addr55⟩⟩
  | 56 => ⟨15, some ⟨scheme56, [2, 76, 92, 95], addr56⟩⟩
  | 58 => ⟨15, some ⟨scheme58, [0, 2, 76, 93, 3, 77, 82, 20, 21, 15, 78, 95, 14, 22, 13, 92, 23, 24, 25, 100, 101, 102, 86, 103, 74, 26, 104, 105, 27, 106], addr58⟩⟩
  | 63 => ⟨15, some ⟨scheme63, [3, 2, 76, 86, 19, 78, 16, 80, 28, 94, 29, 107, 30], addr63⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x20009000000470100004602000045040000440800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004310]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[2, 1, 3, 1, 2], [(8, 6), (8, 3), (0, 3)]⟩

end Levine.ChartWalshPrice.SignedPivot5_3853

namespace Levine.ChartWalshPrice.SignedPivot5_3853

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 3853 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_3853

namespace Levine.ChartWalshPrice.SignedPivot5_3853

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent1 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[0, 1, 2, 1, 3, 0, 1, 0, 2, 3, 0, 1, 0, 3, 1, 2], [(8, 6), (8, 4), (8, 3), (7, 4), (5, 4), (2, 1), (1, 3), (1, 2), (2, 1), (0, 3)]⟩

end Levine.ChartWalshPrice.SignedPivot5_3853
