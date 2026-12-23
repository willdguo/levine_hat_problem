import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot5_3825Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot5_3825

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

abbrev scheme4 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_f6094f9987daf65a

abbrev addr4 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme6 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_3c521acf51c3b077

abbrev addr6 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme8 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_c93b605b1fd9b2ee

abbrev addr8 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme9 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_27c4a59f3b67151c

abbrev addr9 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme16 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_a0da6f2c4ce54321

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme17 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_374ef983d9565a69

abbrev addr17 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme18 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_119bb312fbf87acd

abbrev addr18 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme19 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_4c96c981818fb51c

abbrev addr19 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme23 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_353dd0886b3d4990

abbrev addr23 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme24 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_44d4236c8fc4550c

abbrev addr24 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme27 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_1173f9a664dc75cb

abbrev addr27 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme29 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_2efab75a173da6d2

abbrev addr29 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme31 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_4df8334e8aad2759

abbrev addr31 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme34 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_694ae238423bcf39

abbrev addr34 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme36 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_9b9cc300c232141d

abbrev addr36 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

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

abbrev scheme62 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_03a8f1843ae8d967

abbrev addr62 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨5, some ⟨scheme1, [1], addr1⟩⟩
  | 2 => ⟨5, some ⟨scheme2, [1], addr2⟩⟩
  | 4 => ⟨5, some ⟨scheme4, [0, 4, 5], addr4⟩⟩
  | 6 => ⟨5, some ⟨scheme6, [1], addr6⟩⟩
  | 8 => ⟨5, some ⟨scheme8, [0], addr8⟩⟩
  | 9 => ⟨5, some ⟨scheme9, [1], addr9⟩⟩
  | 16 => ⟨10, some ⟨scheme16, [1], addr16⟩⟩
  | 17 => ⟨10, some ⟨scheme17, [0, 5, 2], addr17⟩⟩
  | 18 => ⟨10, some ⟨scheme18, [0, 5, 3], addr18⟩⟩
  | 19 => ⟨10, some ⟨scheme19, [1], addr19⟩⟩
  | 23 => ⟨10, some ⟨scheme23, [1], addr23⟩⟩
  | 24 => ⟨10, some ⟨scheme24, [0, 3], addr24⟩⟩
  | 27 => ⟨10, some ⟨scheme27, [1], addr27⟩⟩
  | 29 => ⟨10, some ⟨scheme29, [0, 5], addr29⟩⟩
  | 31 => ⟨10, some ⟨scheme31, [1], addr31⟩⟩
  | 34 => ⟨10, some ⟨scheme34, [0, 5], addr34⟩⟩
  | 36 => ⟨10, some ⟨scheme36, [1], addr36⟩⟩
  | 51 => ⟨15, some ⟨scheme51, [0, 5, 1, 6], addr51⟩⟩
  | 52 => ⟨15, some ⟨scheme52, [1], addr52⟩⟩
  | 53 => ⟨15, some ⟨scheme53, [0, 1, 7], addr53⟩⟩
  | 54 => ⟨15, some ⟨scheme54, [1], addr54⟩⟩
  | 55 => ⟨15, some ⟨scheme55, [0, 1], addr55⟩⟩
  | 62 => ⟨15, some ⟨scheme62, [1, 0, 7], addr62⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x0]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[0, 3, 0], [(8, 5), (8, 4), (8, 0), (7, 6), (7, 5), (7, 4), (7, 0), (6, 8), (6, 7), (6, 5), (6, 4), (6, 0), (7, 6), (5, 8), (5, 7), (5, 6), (5, 0), (4, 8), (4, 7), (4, 6), (4, 0), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot5_3825


namespace Levine.ChartWalshPrice.SignedPivot5_3825

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 3825 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_3825


namespace Levine.ChartWalshPrice.SignedPivot5_3825

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent1 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[0, 2, 1, 3, 1, 2, 3, 0], [(8, 7), (8, 6), (7, 8), (7, 6), (7, 5), (7, 4), (7, 0), (8, 7), (6, 8), (6, 7), (6, 5), (6, 4), (6, 0), (7, 6), (5, 8), (5, 7), (5, 6), (5, 0), (4, 8), (4, 7), (4, 6), (4, 0), (1, 3), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot5_3825


namespace Levine.ChartWalshPrice.SignedPivot5_3825

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent1_ok : descent1.valid 3825 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_3825
