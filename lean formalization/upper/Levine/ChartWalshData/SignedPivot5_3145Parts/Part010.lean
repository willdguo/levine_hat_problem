import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot5_3145Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot5_3145

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 3145) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_3145


namespace Levine.ChartWalshPrice.SignedPivot5_3145

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot5_3145


namespace Levine.ChartWalshPrice.SignedPivot5_3145

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 5 3145 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot5_3145


namespace Levine.ChartWalshPrice.SignedPivot5_3145

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_49e382c51b318264

def addr1 : ℕ → ℕ := fun j => match j with
      | 22 => 84
      | 27 => 88
      | _ => 0

abbrev scheme2 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_2d927df409d12bf2

def addr2 : ℕ → ℕ := fun j => match j with
      | 6 => 92
      | 13 => 96
      | 22 => 100
      | 29 => 104
      | _ => 0

abbrev scheme3 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_5ae4b0a30bebaa97

def addr3 : ℕ → ℕ := fun j => match j with
      | 21 => 108
      | 23 => 112
      | 25 => 116
      | _ => 0

abbrev scheme4 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_f6094f9987daf65a

def addr4 : ℕ → ℕ := fun j => match j with
      | 6 => 120
      | 11 => 124
      | _ => 0

abbrev scheme5 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_eb24167f504fc793

def addr5 : ℕ → ℕ := fun j => readGuide #[0x900000009c000000000000008c0000000000000098000000000000008800000000000000840000000000000080000000000000000000000094] (j % 17)

abbrev scheme6 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_3c521acf51c3b077

def addr6 : ℕ → ℕ := fun j => match j with
      | 7 => 160
      | _ => 0

abbrev scheme7 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_da891ff7f578d1f4

def addr7 : ℕ → ℕ := fun j => match j with
      | 6 => 164
      | 11 => 168
      | _ => 0

abbrev scheme8 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_c93b605b1fd9b2ee

abbrev addr8 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme9 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_27c4a59f3b67151c

def addr9 : ℕ → ℕ := fun j => match j with
      | 21 => 172
      | _ => 0

abbrev scheme10 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_797975336f1cab39

def addr10 : ℕ → ℕ := fun j => match j with
      | 22 => 176
      | _ => 0

abbrev scheme11 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_acdade51eeec4774

def addr11 : ℕ → ℕ := fun j => match j with
      | 3 => 180
      | 23 => 184
      | _ => 0

abbrev scheme12 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_58b29b87d57a48ef

def addr12 : ℕ → ℕ := fun j => match j with
      | 11 => 188
      | 14 => 192
      | _ => 0

abbrev scheme13 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_35f4487630c06014

def addr13 : ℕ → ℕ := fun j => match j with
      | 3 => 196
      | 11 => 200
      | 14 => 204
      | 17 => 208
      | _ => 0

abbrev scheme14 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_723a594ee5f789cb

def addr14 : ℕ → ℕ := fun j => readGuide #[0xd8000000d4000000e4000000e0000000000000000000000000000000dc] (j % 9)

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

abbrev addr30 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme31 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_4df8334e8aad2759

abbrev addr31 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme32 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_d9fe6250e4840066

abbrev addr32 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme33 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_84cf65793e980f1e

abbrev addr33 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme34 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_694ae238423bcf39

def addr34 : ℕ → ℕ := fun j => match j with
      | 391 => 4098
      | _ => 0

abbrev scheme35 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_072e2370826cd158

abbrev addr35 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme36 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_9b9cc300c232141d

abbrev addr36 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme37 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_156fc901446f52dd

def addr37 : ℕ → ℕ := fun j => match j with
      | 180 => 8
      | _ => 0

abbrev scheme38 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_0e5d3e81884ba53f

def addr38 : ℕ → ℕ := fun j => match j with
      | 39 => 12
      | 270 => 16
      | 871 => 8206
      | _ => 0

abbrev scheme39 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_d1426d0e510d69d4

def addr39 : ℕ → ℕ := fun j => match j with
      | 323 => 20
      | 332 => 24
      | 747 => 8234
      | _ => 0

abbrev scheme40 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_06c677eafbcad22d

def addr40 : ℕ → ℕ := fun j => match j with
      | 225 => 28
      | 375 => 8194
      | _ => 0

abbrev scheme41 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_172027e28ca49665

def addr41 : ℕ → ℕ := fun j => readGuide #[0x201600002006000000280000000000000000000000240000002c0000000000000000000020260000201a000000000000002000000000] (j % 14)

abbrev scheme42 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_fda2dabb4b92f0d2

def addr42 : ℕ → ℕ := fun j => match j with
      | 332 => 48
      | 354 => 52
      | 456 => 56
      | 534 => 4102
      | _ => 0

abbrev scheme43 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_96068c40f3e8b8e8

def addr43 : ℕ → ℕ := fun j => readGuide #[0x2022000000000000004800000000000020120000201e000000000000004c00000040000000000000200a0000000000000000000000440000003c00000000] (j % 16)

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
      | 197 => 80
      | _ => 0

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
      | 27853 => 4
      | _ => 0

abbrev scheme56 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_bb4f27c69104d582

abbrev addr56 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme57 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_5331d0bc661c15cd

def addr57 : ℕ → ℕ := fun j => match j with
      | 24062 => 22
      | _ => 0

abbrev scheme58 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_c8d970f06907a6d5

def addr58 : ℕ → ℕ := fun j => match j with
      | 24153 => 6
      | 28214 => 10
      | 28629 => 2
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

def addr63 : ℕ → ℕ := fun j => match j with
      | 27893 => 26
      | _ => 0

abbrev scheme64 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_4f46b51953ba5cbd

abbrev addr64 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme65 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_ad93288ab2c11d51

def addr65 : ℕ → ℕ := fun j => match j with
      | 5806 => 14
      | 6054 => 18
      | _ => 0

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨5, some ⟨scheme1, [0, 13, 17, 4], addr1⟩⟩
  | 2 => ⟨5, some ⟨scheme2, [0, 13, 17], addr2⟩⟩
  | 3 => ⟨5, some ⟨scheme3, [13, 17, 1, 18], addr3⟩⟩
  | 4 => ⟨5, some ⟨scheme4, [0, 13, 17], addr4⟩⟩
  | 5 => ⟨5, some ⟨scheme5, [0, 17, 13], addr5⟩⟩
  | 6 => ⟨5, some ⟨scheme6, [13, 17, 18], addr6⟩⟩
  | 7 => ⟨5, some ⟨scheme7, [0, 13, 17], addr7⟩⟩
  | 8 => ⟨5, some ⟨scheme8, [0, 13, 18, 1], addr8⟩⟩
  | 9 => ⟨5, some ⟨scheme9, [0, 17, 13, 18], addr9⟩⟩
  | 10 => ⟨5, some ⟨scheme10, [13, 17, 0, 4], addr10⟩⟩
  | 11 => ⟨5, some ⟨scheme11, [13, 17, 18], addr11⟩⟩
  | 12 => ⟨5, some ⟨scheme12, [13, 0, 1, 17], addr12⟩⟩
  | 13 => ⟨5, some ⟨scheme13, [13, 17, 18, 19], addr13⟩⟩
  | 14 => ⟨5, some ⟨scheme14, [0, 17, 18], addr14⟩⟩
  | 15 => ⟨5, some ⟨scheme15, [0, 17, 13], addr15⟩⟩
  | 16 => ⟨10, some ⟨scheme16, [0, 17, 8, 2, 3, 18], addr16⟩⟩
  | 17 => ⟨10, some ⟨scheme17, [0, 17, 1, 2], addr17⟩⟩
  | 18 => ⟨10, some ⟨scheme18, [0, 17, 2], addr18⟩⟩
  | 19 => ⟨10, some ⟨scheme19, [0, 17, 19, 13, 20, 21, 3], addr19⟩⟩
  | 20 => ⟨10, some ⟨scheme20, [0, 17, 1, 19, 2, 8], addr20⟩⟩
  | 21 => ⟨10, some ⟨scheme21, [0, 17, 1, 22], addr21⟩⟩
  | 22 => ⟨10, some ⟨scheme22, [0, 17, 20], addr22⟩⟩
  | 23 => ⟨10, some ⟨scheme23, [1, 17, 0], addr23⟩⟩
  | 24 => ⟨10, some ⟨scheme24, [0, 17, 1], addr24⟩⟩
  | 25 => ⟨10, some ⟨scheme25, [13, 17, 1, 8, 3, 18], addr25⟩⟩
  | 26 => ⟨10, some ⟨scheme26, [13, 17, 3, 23], addr26⟩⟩
  | 27 => ⟨10, some ⟨scheme27, [1, 17, 3, 24, 18, 25, 22], addr27⟩⟩
  | 28 => ⟨10, some ⟨scheme28, [13, 25, 21, 1, 0], addr28⟩⟩
  | 29 => ⟨10, some ⟨scheme29, [0, 1, 21], addr29⟩⟩
  | 30 => ⟨10, some ⟨scheme30, [1, 0, 17, 26, 2], addr30⟩⟩
  | 31 => ⟨10, some ⟨scheme31, [0, 17, 1, 11], addr31⟩⟩
  | 32 => ⟨10, some ⟨scheme32, [13, 0, 1, 17, 24, 22, 27], addr32⟩⟩
  | 33 => ⟨10, some ⟨scheme33, [13, 17, 2, 27, 0, 26, 1], addr33⟩⟩
  | 34 => ⟨10, some ⟨scheme34, [13, 2, 25, 3, 28, 1, 26, 29, 30], addr34⟩⟩
  | 35 => ⟨10, some ⟨scheme35, [13, 21, 1, 25, 31, 11, 4, 22], addr35⟩⟩
  | 36 => ⟨10, some ⟨scheme36, [13, 25, 20, 1, 32, 2], addr36⟩⟩
  | 37 => ⟨10, some ⟨scheme37, [13, 17, 1, 30, 20, 27], addr37⟩⟩
  | 38 => ⟨10, some ⟨scheme38, [8, 17, 13, 30, 0, 1, 33], addr38⟩⟩
  | 39 => ⟨10, some ⟨scheme39, [0, 17, 3, 22, 14, 34, 35, 8, 26], addr39⟩⟩
  | 40 => ⟨10, some ⟨scheme40, [0, 17, 8, 22, 34, 25], addr40⟩⟩
  | 41 => ⟨10, some ⟨scheme41, [17, 0, 25, 1, 27, 22, 34, 8, 36, 26, 37, 38], addr41⟩⟩
  | 42 => ⟨10, some ⟨scheme42, [0, 17, 5, 6, 1, 10, 13], addr42⟩⟩
  | 43 => ⟨10, some ⟨scheme43, [13, 17, 0, 39, 40, 8, 34, 32, 2, 22, 41], addr43⟩⟩
  | 44 => ⟨10, some ⟨scheme44, [0, 1, 32, 3], addr44⟩⟩
  | 45 => ⟨10, some ⟨scheme45, [0, 17, 2, 39], addr45⟩⟩
  | 46 => ⟨10, some ⟨scheme46, [0, 17, 13, 1], addr46⟩⟩
  | 47 => ⟨10, some ⟨scheme47, [13, 17, 3, 27, 1], addr47⟩⟩
  | 48 => ⟨10, some ⟨scheme48, [0, 17, 2, 1, 42, 37, 39], addr48⟩⟩
  | 49 => ⟨10, some ⟨scheme49, [8, 21, 1, 17, 13, 35, 2, 32], addr49⟩⟩
  | 50 => ⟨10, some ⟨scheme50, [0, 17, 13, 8, 26, 22, 15, 16], addr50⟩⟩
  | 51 => ⟨15, some ⟨scheme51, [0, 1, 17, 2, 18, 19], addr51⟩⟩
  | 52 => ⟨15, some ⟨scheme52, [1, 2, 18, 17, 3], addr52⟩⟩
  | 53 => ⟨15, some ⟨scheme53, [1, 17, 0, 19, 4, 18], addr53⟩⟩
  | 54 => ⟨15, some ⟨scheme54, [4, 18, 0, 19, 1, 17, 20], addr54⟩⟩
  | 55 => ⟨15, some ⟨scheme55, [0, 18, 4, 5, 6, 3, 21, 22, 23], addr55⟩⟩
  | 56 => ⟨15, some ⟨scheme56, [0, 17, 6, 5, 19, 3, 18, 24, 1, 25, 26, 27, 7], addr56⟩⟩
  | 57 => ⟨15, some ⟨scheme57, [0, 17, 5, 19, 22, 8, 2, 28, 18, 25, 9], addr57⟩⟩
  | 58 => ⟨15, some ⟨scheme58, [8, 4, 17, 29, 5, 19, 0, 24, 30, 31, 25, 10, 32], addr58⟩⟩
  | 59 => ⟨15, some ⟨scheme59, [1, 0, 17, 19, 22, 4, 9], addr59⟩⟩
  | 60 => ⟨15, some ⟨scheme60, [1, 0, 17, 2, 19, 23], addr60⟩⟩
  | 61 => ⟨15, some ⟨scheme61, [1, 8, 17, 0, 28], addr61⟩⟩
  | 62 => ⟨15, some ⟨scheme62, [1, 19, 17, 2, 18, 33], addr62⟩⟩
  | 63 => ⟨15, some ⟨scheme63, [0, 19, 5, 18, 30, 3, 29, 8, 28], addr63⟩⟩
  | 64 => ⟨15, some ⟨scheme64, [5, 17, 0, 19, 18, 1, 28, 34, 22], addr64⟩⟩
  | 65 => ⟨15, some ⟨scheme65, [0, 19, 6, 1, 17, 5, 30, 25, 10, 35, 31, 36, 37, 8, 21, 26, 11, 12, 38, 39], addr65⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0xe9000000470100004602000045040000440800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004310]

end Levine.ChartWalshPrice.SignedPivot5_3145
