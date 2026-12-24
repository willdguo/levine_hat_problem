import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot5_2202Parts.Part016

namespace Levine.ChartWalshPrice.SignedPivot5_2202

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_49e382c51b318264

def addr1 : ℕ → ℕ := fun j => match j with
      | 13 => 8
      | 25 => 18
      | _ => 0

abbrev scheme2 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_2d927df409d12bf2

def addr2 : ℕ → ℕ := fun j => match j with
      | 9 => 10
      | 12 => 12
      | 25 => 4106
      | 29 => 16
      | _ => 0

abbrev scheme3 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_5ae4b0a30bebaa97

def addr3 : ℕ → ℕ := fun j => readGuide #[0xe000000000000100600000000000010020000100e0000000000000014] (j % 9)

abbrev scheme4 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_f6094f9987daf65a

abbrev addr4 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme5 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_eb24167f504fc793

def addr5 : ℕ → ℕ := fun j => match j with
      | 14 => 24
      | _ => 0

abbrev scheme6 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_3c521acf51c3b077

abbrev addr6 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme7 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_da891ff7f578d1f4

abbrev addr7 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme8 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_c93b605b1fd9b2ee

def addr8 : ℕ → ℕ := fun j => match j with
      | 3 => 2
      | 25 => 26
      | _ => 0

abbrev scheme9 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_27c4a59f3b67151c

def addr9 : ℕ → ℕ := fun j => match j with
      | 5 => 30
      | 25 => 6
      | _ => 0

abbrev scheme10 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_797975336f1cab39

abbrev addr10 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme11 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_acdade51eeec4774

abbrev addr11 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme12 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_58b29b87d57a48ef

def addr12 : ℕ → ℕ := fun j => match j with
      | 28 => 28
      | _ => 0

abbrev scheme13 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_35f4487630c06014

def addr13 : ℕ → ℕ := fun j => match j with
      | 6 => 32
      | 9 => 22
      | 12 => 36
      | 29 => 40
      | _ => 0

abbrev scheme14 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_723a594ee5f789cb

def addr14 : ℕ → ℕ := fun j => match j with
      | 13 => 44
      | 20 => 48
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

abbrev scheme38 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_0e5d3e81884ba53f

abbrev addr38 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme39 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_d1426d0e510d69d4

abbrev addr39 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme40 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_06c677eafbcad22d

abbrev addr40 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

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

def addr46 : ℕ → ℕ := fun j => match j with
      | 755 => 4
      | _ => 0

abbrev scheme47 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_1f04745d9d78325c

abbrev addr47 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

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
  | 1 => ⟨5, some ⟨scheme1, [1, 45, 15, 39, 46], addr1⟩⟩
  | 2 => ⟨5, some ⟨scheme2, [34, 47, 48], addr2⟩⟩
  | 3 => ⟨5, some ⟨scheme3, [1, 45, 40, 17, 47], addr3⟩⟩
  | 4 => ⟨5, some ⟨scheme4, [1, 45, 31, 46, 41], addr4⟩⟩
  | 5 => ⟨5, some ⟨scheme5, [1, 47, 49], addr5⟩⟩
  | 6 => ⟨5, some ⟨scheme6, [34, 45, 1], addr6⟩⟩
  | 7 => ⟨5, some ⟨scheme7, [0, 34, 45, 47], addr7⟩⟩
  | 8 => ⟨5, some ⟨scheme8, [1, 47, 0, 45, 50, 51], addr8⟩⟩
  | 9 => ⟨5, some ⟨scheme9, [1, 45, 52], addr9⟩⟩
  | 10 => ⟨5, some ⟨scheme10, [34, 45, 51], addr10⟩⟩
  | 11 => ⟨5, some ⟨scheme11, [34, 45], addr11⟩⟩
  | 12 => ⟨5, some ⟨scheme12, [1, 45, 42], addr12⟩⟩
  | 13 => ⟨5, some ⟨scheme13, [1, 47, 43, 44, 53], addr13⟩⟩
  | 14 => ⟨5, some ⟨scheme14, [31, 45, 10, 46, 54], addr14⟩⟩
  | 15 => ⟨5, some ⟨scheme15, [17, 45, 15, 27, 49], addr15⟩⟩
  | 16 => ⟨10, some ⟨scheme16, [1, 45, 2, 46, 47, 48, 49, 17, 50, 18, 51], addr16⟩⟩
  | 17 => ⟨10, some ⟨scheme17, [1, 45, 51, 46], addr17⟩⟩
  | 18 => ⟨10, some ⟨scheme18, [17, 45, 46, 9, 1, 19], addr18⟩⟩
  | 19 => ⟨10, some ⟨scheme19, [1, 45, 46, 6, 52, 53, 54, 55], addr19⟩⟩
  | 20 => ⟨10, some ⟨scheme20, [1, 45, 10, 51, 46, 0], addr20⟩⟩
  | 21 => ⟨10, some ⟨scheme21, [1, 45, 0, 46, 2, 56, 20], addr21⟩⟩
  | 22 => ⟨10, some ⟨scheme22, [0, 45, 1, 51, 15], addr22⟩⟩
  | 23 => ⟨10, some ⟨scheme23, [1, 45, 57, 56], addr23⟩⟩
  | 24 => ⟨10, some ⟨scheme24, [1, 45, 47, 4, 2, 46, 58, 19, 5, 21], addr24⟩⟩
  | 25 => ⟨10, some ⟨scheme25, [1, 45, 10, 51, 46, 22, 59, 23, 18], addr25⟩⟩
  | 26 => ⟨10, some ⟨scheme26, [1, 45, 7, 52, 47, 46, 59, 0, 24, 18, 60], addr26⟩⟩
  | 27 => ⟨10, some ⟨scheme27, [1, 45, 5, 46, 25, 26, 19, 9, 27], addr27⟩⟩
  | 28 => ⟨10, some ⟨scheme28, [17, 45, 61, 4, 60, 0, 51, 13, 59, 62], addr28⟩⟩
  | 29 => ⟨10, some ⟨scheme29, [1, 45, 46, 17], addr29⟩⟩
  | 30 => ⟨10, some ⟨scheme30, [1, 45, 17, 50, 62], addr30⟩⟩
  | 31 => ⟨10, some ⟨scheme31, [1, 45, 27, 0, 51, 17], addr31⟩⟩
  | 32 => ⟨10, some ⟨scheme32, [0, 45, 61, 51, 46], addr32⟩⟩
  | 33 => ⟨10, some ⟨scheme33, [1, 62, 45, 7, 61, 13, 46, 63, 64], addr33⟩⟩
  | 34 => ⟨10, some ⟨scheme34, [1, 46, 45, 13, 50, 0], addr34⟩⟩
  | 35 => ⟨10, some ⟨scheme35, [0, 62, 6, 61, 4, 45, 13, 63], addr35⟩⟩
  | 36 => ⟨10, some ⟨scheme36, [1, 46, 13, 47, 45, 0, 17, 28, 65], addr36⟩⟩
  | 37 => ⟨10, some ⟨scheme37, [17, 45, 56, 13, 64, 46, 1], addr37⟩⟩
  | 38 => ⟨10, some ⟨scheme38, [1, 53, 45, 46, 47, 66, 67, 29, 68, 5, 30], addr38⟩⟩
  | 39 => ⟨10, some ⟨scheme39, [1, 45, 62, 10, 59, 15, 56, 0], addr39⟩⟩
  | 40 => ⟨10, some ⟨scheme40, [30, 62, 10, 45, 69, 68, 31, 51, 46, 70], addr40⟩⟩
  | 41 => ⟨10, some ⟨scheme41, [1, 45, 31, 0, 61, 5, 56, 62, 71, 32, 29, 72], addr41⟩⟩
  | 42 => ⟨10, some ⟨scheme42, [1, 45, 46, 26, 5, 33, 10, 53, 51, 69], addr42⟩⟩
  | 43 => ⟨10, some ⟨scheme43, [1, 45, 46, 10, 34, 73, 53, 62, 74, 13, 0, 5, 23, 75, 76, 77, 78, 79], addr43⟩⟩
  | 44 => ⟨10, some ⟨scheme44, [34, 45, 46, 15, 0, 14, 61, 5, 35, 36, 37], addr44⟩⟩
  | 45 => ⟨10, some ⟨scheme45, [1, 45, 33, 51, 29, 68], addr45⟩⟩
  | 46 => ⟨10, some ⟨scheme46, [34, 61, 45, 5, 53, 36, 80, 4, 6, 57, 38, 81], addr46⟩⟩
  | 47 => ⟨10, some ⟨scheme47, [17, 45, 15, 61, 0, 62, 27, 13, 82, 83], addr47⟩⟩
  | 48 => ⟨10, some ⟨scheme48, [34, 45, 4, 1, 51, 33, 73, 50, 84, 46, 53, 16, 35, 59, 83, 79, 85, 86, 87, 88], addr48⟩⟩
  | 49 => ⟨10, some ⟨scheme49, [17, 45, 46, 35, 5, 13, 9, 6, 53, 77, 78, 61, 89, 52, 50, 49, 90, 91], addr49⟩⟩
  | 50 => ⟨10, some ⟨scheme50, [29, 45, 61, 38, 68, 27, 57, 46, 39, 10, 82, 92], addr50⟩⟩
  | 51 => ⟨15, some ⟨scheme51, [0, 45, 1, 46, 2, 47, 48, 3], addr51⟩⟩
  | 52 => ⟨15, some ⟨scheme52, [0, 45, 2, 3, 46, 49, 4, 5, 6, 48], addr52⟩⟩
  | 53 => ⟨15, some ⟨scheme53, [0, 48, 49, 1, 46, 45], addr53⟩⟩
  | 54 => ⟨15, some ⟨scheme54, [0, 49, 1, 46, 3, 50, 7], addr54⟩⟩
  | 55 => ⟨15, some ⟨scheme55, [6, 46, 1, 4, 45, 50, 8, 51, 9, 52], addr55⟩⟩
  | 56 => ⟨15, some ⟨scheme56, [1, 46, 49, 45, 3, 53, 9, 5], addr56⟩⟩
  | 57 => ⟨15, some ⟨scheme57, [1, 48, 45, 4, 49, 54, 10], addr57⟩⟩
  | 58 => ⟨15, some ⟨scheme58, [0, 48, 5, 49, 3, 45, 54, 1, 7, 46], addr58⟩⟩
  | 59 => ⟨15, some ⟨scheme59, [1, 4, 45, 55, 56, 57, 11, 58], addr59⟩⟩
  | 60 => ⟨15, some ⟨scheme60, [0, 47, 55, 6, 49, 4, 12, 59, 60, 13, 7, 45, 14, 2], addr60⟩⟩
  | 61 => ⟨15, some ⟨scheme61, [13, 49, 4, 45, 55, 57, 5], addr61⟩⟩
  | 62 => ⟨15, some ⟨scheme62, [6, 53, 45, 12, 1, 57, 4, 49, 61, 5, 2, 62], addr62⟩⟩
  | 63 => ⟨15, some ⟨scheme63, [1, 55, 10, 45, 4, 15, 63, 5], addr63⟩⟩
  | 64 => ⟨15, some ⟨scheme64, [10, 45, 5, 7, 55, 50, 64, 51], addr64⟩⟩
  | 65 => ⟨15, some ⟨scheme65, [6, 61, 45, 4, 55, 50, 65, 54, 56, 14, 16], addr65⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x22]

end Levine.ChartWalshPrice.SignedPivot5_2202
