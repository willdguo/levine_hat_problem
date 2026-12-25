import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot5_3823Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot5_3823

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 3823) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_3823


namespace Levine.ChartWalshPrice.SignedPivot5_3823

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot5_3823


namespace Levine.ChartWalshPrice.SignedPivot5_3823

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 5 3823 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot5_3823


namespace Levine.ChartWalshPrice.SignedPivot5_3823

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

def addr6 : ℕ → ℕ := fun j => match j with
      | 2 => 160
      | _ => 0

abbrev scheme8 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_c93b605b1fd9b2ee

abbrev addr8 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme9 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_27c4a59f3b67151c

abbrev addr9 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme11 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_acdade51eeec4774

abbrev addr11 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme13 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_35f4487630c06014

abbrev addr13 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme15 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_84cb544e5700dd1c

abbrev addr15 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme16 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_a0da6f2c4ce54321

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme17 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_374ef983d9565a69

abbrev addr17 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme18 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_119bb312fbf87acd

def addr18 : ℕ → ℕ := fun j => readGuide #[0x12000000100000001100000000000000010000000300000002] (j % 8)

abbrev scheme19 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_4c96c981818fb51c

abbrev addr19 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme23 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_353dd0886b3d4990

abbrev addr23 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme24 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_44d4236c8fc4550c

abbrev addr24 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme26 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_e6a351416b162e03

abbrev addr26 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme27 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_1173f9a664dc75cb

abbrev addr27 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme29 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_2efab75a173da6d2

abbrev addr29 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme31 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_4df8334e8aad2759

def addr31 : ℕ → ℕ := fun j => match j with
      | 482 => 32
      | 802 => 48
      | 866 => 35
      | _ => 0

abbrev scheme33 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_84cf65793e980f1e

abbrev addr33 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme34 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_694ae238423bcf39

abbrev addr34 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme36 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_9b9cc300c232141d

def addr36 : ℕ → ℕ := fun j => readGuide #[0x800000070000000000000000000000000000000000000004100000009000000500000000000000040000000000000004300000000000000000000000000000000000000000000000b0000000000000000000000000000000000000061000000600000000000000053000000000000004200000000000000520000000000000000] (j % 33)

abbrev scheme44 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_23957ec2b40e6d98

abbrev addr44 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme45 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_57e3bb642577d9b2

def addr45 : ℕ → ℕ := fun j => readGuide #[0x8300000080000000000000009100000081000000000000000000000000000000000000000000000092000000000000000000000090000000000000000000000082] (j % 19)

abbrev scheme47 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_1f04745d9d78325c

abbrev addr47 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme49 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_44b628e143747b68

abbrev addr49 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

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

abbrev scheme59 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_752e9947e1b09041

abbrev addr59 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme60 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_56e44372f6c2d7d2

abbrev addr60 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme61 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_c99a52455e33129b

abbrev addr61 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme62 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_03a8f1843ae8d967

abbrev addr62 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨5, some ⟨scheme1, [1], addr1⟩⟩
  | 2 => ⟨5, some ⟨scheme2, [1, 10], addr2⟩⟩
  | 4 => ⟨5, some ⟨scheme4, [1, 10], addr4⟩⟩
  | 6 => ⟨5, some ⟨scheme6, [1, 3, 11, 12], addr6⟩⟩
  | 8 => ⟨5, some ⟨scheme8, [1], addr8⟩⟩
  | 9 => ⟨5, some ⟨scheme9, [1], addr9⟩⟩
  | 11 => ⟨5, some ⟨scheme11, [1], addr11⟩⟩
  | 13 => ⟨5, some ⟨scheme13, [1], addr13⟩⟩
  | 15 => ⟨5, some ⟨scheme15, [1], addr15⟩⟩
  | 16 => ⟨10, some ⟨scheme16, [1, 10], addr16⟩⟩
  | 17 => ⟨10, some ⟨scheme17, [1, 10], addr17⟩⟩
  | 18 => ⟨10, some ⟨scheme18, [1, 0, 11, 12, 13, 14], addr18⟩⟩
  | 19 => ⟨10, some ⟨scheme19, [1, 0, 11, 5, 15, 14, 6], addr19⟩⟩
  | 23 => ⟨10, some ⟨scheme23, [1, 10], addr23⟩⟩
  | 24 => ⟨10, some ⟨scheme24, [1, 10], addr24⟩⟩
  | 26 => ⟨10, some ⟨scheme26, [1, 10], addr26⟩⟩
  | 27 => ⟨10, some ⟨scheme27, [1, 10], addr27⟩⟩
  | 29 => ⟨10, some ⟨scheme29, [1, 10], addr29⟩⟩
  | 31 => ⟨10, some ⟨scheme31, [1, 0, 15, 7, 11, 14], addr31⟩⟩
  | 33 => ⟨10, some ⟨scheme33, [1, 10], addr33⟩⟩
  | 34 => ⟨10, some ⟨scheme34, [1, 10], addr34⟩⟩
  | 36 => ⟨10, some ⟨scheme36, [1, 11, 0, 15, 16, 8, 14, 9, 17], addr36⟩⟩
  | 44 => ⟨10, some ⟨scheme44, [1, 10], addr44⟩⟩
  | 45 => ⟨10, some ⟨scheme45, [1, 0, 11, 12, 18, 14], addr45⟩⟩
  | 47 => ⟨10, some ⟨scheme47, [1, 10], addr47⟩⟩
  | 49 => ⟨10, some ⟨scheme49, [1, 10], addr49⟩⟩
  | 51 => ⟨15, some ⟨scheme51, [0, 10], addr51⟩⟩
  | 52 => ⟨15, some ⟨scheme52, [1], addr52⟩⟩
  | 53 => ⟨15, some ⟨scheme53, [1], addr53⟩⟩
  | 54 => ⟨15, some ⟨scheme54, [1, 2, 0, 10, 3, 4, 11], addr54⟩⟩
  | 55 => ⟨15, some ⟨scheme55, [0, 10], addr55⟩⟩
  | 59 => ⟨15, some ⟨scheme59, [10, 0], addr59⟩⟩
  | 60 => ⟨15, some ⟨scheme60, [1], addr60⟩⟩
  | 61 => ⟨15, some ⟨scheme61, [1], addr61⟩⟩
  | 62 => ⟨15, some ⟨scheme62, [1, 3, 10, 0], addr62⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x1]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[0, 2, 1, 3, 1, 2, 3, 0], [(8, 6), (7, 8), (7, 3), (6, 8), (6, 5), (6, 4), (6, 0), (8, 6), (5, 8), (5, 6), (5, 0), (4, 8), (4, 6), (4, 0), (1, 3), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot5_3823
