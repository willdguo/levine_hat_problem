import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot5_2850Parts.Part021

namespace Levine.ChartWalshPrice.SignedPivot5_2850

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

abbrev addr3 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme4 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_f6094f9987daf65a

abbrev addr4 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme5 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_eb24167f504fc793

def addr5 : ℕ → ℕ := fun j => match j with
      | 22 => 16388
      | _ => 0

abbrev scheme7 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_da891ff7f578d1f4

abbrev addr7 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme9 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_27c4a59f3b67151c

def addr9 : ℕ → ℕ := fun j => match j with
      | 21 => 16396
      | _ => 0

abbrev scheme12 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_58b29b87d57a48ef

def addr12 : ℕ → ℕ := fun j => match j with
      | 5 => 24580
      | 10 => 24581
      | 27 => 32772
      | _ => 0

abbrev scheme15 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_84cb544e5700dd1c

abbrev addr15 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme16 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_a0da6f2c4ce54321

def addr16 : ℕ → ℕ := fun j => match j with
      | 171 => 60
      | _ => 0

abbrev scheme17 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_374ef983d9565a69

def addr17 : ℕ → ℕ := fun j => match j with
      | 1013 => 12
      | _ => 0

abbrev scheme18 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_119bb312fbf87acd

abbrev addr18 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme19 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_4c96c981818fb51c

abbrev addr19 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme20 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_daded06d489ef055

abbrev addr20 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme21 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_0d5e2a435eb1064c

def addr21 : ℕ → ℕ := fun j => match j with
      | 325 => 20
      | _ => 0

abbrev scheme22 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_984e5efddf1716ec

def addr22 : ℕ → ℕ := fun j => match j with
      | 683 => 68
      | _ => 0

abbrev scheme23 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_353dd0886b3d4990

def addr23 : ℕ → ℕ := fun j => match j with
      | 629 => 28
      | _ => 0

abbrev scheme24 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_44d4236c8fc4550c

def addr24 : ℕ → ℕ := fun j => match j with
      | 581 => 36
      | _ => 0

abbrev scheme25 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_efbc0c7b950541fd

abbrev addr25 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme27 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_1173f9a664dc75cb

abbrev addr27 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme28 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_0dab9aff07dcd58f

def addr28 : ℕ → ℕ := fun j => match j with
      | 742 => 52
      | _ => 0

abbrev scheme29 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_2efab75a173da6d2

abbrev addr29 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme30 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_c8a6a1a7c3b7efdc

def addr30 : ℕ → ℕ := fun j => match j with
      | 202 => 8196
      | 746 => 4
      | _ => 0

abbrev scheme32 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_d9fe6250e4840066

abbrev addr32 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme37 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_156fc901446f52dd

abbrev addr37 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme44 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_23957ec2b40e6d98

abbrev addr44 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme45 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_57e3bb642577d9b2

def addr45 : ℕ → ℕ := fun j => match j with
      | 215 => 44
      | _ => 0

abbrev scheme48 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_4c79ccf170069607

def addr48 : ℕ → ℕ := fun j => match j with
      | 167 => 8
      | 331 => 9
      | _ => 0

abbrev scheme49 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_44b628e143747b68

abbrev addr49 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme50 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_c752766b5cd0b0d2

abbrev addr50 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme51 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_c1b80de0851c039c

abbrev addr51 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme52 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_7b766df63704c520

abbrev addr52 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme53 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_add71d47759bb606

abbrev addr53 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme54 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_cad6dce33412f368

abbrev addr54 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme59 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_752e9947e1b09041

abbrev addr59 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme60 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_56e44372f6c2d7d2

abbrev addr60 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme61 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_c99a52455e33129b

abbrev addr61 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme63 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_cb022808c5055314

abbrev addr63 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme65 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_ad93288ab2c11d51

abbrev addr65 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨5, some ⟨scheme1, [34, 58], addr1⟩⟩
  | 2 => ⟨5, some ⟨scheme2, [34, 58], addr2⟩⟩
  | 3 => ⟨5, some ⟨scheme3, [34, 58, 59], addr3⟩⟩
  | 4 => ⟨5, some ⟨scheme4, [34, 58, 60], addr4⟩⟩
  | 5 => ⟨5, some ⟨scheme5, [34, 60, 35, 58], addr5⟩⟩
  | 7 => ⟨5, some ⟨scheme7, [34, 60, 61], addr7⟩⟩
  | 9 => ⟨5, some ⟨scheme9, [34, 60, 57], addr9⟩⟩
  | 12 => ⟨5, some ⟨scheme12, [34, 60, 5, 3, 58], addr12⟩⟩
  | 15 => ⟨5, some ⟨scheme15, [34, 60, 22], addr15⟩⟩
  | 16 => ⟨10, some ⟨scheme16, [0, 58, 59, 60, 5, 34], addr16⟩⟩
  | 17 => ⟨10, some ⟨scheme17, [34, 59, 35, 61, 58, 62, 63], addr17⟩⟩
  | 18 => ⟨10, some ⟨scheme18, [34, 59, 58, 0, 64, 61, 36, 65, 66, 67, 37, 68], addr18⟩⟩
  | 19 => ⟨10, some ⟨scheme19, [34, 62, 58, 59, 0, 69], addr19⟩⟩
  | 20 => ⟨10, some ⟨scheme20, [34, 66, 58, 20, 70, 2, 71, 69, 0, 59, 38], addr20⟩⟩
  | 21 => ⟨10, some ⟨scheme21, [34, 58, 66, 0, 72, 73, 74, 69, 39, 75, 30, 76], addr21⟩⟩
  | 22 => ⟨10, some ⟨scheme22, [34, 59, 61, 77, 78, 72, 66, 62, 0, 58, 79], addr22⟩⟩
  | 23 => ⟨10, some ⟨scheme23, [34, 59, 80, 58, 62, 73, 0, 70], addr23⟩⟩
  | 24 => ⟨10, some ⟨scheme24, [34, 59, 73, 1, 62, 80, 4, 30, 66, 58, 39, 37, 75, 81], addr24⟩⟩
  | 25 => ⟨10, some ⟨scheme25, [34, 58, 66, 70, 82, 59, 68], addr25⟩⟩
  | 27 => ⟨10, some ⟨scheme27, [34, 59, 83, 69, 84, 64, 25, 85, 39, 58, 80, 19, 0, 40, 86, 87], addr27⟩⟩
  | 28 => ⟨10, some ⟨scheme28, [34, 61, 58, 60, 88, 19, 89, 66, 62, 63, 90, 41, 91, 42], addr28⟩⟩
  | 29 => ⟨10, some ⟨scheme29, [0, 59, 5, 62, 80, 2, 58, 3, 73, 43, 44, 4, 92, 61, 45, 46], addr29⟩⟩
  | 30 => ⟨10, some ⟨scheme30, [34, 58, 5, 35, 66, 59, 83, 62, 69, 47, 93, 94, 92, 0, 84, 3, 76, 95, 96, 97], addr30⟩⟩
  | 32 => ⟨10, some ⟨scheme32, [0, 58, 98, 59, 69, 20, 35, 78, 99, 5, 23, 92, 66, 48, 12, 85, 49, 50, 100, 101], addr32⟩⟩
  | 37 => ⟨10, some ⟨scheme37, [34, 58, 48, 80, 3, 61, 0, 62, 5, 84, 51, 63], addr37⟩⟩
  | 44 => ⟨10, some ⟨scheme44, [34, 98, 58, 22, 20, 69, 59, 102, 73], addr44⟩⟩
  | 45 => ⟨10, some ⟨scheme45, [34, 59, 80, 22, 103, 72, 58, 83, 0, 102, 61, 94, 73, 52, 53, 104], addr45⟩⟩
  | 48 => ⟨10, some ⟨scheme48, [34, 58, 80, 5, 62, 54, 17, 85, 105, 106, 22, 61, 59, 0, 102, 16, 91, 55, 107, 108], addr48⟩⟩
  | 49 => ⟨10, some ⟨scheme49, [34, 59, 1, 41, 62, 56, 58, 33], addr49⟩⟩
  | 50 => ⟨10, some ⟨scheme50, [34, 58, 22, 73, 62], addr50⟩⟩
  | 51 => ⟨15, some ⟨scheme51, [0, 58, 59, 1, 60, 61, 62, 63, 2], addr51⟩⟩
  | 52 => ⟨15, some ⟨scheme52, [0, 58, 64, 65, 1, 60, 66, 67, 59, 68], addr52⟩⟩
  | 53 => ⟨15, some ⟨scheme53, [0, 64, 67, 61, 69, 3, 60, 2, 4, 70, 59, 5, 71, 6, 72, 66, 7, 8, 73], addr53⟩⟩
  | 54 => ⟨15, some ⟨scheme54, [0, 58, 5, 67, 66, 60, 69, 74, 9, 75, 10, 62, 76, 68, 61, 11, 12, 77, 78, 79, 4, 3, 73, 13, 80, 81, 82, 83], addr54⟩⟩
  | 59 => ⟨15, some ⟨scheme59, [0, 69, 3, 61, 60, 1, 76, 14, 66, 59, 74, 15, 16, 82, 84, 5, 85, 86, 17, 87, 18, 19, 88], addr59⟩⟩
  | 60 => ⟨15, some ⟨scheme60, [0, 84, 1, 89, 58, 15, 76, 19, 67, 14, 20, 59, 60, 21, 90, 22, 91, 16, 3, 66, 75, 23, 24, 81, 79, 25, 26, 27, 28, 29, 92], addr60⟩⟩
  | 61 => ⟨15, some ⟨scheme61, [0, 90, 1, 60, 5, 75, 61, 67, 62, 64, 93, 22], addr61⟩⟩
  | 63 => ⟨15, some ⟨scheme63, [0, 76, 1, 22, 58, 84, 75, 94, 4, 95, 3], addr63⟩⟩
  | 65 => ⟨15, some ⟨scheme65, [0, 1, 4, 16, 30, 76, 15, 3, 61, 31, 32, 17, 14, 33, 84, 96, 97, 13, 98], addr65⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0xa005000000470100004602000045040000440800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004310]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[0, 3, 1, 0, 2, 3, 0, 1, 0, 2, 3, 0, 1, 3], [(7, 6), (6, 8), (6, 7), (7, 6), (5, 4), (4, 5), (5, 4), (3, 2), (2, 3), (2, 1), (2, 0), (3, 2), (1, 0), (0, 1), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot5_2850

namespace Levine.ChartWalshPrice.SignedPivot5_2850

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 2850 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_2850
