import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot5_3782Parts.Part010

namespace Levine.ChartWalshPrice.SignedPivot5_3782

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 3782) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_3782


namespace Levine.ChartWalshPrice.SignedPivot5_3782

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot5_3782


namespace Levine.ChartWalshPrice.SignedPivot5_3782

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 5 3782 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot5_3782


namespace Levine.ChartWalshPrice.SignedPivot5_3782

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_49e382c51b318264

def addr1 : ℕ → ℕ := fun j => match j with
      | 25 => 16388
      | 26 => 16389
      | _ => 0

abbrev scheme2 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_2d927df409d12bf2

abbrev addr2 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme3 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_5ae4b0a30bebaa97

def addr3 : ℕ → ℕ := fun j => match j with
      | 25 => 16396
      | 26 => 16397
      | _ => 0

abbrev scheme4 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_f6094f9987daf65a

abbrev addr4 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme5 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_eb24167f504fc793

abbrev addr5 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme8 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_c93b605b1fd9b2ee

abbrev addr8 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme9 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_27c4a59f3b67151c

def addr9 : ℕ → ℕ := fun j => readGuide #[0x280000000000006004000000380000003000000040] (j % 6)

abbrev scheme12 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_58b29b87d57a48ef

abbrev addr12 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme13 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_35f4487630c06014

abbrev addr13 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme14 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_723a594ee5f789cb

abbrev addr14 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme15 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_84cb544e5700dd1c

abbrev addr15 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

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
      | 241 => 4
      | 999 => 8196
      | _ => 0

abbrev scheme24 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_44d4236c8fc4550c

abbrev addr24 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme25 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_efbc0c7b950541fd

def addr25 : ℕ → ℕ := fun j => match j with
      | 721 => 8
      | _ => 0

abbrev scheme27 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_1173f9a664dc75cb

def addr27 : ℕ → ℕ := fun j => match j with
      | 163 => 8204
      | 803 => 16
      | 931 => 8205
      | _ => 0

abbrev scheme29 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_2efab75a173da6d2

abbrev addr29 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme30 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_c8a6a1a7c3b7efdc

abbrev addr30 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme33 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_84cf65793e980f1e

def addr33 : ℕ → ℕ := fun j => match j with
      | 1010 => 24
      | _ => 0

abbrev scheme34 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_694ae238423bcf39

abbrev addr34 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme37 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_156fc901446f52dd

abbrev addr37 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme38 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_0e5d3e81884ba53f

abbrev addr38 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme39 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_d1426d0e510d69d4

abbrev addr39 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme42 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_fda2dabb4b92f0d2

abbrev addr42 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme43 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_96068c40f3e8b8e8

abbrev addr43 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme44 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_23957ec2b40e6d98

abbrev addr44 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme45 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_57e3bb642577d9b2

def addr45 : ℕ → ℕ := fun j => match j with
      | 844 => 32
      | _ => 0

abbrev scheme48 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_4c79ccf170069607

abbrev addr48 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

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

abbrev scheme55 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_abd5ac363053f609

abbrev addr55 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme56 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_bb4f27c69104d582

abbrev addr56 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme57 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_5331d0bc661c15cd

abbrev addr57 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme59 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_752e9947e1b09041

abbrev addr59 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme61 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_c99a52455e33129b

abbrev addr61 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme62 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_03a8f1843ae8d967

abbrev addr62 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme63 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_cb022808c5055314

abbrev addr63 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme65 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_ad93288ab2c11d51

abbrev addr65 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨5, some ⟨scheme1, [1, 12, 13], addr1⟩⟩
  | 2 => ⟨5, some ⟨scheme2, [1], addr2⟩⟩
  | 3 => ⟨5, some ⟨scheme3, [0, 12], addr3⟩⟩
  | 4 => ⟨5, some ⟨scheme4, [0], addr4⟩⟩
  | 5 => ⟨5, some ⟨scheme5, [1], addr5⟩⟩
  | 8 => ⟨5, some ⟨scheme8, [1, 12], addr8⟩⟩
  | 9 => ⟨5, some ⟨scheme9, [1, 14], addr9⟩⟩
  | 12 => ⟨5, some ⟨scheme12, [0, 12], addr12⟩⟩
  | 13 => ⟨5, some ⟨scheme13, [0, 12], addr13⟩⟩
  | 14 => ⟨5, some ⟨scheme14, [1], addr14⟩⟩
  | 15 => ⟨5, some ⟨scheme15, [1, 12], addr15⟩⟩
  | 16 => ⟨10, some ⟨scheme16, [1, 12, 13, 8, 14, 15], addr16⟩⟩
  | 17 => ⟨10, some ⟨scheme17, [1, 12, 9, 14, 8], addr17⟩⟩
  | 18 => ⟨10, some ⟨scheme18, [1, 0, 7, 12, 16, 17], addr18⟩⟩
  | 19 => ⟨10, some ⟨scheme19, [0, 12], addr19⟩⟩
  | 21 => ⟨10, some ⟨scheme21, [1, 12, 5, 13], addr21⟩⟩
  | 23 => ⟨10, some ⟨scheme23, [1, 13, 0, 18, 19, 20, 12, 21, 3, 10, 22, 23, 24, 25], addr23⟩⟩
  | 24 => ⟨10, some ⟨scheme24, [1, 0, 26, 27, 2], addr24⟩⟩
  | 25 => ⟨10, some ⟨scheme25, [0, 13, 28, 1, 26, 3, 18, 19, 29], addr25⟩⟩
  | 27 => ⟨10, some ⟨scheme27, [0, 13, 12, 1, 26, 30, 28, 31], addr27⟩⟩
  | 29 => ⟨10, some ⟨scheme29, [0, 26, 10], addr29⟩⟩
  | 30 => ⟨10, some ⟨scheme30, [0, 13, 7, 14, 12, 29, 27], addr30⟩⟩
  | 33 => ⟨10, some ⟨scheme33, [0, 16], addr33⟩⟩
  | 34 => ⟨10, some ⟨scheme34, [0, 13, 18, 14], addr34⟩⟩
  | 37 => ⟨10, some ⟨scheme37, [1, 12, 19, 10, 22], addr37⟩⟩
  | 38 => ⟨10, some ⟨scheme38, [1, 0, 26, 21], addr38⟩⟩
  | 39 => ⟨10, some ⟨scheme39, [0, 31, 13, 27, 26, 32], addr39⟩⟩
  | 42 => ⟨10, some ⟨scheme42, [1, 13, 12, 0, 33], addr42⟩⟩
  | 43 => ⟨10, some ⟨scheme43, [0, 14, 1, 30], addr43⟩⟩
  | 44 => ⟨10, some ⟨scheme44, [1, 26, 20, 32, 0, 18], addr44⟩⟩
  | 45 => ⟨10, some ⟨scheme45, [0, 13, 11, 28, 14, 1, 30, 34], addr45⟩⟩
  | 48 => ⟨10, some ⟨scheme48, [1, 0, 18, 12], addr48⟩⟩
  | 49 => ⟨10, some ⟨scheme49, [1, 13], addr49⟩⟩
  | 50 => ⟨10, some ⟨scheme50, [1, 14, 27, 0], addr50⟩⟩
  | 51 => ⟨15, some ⟨scheme51, [0, 1, 12, 2, 3], addr51⟩⟩
  | 52 => ⟨15, some ⟨scheme52, [12, 2, 3, 1, 13, 14], addr52⟩⟩
  | 53 => ⟨15, some ⟨scheme53, [0, 12, 2, 13, 1, 15, 4, 16], addr53⟩⟩
  | 55 => ⟨15, some ⟨scheme55, [1, 2, 0, 12, 4, 5, 6], addr55⟩⟩
  | 56 => ⟨15, some ⟨scheme56, [0, 12, 6, 17, 13, 18], addr56⟩⟩
  | 57 => ⟨15, some ⟨scheme57, [0, 12, 15], addr57⟩⟩
  | 59 => ⟨15, some ⟨scheme59, [0, 14, 12, 7, 1], addr59⟩⟩
  | 61 => ⟨15, some ⟨scheme61, [1, 0, 3], addr61⟩⟩
  | 62 => ⟨15, some ⟨scheme62, [1, 12, 2, 13, 3, 15], addr62⟩⟩
  | 63 => ⟨15, some ⟨scheme63, [0, 12, 1, 3, 13, 19, 2], addr63⟩⟩
  | 65 => ⟨15, some ⟨scheme65, [1, 12, 0, 17, 6], addr65⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x1]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[0, 1, 2, 1, 3, 1, 2, 3, 1, 0], [(8, 6), (7, 6), (5, 4), (4, 5), (5, 4), (1, 3), (1, 2)]⟩

end Levine.ChartWalshPrice.SignedPivot5_3782
