import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot5_1325Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot5_1325

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_49e382c51b318264

abbrev addr1 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme3 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_5ae4b0a30bebaa97

abbrev addr3 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme4 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_f6094f9987daf65a

abbrev addr4 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme5 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_eb24167f504fc793

def addr5 : ℕ → ℕ := fun j => match j with
      | 14 => 1
      | _ => 0

abbrev scheme6 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_3c521acf51c3b077

abbrev addr6 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme8 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_c93b605b1fd9b2ee

abbrev addr8 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme9 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_27c4a59f3b67151c

abbrev addr9 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme10 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_797975336f1cab39

abbrev addr10 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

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

abbrev scheme23 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_353dd0886b3d4990

abbrev addr23 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme24 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_44d4236c8fc4550c

abbrev addr24 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme25 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_efbc0c7b950541fd

abbrev addr25 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme26 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_e6a351416b162e03

abbrev addr26 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme29 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_2efab75a173da6d2

abbrev addr29 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme30 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_c8a6a1a7c3b7efdc

abbrev addr30 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme31 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_4df8334e8aad2759

abbrev addr31 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme33 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_84cf65793e980f1e

abbrev addr33 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme35 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_072e2370826cd158

abbrev addr35 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme36 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_9b9cc300c232141d

abbrev addr36 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme46 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_8562b9766fc223f0

abbrev addr46 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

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

abbrev scheme61 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_c99a52455e33129b

abbrev addr61 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨5, some ⟨scheme1, [2], addr1⟩⟩
  | 3 => ⟨5, some ⟨scheme3, [2], addr3⟩⟩
  | 4 => ⟨5, some ⟨scheme4, [2], addr4⟩⟩
  | 5 => ⟨5, some ⟨scheme5, [2, 0, 5, 6], addr5⟩⟩
  | 6 => ⟨5, some ⟨scheme6, [2], addr6⟩⟩
  | 8 => ⟨5, some ⟨scheme8, [2], addr8⟩⟩
  | 9 => ⟨5, some ⟨scheme9, [2], addr9⟩⟩
  | 10 => ⟨5, some ⟨scheme10, [2], addr10⟩⟩
  | 16 => ⟨10, some ⟨scheme16, [2], addr16⟩⟩
  | 17 => ⟨10, some ⟨scheme17, [3, 2, 5, 0, 6, 7], addr17⟩⟩
  | 18 => ⟨10, some ⟨scheme18, [2], addr18⟩⟩
  | 19 => ⟨10, some ⟨scheme19, [2, 3, 0, 8, 5, 9, 7, 10, 11, 12], addr19⟩⟩
  | 20 => ⟨10, some ⟨scheme20, [2], addr20⟩⟩
  | 23 => ⟨10, some ⟨scheme23, [2], addr23⟩⟩
  | 24 => ⟨10, some ⟨scheme24, [2], addr24⟩⟩
  | 25 => ⟨10, some ⟨scheme25, [2], addr25⟩⟩
  | 26 => ⟨10, some ⟨scheme26, [2], addr26⟩⟩
  | 29 => ⟨10, some ⟨scheme29, [2], addr29⟩⟩
  | 30 => ⟨10, some ⟨scheme30, [3, 6, 13], addr30⟩⟩
  | 31 => ⟨10, some ⟨scheme31, [2], addr31⟩⟩
  | 33 => ⟨10, some ⟨scheme33, [3, 6, 13], addr33⟩⟩
  | 35 => ⟨10, some ⟨scheme35, [2], addr35⟩⟩
  | 36 => ⟨10, some ⟨scheme36, [2], addr36⟩⟩
  | 46 => ⟨10, some ⟨scheme46, [3, 6, 13], addr46⟩⟩
  | 51 => ⟨15, some ⟨scheme51, [0, 5, 1, 6, 2, 7, 8], addr51⟩⟩
  | 52 => ⟨15, some ⟨scheme52, [2], addr52⟩⟩
  | 53 => ⟨15, some ⟨scheme53, [3], addr53⟩⟩
  | 54 => ⟨15, some ⟨scheme54, [3], addr54⟩⟩
  | 57 => ⟨15, some ⟨scheme57, [2], addr57⟩⟩
  | 58 => ⟨15, some ⟨scheme58, [0, 7, 2, 5, 3, 4, 6], addr58⟩⟩
  | 59 => ⟨15, some ⟨scheme59, [0, 7, 2, 6, 1, 8, 3, 5], addr59⟩⟩
  | 61 => ⟨15, some ⟨scheme61, [3], addr61⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x2]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[0, 2, 3, 0, 1, 2, 3, 1, 2, 3, 1, 0, 3], [(6, 8), (6, 7), (6, 5), (6, 2), (1, 0), (0, 3), (0, 2), (0, 1), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot5_1325


namespace Levine.ChartWalshPrice.SignedPivot5_1325

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 1325 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_1325


namespace Levine.ChartWalshPrice.SignedPivot5_1325

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent1 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[0, 1, 2, 3, 0, 1, 2, 3, 1, 0, 2, 3, 1, 0], [(8, 3), (6, 8), (6, 7), (6, 5), (6, 3), (6, 2), (2, 3), (1, 3), (1, 0), (0, 2), (0, 1), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot5_1325


namespace Levine.ChartWalshPrice.SignedPivot5_1325

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent1_ok : descent1.valid 1325 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_1325
