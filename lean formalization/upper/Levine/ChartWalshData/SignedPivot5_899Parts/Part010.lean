import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot5_899Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot5_899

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

abbrev scheme6 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_3c521acf51c3b077

def addr6 : ℕ → ℕ := fun j => match j with
      | 28 => 1
      | _ => 0

abbrev scheme7 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_da891ff7f578d1f4

abbrev addr7 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme8 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_c93b605b1fd9b2ee

abbrev addr8 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme9 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_27c4a59f3b67151c

abbrev addr9 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme10 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_797975336f1cab39

abbrev addr10 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme11 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_acdade51eeec4774

abbrev addr11 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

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

abbrev scheme25 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_efbc0c7b950541fd

abbrev addr25 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme26 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_e6a351416b162e03

abbrev addr26 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme27 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_1173f9a664dc75cb

abbrev addr27 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme28 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_0dab9aff07dcd58f

abbrev addr28 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme31 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_4df8334e8aad2759

abbrev addr31 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme32 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_d9fe6250e4840066

abbrev addr32 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme36 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_9b9cc300c232141d

abbrev addr36 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme38 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_0e5d3e81884ba53f

abbrev addr38 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme39 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_d1426d0e510d69d4

abbrev addr39 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme45 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_57e3bb642577d9b2

abbrev addr45 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme51 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_c1b80de0851c039c

abbrev addr51 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme52 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_7b766df63704c520

abbrev addr52 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme54 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_cad6dce33412f368

abbrev addr54 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme55 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_abd5ac363053f609

abbrev addr55 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme56 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_bb4f27c69104d582

abbrev addr56 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme58 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_c8d970f06907a6d5

abbrev addr58 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme59 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_752e9947e1b09041

abbrev addr59 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme62 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_03a8f1843ae8d967

abbrev addr62 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme63 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_cb022808c5055314

abbrev addr63 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨5, some ⟨scheme1, [0], addr1⟩⟩
  | 2 => ⟨5, some ⟨scheme2, [0], addr2⟩⟩
  | 3 => ⟨5, some ⟨scheme3, [0, 13], addr3⟩⟩
  | 6 => ⟨5, some ⟨scheme6, [0, 14, 15, 16], addr6⟩⟩
  | 7 => ⟨5, some ⟨scheme7, [0, 17, 18], addr7⟩⟩
  | 8 => ⟨5, some ⟨scheme8, [0, 19], addr8⟩⟩
  | 9 => ⟨5, some ⟨scheme9, [0, 11], addr9⟩⟩
  | 10 => ⟨5, some ⟨scheme10, [0], addr10⟩⟩
  | 11 => ⟨5, some ⟨scheme11, [0, 20, 21], addr11⟩⟩
  | 16 => ⟨10, some ⟨scheme16, [0, 4, 13, 14, 15], addr16⟩⟩
  | 18 => ⟨10, some ⟨scheme18, [0, 16, 17, 18, 7, 8, 19, 20, 4, 21, 22, 23], addr18⟩⟩
  | 19 => ⟨10, some ⟨scheme19, [0, 16, 20, 19, 18, 24], addr19⟩⟩
  | 20 => ⟨10, some ⟨scheme20, [0, 13, 7, 25, 14, 26, 27, 28, 29, 30], addr20⟩⟩
  | 22 => ⟨10, some ⟨scheme22, [0, 18, 20, 31, 5, 24], addr22⟩⟩
  | 23 => ⟨10, some ⟨scheme23, [0, 31, 4, 11, 23, 32], addr23⟩⟩
  | 24 => ⟨10, some ⟨scheme24, [0, 31, 4, 33], addr24⟩⟩
  | 25 => ⟨10, some ⟨scheme25, [0, 16, 18, 11, 31, 33], addr25⟩⟩
  | 26 => ⟨10, some ⟨scheme26, [0, 13, 31, 4, 34, 2, 26], addr26⟩⟩
  | 27 => ⟨10, some ⟨scheme27, [0, 16, 18, 11, 35, 33, 4, 36], addr27⟩⟩
  | 28 => ⟨10, some ⟨scheme28, [0, 31], addr28⟩⟩
  | 31 => ⟨10, some ⟨scheme31, [0, 22, 11, 18, 20, 24, 14], addr31⟩⟩
  | 32 => ⟨10, some ⟨scheme32, [0, 31, 33, 12, 27], addr32⟩⟩
  | 36 => ⟨10, some ⟨scheme36, [0, 31, 33, 20, 18, 21], addr36⟩⟩
  | 38 => ⟨10, some ⟨scheme38, [0, 33, 34, 1, 6, 20, 18, 24, 9, 4], addr38⟩⟩
  | 39 => ⟨10, some ⟨scheme39, [0, 18, 37, 9, 32, 38, 39, 11, 40], addr39⟩⟩
  | 45 => ⟨10, some ⟨scheme45, [0, 31, 41, 2, 11, 20, 36, 21, 42], addr45⟩⟩
  | 51 => ⟨15, some ⟨scheme51, [0, 13, 14, 15, 1, 16, 17, 2, 18, 3], addr51⟩⟩
  | 52 => ⟨15, some ⟨scheme52, [0, 2, 18, 14, 4], addr52⟩⟩
  | 54 => ⟨15, some ⟨scheme54, [4, 14, 0, 15, 19, 20, 21, 22, 23, 24, 25, 26], addr54⟩⟩
  | 55 => ⟨15, some ⟨scheme55, [0, 14, 15, 1, 5, 6, 4, 13, 17, 7, 16, 8], addr55⟩⟩
  | 56 => ⟨15, some ⟨scheme56, [0, 4, 16, 14, 2, 9, 27, 28], addr56⟩⟩
  | 58 => ⟨15, some ⟨scheme58, [0, 14, 5, 29, 16], addr58⟩⟩
  | 59 => ⟨15, some ⟨scheme59, [0, 18, 14, 5, 16, 30, 31, 6], addr59⟩⟩
  | 62 => ⟨15, some ⟨scheme62, [0, 30, 14, 15, 1, 13, 32, 33, 10, 34, 16, 3, 22, 2, 5], addr62⟩⟩
  | 63 => ⟨15, some ⟨scheme63, [4, 29, 2, 0, 19, 15, 35, 13, 6, 1, 14], addr63⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x0]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[1], [(5, 4), (4, 5), (5, 4), (2, 1), (1, 2), (2, 1)]⟩

end Levine.ChartWalshPrice.SignedPivot5_899

namespace Levine.ChartWalshPrice.SignedPivot5_899

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 899 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_899

namespace Levine.ChartWalshPrice.SignedPivot5_899

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent1 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[0, 1, 2, 1, 3, 0, 1, 0, 2, 3, 1, 0, 2], [(8, 6), (6, 8), (8, 6), (5, 4), (4, 5), (5, 4), (2, 1), (1, 3), (1, 2), (2, 1)]⟩

end Levine.ChartWalshPrice.SignedPivot5_899
