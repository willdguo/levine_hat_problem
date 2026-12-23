import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot5_3209Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot5_3209

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot5_3209


namespace Levine.ChartWalshPrice.SignedPivot5_3209

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 5 3209 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot5_3209


namespace Levine.ChartWalshPrice.SignedPivot5_3209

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
      | 17 => 4
      | 22 => 5
      | _ => 0

abbrev scheme4 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_f6094f9987daf65a

def addr4 : ℕ → ℕ := fun j => match j with
      | 22 => 6
      | _ => 0

abbrev scheme5 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_eb24167f504fc793

abbrev addr5 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme8 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_c93b605b1fd9b2ee

abbrev addr8 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme10 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_797975336f1cab39

abbrev addr10 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme12 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_58b29b87d57a48ef

abbrev addr12 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme13 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_35f4487630c06014

abbrev addr13 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme16 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_a0da6f2c4ce54321

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme17 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_374ef983d9565a69

abbrev addr17 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme18 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_119bb312fbf87acd

abbrev addr18 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme19 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_4c96c981818fb51c

abbrev addr19 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme21 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_0d5e2a435eb1064c

abbrev addr21 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme23 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_353dd0886b3d4990

def addr23 : ℕ → ℕ := fun j => match j with
      | 464 => 2
      | _ => 0

abbrev scheme24 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_44d4236c8fc4550c

abbrev addr24 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme25 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_efbc0c7b950541fd

abbrev addr25 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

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

abbrev scheme33 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_84cf65793e980f1e

abbrev addr33 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme34 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_694ae238423bcf39

abbrev addr34 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme35 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_072e2370826cd158

abbrev addr35 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme36 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_9b9cc300c232141d

abbrev addr36 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme37 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_156fc901446f52dd

abbrev addr37 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme42 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_fda2dabb4b92f0d2

abbrev addr42 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme43 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_96068c40f3e8b8e8

abbrev addr43 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme48 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_4c79ccf170069607

abbrev addr48 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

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

abbrev scheme65 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_ad93288ab2c11d51

abbrev addr65 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨5, some ⟨scheme1, [1, 11], addr1⟩⟩
  | 2 => ⟨5, some ⟨scheme2, [1, 11], addr2⟩⟩
  | 3 => ⟨5, some ⟨scheme3, [1, 11, 12], addr3⟩⟩
  | 4 => ⟨5, some ⟨scheme4, [1, 13, 4, 12], addr4⟩⟩
  | 5 => ⟨5, some ⟨scheme5, [1, 11, 12], addr5⟩⟩
  | 8 => ⟨5, some ⟨scheme8, [1, 13, 14], addr8⟩⟩
  | 10 => ⟨5, some ⟨scheme10, [1, 11], addr10⟩⟩
  | 12 => ⟨5, some ⟨scheme12, [1, 11], addr12⟩⟩
  | 13 => ⟨5, some ⟨scheme13, [1, 11, 6], addr13⟩⟩
  | 16 => ⟨10, some ⟨scheme16, [1, 11, 4, 12, 8, 13, 2, 14], addr16⟩⟩
  | 17 => ⟨10, some ⟨scheme17, [1, 11, 5, 9, 15], addr17⟩⟩
  | 18 => ⟨10, some ⟨scheme18, [5, 14, 11], addr18⟩⟩
  | 19 => ⟨10, some ⟨scheme19, [1, 11, 5, 14, 16, 17], addr19⟩⟩
  | 21 => ⟨10, some ⟨scheme21, [1, 15, 0, 11], addr21⟩⟩
  | 23 => ⟨10, some ⟨scheme23, [1, 16, 14, 18, 11, 2], addr23⟩⟩
  | 24 => ⟨10, some ⟨scheme24, [1, 16, 0, 4, 11], addr24⟩⟩
  | 25 => ⟨10, some ⟨scheme25, [1, 14, 11, 2], addr25⟩⟩
  | 28 => ⟨10, some ⟨scheme28, [1, 4, 2, 17, 15], addr28⟩⟩
  | 29 => ⟨10, some ⟨scheme29, [5, 16, 1, 4, 15], addr29⟩⟩
  | 30 => ⟨10, some ⟨scheme30, [1, 16, 14, 15], addr30⟩⟩
  | 31 => ⟨10, some ⟨scheme31, [1, 16, 3, 5, 12], addr31⟩⟩
  | 32 => ⟨10, some ⟨scheme32, [1, 14, 6, 5, 11], addr32⟩⟩
  | 33 => ⟨10, some ⟨scheme33, [1, 16, 6, 12, 19, 14, 0], addr33⟩⟩
  | 34 => ⟨10, some ⟨scheme34, [1, 11, 6, 10, 14, 15], addr34⟩⟩
  | 35 => ⟨10, some ⟨scheme35, [1, 15, 5], addr35⟩⟩
  | 36 => ⟨10, some ⟨scheme36, [1, 16, 14, 6, 4, 20], addr36⟩⟩
  | 37 => ⟨10, some ⟨scheme37, [1, 20, 10, 2, 19], addr37⟩⟩
  | 42 => ⟨10, some ⟨scheme42, [1, 4, 14, 11], addr42⟩⟩
  | 43 => ⟨10, some ⟨scheme43, [1, 11, 3, 14, 6, 21, 18], addr43⟩⟩
  | 48 => ⟨10, some ⟨scheme48, [1, 11, 2, 14, 18], addr48⟩⟩
  | 51 => ⟨15, some ⟨scheme51, [0, 1, 11, 12, 2, 13, 14, 3, 15], addr51⟩⟩
  | 52 => ⟨15, some ⟨scheme52, [0, 1, 13, 4, 11, 12, 2], addr52⟩⟩
  | 53 => ⟨15, some ⟨scheme53, [3, 1, 12, 5, 11, 6, 13, 15], addr53⟩⟩
  | 54 => ⟨15, some ⟨scheme54, [3, 5, 2, 13, 16], addr54⟩⟩
  | 55 => ⟨15, some ⟨scheme55, [1, 6, 13, 12, 3], addr55⟩⟩
  | 56 => ⟨15, some ⟨scheme56, [1, 6, 13], addr56⟩⟩
  | 57 => ⟨15, some ⟨scheme57, [1, 12, 11, 6, 14], addr57⟩⟩
  | 59 => ⟨15, some ⟨scheme59, [1, 6, 13, 11], addr59⟩⟩
  | 65 => ⟨15, some ⟨scheme65, [1, 4, 7, 13], addr65⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x1]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[0, 1, 3, 1, 0, 2, 1, 3, 1, 2], [(6, 7), (6, 5), (6, 4), (6, 3), (6, 2), (5, 4), (4, 5), (5, 4), (1, 2), (0, 3)]⟩

end Levine.ChartWalshPrice.SignedPivot5_3209


namespace Levine.ChartWalshPrice.SignedPivot5_3209

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 3209 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_3209
