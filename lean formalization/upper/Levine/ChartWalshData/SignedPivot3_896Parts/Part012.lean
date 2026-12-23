import Levine.ChartWalshData.SignedPivot3_896Parts.Part011

namespace Levine.ChartWalshPrice.SignedPivot3_896

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 896) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot3_896


namespace Levine.ChartWalshPrice.SignedPivot3_896

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot3_896


namespace Levine.ChartWalshPrice.SignedPivot3_896

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 3 896 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot3_896


namespace Levine.ChartWalshPrice.SignedPivot3_896

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def scheme1 : Scheme 3 := ⟨[1], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr1 : ℕ → ℕ := fun j => match j with
      | 2 => 192
      | _ => 0

def scheme2 : Scheme 3 := ⟨[2], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr2 : ℕ → ℕ := fun _ => 0

def scheme3 : Scheme 3 := ⟨[3], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr3 : ℕ → ℕ := fun j => match j with
      | 0 => 12290
      | 4 => 196
      | _ => 0

def scheme4 : Scheme 3 := ⟨[4], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr4 : ℕ → ℕ := fun _ => 0

def scheme5 : Scheme 3 := ⟨[5], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr5 : ℕ → ℕ := fun j => match j with
      | 0 => 16398
      | 2 => 20482
      | _ => 0

def scheme6 : Scheme 3 := ⟨[6], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr6 : ℕ → ℕ := fun j => match j with
      | 2 => 16386
      | _ => 0

def scheme7 : Scheme 3 := ⟨[7], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr7 : ℕ → ℕ := fun _ => 0

def scheme8 : Scheme 3 := ⟨[8], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr8 : ℕ → ℕ := fun j => match j with
      | 2 => 16394
      | _ => 0

def scheme9 : Scheme 3 := ⟨[9], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr9 : ℕ → ℕ := fun j => match j with
      | 0 => 16410
      | _ => 0

def scheme10 : Scheme 3 := ⟨[10], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr10 : ℕ → ℕ := fun _ => 0

def scheme11 : Scheme 3 := ⟨[11], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr11 : ℕ → ℕ := fun j => match j with
      | 2 => 16390
      | _ => 0

def scheme12 : Scheme 3 := ⟨[12], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr12 : ℕ → ℕ := fun j => match j with
      | 0 => 16414
      | _ => 0

def scheme13 : Scheme 3 := ⟨[13], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr13 : ℕ → ℕ := fun j => match j with
      | 0 => 200
      | 2 => 16402
      | _ => 0

def scheme14 : Scheme 3 := ⟨[14], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr14 : ℕ → ℕ := fun j => match j with
      | 2 => 204
      | _ => 0

def scheme15 : Scheme 3 := ⟨[15], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr15 : ℕ → ℕ := fun j => match j with
      | 2 => 16406
      | _ => 0

def scheme16 : Scheme 6 := ⟨[1, 2], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr16 : ℕ → ℕ := fun j => match j with
      | 38 => 2
      | 52 => 4
      | _ => 0

def scheme17 : Scheme 6 := ⟨[1, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr17 : ℕ → ℕ := fun j => match j with
      | 25 => 4106
      | 38 => 10
      | _ => 0

def scheme18 : Scheme 6 := ⟨[2, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr18 : ℕ → ℕ := fun j => readGuide #[0x201a00000000000000000000201600000000000000000000201e0000201200000008] (j % 10)

def scheme19 : Scheme 6 := ⟨[3, 5], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr19 : ℕ → ℕ := fun j => match j with
      | 2 => 12
      | 20 => 6
      | 34 => 8194
      | 38 => 8198
      | _ => 0

def scheme20 : Scheme 6 := ⟨[3, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr20 : ℕ → ℕ := fun j => match j with
      | 24 => 4150
      | 34 => 8202
      | _ => 0

def scheme21 : Scheme 6 := ⟨[2, 5], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr21 : ℕ → ℕ := fun j => match j with
      | 17 => 4122
      | 22 => 16
      | 34 => 20
      | _ => 0

def scheme22 : Scheme 6 := ⟨[1, 6], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr22 : ℕ → ℕ := fun j => match j with
      | 17 => 4126
      | 20 => 24
      | 50 => 28
      | _ => 0

def scheme23 : Scheme 6 := ⟨[1, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr23 : ℕ → ℕ := fun j => match j with
      | 9 => 8226
      | 17 => 8318
      | 34 => 32
      | 50 => 36
      | _ => 0

def scheme24 : Scheme 6 := ⟨[2, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr24 : ℕ → ℕ := fun _ => 0

def scheme25 : Scheme 6 := ⟨[3, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr25 : ℕ → ℕ := fun j => match j with
      | 24 => 8230
      | 34 => 40
      | 54 => 44
      | _ => 0

def scheme26 : Scheme 6 := ⟨[3, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr26 : ℕ → ℕ := fun j => match j with
      | 47 => 4142
      | _ => 0

def scheme27 : Scheme 6 := ⟨[2, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr27 : ℕ → ℕ := fun j => match j with
      | 3 => 8234
      | 25 => 8206
      | 34 => 48
      | _ => 0

def scheme28 : Scheme 6 := ⟨[1, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr28 : ℕ → ℕ := fun j => match j with
      | 1 => 52
      | 6 => 56
      | 25 => 8238
      | _ => 0

def scheme29 : Scheme 6 := ⟨[4, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr29 : ℕ → ℕ := fun j => match j with
      | 19 => 60
      | 27 => 4110
      | 45 => 4130
      | 52 => 64
      | _ => 0

def scheme30 : Scheme 6 := ⟨[5, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr30 : ℕ → ℕ := fun j => match j with
      | 24 => 8242
      | 34 => 68
      | 52 => 72
      | _ => 0

def scheme31 : Scheme 6 := ⟨[6, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr31 : ℕ → ℕ := fun j => match j with
      | 6 => 76
      | 26 => 80
      | 54 => 8246
      | _ => 0

def scheme32 : Scheme 6 := ⟨[7, 11], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr32 : ℕ → ℕ := fun _ => 0

def scheme33 : Scheme 6 := ⟨[5, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr33 : ℕ → ℕ := fun j => readGuide #[0x54000000000000103a0000101200002086000000000000203a0000000000000000000000000000208200000058000010320000000000000000] (j % 15)

def scheme34 : Scheme 6 := ⟨[4, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr34 : ℕ → ℕ := fun j => match j with
      | 3 => 8330
      | 25 => 8254
      | 34 => 92
      | _ => 0

def scheme35 : Scheme 6 := ⟨[7, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr35 : ℕ → ℕ := fun _ => 0

def scheme36 : Scheme 6 := ⟨[6, 11], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr36 : ℕ → ℕ := fun j => match j with
      | 2 => 96
      | 10 => 8258
      | 26 => 8262
      | 54 => 100
      | _ => 0

def scheme37 : Scheme 6 := ⟨[1, 12], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr37 : ℕ → ℕ := fun j => match j with
      | 1 => 8334
      | 25 => 8266
      | _ => 0

def scheme38 : Scheme 6 := ⟨[6, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr38 : ℕ → ℕ := fun j => match j with
      | 22 => 104
      | 58 => 4158
      | _ => 0

def scheme39 : Scheme 6 := ⟨[7, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr39 : ℕ → ℕ := fun j => match j with
      | 5 => 8270
      | _ => 0

def scheme40 : Scheme 6 := ⟨[4, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr40 : ℕ → ℕ := fun j => match j with
      | 1 => 108
      | 6 => 112
      | _ => 0

def scheme41 : Scheme 6 := ⟨[5, 11], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr41 : ℕ → ℕ := fun j => readGuide #[0x20560000209e0000000000000000000010260000000000000000000000000000007800000074000010020000007c000020520000000000000000000000000000000000000000000010160000000000000000] (j % 21)

def scheme42 : Scheme 6 := ⟨[2, 12], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr42 : ℕ → ℕ := fun j => readGuide #[0x840000000000001006000000880000205a00000080] (j % 6)

def scheme43 : Scheme 6 := ⟨[3, 13], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr43 : ℕ → ℕ := fun j => readGuide #[0x205e00000000000000000000102a000020660000008c000020620000000000000000] (j % 9)

def scheme44 : Scheme 6 := ⟨[7, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr44 : ℕ → ℕ := fun j => match j with
      | 47 => 8298
      | _ => 0

def scheme45 : Scheme 6 := ⟨[6, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr45 : ℕ → ℕ := fun j => match j with
      | 1 => 144
      | 5 => 148
      | 50 => 8302
      | _ => 0

def scheme46 : Scheme 6 := ⟨[5, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr46 : ℕ → ℕ := fun j => match j with
      | 24 => 8338
      | 48 => 152
      | _ => 0

def scheme47 : Scheme 6 := ⟨[4, 11], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr47 : ℕ → ℕ := fun j => match j with
      | 6 => 156
      | 11 => 8306
      | _ => 0

def scheme48 : Scheme 6 := ⟨[3, 12], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr48 : ℕ → ℕ := fun j => match j with
      | 11 => 160
      | 20 => 164
      | 40 => 168
      | 50 => 172
      | _ => 0

def scheme49 : Scheme 6 := ⟨[2, 13], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr49 : ℕ → ℕ := fun j => match j with
      | 6 => 176
      | 11 => 8342
      | 17 => 8310
      | 20 => 180
      | _ => 0

def scheme50 : Scheme 6 := ⟨[1, 14], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr50 : ℕ → ℕ := fun j => match j with
      | 17 => 184
      | 25 => 8314
      | 41 => 188
      | 47 => 8346
      | _ => 0

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨3, some ⟨scheme1, [15, 4, 16, 17], addr1⟩⟩
  | 2 => ⟨3, some ⟨scheme2, [18, 4, 17, 19, 20], addr2⟩⟩
  | 3 => ⟨3, some ⟨scheme3, [18, 19, 21], addr3⟩⟩
  | 4 => ⟨3, some ⟨scheme4, [18, 4, 17, 22, 23], addr4⟩⟩
  | 5 => ⟨3, some ⟨scheme5, [23, 4, 24], addr5⟩⟩
  | 6 => ⟨3, some ⟨scheme6, [18, 4, 15, 25], addr6⟩⟩
  | 7 => ⟨3, some ⟨scheme7, [15, 4, 17, 18], addr7⟩⟩
  | 8 => ⟨3, some ⟨scheme8, [18, 24, 4, 26], addr8⟩⟩
  | 9 => ⟨3, some ⟨scheme9, [18, 4, 17, 24], addr9⟩⟩
  | 10 => ⟨3, some ⟨scheme10, [18, 6, 21, 24], addr10⟩⟩
  | 11 => ⟨3, some ⟨scheme11, [18, 4, 21, 20], addr11⟩⟩
  | 12 => ⟨3, some ⟨scheme12, [18, 4, 17, 19], addr12⟩⟩
  | 13 => ⟨3, some ⟨scheme13, [18, 4, 19], addr13⟩⟩
  | 14 => ⟨3, some ⟨scheme14, [18, 4, 16, 25], addr14⟩⟩
  | 15 => ⟨3, some ⟨scheme15, [18, 4, 17, 27], addr15⟩⟩
  | 16 => ⟨6, some ⟨scheme16, [0, 15, 16, 17, 1, 18, 19, 2, 20, 21], addr16⟩⟩
  | 17 => ⟨6, some ⟨scheme17, [0, 22, 15, 23, 2, 16, 24, 21, 19, 25], addr17⟩⟩
  | 18 => ⟨6, some ⟨scheme18, [0, 22, 1, 26, 27, 17, 16, 18, 28], addr18⟩⟩
  | 19 => ⟨6, some ⟨scheme19, [0, 27, 2, 17, 22, 3, 29], addr19⟩⟩
  | 20 => ⟨6, some ⟨scheme20, [0, 16, 23, 4, 27, 17, 22, 30], addr20⟩⟩
  | 21 => ⟨6, some ⟨scheme21, [4, 27, 22, 0, 31, 17, 20, 18, 32], addr21⟩⟩
  | 22 => ⟨6, some ⟨scheme22, [4, 16, 27, 21, 17, 0, 19], addr22⟩⟩
  | 23 => ⟨6, some ⟨scheme23, [0, 33, 21, 26, 34, 35, 2, 30, 5, 36], addr23⟩⟩
  | 24 => ⟨6, some ⟨scheme24, [0, 33, 17, 24, 37, 6, 38, 32, 7, 39], addr24⟩⟩
  | 25 => ⟨6, some ⟨scheme25, [6, 16, 0, 24, 38, 22, 29, 8, 40], addr25⟩⟩
  | 26 => ⟨6, some ⟨scheme26, [0, 17, 33, 16, 41, 24], addr26⟩⟩
  | 27 => ⟨6, some ⟨scheme27, [0, 33, 17, 36, 42, 43, 28, 18, 44, 45], addr27⟩⟩
  | 28 => ⟨6, some ⟨scheme28, [6, 42, 16, 25, 0, 46, 17, 21], addr28⟩⟩
  | 29 => ⟨6, some ⟨scheme29, [0, 42, 18, 16, 26, 39, 17], addr29⟩⟩
  | 30 => ⟨6, some ⟨scheme30, [0, 42, 23, 18, 47, 48, 19, 9, 49, 50, 51], addr30⟩⟩
  | 31 => ⟨6, some ⟨scheme31, [6, 42, 0, 34, 16, 52, 7, 46], addr31⟩⟩
  | 32 => ⟨6, some ⟨scheme32, [4, 16, 42, 17, 53, 0, 52, 25, 24, 43, 54], addr32⟩⟩
  | 33 => ⟨6, some ⟨scheme33, [0, 33, 17, 34, 41, 23], addr33⟩⟩
  | 34 => ⟨6, some ⟨scheme34, [0, 16, 23, 35, 34, 18, 43, 54], addr34⟩⟩
  | 35 => ⟨6, some ⟨scheme35, [4, 16, 6, 46, 34, 29, 0, 37, 54], addr35⟩⟩
  | 36 => ⟨6, some ⟨scheme36, [0, 17, 4, 34, 45, 55, 25, 10], addr36⟩⟩
  | 37 => ⟨6, some ⟨scheme37, [0, 22, 34, 2, 42, 23, 21, 17, 52, 56], addr37⟩⟩
  | 38 => ⟨6, some ⟨scheme38, [0, 33, 4, 41, 34, 17, 11, 28, 57, 58], addr38⟩⟩
  | 39 => ⟨6, some ⟨scheme39, [4, 56, 35, 59, 0, 60, 16, 12, 61], addr39⟩⟩
  | 40 => ⟨6, some ⟨scheme40, [6, 16, 0, 23, 24, 35, 32], addr40⟩⟩
  | 41 => ⟨6, some ⟨scheme41, [0, 33, 17, 41, 24], addr41⟩⟩
  | 42 => ⟨6, some ⟨scheme42, [0, 42, 18, 35, 17, 28, 62, 1, 63], addr42⟩⟩
  | 43 => ⟨6, some ⟨scheme43, [0, 17, 33, 34, 16, 60, 37], addr43⟩⟩
  | 44 => ⟨6, some ⟨scheme44, [4, 56, 54, 64, 0, 46, 32, 17, 61], addr44⟩⟩
  | 45 => ⟨6, some ⟨scheme45, [0, 33, 10, 65, 61, 66, 35, 25, 27, 13, 67], addr45⟩⟩
  | 46 => ⟨6, some ⟨scheme46, [6, 42, 0, 37, 68, 69, 49, 23, 29, 51], addr46⟩⟩
  | 47 => ⟨6, some ⟨scheme47, [0, 16, 42, 26, 17, 10, 49, 65, 46, 45], addr47⟩⟩
  | 48 => ⟨6, some ⟨scheme48, [0, 42, 16, 70, 18, 17, 66, 46, 40, 68, 14], addr48⟩⟩
  | 49 => ⟨6, some ⟨scheme49, [0, 42, 18, 56, 34, 23, 54, 60, 62, 58], addr49⟩⟩
  | 50 => ⟨6, some ⟨scheme50, [0, 33, 21, 25, 28, 65, 71, 2, 34, 61, 67, 72], addr50⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0xd100000045010000440200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004304]

end Levine.ChartWalshPrice.SignedPivot3_896
