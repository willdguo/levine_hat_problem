import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot5_3370Parts.Part011

namespace Levine.ChartWalshPrice.SignedPivot5_3370

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 3370) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_3370


namespace Levine.ChartWalshPrice.SignedPivot5_3370

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot5_3370


namespace Levine.ChartWalshPrice.SignedPivot5_3370

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 5 3370 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot5_3370


namespace Levine.ChartWalshPrice.SignedPivot5_3370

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
      | 25 => 12290
      | _ => 0

abbrev scheme4 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_f6094f9987daf65a

def addr4 : ℕ → ℕ := fun j => match j with
      | 1 => 156
      | 10 => 16390
      | 18 => 16386
      | 25 => 160
      | _ => 0

abbrev scheme5 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_eb24167f504fc793

abbrev addr5 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme6 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_3c521acf51c3b077

abbrev addr6 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme7 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_da891ff7f578d1f4

abbrev addr7 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme8 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_c93b605b1fd9b2ee

abbrev addr8 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme9 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_27c4a59f3b67151c

abbrev addr9 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme10 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_797975336f1cab39

abbrev addr10 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme11 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_acdade51eeec4774

def addr11 : ℕ → ℕ := fun j => match j with
      | 27 => 164
      | _ => 0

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

def addr17 : ℕ → ℕ := fun j => readGuide #[0x1002000000000000101a00000000000000000000104600000000000000000000001400000000000000000000105200000000000000000000000000000008000000000000102a000000000000000000000000000000000000000000000000000000000000000000000000000000000000101e0000103a0000000000000000000000100000200200000000000000040000000c0000000000002046] (j % 39)

abbrev scheme18 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_119bb312fbf87acd

def addr18 : ℕ → ℕ := fun j => readGuide #[0x280000002c000020420000000000000000000000000000000000000000000000000000002400000000000000000000000000000020000000000000001c000000000000000000000000000000000000000000000000000020220000103600000000000000000000201e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000203e0000102e0000000000000000000010220000202e0000000000000000000020360000000000002006000000000000203200000000000000000000105a000000000000000000000000000000180000000000000000000000000000100600001026000000000000000000000000] (j % 73)

abbrev scheme19 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_4c96c981818fb51c

abbrev addr19 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme20 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_daded06d489ef055

def addr20 : ℕ → ℕ := fun j => readGuide #[0x104200000000000000340000105e00000000000000000000103e0000000000000000000000000000200a0000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000004400000000000000000000100a0000105600000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000020120000004800000000000000000000104a0000003c0000104e0000000000000000000000380000000000002026000000000000200e00000000] (j % 58)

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

abbrev scheme26 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_e6a351416b162e03

abbrev addr26 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme27 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_1173f9a664dc75cb

abbrev addr27 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme28 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_0dab9aff07dcd58f

abbrev addr28 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme29 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_2efab75a173da6d2

def addr29 : ℕ → ℕ := fun j => readGuide #[0x4c0000100e000000000000000000000050000000540000202a] (j % 7)

abbrev scheme30 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_c8a6a1a7c3b7efdc

abbrev addr30 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme31 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_4df8334e8aad2759

abbrev addr31 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme32 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_d9fe6250e4840066

abbrev addr32 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme33 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_84cf65793e980f1e

abbrev addr33 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme34 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_694ae238423bcf39

def addr34 : ℕ → ℕ := fun j => readGuide #[0x600000000000001016000010320000005c000000000000006800000058000000640000000000000000000000000000000000002016000000000000203a000000000000000000000000000010120000000000000000] (j % 23)

abbrev scheme35 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_072e2370826cd158

abbrev addr35 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme36 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_9b9cc300c232141d

abbrev addr36 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme37 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_156fc901446f52dd

abbrev addr37 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme38 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_0e5d3e81884ba53f

abbrev addr38 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme39 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_d1426d0e510d69d4

abbrev addr39 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme40 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_06c677eafbcad22d

def addr40 : ℕ → ℕ := fun j => readGuide #[0x6c0000000000000078000000700000204a0000007c0000201a0000007400000000] (j % 9)

abbrev scheme41 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_172027e28ca49665

abbrev addr41 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme42 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_fda2dabb4b92f0d2

abbrev addr42 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme43 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_96068c40f3e8b8e8

abbrev addr43 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme44 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_23957ec2b40e6d98

abbrev addr44 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme45 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_57e3bb642577d9b2

abbrev addr45 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme46 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_8562b9766fc223f0

abbrev addr46 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme47 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_1f04745d9d78325c

def addr47 : ℕ → ℕ := fun j => readGuide #[0x204e00000000000000000000008000000098000000840000000000000000000000000000008800000094000000900000000000000000000000000000008c] (j % 17)

abbrev scheme48 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_4c79ccf170069607

abbrev addr48 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme49 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_44b628e143747b68

abbrev addr49 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme50 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_c752766b5cd0b0d2

abbrev addr50 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme51 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_c1b80de0851c039c

def addr51 : ℕ → ℕ := fun j => match j with
      | 7380 => 2
      | _ => 0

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

def addr60 : ℕ → ℕ := fun j => match j with
      | 16377 => 6
      | _ => 0

abbrev scheme61 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_c99a52455e33129b

abbrev addr61 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme62 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_03a8f1843ae8d967

abbrev addr62 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme63 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_cb022808c5055314

abbrev addr63 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme64 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_4f46b51953ba5cbd

abbrev addr64 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme65 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_ad93288ab2c11d51

abbrev addr65 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨5, some ⟨scheme1, [0], addr1⟩⟩
  | 2 => ⟨5, some ⟨scheme2, [0], addr2⟩⟩
  | 3 => ⟨5, some ⟨scheme3, [0, 13], addr3⟩⟩
  | 4 => ⟨5, some ⟨scheme4, [0, 13, 9], addr4⟩⟩
  | 5 => ⟨5, some ⟨scheme5, [0, 13], addr5⟩⟩
  | 6 => ⟨5, some ⟨scheme6, [0], addr6⟩⟩
  | 7 => ⟨5, some ⟨scheme7, [0, 13], addr7⟩⟩
  | 8 => ⟨5, some ⟨scheme8, [0, 13], addr8⟩⟩
  | 9 => ⟨5, some ⟨scheme9, [0, 13], addr9⟩⟩
  | 10 => ⟨5, some ⟨scheme10, [0, 13], addr10⟩⟩
  | 11 => ⟨5, some ⟨scheme11, [0, 13], addr11⟩⟩
  | 12 => ⟨5, some ⟨scheme12, [0, 13], addr12⟩⟩
  | 13 => ⟨5, some ⟨scheme13, [0, 13], addr13⟩⟩
  | 14 => ⟨5, some ⟨scheme14, [0, 13], addr14⟩⟩
  | 15 => ⟨5, some ⟨scheme15, [0], addr15⟩⟩
  | 16 => ⟨10, some ⟨scheme16, [0, 13, 14, 15], addr16⟩⟩
  | 17 => ⟨10, some ⟨scheme17, [0, 1, 13, 16, 17, 18, 7, 19, 20, 21, 22, 8, 23, 24, 25, 26], addr17⟩⟩
  | 18 => ⟨10, some ⟨scheme18, [0, 1, 26, 13, 17, 16, 27, 28, 29, 30, 14, 31, 32, 33], addr18⟩⟩
  | 19 => ⟨10, some ⟨scheme19, [0, 23, 28, 16, 14], addr19⟩⟩
  | 20 => ⟨10, some ⟨scheme20, [0, 1, 17, 13, 7, 16, 34, 35, 14, 36, 31, 23, 9, 26, 33, 37, 38, 39], addr20⟩⟩
  | 21 => ⟨10, some ⟨scheme21, [0, 13, 20], addr21⟩⟩
  | 22 => ⟨10, some ⟨scheme22, [0, 18, 31, 40, 38], addr22⟩⟩
  | 23 => ⟨10, some ⟨scheme23, [0, 13, 20], addr23⟩⟩
  | 24 => ⟨10, some ⟨scheme24, [0, 13, 24, 26], addr24⟩⟩
  | 25 => ⟨10, some ⟨scheme25, [0, 13, 20], addr25⟩⟩
  | 26 => ⟨10, some ⟨scheme26, [0, 13, 15, 22], addr26⟩⟩
  | 27 => ⟨10, some ⟨scheme27, [0, 33, 14, 13], addr27⟩⟩
  | 28 => ⟨10, some ⟨scheme28, [0, 13, 41, 20], addr28⟩⟩
  | 29 => ⟨10, some ⟨scheme29, [1, 0, 13, 7, 36, 16, 17, 14, 42, 31, 22, 10, 43, 44, 45], addr29⟩⟩
  | 30 => ⟨10, some ⟨scheme30, [0, 13, 20], addr30⟩⟩
  | 31 => ⟨10, some ⟨scheme31, [0, 20, 13], addr31⟩⟩
  | 32 => ⟨10, some ⟨scheme32, [0, 33, 13, 20], addr32⟩⟩
  | 33 => ⟨10, some ⟨scheme33, [0, 13, 20, 35], addr33⟩⟩
  | 34 => ⟨10, some ⟨scheme34, [0, 1, 13, 20, 46, 47, 16, 17, 31, 40, 7, 26, 33, 11, 48], addr34⟩⟩
  | 35 => ⟨10, some ⟨scheme35, [0, 13, 20, 33], addr35⟩⟩
  | 36 => ⟨10, some ⟨scheme36, [0, 28, 49, 18, 23], addr36⟩⟩
  | 37 => ⟨10, some ⟨scheme37, [0, 13, 33], addr37⟩⟩
  | 38 => ⟨10, some ⟨scheme38, [0, 20, 18, 14], addr38⟩⟩
  | 39 => ⟨10, some ⟨scheme39, [0, 33, 18, 50], addr39⟩⟩
  | 40 => ⟨10, some ⟨scheme40, [0, 6, 13, 1, 51, 52, 53, 17, 46, 16, 42, 40, 54, 23, 55, 56], addr40⟩⟩
  | 41 => ⟨10, some ⟨scheme41, [0, 13, 20], addr41⟩⟩
  | 42 => ⟨10, some ⟨scheme42, [0, 18, 49], addr42⟩⟩
  | 43 => ⟨10, some ⟨scheme43, [0, 33, 13], addr43⟩⟩
  | 44 => ⟨10, some ⟨scheme44, [0, 28, 13, 20], addr44⟩⟩
  | 45 => ⟨10, some ⟨scheme45, [0, 28, 14, 17, 40], addr45⟩⟩
  | 46 => ⟨10, some ⟨scheme46, [0, 18, 57], addr46⟩⟩
  | 47 => ⟨10, some ⟨scheme47, [0, 1, 13, 51, 7, 29, 12, 58, 28, 17, 20, 21, 3, 4, 26, 16, 40], addr47⟩⟩
  | 48 => ⟨10, some ⟨scheme48, [0, 14, 15, 13, 38], addr48⟩⟩
  | 49 => ⟨10, some ⟨scheme49, [0, 59, 33], addr49⟩⟩
  | 50 => ⟨10, some ⟨scheme50, [0, 20], addr50⟩⟩
  | 51 => ⟨15, some ⟨scheme51, [0, 13, 14, 15, 16, 17, 18, 1, 19, 20], addr51⟩⟩
  | 52 => ⟨15, some ⟨scheme52, [0], addr52⟩⟩
  | 53 => ⟨15, some ⟨scheme53, [0, 14, 1, 15, 21, 17], addr53⟩⟩
  | 54 => ⟨15, some ⟨scheme54, [0], addr54⟩⟩
  | 55 => ⟨15, some ⟨scheme55, [1, 0, 14, 15, 21, 22, 13], addr55⟩⟩
  | 56 => ⟨15, some ⟨scheme56, [0], addr56⟩⟩
  | 57 => ⟨15, some ⟨scheme57, [1, 0, 14, 15, 16, 13, 23, 2, 21, 24], addr57⟩⟩
  | 58 => ⟨15, some ⟨scheme58, [0], addr58⟩⟩
  | 59 => ⟨15, some ⟨scheme59, [0], addr59⟩⟩
  | 60 => ⟨15, some ⟨scheme60, [1, 0, 14, 15, 23, 3, 4, 25, 26, 20, 5, 6], addr60⟩⟩
  | 61 => ⟨15, some ⟨scheme61, [0], addr61⟩⟩
  | 62 => ⟨15, some ⟨scheme62, [0, 14, 21, 15, 1, 13], addr62⟩⟩
  | 63 => ⟨15, some ⟨scheme63, [0], addr63⟩⟩
  | 64 => ⟨15, some ⟨scheme64, [0, 14, 15, 1, 13, 27, 28, 3], addr64⟩⟩
  | 65 => ⟨15, some ⟨scheme65, [0], addr65⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x0]

end Levine.ChartWalshPrice.SignedPivot5_3370
