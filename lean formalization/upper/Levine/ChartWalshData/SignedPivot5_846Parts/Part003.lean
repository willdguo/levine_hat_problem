import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot5_846Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot5_846

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot5_846


namespace Levine.ChartWalshPrice.SignedPivot5_846

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 5 846 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot5_846


namespace Levine.ChartWalshPrice.SignedPivot5_846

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

abbrev scheme6 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_3c521acf51c3b077

abbrev addr6 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme7 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_da891ff7f578d1f4

abbrev addr7 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme9 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_27c4a59f3b67151c

def addr9 : ℕ → ℕ := fun j => match j with
      | 5 => 1
      | _ => 0

abbrev scheme10 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_797975336f1cab39

abbrev addr10 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme12 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_58b29b87d57a48ef

abbrev addr12 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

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

abbrev scheme34 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_694ae238423bcf39

abbrev addr34 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme37 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_156fc901446f52dd

abbrev addr37 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme39 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_d1426d0e510d69d4

abbrev addr39 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme40 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_06c677eafbcad22d

abbrev addr40 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme45 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_57e3bb642577d9b2

abbrev addr45 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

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

abbrev scheme62 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_03a8f1843ae8d967

abbrev addr62 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨5, some ⟨scheme1, [2], addr1⟩⟩
  | 2 => ⟨5, some ⟨scheme2, [2], addr2⟩⟩
  | 3 => ⟨5, some ⟨scheme3, [2, 0], addr3⟩⟩
  | 4 => ⟨5, some ⟨scheme4, [2], addr4⟩⟩
  | 6 => ⟨5, some ⟨scheme6, [2], addr6⟩⟩
  | 7 => ⟨5, some ⟨scheme7, [6], addr7⟩⟩
  | 9 => ⟨5, some ⟨scheme9, [2, 3], addr9⟩⟩
  | 10 => ⟨5, some ⟨scheme10, [6], addr10⟩⟩
  | 12 => ⟨5, some ⟨scheme12, [2, 1], addr12⟩⟩
  | 16 => ⟨10, some ⟨scheme16, [2, 7], addr16⟩⟩
  | 17 => ⟨10, some ⟨scheme17, [2, 7], addr17⟩⟩
  | 18 => ⟨10, some ⟨scheme18, [2, 7], addr18⟩⟩
  | 19 => ⟨10, some ⟨scheme19, [2, 7], addr19⟩⟩
  | 20 => ⟨10, some ⟨scheme20, [2, 7], addr20⟩⟩
  | 21 => ⟨10, some ⟨scheme21, [2, 7], addr21⟩⟩
  | 22 => ⟨10, some ⟨scheme22, [2, 7], addr22⟩⟩
  | 23 => ⟨10, some ⟨scheme23, [7, 0], addr23⟩⟩
  | 24 => ⟨10, some ⟨scheme24, [2, 7], addr24⟩⟩
  | 25 => ⟨10, some ⟨scheme25, [7, 0], addr25⟩⟩
  | 27 => ⟨10, some ⟨scheme27, [7, 0], addr27⟩⟩
  | 28 => ⟨10, some ⟨scheme28, [2, 7], addr28⟩⟩
  | 29 => ⟨10, some ⟨scheme29, [2, 7, 1], addr29⟩⟩
  | 30 => ⟨10, some ⟨scheme30, [2, 7, 1, 5, 8], addr30⟩⟩
  | 31 => ⟨10, some ⟨scheme31, [2, 7, 1], addr31⟩⟩
  | 32 => ⟨10, some ⟨scheme32, [2, 7, 3, 1], addr32⟩⟩
  | 34 => ⟨10, some ⟨scheme34, [0, 7], addr34⟩⟩
  | 37 => ⟨10, some ⟨scheme37, [3, 7], addr37⟩⟩
  | 39 => ⟨10, some ⟨scheme39, [7, 0], addr39⟩⟩
  | 40 => ⟨10, some ⟨scheme40, [2, 7], addr40⟩⟩
  | 45 => ⟨10, some ⟨scheme45, [7, 0], addr45⟩⟩
  | 51 => ⟨15, some ⟨scheme51, [0], addr51⟩⟩
  | 52 => ⟨15, some ⟨scheme52, [0], addr52⟩⟩
  | 53 => ⟨15, some ⟨scheme53, [1, 7], addr53⟩⟩
  | 54 => ⟨15, some ⟨scheme54, [1, 7], addr54⟩⟩
  | 55 => ⟨15, some ⟨scheme55, [7, 2, 3, 4], addr55⟩⟩
  | 56 => ⟨15, some ⟨scheme56, [2, 7, 0, 3, 8, 9], addr56⟩⟩
  | 57 => ⟨15, some ⟨scheme57, [0], addr57⟩⟩
  | 59 => ⟨15, some ⟨scheme59, [1, 7], addr59⟩⟩
  | 62 => ⟨15, some ⟨scheme62, [0], addr62⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x1]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[0, 3, 1, 3, 0, 1, 2, 3, 1, 0, 3, 1, 3, 0], [(8, 6), (6, 8), (8, 6), (5, 4), (4, 5), (5, 4), (3, 2), (3, 1), (2, 3), (2, 1), (2, 0), (3, 2), (1, 3), (1, 2), (2, 1)]⟩

end Levine.ChartWalshPrice.SignedPivot5_846


namespace Levine.ChartWalshPrice.SignedPivot5_846

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 846 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_846
