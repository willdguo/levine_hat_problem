import Levine.PhysicalSignedWordFields

/-! On the active edges of one local word, a fixed affine character
can be removed from its sign vector. The same translated profile
can consequently occur on distinct local words and on distinct graphs. -/
namespace Levine.LowSigned.WordFields
open Anchor CutSpace FiniteGame GradientMask GradientMixture GradientPacked GradientPackedTable
open GradientOrientation QuotientBridge SpaceCensus SpaceCensus.Packed Finset
open private balanced balanced_value from Levine.LowSignedUniformArithmetic
open private bits_xor from Levine.GradientCutIndex
open private encode_lt from Levine.Quotient.RankOne
open scoped BigOperators

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 4096

private def phases : Array ℕ := #[
  0, 21845, 26214, 13107, 30840, 11565, 7710, 19275, 32640, 10965, 6630, 19635, 2040, 21165, 24990, 13515, 32767, 10922, 6553, 19660, 1927, 21202, 25057, 13492, 127, 21802, 26137, 13132, 30727, 11602, 7777, 19252]

def pattern (a : Fin 32) := phases[a.val]!

private theorem pattern_read : ∀ (a : Fin 32) (v : Point), signBits (pattern a) v=
    phase (pointOfNat (a.val%16)) (if a.val<16 then 0 else 1) v := by decide +kernel

structure Sheet where
  cut : ℕ
  small : cut<32768
  key : Fin 1024
  origin : ℕ
  origin_read : signBits origin=CensusOrientation.bitRepresentative key
  table : Planes
  sound : ∀ z : Fin 1024,
    distanceRange cut (pack (CensusOrientation.bitRepresentative (xorIndex z key)))≤(value table (code z):ℤ)

/-- Checking a cached translation once makes its profile available at
every occurrence of this active cut and orientation. -/
def Sheet.ofProfile (p : Profile) (small : p.cut<32768) (k : Fin 1024) (base : ℕ)
    (baseRead : base=orientation k.val) (q : Planes) (stored : q=p.table.map (shift (code k))) : Sheet where
  cut := p.cut
  small := small
  key := k
  origin := base
  origin_read := by rw [baseRead,orientation_eq,read_pack]
  table := q
  sound := fun z => by
    rw [stored,value_shift]
    exact table_bound p.cut p.table p.checked (xorIndex z k)

def encodedNeg (s : Sheet) (a : Fin 32) := s.origin ^^^ pattern a

private theorem cut_small (L : Layout) (x : ℕ) : L.cutAt x<2^15 := by
  let f (u : Fin 15) := x.testBit (L.hat L.first u).val != x.testBit (L.hat L.second u).val
  have coded : bits f=Quotient.encode (fun t => if f t then (1:Bit) else 0) := by
    simp only [bits,Quotient.encode,List.sum_ofFn]
    apply Finset.sum_congr rfl
    intro t _
    by_cases ht : f t=true <;> simp [ht]
  change bits f<_
  rw [coded]
  exact encode_lt _

private theorem drawn (L : Layout) (small : L.count<11) (s : Fin (2^L.count) → Sheet)
    (a : Fin (2^L.count) → Fin 32) (verified : check L (encode (List.ofFn fun x => (s x).cut))
      (encode (List.ofFn fun x => encodedNeg (s x) (a x)))=true) (x : Fin (2^L.count)) :
    (s x).cut=L.cutAt x.val ∧ Equivalent (s x).cut (L.negAt x.val) (s x).key := by
  have e := readings L small (fun x => (s x).cut) (fun x => encodedNeg (s x) (a x)) verified x
  constructor
  · apply Nat.eq_of_testBit_eq
    intro j
    by_cases h : j<15
    · exact (e ⟨j,h⟩).1
    · have ord : 2^15≤(2:ℕ)^j := Nat.pow_le_pow_right (by decide) (by omega)
      rw [Nat.testBit_lt_two_pow ((s x).small.trans_le ord),Nat.testBit_lt_two_pow ((cut_small L x.val).trans_le ord)]
  · refine ⟨pointOfNat ((a x).val%16),if (a x).val<16 then 0 else 1,fun v active => ?_⟩
    let u := numbered.symm v
    have hh := (e u).2 active
    have sign : signBits (L.negAt x.val) v=signBits (encodedNeg (s x) (a x)) v := by
      unfold signBits cutBits
      rw [hh]
    rw [sign,encodedNeg,bits_xor,(s x).origin_read,pattern_read]

def sheetTest (L : Layout) (table : Fin (2^L.count) → Planes) (exception : ℕ) :=
  let sum := balanced L.count (List.ofFn table)
  ((below sum (6*2^L.count+1) ||| exception) &&& nativeMask) == nativeMask

theorem uniform (L : Layout) (small : L.count<11) (s : Fin (2^L.count) → Sheet)
    (a : Fin (2^L.count) → Fin 32) (verified : check L (encode (List.ofFn fun x => (s x).cut))
      (encode (List.ofFn fun x => encodedNeg (s x) (a x)))=true)
    (exception : ℕ) (test : sheetTest L (fun x => (s x).table) exception=true)
    (z : Fin 1024) (regular : exception.testBit z.val=false) : L.Paid (fun _ => 1) z := by
  have row (x : Fin (2^L.count)) : spreadBound (fun _ => 1) (L.cutAt x.val)
      (orientation z.val ^^^ L.negAt x.val) ≤ 8*(value (s x).table (code z):ℤ) := by
    obtain ⟨same,key⟩ := drawn L small s a verified x
    have by_distance (a b : ℕ) : spreadBound (fun _ => 1) a b=8*distanceRange a b := by
      rw [←GradientMixture.spread_eq]
      exact GradientMask.uniform_spread _ _
    rw [by_distance,orientation_eq,←same,translated_range _ _ _ _ key]
    exact mul_le_mul_of_nonneg_left ((s x).sound z) (by decide)
  let table := balanced L.count (List.ofFn fun x => (s x).table)
  have data : (below table (6*2^L.count+1) ||| exception) &&& nativeMask=nativeMask := beq_iff_eq.mp test
  have hit := congrArg (fun w : ℕ => w.testBit z.val) data
  have hz : nativeMask.testBit z.val=true := (Nat.testBit_two_pow_sub_one 1024 z.val).trans (decide_eq_true z.isLt)
  simp only [Nat.testBit_and,Nat.testBit_or,regular,hz,Bool.or_false,Bool.and_true] at hit
  have cap := Nat.le_of_lt_succ ((below_spec _ _ (code z)).mp hit)
  simp only [table,balanced_value,List.map_ofFn,List.sum_ofFn] at cap
  have bound : (∑ x : Fin (2^L.count),(value (s x).table (code z):ℤ))≤6*((2^L.count:ℕ):ℤ) := by exact_mod_cast cap
  have phys := sum_le_sum (s:=univ) (fun x _ => row x)
  rw [←Finset.mul_sum] at phys
  unfold Layout.Paid
  simp only [Nat.cast_one,Finset.sum_const,Finset.card_univ,Fintype.card_fin,nsmul_eq_mul,mul_one]
  change 5*(∑ x : Fin (2^L.count),spreadBound (fun _ => 1) (L.cutAt x.val)
    (orientation z.val ^^^ L.negAt x.val)) ≤ 16*((2^L.count:ℕ):ℤ)*15
  linear_combination 5*phys+40*bound

end Levine.LowSigned.WordFields
