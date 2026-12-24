import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot5_2818Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot5_2818

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot5_2818


namespace Levine.ChartWalshPrice.SignedPivot5_2818

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 5 2818 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot5_2818


namespace Levine.ChartWalshPrice.SignedPivot5_2818

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_49e382c51b318264

def addr1 : ℕ → ℕ := fun j => match j with
      | 12 => 6
      | 13 => 8
      | 22 => 10
      | 30 => 12
      | _ => 0

abbrev scheme2 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_2d927df409d12bf2

def addr2 : ℕ → ℕ := fun j => match j with
      | 28 => 14
      | _ => 0

abbrev scheme4 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_f6094f9987daf65a

abbrev addr4 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme6 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_3c521acf51c3b077

def addr6 : ℕ → ℕ := fun j => match j with
      | 26 => 16
      | 28 => 18
      | 30 => 19
      | _ => 0

abbrev scheme8 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_c93b605b1fd9b2ee

abbrev addr8 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme9 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_27c4a59f3b67151c

def addr9 : ℕ → ℕ := fun j => match j with
      | 26 => 20
      | _ => 0

abbrev scheme10 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_797975336f1cab39

def addr10 : ℕ → ℕ := fun j => match j with
      | 31 => 22
      | _ => 0

abbrev scheme12 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_58b29b87d57a48ef

abbrev addr12 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme14 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_723a594ee5f789cb

abbrev addr14 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme16 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_a0da6f2c4ce54321

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme17 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_374ef983d9565a69

abbrev addr17 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme18 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_119bb312fbf87acd

def addr18 : ℕ → ℕ := fun j => match j with
      | 220 => 1
      | 935 => 2
      | 997 => 3
      | _ => 0

abbrev scheme19 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_4c96c981818fb51c

abbrev addr19 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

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

abbrev scheme31 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_4df8334e8aad2759

abbrev addr31 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme34 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_694ae238423bcf39

abbrev addr34 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme36 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_9b9cc300c232141d

def addr36 : ℕ → ℕ := fun j => match j with
      | 730 => 4
      | _ => 0

abbrev scheme38 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_0e5d3e81884ba53f

abbrev addr38 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme39 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_d1426d0e510d69d4

abbrev addr39 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme40 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_06c677eafbcad22d

abbrev addr40 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme42 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_fda2dabb4b92f0d2

abbrev addr42 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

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

abbrev scheme62 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_03a8f1843ae8d967

abbrev addr62 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨5, some ⟨scheme1, [6, 7, 0], addr1⟩⟩
  | 2 => ⟨5, some ⟨scheme2, [7], addr2⟩⟩
  | 4 => ⟨5, some ⟨scheme4, [7], addr4⟩⟩
  | 6 => ⟨5, some ⟨scheme6, [6, 0], addr6⟩⟩
  | 8 => ⟨5, some ⟨scheme8, [6], addr8⟩⟩
  | 9 => ⟨5, some ⟨scheme9, [6], addr9⟩⟩
  | 10 => ⟨5, some ⟨scheme10, [6, 7], addr10⟩⟩
  | 12 => ⟨5, some ⟨scheme12, [6, 8], addr12⟩⟩
  | 14 => ⟨5, some ⟨scheme14, [6, 9], addr14⟩⟩
  | 16 => ⟨10, some ⟨scheme16, [0, 10], addr16⟩⟩
  | 17 => ⟨10, some ⟨scheme17, [0, 10], addr17⟩⟩
  | 18 => ⟨10, some ⟨scheme18, [0, 10, 2, 3], addr18⟩⟩
  | 19 => ⟨10, some ⟨scheme19, [10, 0, 4, 5], addr19⟩⟩
  | 23 => ⟨10, some ⟨scheme23, [0, 10], addr23⟩⟩
  | 24 => ⟨10, some ⟨scheme24, [0, 10], addr24⟩⟩
  | 25 => ⟨10, some ⟨scheme25, [0, 10], addr25⟩⟩
  | 27 => ⟨10, some ⟨scheme27, [0, 11], addr27⟩⟩
  | 29 => ⟨10, some ⟨scheme29, [0, 10], addr29⟩⟩
  | 30 => ⟨10, some ⟨scheme30, [0, 10], addr30⟩⟩
  | 31 => ⟨10, some ⟨scheme31, [10, 6, 0], addr31⟩⟩
  | 34 => ⟨10, some ⟨scheme34, [6, 10, 0], addr34⟩⟩
  | 36 => ⟨10, some ⟨scheme36, [6, 10, 12, 13, 0], addr36⟩⟩
  | 38 => ⟨10, some ⟨scheme38, [6, 10, 0], addr38⟩⟩
  | 39 => ⟨10, some ⟨scheme39, [10, 0], addr39⟩⟩
  | 40 => ⟨10, some ⟨scheme40, [10, 0], addr40⟩⟩
  | 42 => ⟨10, some ⟨scheme42, [0, 10], addr42⟩⟩
  | 51 => ⟨15, some ⟨scheme51, [0, 10, 1, 11], addr51⟩⟩
  | 52 => ⟨15, some ⟨scheme52, [0], addr52⟩⟩
  | 53 => ⟨15, some ⟨scheme53, [0], addr53⟩⟩
  | 54 => ⟨15, some ⟨scheme54, [1, 10, 0, 11], addr54⟩⟩
  | 55 => ⟨15, some ⟨scheme55, [0, 11, 2], addr55⟩⟩
  | 56 => ⟨15, some ⟨scheme56, [0], addr56⟩⟩
  | 57 => ⟨15, some ⟨scheme57, [0], addr57⟩⟩
  | 58 => ⟨15, some ⟨scheme58, [0, 11, 2], addr58⟩⟩
  | 62 => ⟨15, some ⟨scheme62, [0, 11, 2], addr62⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x7]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[0, 3, 0], [(6, 8), (6, 7), (6, 0), (5, 6), (5, 4), (4, 8), (4, 7), (4, 0), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot5_2818


namespace Levine.ChartWalshPrice.SignedPivot5_2818

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 2818 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_2818
