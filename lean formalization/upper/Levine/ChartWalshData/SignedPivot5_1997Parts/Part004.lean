import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot5_1997Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot5_1997

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot5_1997


namespace Levine.ChartWalshPrice.SignedPivot5_1997

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 5 1997 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot5_1997


namespace Levine.ChartWalshPrice.SignedPivot5_1997

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_49e382c51b318264

abbrev addr1 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme2 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_2d927df409d12bf2

def addr2 : ℕ → ℕ := fun j => match j with
      | 17 => 50
      | _ => 0

abbrev scheme3 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_5ae4b0a30bebaa97

abbrev addr3 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme4 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_f6094f9987daf65a

abbrev addr4 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme5 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_eb24167f504fc793

abbrev addr5 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme8 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_c93b605b1fd9b2ee

abbrev addr8 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme11 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_acdade51eeec4774

abbrev addr11 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme16 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_a0da6f2c4ce54321

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme17 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_374ef983d9565a69

abbrev addr17 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme18 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_119bb312fbf87acd

abbrev addr18 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme19 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_4c96c981818fb51c

def addr19 : ℕ → ℕ := fun j => match j with
      | 855 => 1
      | _ => 0

abbrev scheme21 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_0d5e2a435eb1064c

abbrev addr21 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme23 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_353dd0886b3d4990

abbrev addr23 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme24 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_44d4236c8fc4550c

abbrev addr24 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme26 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_e6a351416b162e03

def addr26 : ℕ → ℕ := fun j => readGuide #[0xd000000000000000e00000000000000000000000a000000050000000c00000000] (j % 9)

abbrev scheme27 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_1173f9a664dc75cb

def addr27 : ℕ → ℕ := fun j => readGuide #[0x1e000000280000000000000000000000220000000f000000190000002700000000000000000000000000000014000000230000001d0000002d0000000000000018] (j % 17)

abbrev scheme28 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_0dab9aff07dcd58f

abbrev addr28 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme37 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_156fc901446f52dd

abbrev addr37 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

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

abbrev scheme65 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_ad93288ab2c11d51

abbrev addr65 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨5, some ⟨scheme1, [0], addr1⟩⟩
  | 2 => ⟨5, some ⟨scheme2, [0], addr2⟩⟩
  | 3 => ⟨5, some ⟨scheme3, [1], addr3⟩⟩
  | 4 => ⟨5, some ⟨scheme4, [0], addr4⟩⟩
  | 5 => ⟨5, some ⟨scheme5, [0], addr5⟩⟩
  | 8 => ⟨5, some ⟨scheme8, [0], addr8⟩⟩
  | 11 => ⟨5, some ⟨scheme11, [0, 7], addr11⟩⟩
  | 16 => ⟨10, some ⟨scheme16, [0, 10, 1, 2, 11, 5, 6, 12], addr16⟩⟩
  | 17 => ⟨10, some ⟨scheme17, [0, 10, 13], addr17⟩⟩
  | 18 => ⟨10, some ⟨scheme18, [0, 11, 10], addr18⟩⟩
  | 19 => ⟨10, some ⟨scheme19, [0, 10, 1, 11, 12, 14], addr19⟩⟩
  | 21 => ⟨10, some ⟨scheme21, [0, 10, 11, 15], addr21⟩⟩
  | 23 => ⟨10, some ⟨scheme23, [0, 10], addr23⟩⟩
  | 24 => ⟨10, some ⟨scheme24, [0, 11, 14], addr24⟩⟩
  | 26 => ⟨10, some ⟨scheme26, [0, 14, 3, 13, 7, 8, 16, 1, 17, 18, 19], addr26⟩⟩
  | 27 => ⟨10, some ⟨scheme27, [0, 10, 3, 14, 20, 2, 11, 17], addr27⟩⟩
  | 28 => ⟨10, some ⟨scheme28, [0, 8, 21, 9], addr28⟩⟩
  | 37 => ⟨10, some ⟨scheme37, [0, 13, 20, 14], addr37⟩⟩
  | 42 => ⟨10, some ⟨scheme42, [0, 20, 17, 14, 10], addr42⟩⟩
  | 51 => ⟨15, some ⟨scheme51, [0, 10, 1, 2], addr51⟩⟩
  | 52 => ⟨15, some ⟨scheme52, [0, 3, 10, 11, 12, 4], addr52⟩⟩
  | 53 => ⟨15, some ⟨scheme53, [0, 10, 13, 3], addr53⟩⟩
  | 54 => ⟨15, some ⟨scheme54, [0, 3, 14, 15], addr54⟩⟩
  | 55 => ⟨15, some ⟨scheme55, [0, 15, 3], addr55⟩⟩
  | 56 => ⟨15, some ⟨scheme56, [0, 15, 10, 3, 12, 2], addr56⟩⟩
  | 65 => ⟨15, some ⟨scheme65, [0, 4, 14, 1], addr65⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x0]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[0, 1, 3, 1, 0], [(8, 7), (8, 2), (6, 5), (1, 2)]⟩

end Levine.ChartWalshPrice.SignedPivot5_1997


namespace Levine.ChartWalshPrice.SignedPivot5_1997

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 1997 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_1997
