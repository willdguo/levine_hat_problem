import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot5_1337Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot5_1337

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot5_1337


namespace Levine.ChartWalshPrice.SignedPivot5_1337

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 5 1337 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot5_1337


namespace Levine.ChartWalshPrice.SignedPivot5_1337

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
      | 1 => 112
      | 19 => 116
      | _ => 0

abbrev scheme3 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_5ae4b0a30bebaa97

def addr3 : ℕ → ℕ := fun j => match j with
      | 5 => 120
      | 25 => 124
      | _ => 0

abbrev scheme4 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_f6094f9987daf65a

def addr4 : ℕ → ℕ := fun j => match j with
      | 10 => 128
      | 22 => 132
      | 29 => 136
      | _ => 0

abbrev scheme8 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_c93b605b1fd9b2ee

def addr8 : ℕ → ℕ := fun j => match j with
      | 27 => 140
      | _ => 0

abbrev scheme12 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_58b29b87d57a48ef

abbrev addr12 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme13 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_35f4487630c06014

def addr13 : ℕ → ℕ := fun j => match j with
      | 13 => 144
      | _ => 0

abbrev scheme14 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_723a594ee5f789cb

abbrev addr14 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme15 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_84cb544e5700dd1c

abbrev addr15 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme16 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_a0da6f2c4ce54321

def addr16 : ℕ → ℕ := fun j => readGuide #[0x10000000000000000c000000000000000000000000000000080000001c0000001800000004000000000000001400000000000000000000001100000000] (j % 18)

abbrev scheme17 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_374ef983d9565a69

def addr17 : ℕ → ℕ := fun j => match j with
      | 427 => 32
      | 773 => 36
      | 789 => 34
      | 893 => 38
      | _ => 0

abbrev scheme18 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_119bb312fbf87acd

def addr18 : ℕ → ℕ := fun j => readGuide #[0x2c0000000000000000000000340000003000000028000000000000003100000000] (j % 9)

abbrev scheme19 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_4c96c981818fb51c

def addr19 : ℕ → ℕ := fun j => match j with
      | 221 => 56
      | _ => 0

abbrev scheme23 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_353dd0886b3d4990

abbrev addr23 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme24 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_44d4236c8fc4550c

def addr24 : ℕ → ℕ := fun j => match j with
      | 833 => 60
      | 865 => 61
      | 961 => 64
      | _ => 0

abbrev scheme25 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_efbc0c7b950541fd

abbrev addr25 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme29 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_2efab75a173da6d2

abbrev addr29 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme33 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_84cf65793e980f1e

def addr33 : ℕ → ℕ := fun j => match j with
      | 852 => 68
      | _ => 0

abbrev scheme37 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_156fc901446f52dd

def addr37 : ℕ → ℕ := fun j => match j with
      | 1002 => 72
      | _ => 0

abbrev scheme38 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_0e5d3e81884ba53f

abbrev addr38 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme42 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_fda2dabb4b92f0d2

def addr42 : ℕ → ℕ := fun j => readGuide #[0x590000005800000000000000000000000000000000000000000000005d000000000000004d0000005c000000530000000000000000000000500000004c00000055000000000000006000000054000000000000000000000000] (j % 23)

abbrev scheme43 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_96068c40f3e8b8e8

def addr43 : ℕ → ℕ := fun j => match j with
      | 121 => 100
      | 857 => 104
      | _ => 0

abbrev scheme44 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_23957ec2b40e6d98

def addr44 : ℕ → ℕ := fun j => match j with
      | 426 => 108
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

abbrev scheme57 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_5331d0bc661c15cd

abbrev addr57 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme59 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_752e9947e1b09041

abbrev addr59 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme61 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_c99a52455e33129b

abbrev addr61 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme63 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_cb022808c5055314

abbrev addr63 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme65 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_ad93288ab2c11d51

abbrev addr65 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨5, some ⟨scheme1, [0, 21], addr1⟩⟩
  | 2 => ⟨5, some ⟨scheme2, [0, 7, 22], addr2⟩⟩
  | 3 => ⟨5, some ⟨scheme3, [0, 21], addr3⟩⟩
  | 4 => ⟨5, some ⟨scheme4, [0, 21], addr4⟩⟩
  | 8 => ⟨5, some ⟨scheme8, [0, 21], addr8⟩⟩
  | 12 => ⟨5, some ⟨scheme12, [7, 21], addr12⟩⟩
  | 13 => ⟨5, some ⟨scheme13, [0, 21], addr13⟩⟩
  | 14 => ⟨5, some ⟨scheme14, [7, 23], addr14⟩⟩
  | 15 => ⟨5, some ⟨scheme15, [7, 21], addr15⟩⟩
  | 16 => ⟨10, some ⟨scheme16, [0, 5, 6, 21, 22, 18, 23, 24, 25, 26, 27], addr16⟩⟩
  | 17 => ⟨10, some ⟨scheme17, [0, 22, 6, 28, 26, 25, 29, 30, 31, 7, 24, 32, 33, 34, 35], addr17⟩⟩
  | 18 => ⟨10, some ⟨scheme18, [0, 21, 36, 37, 38, 39, 40, 23, 29, 41, 4, 1, 30, 33, 42], addr18⟩⟩
  | 19 => ⟨10, some ⟨scheme19, [0, 21, 7, 22, 41, 30, 43, 33, 44, 42, 45, 46, 28, 25, 47], addr19⟩⟩
  | 23 => ⟨10, some ⟨scheme23, [0, 43, 22, 5, 17, 48], addr23⟩⟩
  | 24 => ⟨10, some ⟨scheme24, [0, 22, 17, 18, 6, 37, 49, 50, 51], addr24⟩⟩
  | 25 => ⟨10, some ⟨scheme25, [0, 17, 43, 5, 47, 30], addr25⟩⟩
  | 29 => ⟨10, some ⟨scheme29, [0, 22, 40, 17, 26, 30], addr29⟩⟩
  | 33 => ⟨10, some ⟨scheme33, [7, 28, 52, 0, 19, 30, 38, 53, 43, 18, 54], addr33⟩⟩
  | 37 => ⟨10, some ⟨scheme37, [0, 6, 43, 21, 44, 20, 55], addr37⟩⟩
  | 38 => ⟨10, some ⟨scheme38, [0, 22, 40, 43, 53, 7, 21], addr38⟩⟩
  | 42 => ⟨10, some ⟨scheme42, [0, 22, 49, 37, 56, 57, 58, 23, 18, 21, 10, 52, 59], addr42⟩⟩
  | 43 => ⟨10, some ⟨scheme43, [0, 22, 5, 60, 61], addr43⟩⟩
  | 44 => ⟨10, some ⟨scheme44, [0, 22, 20, 45, 30, 38, 7, 53, 27, 44, 2, 54], addr44⟩⟩
  | 48 => ⟨10, some ⟨scheme48, [0, 22, 7, 60, 21], addr48⟩⟩
  | 49 => ⟨10, some ⟨scheme49, [0, 22, 18, 7, 49, 37, 12, 5, 55], addr49⟩⟩
  | 50 => ⟨10, some ⟨scheme50, [0, 43, 22, 30], addr50⟩⟩
  | 51 => ⟨15, some ⟨scheme51, [0, 21, 1, 22, 23, 2, 24, 25, 26, 3, 27, 4, 28], addr51⟩⟩
  | 52 => ⟨15, some ⟨scheme52, [0, 24, 5, 29, 6, 25], addr52⟩⟩
  | 53 => ⟨15, some ⟨scheme53, [0, 23, 22, 7, 25, 8], addr53⟩⟩
  | 55 => ⟨15, some ⟨scheme55, [0, 21, 22, 24, 5, 29, 30, 31, 9, 10, 11], addr55⟩⟩
  | 57 => ⟨15, some ⟨scheme57, [7, 23, 22, 0, 26, 21, 32], addr57⟩⟩
  | 59 => ⟨15, some ⟨scheme59, [0, 24, 7, 22, 33], addr59⟩⟩
  | 61 => ⟨15, some ⟨scheme61, [6, 22, 8, 12, 13, 14, 21, 24, 32, 0, 15, 34, 35, 36, 37, 33, 26, 16, 38], addr61⟩⟩
  | 63 => ⟨15, some ⟨scheme63, [22, 24, 21, 7, 23, 8, 2], addr63⟩⟩
  | 65 => ⟨15, some ⟨scheme65, [0, 5, 24, 29, 17], addr65⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x7]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[1, 2, 1, 3, 1, 2, 3, 1], [(8, 6), (8, 5), (8, 3), (8, 2), (7, 6), (7, 5), (7, 3), (7, 2), (6, 8), (6, 7), (6, 2), (5, 8), (5, 7), (5, 2), (0, 3), (0, 2)]⟩

end Levine.ChartWalshPrice.SignedPivot5_1337


namespace Levine.ChartWalshPrice.SignedPivot5_1337

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 1337 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_1337
