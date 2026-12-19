import Levine.RankSixSigned.Endpoint

/-! Once all edges touch the two hubs, the star of one hub determines
the change of orientation between the two colours of the central cut.
The base orientation is arbitrary. This identity is uniform in all
other hats, including hats which occur in no star. -/
namespace Levine.RankSixSigned

open Anchor CutSpace FiniteGame QuotientBridge SpaceCensus GradientMask
open GradientOrientation GradientMixture GradientDistance CensusOrientation
open private bits_xor from Levine.GradientCutIndex

set_option maxHeartbeats 500000

variable {n : ℕ} {i j : Point → Fin n}

def ReadsStar (i j : Point → Fin n) (a : ℕ) (k : Fin n) :=
  ∀ u : Fin 15, a.testBit u.val = true ↔ k = i (numbered u) ∨ k = j (numbered u)

def AtHub (i j : Point → Fin n) (a : ℕ) :=
  ReadsStar i j a (i hub) ∨ ReadsStar i j a (j hub)

def turnMask (a c : ℕ) := if c.testBit 1 then 32767 ^^^ a else 0

private theorem turn_sign (u : Fin 15) (a c : ℕ) :
    signBits (turnMask a c) (numbered u) =
      if a.testBit u.val then 0 else signBits c hub := by
  have all : (32767:ℕ).testBit u.val = true :=
    (Nat.testBit_two_pow_sub_one 15 u.val).trans (decide_eq_true u.isLt)
  simp only [signBits, cutBits, numbered.symm_apply_apply, hub, turnMask]
  cases hc : c.testBit 1 <;> cases ha : a.testBit u.val <;>
    simp [Nat.testBit_xor,all,ha,hc]

private theorem twice (a : Bit) : a+a = 0 := (by decide : ∀ b : Bit, b+b = 0) a

private theorem two_colours (a : ℕ) (touch : ∀ u : Fin 15, touchesHub i j (numbered u))
    (star : AtHub i j a) :
    ∃ (b : Point → Bit) (p : Fin n), ∀ (X : Observations n) (c : ℕ),
      signBits c = cutMap i j X → ∀ v, cutBits c v = true →
        b v = X (i v) + X p + signBits (turnMask a c) v := by
  obtain ⟨p,q,h,read⟩ : ∃ p q, ((p = i hub ∧ q = j hub) ∨ (p = j hub ∧ q = i hub)) ∧
      ReadsStar i j a p := by
    rcases star with l|r
    · exact ⟨_,_,Or.inl ⟨rfl,rfl⟩,l⟩
    · exact ⟨_,_,Or.inr ⟨rfl,rfl⟩,r⟩
  let sel (v : Point) := if a.testBit (numbered.symm v).val then p else q
  have hit (u : Fin 15) : sel (numbered u) = i (numbered u) ∨ sel (numbered u) = j (numbered u) := by
    simp only [sel,numbered.symm_apply_apply]
    split
    · exact (read u).mp (by assumption)
    · have t := touch u
      unfold touchesHub at t
      have s := read u
      grind
  refine ⟨fun v => if sel v = i v then 0 else 1,p,?_⟩
  intro X c eq v active
  obtain ⟨u,rfl⟩ := numbered.surjective v
  have central : signBits c hub = X p + X q := by
    rw [eq]
    change X (i hub) + X (j hub) = _
    rcases h with ⟨rfl,rfl⟩|⟨rfl,rfl⟩
    · rfl
    · exact add_comm _ _
  have relation : X p + signBits (turnMask a c) (numbered u) = X (sel (numbered u)) := by
    rw [turn_sign,central]
    simp only [sel,numbered.symm_apply_apply]
    cases ha : a.testBit u.val <;> simp [← add_assoc,twice]
  rw [add_assoc,relation]
  dsimp only
  split
  · rename_i e
    rw [e,twice]
  · rename_i e
    rw [(hit u).resolve_left e]
    change _ = cutMap i j X (numbered u)
    rw [←eq,signBits,if_pos active]

theorem hub_turn (a : ℕ) (touch : ∀ u : Fin 15, touchesHub i j (numbered u))
    (star : AtHub i j a) :
    ∃ z : Fin 1024, ∀ (X : Observations n) (c : ℕ), signBits c = cutMap i j X →
      ∀ w, signedScore w i j X = spreadBound w c
        (pack (bitRepresentative z) ^^^ turnMask a c) := by
  obtain ⟨b,p,sign⟩ := two_colours a touch star
  let z := GradientSyndrome.key (pack b)
  obtain ⟨t,d,key⟩ := GradientSyndrome.key_equivalent 32767 (pack b)
  refine ⟨z,?_⟩
  intro X c eq w
  let mask := pack (bitRepresentative z) ^^^ turnMask a c
  have active (v : Point) (hv : cutBits c v = true) :
      signBits mask v = (X ∘ i) v + phase t (d + X p) v := by
    have full : cutBits 32767 v = true :=
      (Nat.testBit_two_pow_sub_one 15 _).trans (decide_eq_true (numbered.symm v).isLt)
    have s := key v full
    rw [read_pack,sign X c eq v hv] at s
    unfold mask z
    rw [bits_xor,read_pack]
    simp only [Function.comp_apply, phase] at s ⊢
    linear_combination (norm := abel) -s - twice (dot t v.val + d) + twice (signBits (turnMask a c) v)
  have cut : bits (cutMap i j X) = cutBits c := by
    rw [←eq]
    funext v
    simp only [bits,signBits]
    exact (by decide : ∀ a : Bool, decide ((if a then (1:Bit) else 0) ≠ 0) = a) _
  change signedScore w i j X = spreadBound w c mask
  rw [signedScore,cut,←spread_eq]
  have transform : signedCut (cutBits c) (signBits mask) =
      GradientOrientation.act (phase t (d + X p)) (signedCut (cutBits c) (X ∘ i)) := by
    funext v
    cases hit : cutBits c v
    · simp [signedCut,GradientOrientation.act,hit]
    · simp only [signedCut,GradientOrientation.act,hit,if_true,active v hit,GradientSwitch.character_add,mul_comm]
  rw [transform,affine_spread]

end Levine.RankSixSigned
