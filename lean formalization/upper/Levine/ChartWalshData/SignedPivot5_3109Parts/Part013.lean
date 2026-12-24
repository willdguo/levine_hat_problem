import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot5_3109Parts.Part012

namespace Levine.ChartWalshPrice.SignedPivot5_3109

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 3109) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_3109


namespace Levine.ChartWalshPrice.SignedPivot5_3109

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot5_3109


namespace Levine.ChartWalshPrice.SignedPivot5_3109

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 5 3109 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot5_3109


namespace Levine.ChartWalshPrice.SignedPivot5_3109

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_49e382c51b318264

def addr1 : ℕ → ℕ := fun j => match j with
      | 5 => 16428
      | 7 => 112
      | 25 => 16429
      | 31 => 120
      | _ => 0

abbrev scheme2 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_2d927df409d12bf2

def addr2 : ℕ → ℕ := fun j => match j with
      | 9 => 16396
      | 11 => 128
      | 21 => 16397
      | _ => 0

abbrev scheme3 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_5ae4b0a30bebaa97

def addr3 : ℕ → ℕ := fun j => match j with
      | 5 => 136
      | 6 => 16420
      | 17 => 144
      | 19 => 152
      | _ => 0

abbrev scheme4 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_f6094f9987daf65a

def addr4 : ℕ → ℕ := fun j => match j with
      | 6 => 160
      | 9 => 168
      | 30 => 176
      | _ => 0

abbrev scheme5 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_eb24167f504fc793

def addr5 : ℕ → ℕ := fun j => readGuide #[0xc8000000c0000000b80000000000006004000000d800000000000000d000000000] (j % 9)

abbrev scheme6 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_3c521acf51c3b077

def addr6 : ℕ → ℕ := fun j => readGuide #[0x40340000800400004005000000e000000000000000e800004004000000e1] (j % 8)

abbrev scheme7 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_da891ff7f578d1f4

def addr7 : ℕ → ℕ := fun j => match j with
      | 5 => 240
      | 29 => 248
      | _ => 0

abbrev scheme8 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_c93b605b1fd9b2ee

def addr8 : ℕ → ℕ := fun j => match j with
      | 14 => 32780
      | 21 => 256
      | 26 => 264
      | _ => 0

abbrev scheme9 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_27c4a59f3b67151c

def addr9 : ℕ → ℕ := fun j => match j with
      | 7 => 16412
      | 14 => 16404
      | 20 => 272
      | 26 => 280
      | _ => 0

abbrev scheme12 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_58b29b87d57a48ef

def addr12 : ℕ → ℕ := fun j => match j with
      | 29 => 24588
      | _ => 0

abbrev scheme13 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_35f4487630c06014

def addr13 : ℕ → ℕ := fun j => match j with
      | 27 => 288
      | _ => 0

abbrev scheme16 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_a0da6f2c4ce54321

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme17 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_374ef983d9565a69

abbrev addr17 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme18 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_119bb312fbf87acd

def addr18 : ℕ → ℕ := fun j => match j with
      | 481 => 20
      | _ => 0

abbrev scheme19 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_4c96c981818fb51c

def addr19 : ℕ → ℕ := fun j => match j with
      | 465 => 8
      | _ => 0

abbrev scheme20 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_daded06d489ef055

abbrev addr20 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme21 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_0d5e2a435eb1064c

abbrev addr21 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme22 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_984e5efddf1716ec

def addr22 : ℕ → ℕ := fun j => match j with
      | 458 => 16
      | _ => 0

abbrev scheme23 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_353dd0886b3d4990

abbrev addr23 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme24 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_44d4236c8fc4550c

def addr24 : ℕ → ℕ := fun j => match j with
      | 803 => 24
      | _ => 0

abbrev scheme25 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_efbc0c7b950541fd

abbrev addr25 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme26 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_e6a351416b162e03

abbrev addr26 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme29 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_2efab75a173da6d2

abbrev addr29 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme30 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_c8a6a1a7c3b7efdc

def addr30 : ℕ → ℕ := fun j => match j with
      | 237 => 8204
      | 269 => 8196
      | 657 => 32
      | _ => 0

abbrev scheme31 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_4df8334e8aad2759

def addr31 : ℕ → ℕ := fun j => readGuide #[0x3400000000000000380000002800000000000000000000002400000000000000300000000000000000] (j % 11)

abbrev scheme32 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_d9fe6250e4840066

abbrev addr32 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme33 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_84cf65793e980f1e

def addr33 : ℕ → ℕ := fun j => match j with
      | 179 => 64
      | _ => 0

abbrev scheme34 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_694ae238423bcf39

def addr34 : ℕ → ℕ := fun j => match j with
      | 1010 => 72
      | _ => 0

abbrev scheme35 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_072e2370826cd158

abbrev addr35 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme36 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_9b9cc300c232141d

def addr36 : ℕ → ℕ := fun j => readGuide #[0x1c000000000000000c00000000000000040000000000000000000020140000002c] (j % 9)

abbrev scheme37 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_156fc901446f52dd

abbrev addr37 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme42 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_fda2dabb4b92f0d2

abbrev addr42 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme43 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_96068c40f3e8b8e8

def addr43 : ℕ → ℕ := fun j => match j with
      | 734 => 8220
      | _ => 0

abbrev scheme48 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_4c79ccf170069607

def addr48 : ℕ → ℕ := fun j => readGuide #[0x580000006000002024000000000000000000000000000000000000005000000000000000680000000000000000000000000000000000000000] (j % 15)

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

abbrev scheme58 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_c8d970f06907a6d5

abbrev addr58 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme59 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_752e9947e1b09041

abbrev addr59 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme60 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_56e44372f6c2d7d2

abbrev addr60 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme65 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_ad93288ab2c11d51

abbrev addr65 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨5, some ⟨scheme1, [1, 20, 21], addr1⟩⟩
  | 2 => ⟨5, some ⟨scheme2, [1, 20, 21], addr2⟩⟩
  | 3 => ⟨5, some ⟨scheme3, [1, 13, 20, 21], addr3⟩⟩
  | 4 => ⟨5, some ⟨scheme4, [1, 20, 21], addr4⟩⟩
  | 5 => ⟨5, some ⟨scheme5, [1, 20, 21, 22], addr5⟩⟩
  | 6 => ⟨5, some ⟨scheme6, [0, 20, 22], addr6⟩⟩
  | 7 => ⟨5, some ⟨scheme7, [1, 20, 23], addr7⟩⟩
  | 8 => ⟨5, some ⟨scheme8, [1, 20], addr8⟩⟩
  | 9 => ⟨5, some ⟨scheme9, [1, 20, 22, 21], addr9⟩⟩
  | 12 => ⟨5, some ⟨scheme12, [1, 21, 7], addr12⟩⟩
  | 13 => ⟨5, some ⟨scheme13, [1, 20, 22, 21], addr13⟩⟩
  | 16 => ⟨10, some ⟨scheme16, [0, 20, 21, 22, 7], addr16⟩⟩
  | 17 => ⟨10, some ⟨scheme17, [1, 20, 21, 22, 7, 3, 23], addr17⟩⟩
  | 18 => ⟨10, some ⟨scheme18, [1, 20, 21, 0, 23, 24, 12, 25], addr18⟩⟩
  | 19 => ⟨10, some ⟨scheme19, [1, 20, 7, 0, 23, 13, 22], addr19⟩⟩
  | 20 => ⟨10, some ⟨scheme20, [1, 20, 0, 13, 23, 24, 26, 27], addr20⟩⟩
  | 21 => ⟨10, some ⟨scheme21, [1, 20, 21, 24, 3, 22], addr21⟩⟩
  | 22 => ⟨10, some ⟨scheme22, [1, 20, 21, 28, 0], addr22⟩⟩
  | 23 => ⟨10, some ⟨scheme23, [1, 20, 21, 13, 22, 29, 0], addr23⟩⟩
  | 24 => ⟨10, some ⟨scheme24, [1, 20, 21, 0, 29, 7, 22, 23], addr24⟩⟩
  | 25 => ⟨10, some ⟨scheme25, [1, 20, 21, 0, 23, 13], addr25⟩⟩
  | 26 => ⟨10, some ⟨scheme26, [1, 20, 13, 14, 21, 30, 7, 15], addr26⟩⟩
  | 29 => ⟨10, some ⟨scheme29, [1, 20, 31, 16, 32], addr29⟩⟩
  | 30 => ⟨10, some ⟨scheme30, [1, 20, 21, 33, 34, 16, 23, 35, 36, 3, 17, 32, 37, 38, 39, 40], addr30⟩⟩
  | 31 => ⟨10, some ⟨scheme31, [1, 20, 7, 38, 35, 37, 21, 18, 41, 32, 34, 42], addr31⟩⟩
  | 32 => ⟨10, some ⟨scheme32, [1, 20, 43, 44, 32, 22], addr32⟩⟩
  | 33 => ⟨10, some ⟨scheme33, [1, 33, 21, 43, 3, 20], addr33⟩⟩
  | 34 => ⟨10, some ⟨scheme34, [1, 33, 13, 37, 21, 45], addr34⟩⟩
  | 35 => ⟨10, some ⟨scheme35, [1, 20, 21, 0, 46, 37, 19], addr35⟩⟩
  | 36 => ⟨10, some ⟨scheme36, [1, 20, 33, 23], addr36⟩⟩
  | 37 => ⟨10, some ⟨scheme37, [1, 33, 21, 20, 32], addr37⟩⟩
  | 42 => ⟨10, some ⟨scheme42, [20, 7, 1, 16, 21], addr42⟩⟩
  | 43 => ⟨10, some ⟨scheme43, [0, 20, 13, 21, 47, 16, 38, 48], addr43⟩⟩
  | 48 => ⟨10, some ⟨scheme48, [1, 20, 43, 13, 45, 7, 21, 49, 50, 4, 15, 44, 51, 23], addr48⟩⟩
  | 51 => ⟨15, some ⟨scheme51, [0, 20, 1, 2, 3], addr51⟩⟩
  | 52 => ⟨15, some ⟨scheme52, [0, 20, 1], addr52⟩⟩
  | 53 => ⟨15, some ⟨scheme53, [1, 20, 3], addr53⟩⟩
  | 54 => ⟨15, some ⟨scheme54, [1, 20, 21, 4], addr54⟩⟩
  | 55 => ⟨15, some ⟨scheme55, [1, 21, 20, 2], addr55⟩⟩
  | 56 => ⟨15, some ⟨scheme56, [1, 3, 22, 20], addr56⟩⟩
  | 57 => ⟨15, some ⟨scheme57, [1, 20, 0, 21], addr57⟩⟩
  | 58 => ⟨15, some ⟨scheme58, [1, 20, 0, 5, 4, 6], addr58⟩⟩
  | 59 => ⟨15, some ⟨scheme59, [1, 21, 20, 7, 23, 0, 24, 8, 9], addr59⟩⟩
  | 60 => ⟨15, some ⟨scheme60, [1, 20, 0, 23, 7, 10], addr60⟩⟩
  | 65 => ⟨15, some ⟨scheme65, [0, 20, 1, 7, 11, 22], addr65⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0xa005000000470100004602000045040000440800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004310]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[2, 3, 0, 1, 3, 1, 0, 2, 3], [(8, 7), (8, 6), (8, 3), (7, 6), (6, 7), (7, 6), (1, 3), (0, 3)]⟩

end Levine.ChartWalshPrice.SignedPivot5_3109
