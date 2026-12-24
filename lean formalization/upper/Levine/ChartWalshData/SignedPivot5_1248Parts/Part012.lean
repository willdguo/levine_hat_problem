import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot5_1248Parts.Part011

namespace Levine.ChartWalshPrice.SignedPivot5_1248

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 1248) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_1248


namespace Levine.ChartWalshPrice.SignedPivot5_1248

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot5_1248


namespace Levine.ChartWalshPrice.SignedPivot5_1248

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 5 1248 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot5_1248


namespace Levine.ChartWalshPrice.SignedPivot5_1248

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
      | 2 => 64
      | _ => 0

abbrev scheme3 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_5ae4b0a30bebaa97

def addr3 : ℕ → ℕ := fun j => match j with
      | 2 => 68
      | 9 => 72
      | 17 => 76
      | 30 => 80
      | _ => 0

abbrev scheme4 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_f6094f9987daf65a

abbrev addr4 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme5 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_eb24167f504fc793

def addr5 : ℕ → ℕ := fun j => match j with
      | 12 => 84
      | 26 => 88
      | 30 => 92
      | _ => 0

abbrev scheme6 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_3c521acf51c3b077

def addr6 : ℕ → ℕ := fun j => match j with
      | 6 => 96
      | _ => 0

abbrev scheme7 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_da891ff7f578d1f4

def addr7 : ℕ → ℕ := fun j => match j with
      | 21 => 100
      | 22 => 104
      | _ => 0

abbrev scheme8 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_c93b605b1fd9b2ee

abbrev addr8 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme9 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_27c4a59f3b67151c

def addr9 : ℕ → ℕ := fun j => match j with
      | 26 => 108
      | _ => 0

abbrev scheme10 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_797975336f1cab39

abbrev addr10 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme11 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_acdade51eeec4774

def addr11 : ℕ → ℕ := fun j => match j with
      | 9 => 112
      | 10 => 116
      | _ => 0

abbrev scheme12 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_58b29b87d57a48ef

abbrev addr12 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme13 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_35f4487630c06014

abbrev addr13 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme14 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_723a594ee5f789cb

def addr14 : ℕ → ℕ := fun j => match j with
      | 11 => 16386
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

def addr24 : ℕ → ℕ := fun j => match j with
      | 981 => 4142
      | _ => 0

abbrev scheme25 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_efbc0c7b950541fd

def addr25 : ℕ → ℕ := fun j => match j with
      | 967 => 8198
      | 981 => 8206
      | _ => 0

abbrev scheme26 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_e6a351416b162e03

abbrev addr26 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme27 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_1173f9a664dc75cb

def addr27 : ℕ → ℕ := fun j => match j with
      | 405 => 4138
      | 752 => 4
      | 848 => 8
      | 944 => 12
      | _ => 0

abbrev scheme28 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_0dab9aff07dcd58f

abbrev addr28 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme29 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_2efab75a173da6d2

def addr29 : ℕ → ℕ := fun j => match j with
      | 686 => 8194
      | _ => 0

abbrev scheme30 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_c8a6a1a7c3b7efdc

def addr30 : ℕ → ℕ := fun j => match j with
      | 299 => 4118
      | 361 => 4150
      | 730 => 16
      | _ => 0

abbrev scheme31 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_4df8334e8aad2759

def addr31 : ℕ → ℕ := fun j => match j with
      | 55 => 20
      | 469 => 8202
      | 653 => 24
      | 827 => 4098
      | _ => 0

abbrev scheme32 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_d9fe6250e4840066

def addr32 : ℕ → ℕ := fun j => readGuide #[0x101e0000001c000000000000002000000000000000000000101a000000000000300a] (j % 13)

abbrev scheme33 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_84cf65793e980f1e

abbrev addr33 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme34 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_694ae238423bcf39

def addr34 : ℕ → ℕ := fun j => match j with
      | 965 => 4106
      | _ => 0

abbrev scheme35 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_072e2370826cd158

def addr35 : ℕ → ℕ := fun j => match j with
      | 455 => 8210
      | 469 => 4130
      | _ => 0

abbrev scheme36 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_9b9cc300c232141d

abbrev addr36 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme37 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_156fc901446f52dd

def addr37 : ℕ → ℕ := fun j => match j with
      | 81 => 4146
      | 717 => 4110
      | _ => 0

abbrev scheme38 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_0e5d3e81884ba53f

abbrev addr38 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme39 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_d1426d0e510d69d4

def addr39 : ℕ → ℕ := fun j => match j with
      | 981 => 4134
      | _ => 0

abbrev scheme40 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_06c677eafbcad22d

def addr40 : ℕ → ℕ := fun j => match j with
      | 366 => 4102
      | _ => 0

abbrev scheme41 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_172027e28ca49665

def addr41 : ℕ → ℕ := fun j => match j with
      | 94 => 36
      | 922 => 40
      | _ => 0

abbrev scheme42 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_fda2dabb4b92f0d2

def addr42 : ℕ → ℕ := fun j => match j with
      | 71 => 12302
      | 386 => 44
      | 688 => 12290
      | 719 => 12294
      | _ => 0

abbrev scheme43 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_96068c40f3e8b8e8

abbrev addr43 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme44 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_23957ec2b40e6d98

abbrev addr44 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme45 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_57e3bb642577d9b2

abbrev addr45 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme46 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_8562b9766fc223f0

abbrev addr46 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme47 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_1f04745d9d78325c

abbrev addr47 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme48 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_4c79ccf170069607

def addr48 : ℕ → ℕ := fun j => match j with
      | 405 => 4114
      | 707 => 48
      | 721 => 52
      | _ => 0

abbrev scheme49 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_44b628e143747b68

def addr49 : ℕ → ℕ := fun j => match j with
      | 176 => 56
      | 812 => 60
      | _ => 0

abbrev scheme50 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_c752766b5cd0b0d2

abbrev addr50 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme51 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_c1b80de0851c039c

abbrev addr51 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme52 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_7b766df63704c520

abbrev addr52 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme53 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_add71d47759bb606

abbrev addr53 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme54 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_cad6dce33412f368

abbrev addr54 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme55 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_abd5ac363053f609

def addr55 : ℕ → ℕ := fun j => match j with
      | 2517 => 10
      | 12757 => 6
      | 30692 => 2
      | _ => 0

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
  | 1 => ⟨5, some ⟨scheme1, [2, 14], addr1⟩⟩
  | 2 => ⟨5, some ⟨scheme2, [2, 15], addr2⟩⟩
  | 3 => ⟨5, some ⟨scheme3, [2, 14, 16], addr3⟩⟩
  | 4 => ⟨5, some ⟨scheme4, [2, 15], addr4⟩⟩
  | 5 => ⟨5, some ⟨scheme5, [2, 15, 14, 17], addr5⟩⟩
  | 6 => ⟨5, some ⟨scheme6, [2, 17, 14], addr6⟩⟩
  | 7 => ⟨5, some ⟨scheme7, [2, 17, 14], addr7⟩⟩
  | 8 => ⟨5, some ⟨scheme8, [2, 17], addr8⟩⟩
  | 9 => ⟨5, some ⟨scheme9, [2, 18], addr9⟩⟩
  | 10 => ⟨5, some ⟨scheme10, [2, 17], addr10⟩⟩
  | 11 => ⟨5, some ⟨scheme11, [2, 18, 14], addr11⟩⟩
  | 12 => ⟨5, some ⟨scheme12, [2, 18, 17], addr12⟩⟩
  | 13 => ⟨5, some ⟨scheme13, [2], addr13⟩⟩
  | 14 => ⟨5, some ⟨scheme14, [2, 1, 19], addr14⟩⟩
  | 15 => ⟨5, some ⟨scheme15, [2, 17, 14], addr15⟩⟩
  | 16 => ⟨10, some ⟨scheme16, [2, 14, 1, 0, 15, 16], addr16⟩⟩
  | 17 => ⟨10, some ⟨scheme17, [2, 15, 0, 17, 18], addr17⟩⟩
  | 18 => ⟨10, some ⟨scheme18, [2, 17, 0, 14, 19, 20, 21, 22, 23], addr18⟩⟩
  | 19 => ⟨10, some ⟨scheme19, [2, 17, 24], addr19⟩⟩
  | 20 => ⟨10, some ⟨scheme20, [2, 0, 19, 14, 1, 25, 26, 27], addr20⟩⟩
  | 21 => ⟨10, some ⟨scheme21, [2, 17, 14, 1, 5, 19, 27, 15, 28], addr21⟩⟩
  | 22 => ⟨10, some ⟨scheme22, [2, 17, 19, 29, 14, 21], addr22⟩⟩
  | 23 => ⟨10, some ⟨scheme23, [2, 15, 1, 20], addr23⟩⟩
  | 24 => ⟨10, some ⟨scheme24, [2, 14, 0, 30, 25, 1, 17], addr24⟩⟩
  | 25 => ⟨10, some ⟨scheme25, [2, 17, 1, 0, 22, 21, 31], addr25⟩⟩
  | 26 => ⟨10, some ⟨scheme26, [2, 17, 11, 25, 32], addr26⟩⟩
  | 27 => ⟨10, some ⟨scheme27, [2, 17, 16, 0, 1, 32, 25, 15, 33], addr27⟩⟩
  | 28 => ⟨10, some ⟨scheme28, [2, 15, 0, 22], addr28⟩⟩
  | 29 => ⟨10, some ⟨scheme29, [2, 19, 1, 22, 0, 30, 34], addr29⟩⟩
  | 30 => ⟨10, some ⟨scheme30, [2, 17, 35, 1, 28, 25, 27, 21, 14, 36, 37, 38, 39], addr30⟩⟩
  | 31 => ⟨10, some ⟨scheme31, [2, 15, 0, 21, 3, 10, 20, 25, 14, 40, 41, 17, 1, 22, 37], addr31⟩⟩
  | 32 => ⟨10, some ⟨scheme32, [2, 17, 15, 5, 28, 37, 41, 14, 30, 42], addr32⟩⟩
  | 33 => ⟨10, some ⟨scheme33, [2, 17, 27], addr33⟩⟩
  | 34 => ⟨10, some ⟨scheme34, [2, 15, 0, 21, 31, 14, 20], addr34⟩⟩
  | 35 => ⟨10, some ⟨scheme35, [2, 0, 22, 17], addr35⟩⟩
  | 36 => ⟨10, some ⟨scheme36, [2, 17, 0, 14, 19, 43], addr36⟩⟩
  | 37 => ⟨10, some ⟨scheme37, [2, 17, 25, 30, 14, 44, 45], addr37⟩⟩
  | 38 => ⟨10, some ⟨scheme38, [2, 15, 16, 1, 20, 46, 3, 19], addr38⟩⟩
  | 39 => ⟨10, some ⟨scheme39, [2, 15, 1, 17, 42, 45], addr39⟩⟩
  | 40 => ⟨10, some ⟨scheme40, [2, 15, 1, 0, 11, 16, 10, 12], addr40⟩⟩
  | 41 => ⟨10, some ⟨scheme41, [2, 15, 1, 27, 5, 21, 14, 3], addr41⟩⟩
  | 42 => ⟨10, some ⟨scheme42, [2, 14, 1, 30, 34, 33, 16, 28, 13], addr42⟩⟩
  | 43 => ⟨10, some ⟨scheme43, [2, 1, 15, 0, 26], addr43⟩⟩
  | 44 => ⟨10, some ⟨scheme44, [2, 15, 27, 19, 24], addr44⟩⟩
  | 45 => ⟨10, some ⟨scheme45, [2, 17, 1], addr45⟩⟩
  | 46 => ⟨10, some ⟨scheme46, [2, 17, 0, 10, 27, 47], addr46⟩⟩
  | 47 => ⟨10, some ⟨scheme47, [2, 15, 0, 18, 48, 17, 27], addr47⟩⟩
  | 48 => ⟨10, some ⟨scheme48, [2, 17, 1, 25, 48, 49, 15, 28, 37, 38, 50, 51], addr48⟩⟩
  | 49 => ⟨10, some ⟨scheme49, [2, 17, 16, 1, 52, 0, 19], addr49⟩⟩
  | 50 => ⟨10, some ⟨scheme50, [2, 15, 1, 53], addr50⟩⟩
  | 51 => ⟨15, some ⟨scheme51, [0, 14, 15, 1, 16, 17, 18, 19, 20], addr51⟩⟩
  | 52 => ⟨15, some ⟨scheme52, [0, 16, 15, 2, 21, 22, 23, 3], addr52⟩⟩
  | 53 => ⟨15, some ⟨scheme53, [1, 24, 2, 15, 3, 25, 16, 4, 0], addr53⟩⟩
  | 54 => ⟨15, some ⟨scheme54, [2, 3, 26, 15, 24, 0, 5, 27, 1], addr54⟩⟩
  | 55 => ⟨15, some ⟨scheme55, [1, 0, 3, 15, 2, 6, 28, 5, 18, 16, 7, 29], addr55⟩⟩
  | 56 => ⟨15, some ⟨scheme56, [2, 1, 16, 15, 3, 5, 21, 27, 6, 30, 31, 19, 32, 22], addr56⟩⟩
  | 57 => ⟨15, some ⟨scheme57, [2, 1, 31, 15, 3, 25, 0], addr57⟩⟩
  | 58 => ⟨15, some ⟨scheme58, [2, 15, 20, 3, 24, 1, 31, 33, 28], addr58⟩⟩
  | 59 => ⟨15, some ⟨scheme59, [2, 0, 1, 15, 24, 3, 34, 19, 33], addr59⟩⟩
  | 60 => ⟨15, some ⟨scheme60, [2, 31, 15, 3, 24, 0, 33, 35], addr60⟩⟩
  | 61 => ⟨15, some ⟨scheme61, [2, 0, 15, 16, 8, 24, 32], addr61⟩⟩
  | 62 => ⟨15, some ⟨scheme62, [0, 16, 33, 1, 15, 5, 32, 9], addr62⟩⟩
  | 63 => ⟨15, some ⟨scheme63, [2, 36, 15, 3, 24, 1], addr63⟩⟩
  | 64 => ⟨15, some ⟨scheme64, [2, 1, 3, 15, 24, 0, 25, 37, 5, 38, 31], addr64⟩⟩
  | 65 => ⟨15, some ⟨scheme65, [1, 15, 32, 2, 7, 10, 5, 16, 19, 39, 40], addr65⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x2]

end Levine.ChartWalshPrice.SignedPivot5_1248
