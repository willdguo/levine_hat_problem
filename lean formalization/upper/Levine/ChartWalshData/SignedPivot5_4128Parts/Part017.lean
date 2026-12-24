import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot5_4128Parts.Part016

namespace Levine.ChartWalshPrice.SignedPivot5_4128

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_49e382c51b318264

abbrev addr1 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme2 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_2d927df409d12bf2

def addr2 : ℕ → ℕ := fun j => readGuide #[0x40000000c00000000000000080000001c00000014] (j % 8)

abbrev scheme3 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_5ae4b0a30bebaa97

def addr3 : ℕ → ℕ := fun j => match j with
      | 13 => 16
      | 18 => 24
      | _ => 0

abbrev scheme4 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_f6094f9987daf65a

abbrev addr4 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme5 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_eb24167f504fc793

abbrev addr5 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme6 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_3c521acf51c3b077

abbrev addr6 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme7 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_da891ff7f578d1f4

def addr7 : ℕ → ℕ := fun j => match j with
      | 18 => 32
      | 22 => 33
      | _ => 0

abbrev scheme8 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_c93b605b1fd9b2ee

abbrev addr8 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme9 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_27c4a59f3b67151c

abbrev addr9 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme14 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_723a594ee5f789cb

def addr14 : ℕ → ℕ := fun j => match j with
      | 18 => 40
      | 22 => 41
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

abbrev addr27 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme29 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_2efab75a173da6d2

abbrev addr29 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme30 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_c8a6a1a7c3b7efdc

abbrev addr30 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme34 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_694ae238423bcf39

abbrev addr34 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme38 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_0e5d3e81884ba53f

abbrev addr38 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme39 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_d1426d0e510d69d4

abbrev addr39 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme40 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_06c677eafbcad22d

abbrev addr40 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme41 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_172027e28ca49665

abbrev addr41 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme44 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_23957ec2b40e6d98

abbrev addr44 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme45 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_57e3bb642577d9b2

abbrev addr45 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme46 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_8562b9766fc223f0

abbrev addr46 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme47 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_1f04745d9d78325c

abbrev addr47 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme50 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_c752766b5cd0b0d2

abbrev addr50 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme51 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_c1b80de0851c039c

abbrev addr51 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme52 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_7b766df63704c520

abbrev addr52 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme53 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_add71d47759bb606

abbrev addr53 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme55 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_abd5ac363053f609

abbrev addr55 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme56 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_bb4f27c69104d582

abbrev addr56 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme57 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_5331d0bc661c15cd

abbrev addr57 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme59 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_752e9947e1b09041

abbrev addr59 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme60 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_56e44372f6c2d7d2

abbrev addr60 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme62 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_03a8f1843ae8d967

abbrev addr62 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme63 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_cb022808c5055314

abbrev addr63 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme64 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_4f46b51953ba5cbd

abbrev addr64 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨5, some ⟨scheme1, [6, 3, 31, 29, 32], addr1⟩⟩
  | 2 => ⟨5, some ⟨scheme2, [16, 33, 6, 34], addr2⟩⟩
  | 3 => ⟨5, some ⟨scheme3, [18, 33, 15, 16, 34], addr3⟩⟩
  | 4 => ⟨5, some ⟨scheme4, [6, 33, 0, 35], addr4⟩⟩
  | 5 => ⟨5, some ⟨scheme5, [6, 33, 17, 28, 1, 30], addr5⟩⟩
  | 6 => ⟨5, some ⟨scheme6, [6, 33, 24, 19], addr6⟩⟩
  | 7 => ⟨5, some ⟨scheme7, [16, 33, 36], addr7⟩⟩
  | 8 => ⟨5, some ⟨scheme8, [16, 33, 29, 35], addr8⟩⟩
  | 9 => ⟨5, some ⟨scheme9, [6, 33, 3, 21, 35, 37], addr9⟩⟩
  | 14 => ⟨5, some ⟨scheme14, [16, 33], addr14⟩⟩
  | 15 => ⟨5, some ⟨scheme15, [6, 33], addr15⟩⟩
  | 16 => ⟨10, some ⟨scheme16, [6, 3, 31, 32, 33, 34, 2, 35, 36, 37, 38, 39, 40, 41, 42, 0, 43, 15, 16, 44, 45, 46], addr16⟩⟩
  | 17 => ⟨10, some ⟨scheme17, [6, 41, 16, 39, 47, 48, 37, 17, 49, 31], addr17⟩⟩
  | 18 => ⟨10, some ⟨scheme18, [6, 41, 50, 18, 31, 46, 44, 42, 48, 19], addr18⟩⟩
  | 19 => ⟨10, some ⟨scheme19, [6, 41, 19, 17, 31, 50, 20, 51, 15, 44, 48, 21, 1], addr19⟩⟩
  | 20 => ⟨10, some ⟨scheme20, [6, 41, 15, 44, 52, 36, 53, 50, 47, 19, 54, 55, 56, 16], addr20⟩⟩
  | 21 => ⟨10, some ⟨scheme21, [16, 41, 47, 50, 6, 1, 39, 57, 52, 31, 42], addr21⟩⟩
  | 22 => ⟨10, some ⟨scheme22, [6, 41, 16, 58, 0, 47, 31, 59, 46], addr22⟩⟩
  | 23 => ⟨10, some ⟨scheme23, [6, 3, 48, 47, 31, 57, 41, 60, 61, 62, 63], addr23⟩⟩
  | 24 => ⟨10, some ⟨scheme24, [6, 41, 47, 16, 34, 52, 2, 64, 65, 66, 67, 68, 19, 57, 69, 49, 44, 70], addr24⟩⟩
  | 25 => ⟨10, some ⟨scheme25, [16, 41, 15, 3, 70, 54, 9, 19, 49, 67, 22, 50, 47, 69, 55, 18, 60, 62, 71], addr25⟩⟩
  | 27 => ⟨10, some ⟨scheme27, [16, 41, 3, 50, 68, 23, 70, 42, 6, 47, 38, 32, 43], addr27⟩⟩
  | 29 => ⟨10, some ⟨scheme29, [6, 41, 56, 24, 49, 48, 16, 60, 69], addr29⟩⟩
  | 30 => ⟨10, some ⟨scheme30, [18, 50, 41, 3, 16, 68, 6, 57, 9, 69, 72, 1, 47, 12, 31, 25], addr30⟩⟩
  | 34 => ⟨10, some ⟨scheme34, [16, 48, 44, 3, 0, 12, 43, 61, 55, 6, 52, 23, 19], addr34⟩⟩
  | 38 => ⟨10, some ⟨scheme38, [6, 41, 43, 39, 16, 49, 44, 26, 33, 18, 61, 47, 34], addr38⟩⟩
  | 39 => ⟨10, some ⟨scheme39, [6, 41, 3, 50, 70, 0, 44, 35, 39, 47, 62, 9, 25, 63, 16], addr39⟩⟩
  | 40 => ⟨10, some ⟨scheme40, [16, 41, 50, 19, 52, 39, 26, 44, 6, 69, 70, 67, 47], addr40⟩⟩
  | 41 => ⟨10, some ⟨scheme41, [6, 41, 50, 57, 52, 39, 16, 17, 32, 49, 31], addr41⟩⟩
  | 44 => ⟨10, some ⟨scheme44, [6, 48, 44, 36, 33, 3, 0, 46, 47, 41, 19, 50, 56], addr44⟩⟩
  | 45 => ⟨10, some ⟨scheme45, [6, 48, 16, 43, 9, 50, 73, 55, 41, 63, 27, 14, 70], addr45⟩⟩
  | 46 => ⟨10, some ⟨scheme46, [16, 41, 50, 19, 44, 31, 47, 3, 0, 49, 70, 46, 74, 75], addr46⟩⟩
  | 47 => ⟨10, some ⟨scheme47, [6, 68, 41, 16, 44, 48, 46, 50, 18, 76], addr47⟩⟩
  | 50 => ⟨10, some ⟨scheme50, [6, 50, 48, 28, 26, 77, 59, 47, 41, 43, 31, 55], addr50⟩⟩
  | 51 => ⟨15, some ⟨scheme51, [0, 31, 1, 32, 2, 33, 34, 35, 3, 36], addr51⟩⟩
  | 52 => ⟨15, some ⟨scheme52, [0, 31, 32, 4, 3, 5, 34, 37, 6, 38, 7, 8, 33], addr52⟩⟩
  | 53 => ⟨15, some ⟨scheme53, [0, 3, 2, 32, 31, 34, 9, 6, 39, 38, 7, 40, 1], addr53⟩⟩
  | 55 => ⟨15, some ⟨scheme55, [6, 39, 3, 35, 34, 10, 11, 2], addr55⟩⟩
  | 56 => ⟨15, some ⟨scheme56, [6, 3, 39, 41, 31, 12, 33, 42], addr56⟩⟩
  | 57 => ⟨15, some ⟨scheme57, [6, 3, 39, 34, 35, 9, 33, 38, 32, 43, 2], addr57⟩⟩
  | 59 => ⟨15, some ⟨scheme59, [3, 34, 39, 0, 43, 38, 32, 44], addr59⟩⟩
  | 60 => ⟨15, some ⟨scheme60, [0, 39, 3, 34, 33, 35, 13, 2, 38], addr60⟩⟩
  | 62 => ⟨15, some ⟨scheme62, [0, 39, 3, 38, 33, 9, 45, 11, 34, 32, 43, 14], addr62⟩⟩
  | 63 => ⟨15, some ⟨scheme63, [6, 3, 32, 45, 5, 43, 35, 7], addr63⟩⟩
  | 64 => ⟨15, some ⟨scheme64, [6, 34, 39, 2, 46, 31, 41, 37, 47, 33, 32], addr64⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x2005000000470100004602000045040000440800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004310]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[0, 1, 2, 1, 0, 3, 1, 2, 3, 0, 1, 0, 2, 3, 1, 3], [(7, 4), (6, 8), (6, 5), (6, 1), (4, 7), (7, 4), (3, 2), (3, 1), (0, 2), (0, 1)]⟩

end Levine.ChartWalshPrice.SignedPivot5_4128

namespace Levine.ChartWalshPrice.SignedPivot5_4128

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 4128 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_4128
