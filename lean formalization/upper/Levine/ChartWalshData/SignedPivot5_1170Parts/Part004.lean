import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot5_1170Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot5_1170

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot5_1170


namespace Levine.ChartWalshPrice.SignedPivot5_1170

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 5 1170 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot5_1170


namespace Levine.ChartWalshPrice.SignedPivot5_1170

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_49e382c51b318264

def addr1 : ℕ → ℕ := fun j => match j with
      | 13 => 60
      | 29 => 61
      | _ => 0

abbrev scheme3 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_5ae4b0a30bebaa97

def addr3 : ℕ → ℕ := fun j => match j with
      | 5 => 64
      | 12 => 68
      | 28 => 69
      | _ => 0

abbrev scheme4 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_f6094f9987daf65a

def addr4 : ℕ → ℕ := fun j => readGuide #[0x4d00000050000000000000000000000000000000000000004c000000530000004800000000] (j % 10)

abbrev scheme5 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_eb24167f504fc793

def addr5 : ℕ → ℕ := fun j => readGuide #[0x5800000060000000590000005c000000540000005d] (j % 6)

abbrev scheme7 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_da891ff7f578d1f4

def addr7 : ℕ → ℕ := fun j => match j with
      | 5 => 100
      | _ => 0

abbrev scheme8 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_c93b605b1fd9b2ee

def addr8 : ℕ → ℕ := fun j => match j with
      | 5 => 104
      | 26 => 108
      | _ => 0

abbrev scheme9 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_27c4a59f3b67151c

def addr9 : ℕ → ℕ := fun j => match j with
      | 10 => 112
      | 14 => 114
      | 26 => 116
      | 30 => 118
      | _ => 0

abbrev scheme12 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_58b29b87d57a48ef

def addr12 : ℕ → ℕ := fun j => match j with
      | 15 => 120
      | 29 => 124
      | _ => 0

abbrev scheme13 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_35f4487630c06014

def addr13 : ℕ → ℕ := fun j => match j with
      | 29 => 128
      | _ => 0

abbrev scheme16 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_a0da6f2c4ce54321

def addr16 : ℕ → ℕ := fun j => readGuide #[0x40000000700000008000000000000000000000000000000030000000600000000000000000000000100000000000000050000000000000002000000000000000000000000] (j % 18)

abbrev scheme17 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_374ef983d9565a69

abbrev addr17 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme19 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_4c96c981818fb51c

def addr19 : ℕ → ℕ := fun j => match j with
      | 234 => 12
      | 389 => 16
      | 549 => 20
      | 805 => 19
      | _ => 0

abbrev scheme20 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_daded06d489ef055

abbrev addr20 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme21 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_0d5e2a435eb1064c

abbrev addr21 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme23 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_353dd0886b3d4990

abbrev addr23 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme25 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_efbc0c7b950541fd

def addr25 : ℕ → ℕ := fun j => match j with
      | 37 => 24
      | _ => 0

abbrev scheme26 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_e6a351416b162e03

abbrev addr26 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme29 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_2efab75a173da6d2

def addr29 : ℕ → ℕ := fun j => match j with
      | 621 => 28
      | _ => 0

abbrev scheme30 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_c8a6a1a7c3b7efdc

def addr30 : ℕ → ℕ := fun j => match j with
      | 990 => 32
      | _ => 0

abbrev scheme32 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_d9fe6250e4840066

abbrev addr32 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme33 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_84cf65793e980f1e

abbrev addr33 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme34 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_694ae238423bcf39

abbrev addr34 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme35 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_072e2370826cd158

abbrev addr35 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme37 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_156fc901446f52dd

def addr37 : ℕ → ℕ := fun j => match j with
      | 963 => 36
      | _ => 0

abbrev scheme43 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_96068c40f3e8b8e8

def addr43 : ℕ → ℕ := fun j => match j with
      | 444 => 40
      | 773 => 44
      | _ => 0

abbrev scheme48 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_4c79ccf170069607

def addr48 : ℕ → ℕ := fun j => readGuide #[0x340000003900000031000000000000000000000000000000300000003b0000003500000038000000000000003a] (j % 13)

abbrev scheme51 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_c1b80de0851c039c

abbrev addr51 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme52 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_7b766df63704c520

abbrev addr52 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme53 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_add71d47759bb606

abbrev addr53 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme54 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_cad6dce33412f368

abbrev addr54 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme57 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_5331d0bc661c15cd

abbrev addr57 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme58 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_c8d970f06907a6d5

abbrev addr58 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme59 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_752e9947e1b09041

abbrev addr59 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme60 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_56e44372f6c2d7d2

abbrev addr60 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme65 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_ad93288ab2c11d51

abbrev addr65 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨5, some ⟨scheme1, [7], addr1⟩⟩
  | 3 => ⟨5, some ⟨scheme3, [0, 7, 25], addr3⟩⟩
  | 4 => ⟨5, some ⟨scheme4, [0, 25], addr4⟩⟩
  | 5 => ⟨5, some ⟨scheme5, [7, 25, 26], addr5⟩⟩
  | 7 => ⟨5, some ⟨scheme7, [7, 0, 11], addr7⟩⟩
  | 8 => ⟨5, some ⟨scheme8, [7, 27], addr8⟩⟩
  | 9 => ⟨5, some ⟨scheme9, [7, 28, 29], addr9⟩⟩
  | 12 => ⟨5, some ⟨scheme12, [7, 0, 26], addr12⟩⟩
  | 13 => ⟨5, some ⟨scheme13, [7, 29], addr13⟩⟩
  | 16 => ⟨10, some ⟨scheme16, [7, 0, 25, 9, 26, 27, 1, 28, 14, 29, 8, 30, 31, 32], addr16⟩⟩
  | 17 => ⟨10, some ⟨scheme17, [0, 7, 33, 15, 32, 29, 34, 4, 35, 36, 37, 38], addr17⟩⟩
  | 19 => ⟨10, some ⟨scheme19, [7, 33, 8, 29, 39, 40, 41, 42, 0, 15, 34, 16, 43, 44], addr19⟩⟩
  | 20 => ⟨10, some ⟨scheme20, [7, 33, 8, 32, 2, 42, 45, 46, 34, 47], addr20⟩⟩
  | 21 => ⟨10, some ⟨scheme21, [7, 34, 42, 48, 49, 50, 33, 0, 47, 17], addr21⟩⟩
  | 23 => ⟨10, some ⟨scheme23, [7, 33, 42, 39, 51, 15, 52], addr23⟩⟩
  | 25 => ⟨10, some ⟨scheme25, [7, 5, 11, 44, 53, 8, 33, 39, 42, 18, 54, 45, 28, 32, 55, 56], addr25⟩⟩
  | 26 => ⟨10, some ⟨scheme26, [7, 48, 11, 33, 8, 57, 58, 52, 5, 34, 36, 28], addr26⟩⟩
  | 29 => ⟨10, some ⟨scheme29, [0, 33, 7, 34, 4, 57, 19, 52, 29, 20, 18, 46], addr29⟩⟩
  | 30 => ⟨10, some ⟨scheme30, [7, 33, 20, 59, 4, 11, 29, 57, 60, 34, 58, 61], addr30⟩⟩
  | 32 => ⟨10, some ⟨scheme32, [7, 42, 20, 21, 22, 25, 34, 0], addr32⟩⟩
  | 33 => ⟨10, some ⟨scheme33, [7, 11, 29, 33, 23, 60, 4, 53], addr33⟩⟩
  | 34 => ⟨10, some ⟨scheme34, [0, 33, 7, 11, 19, 46, 29, 62], addr34⟩⟩
  | 35 => ⟨10, some ⟨scheme35, [7, 33, 0, 29, 11], addr35⟩⟩
  | 37 => ⟨10, some ⟨scheme37, [7, 0, 25, 21, 29, 4, 52], addr37⟩⟩
  | 43 => ⟨10, some ⟨scheme43, [7, 9, 8, 11, 63, 1, 30, 53, 29, 64, 33, 24], addr43⟩⟩
  | 48 => ⟨10, some ⟨scheme48, [7, 48, 33, 8, 65, 51, 66, 67, 20, 54, 52, 21, 68, 9], addr48⟩⟩
  | 51 => ⟨15, some ⟨scheme51, [0, 25, 1, 26, 27, 2, 3], addr51⟩⟩
  | 52 => ⟨15, some ⟨scheme52, [0, 25, 3, 28, 29, 1, 4], addr52⟩⟩
  | 53 => ⟨15, some ⟨scheme53, [0, 4, 25, 3, 30, 31, 5, 6], addr53⟩⟩
  | 54 => ⟨15, some ⟨scheme54, [3, 25, 4, 7, 31, 28], addr54⟩⟩
  | 57 => ⟨15, some ⟨scheme57, [7, 25, 2, 0, 8, 9, 27, 32, 33], addr57⟩⟩
  | 58 => ⟨15, some ⟨scheme58, [7, 33, 25, 5, 30, 1, 28, 9], addr58⟩⟩
  | 59 => ⟨15, some ⟨scheme59, [7, 25, 4, 28, 30, 3, 34, 9, 35, 10], addr59⟩⟩
  | 60 => ⟨15, some ⟨scheme60, [7, 4, 5, 25, 9, 8, 30, 36, 27, 37, 38], addr60⟩⟩
  | 65 => ⟨15, some ⟨scheme65, [5, 36, 9, 8, 11, 3, 12, 13], addr65⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x0]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[0], [(8, 7), (6, 5), (1, 0), (0, 1), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot5_1170


namespace Levine.ChartWalshPrice.SignedPivot5_1170

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 1170 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_1170
