import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot5_1814Parts.Part008

namespace Levine.ChartWalshPrice.SignedPivot5_1814

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 1814) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_1814


namespace Levine.ChartWalshPrice.SignedPivot5_1814

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot5_1814


namespace Levine.ChartWalshPrice.SignedPivot5_1814

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 5 1814 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot5_1814


namespace Levine.ChartWalshPrice.SignedPivot5_1814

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

def addr4 : ℕ → ℕ := fun j => match j with
      | 31 => 84
      | _ => 0

abbrev scheme5 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_eb24167f504fc793

def addr5 : ℕ → ℕ := fun j => readGuide #[0x6400000058000000600000005c00000000000000680000000000000000] (j % 8)

abbrev scheme6 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_3c521acf51c3b077

abbrev addr6 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme7 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_da891ff7f578d1f4

def addr7 : ℕ → ℕ := fun j => match j with
      | 7 => 108
      | 19 => 112
      | 20 => 116
      | 26 => 120
      | _ => 0

abbrev scheme8 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_c93b605b1fd9b2ee

abbrev addr8 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme9 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_27c4a59f3b67151c

def addr9 : ℕ → ℕ := fun j => match j with
      | 5 => 124
      | 21 => 128
      | 28 => 132
      | _ => 0

abbrev scheme10 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_797975336f1cab39

def addr10 : ℕ → ℕ := fun j => match j with
      | 7 => 136
      | _ => 0

abbrev scheme11 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_acdade51eeec4774

def addr11 : ℕ → ℕ := fun j => match j with
      | 21 => 140
      | _ => 0

abbrev scheme12 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_58b29b87d57a48ef

def addr12 : ℕ → ℕ := fun j => match j with
      | 7 => 144
      | 10 => 148
      | 12 => 152
      | 21 => 156
      | _ => 0

abbrev scheme13 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_35f4487630c06014

abbrev addr13 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme14 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_723a594ee5f789cb

def addr14 : ℕ → ℕ := fun j => match j with
      | 2 => 160
      | 17 => 164
      | 22 => 168
      | _ => 0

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

abbrev scheme26 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_e6a351416b162e03

abbrev addr26 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme27 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_1173f9a664dc75cb

abbrev addr27 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme28 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_0dab9aff07dcd58f

abbrev addr28 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme29 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_2efab75a173da6d2

abbrev addr29 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme30 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_c8a6a1a7c3b7efdc

def addr30 : ℕ → ℕ := fun j => match j with
      | 340 => 4
      | 852 => 8
      | _ => 0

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

abbrev scheme38 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_0e5d3e81884ba53f

abbrev addr38 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme39 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_d1426d0e510d69d4

def addr39 : ℕ → ℕ := fun j => readGuide #[0x1c000000000000001000000000000000000000000000000020000000140000000000000018000000000000000c00000000] (j % 13)

abbrev scheme40 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_06c677eafbcad22d

def addr40 : ℕ → ℕ := fun j => match j with
      | 378 => 4114
      | 444 => 36
      | 843 => 40
      | _ => 0

abbrev scheme41 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_172027e28ca49665

def addr41 : ℕ → ℕ := fun j => readGuide #[0x4000000000000000000000003000000000000000000000000000000000000000000000000000000000000000380000100e0000002c0000003c00000034] (j % 17)

abbrev scheme42 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_fda2dabb4b92f0d2

def addr42 : ℕ → ℕ := fun j => match j with
      | 239 => 4118
      | 479 => 4102
      | 988 => 68
      | 1006 => 72
      | _ => 0

abbrev scheme43 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_96068c40f3e8b8e8

def addr43 : ℕ → ℕ := fun j => match j with
      | 206 => 76
      | 413 => 4106
      | 569 => 80
      | 874 => 4122
      | _ => 0

abbrev scheme44 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_23957ec2b40e6d98

abbrev addr44 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme45 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_57e3bb642577d9b2

abbrev addr45 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme46 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_8562b9766fc223f0

abbrev addr46 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme47 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_1f04745d9d78325c

abbrev addr47 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme48 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_4c79ccf170069607

abbrev addr48 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme49 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_44b628e143747b68

abbrev addr49 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme50 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_c752766b5cd0b0d2

def addr50 : ℕ → ℕ := fun j => match j with
      | 574 => 4098
      | _ => 0

abbrev scheme51 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_c1b80de0851c039c

abbrev addr51 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme52 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_7b766df63704c520

def addr52 : ℕ → ℕ := fun j => match j with
      | 26085 => 22
      | _ => 0

abbrev scheme53 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_add71d47759bb606

abbrev addr53 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme54 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_cad6dce33412f368

abbrev addr54 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme55 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_abd5ac363053f609

def addr55 : ℕ → ℕ := fun j => match j with
      | 19887 => 26
      | 27574 => 2
      | _ => 0

abbrev scheme56 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_bb4f27c69104d582

def addr56 : ℕ → ℕ := fun j => match j with
      | 27574 => 38
      | 28921 => 30
      | _ => 0

abbrev scheme57 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_5331d0bc661c15cd

def addr57 : ℕ → ℕ := fun j => match j with
      | 10492 => 14
      | 11517 => 6
      | 28906 => 10
      | 28921 => 18
      | _ => 0

abbrev scheme58 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_c8d970f06907a6d5

def addr58 : ℕ → ℕ := fun j => match j with
      | 20124 => 34
      | _ => 0

abbrev scheme59 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_752e9947e1b09041

abbrev addr59 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme60 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_56e44372f6c2d7d2

abbrev addr60 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme61 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_c99a52455e33129b

abbrev addr61 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme62 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_03a8f1843ae8d967

abbrev addr62 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme63 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_cb022808c5055314

abbrev addr63 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme64 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_4f46b51953ba5cbd

abbrev addr64 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme65 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_ad93288ab2c11d51

def addr65 : ℕ → ℕ := fun j => match j with
      | 7669 => 46
      | 7884 => 42
      | 31221 => 50
      | _ => 0

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨5, some ⟨scheme1, [0, 14], addr1⟩⟩
  | 2 => ⟨5, some ⟨scheme2, [0, 15], addr2⟩⟩
  | 3 => ⟨5, some ⟨scheme3, [0], addr3⟩⟩
  | 4 => ⟨5, some ⟨scheme4, [0, 15], addr4⟩⟩
  | 5 => ⟨5, some ⟨scheme5, [0, 15, 16, 17], addr5⟩⟩
  | 6 => ⟨5, some ⟨scheme6, [0], addr6⟩⟩
  | 7 => ⟨5, some ⟨scheme7, [0, 15, 18], addr7⟩⟩
  | 8 => ⟨5, some ⟨scheme8, [0, 15], addr8⟩⟩
  | 9 => ⟨5, some ⟨scheme9, [0], addr9⟩⟩
  | 10 => ⟨5, some ⟨scheme10, [0, 15], addr10⟩⟩
  | 11 => ⟨5, some ⟨scheme11, [0, 18, 19], addr11⟩⟩
  | 12 => ⟨5, some ⟨scheme12, [0, 18, 15], addr12⟩⟩
  | 13 => ⟨5, some ⟨scheme13, [0], addr13⟩⟩
  | 14 => ⟨5, some ⟨scheme14, [0, 15], addr14⟩⟩
  | 15 => ⟨5, some ⟨scheme15, [0, 15], addr15⟩⟩
  | 16 => ⟨10, some ⟨scheme16, [0, 14], addr16⟩⟩
  | 17 => ⟨10, some ⟨scheme17, [0, 14, 8, 3], addr17⟩⟩
  | 18 => ⟨10, some ⟨scheme18, [0, 14], addr18⟩⟩
  | 19 => ⟨10, some ⟨scheme19, [0, 14, 3], addr19⟩⟩
  | 20 => ⟨10, some ⟨scheme20, [0, 14, 15], addr20⟩⟩
  | 21 => ⟨10, some ⟨scheme21, [0, 14, 16, 17, 18, 19, 20], addr21⟩⟩
  | 22 => ⟨10, some ⟨scheme22, [0, 14, 15, 19], addr22⟩⟩
  | 23 => ⟨10, some ⟨scheme23, [0, 14], addr23⟩⟩
  | 24 => ⟨10, some ⟨scheme24, [0, 14], addr24⟩⟩
  | 25 => ⟨10, some ⟨scheme25, [0, 14], addr25⟩⟩
  | 26 => ⟨10, some ⟨scheme26, [0, 14], addr26⟩⟩
  | 27 => ⟨10, some ⟨scheme27, [0, 14], addr27⟩⟩
  | 28 => ⟨10, some ⟨scheme28, [0, 14], addr28⟩⟩
  | 29 => ⟨10, some ⟨scheme29, [0, 14, 15, 17], addr29⟩⟩
  | 30 => ⟨10, some ⟨scheme30, [0, 14, 17, 19, 18], addr30⟩⟩
  | 31 => ⟨10, some ⟨scheme31, [0, 14, 17], addr31⟩⟩
  | 32 => ⟨10, some ⟨scheme32, [0, 14, 17, 21, 15], addr32⟩⟩
  | 33 => ⟨10, some ⟨scheme33, [0, 14, 19], addr33⟩⟩
  | 34 => ⟨10, some ⟨scheme34, [0, 14], addr34⟩⟩
  | 35 => ⟨10, some ⟨scheme35, [0, 14, 19, 20, 11, 22], addr35⟩⟩
  | 36 => ⟨10, some ⟨scheme36, [0, 14], addr36⟩⟩
  | 37 => ⟨10, some ⟨scheme37, [0, 14, 21], addr37⟩⟩
  | 38 => ⟨10, some ⟨scheme38, [0, 14, 4, 22, 23, 3, 24], addr38⟩⟩
  | 39 => ⟨10, some ⟨scheme39, [0, 14, 7, 17, 3, 25, 4, 12, 26, 27, 28, 29, 30], addr39⟩⟩
  | 40 => ⟨10, some ⟨scheme40, [0, 14, 3, 2, 24, 23, 31], addr40⟩⟩
  | 41 => ⟨10, some ⟨scheme41, [0, 14, 3, 31, 32, 33, 28, 13, 30, 20, 26], addr41⟩⟩
  | 42 => ⟨10, some ⟨scheme42, [0, 14, 3, 34, 27, 35, 36, 37], addr42⟩⟩
  | 43 => ⟨10, some ⟨scheme43, [0, 14, 15, 38, 3, 35, 4, 39, 40], addr43⟩⟩
  | 44 => ⟨10, some ⟨scheme44, [0, 14, 15], addr44⟩⟩
  | 45 => ⟨10, some ⟨scheme45, [0, 14], addr45⟩⟩
  | 46 => ⟨10, some ⟨scheme46, [0, 14], addr46⟩⟩
  | 47 => ⟨10, some ⟨scheme47, [0, 14], addr47⟩⟩
  | 48 => ⟨10, some ⟨scheme48, [0, 14], addr48⟩⟩
  | 49 => ⟨10, some ⟨scheme49, [0, 14], addr49⟩⟩
  | 50 => ⟨10, some ⟨scheme50, [0, 14, 3, 41, 4], addr50⟩⟩
  | 51 => ⟨15, some ⟨scheme51, [0, 14, 1, 15], addr51⟩⟩
  | 52 => ⟨15, some ⟨scheme52, [0, 14, 16, 2, 17], addr52⟩⟩
  | 53 => ⟨15, some ⟨scheme53, [0, 14, 18, 15, 3], addr53⟩⟩
  | 54 => ⟨15, some ⟨scheme54, [0, 17, 15, 14, 16, 2, 19], addr54⟩⟩
  | 55 => ⟨15, some ⟨scheme55, [0, 3, 14, 20, 2, 16, 21, 1, 4, 5, 6], addr55⟩⟩
  | 56 => ⟨15, some ⟨scheme56, [0, 14, 17, 3, 22, 18, 4, 23, 2, 24, 25, 26, 27], addr56⟩⟩
  | 57 => ⟨15, some ⟨scheme57, [0, 14, 26, 4, 18, 22, 7, 2, 28, 29, 24, 16, 30, 6, 8], addr57⟩⟩
  | 58 => ⟨15, some ⟨scheme58, [0, 22, 31, 3, 16, 18, 26, 14, 4, 9, 25, 32, 33, 1, 15, 34], addr58⟩⟩
  | 59 => ⟨15, some ⟨scheme59, [0, 22, 18, 3, 1, 2, 29], addr59⟩⟩
  | 60 => ⟨15, some ⟨scheme60, [0, 22, 18, 17], addr60⟩⟩
  | 61 => ⟨15, some ⟨scheme61, [0, 22, 18, 17, 10], addr61⟩⟩
  | 62 => ⟨15, some ⟨scheme62, [0, 26, 8], addr62⟩⟩
  | 63 => ⟨15, some ⟨scheme63, [0, 22, 1, 4, 18, 9, 23, 16, 24, 35, 36, 25], addr63⟩⟩
  | 64 => ⟨15, some ⟨scheme64, [0, 3, 22, 16, 18, 29, 6, 37, 38, 7, 24, 28, 39], addr64⟩⟩
  | 65 => ⟨15, some ⟨scheme65, [0, 14, 40, 3, 2, 18, 41, 7, 25, 42], addr65⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x0]

end Levine.ChartWalshPrice.SignedPivot5_1814
