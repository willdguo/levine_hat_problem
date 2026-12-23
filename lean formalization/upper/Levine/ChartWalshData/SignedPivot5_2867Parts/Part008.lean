import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot5_2867Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot5_2867

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 2867) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_2867


namespace Levine.ChartWalshPrice.SignedPivot5_2867

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot5_2867


namespace Levine.ChartWalshPrice.SignedPivot5_2867

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 5 2867 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot5_2867


namespace Levine.ChartWalshPrice.SignedPivot5_2867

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
      | 26 => 16
      | _ => 0

abbrev scheme6 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_3c521acf51c3b077

abbrev addr6 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme7 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_da891ff7f578d1f4

abbrev addr7 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme8 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_c93b605b1fd9b2ee

abbrev addr8 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme11 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_acdade51eeec4774

def addr11 : ℕ → ℕ := fun j => match j with
      | 19 => 20
      | 26 => 24
      | _ => 0

abbrev scheme14 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_723a594ee5f789cb

abbrev addr14 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme16 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_a0da6f2c4ce54321

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme18 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_119bb312fbf87acd

abbrev addr18 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme19 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_4c96c981818fb51c

abbrev addr19 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme20 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_daded06d489ef055

abbrev addr20 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme22 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_984e5efddf1716ec

abbrev addr22 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme23 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_353dd0886b3d4990

abbrev addr23 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme24 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_44d4236c8fc4550c

abbrev addr24 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme26 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_e6a351416b162e03

def addr26 : ℕ → ℕ := fun j => match j with
      | 851 => 4
      | _ => 0

abbrev scheme27 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_1173f9a664dc75cb

abbrev addr27 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme28 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_0dab9aff07dcd58f

abbrev addr28 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme36 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_9b9cc300c232141d

abbrev addr36 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme38 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_0e5d3e81884ba53f

abbrev addr38 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme39 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_d1426d0e510d69d4

abbrev addr39 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme40 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_06c677eafbcad22d

abbrev addr40 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme41 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_172027e28ca49665

def addr41 : ℕ → ℕ := fun j => match j with
      | 305 => 8
      | 619 => 12
      | _ => 0

abbrev scheme50 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_c752766b5cd0b0d2

abbrev addr50 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme51 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_c1b80de0851c039c

abbrev addr51 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme52 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_7b766df63704c520

abbrev addr52 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme54 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_cad6dce33412f368

abbrev addr54 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme55 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_abd5ac363053f609

def addr55 : ℕ → ℕ := fun j => match j with
      | 2773 => 2
      | _ => 0

abbrev scheme56 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_bb4f27c69104d582

abbrev addr56 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme58 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_c8d970f06907a6d5

abbrev addr58 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme63 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_cb022808c5055314

abbrev addr63 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme64 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_4f46b51953ba5cbd

abbrev addr64 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨5, some ⟨scheme1, [0], addr1⟩⟩
  | 2 => ⟨5, some ⟨scheme2, [0], addr2⟩⟩
  | 3 => ⟨5, some ⟨scheme3, [0, 1], addr3⟩⟩
  | 6 => ⟨5, some ⟨scheme6, [0, 11], addr6⟩⟩
  | 7 => ⟨5, some ⟨scheme7, [0], addr7⟩⟩
  | 8 => ⟨5, some ⟨scheme8, [0], addr8⟩⟩
  | 11 => ⟨5, some ⟨scheme11, [0, 6, 12], addr11⟩⟩
  | 14 => ⟨5, some ⟨scheme14, [0, 11], addr14⟩⟩
  | 16 => ⟨10, some ⟨scheme16, [0, 11, 1], addr16⟩⟩
  | 18 => ⟨10, some ⟨scheme18, [0], addr18⟩⟩
  | 19 => ⟨10, some ⟨scheme19, [0, 11, 1], addr19⟩⟩
  | 20 => ⟨10, some ⟨scheme20, [0, 11, 12], addr20⟩⟩
  | 22 => ⟨10, some ⟨scheme22, [0], addr22⟩⟩
  | 23 => ⟨10, some ⟨scheme23, [0, 1], addr23⟩⟩
  | 24 => ⟨10, some ⟨scheme24, [0, 1, 3], addr24⟩⟩
  | 26 => ⟨10, some ⟨scheme26, [0, 12, 1, 11], addr26⟩⟩
  | 27 => ⟨10, some ⟨scheme27, [1, 11, 12, 0, 13, 14], addr27⟩⟩
  | 28 => ⟨10, some ⟨scheme28, [0, 11, 1, 9, 6], addr28⟩⟩
  | 36 => ⟨10, some ⟨scheme36, [0, 11, 1, 12], addr36⟩⟩
  | 38 => ⟨10, some ⟨scheme38, [0, 10, 15, 16, 12, 17], addr38⟩⟩
  | 39 => ⟨10, some ⟨scheme39, [0, 12], addr39⟩⟩
  | 40 => ⟨10, some ⟨scheme40, [0, 11], addr40⟩⟩
  | 41 => ⟨10, some ⟨scheme41, [0, 11, 6, 18, 19], addr41⟩⟩
  | 50 => ⟨10, some ⟨scheme50, [0], addr50⟩⟩
  | 51 => ⟨15, some ⟨scheme51, [0], addr51⟩⟩
  | 52 => ⟨15, some ⟨scheme52, [1, 11], addr52⟩⟩
  | 54 => ⟨15, some ⟨scheme54, [1, 11, 0], addr54⟩⟩
  | 55 => ⟨15, some ⟨scheme55, [0, 2, 3, 11], addr55⟩⟩
  | 56 => ⟨15, some ⟨scheme56, [0, 12, 11, 13, 1, 4, 14], addr56⟩⟩
  | 58 => ⟨15, some ⟨scheme58, [0, 13, 2, 5, 1, 11, 4, 15, 16, 6, 17, 7, 8], addr58⟩⟩
  | 63 => ⟨15, some ⟨scheme63, [0, 1], addr63⟩⟩
  | 64 => ⟨15, some ⟨scheme64, [0, 11, 4, 1, 6], addr64⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x1]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[1], [(8, 7), (7, 8), (7, 4), (8, 7), (5, 4), (2, 1), (1, 2), (2, 1)]⟩

end Levine.ChartWalshPrice.SignedPivot5_2867
