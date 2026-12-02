import Levine.GraphRankOneReduction
import Levine.GraphRankOnePrice

/-! An incidence list is realized when its vertices occupy distinct
physical hats and each listed incidence is one of the two endpoints. -/

namespace Levine.GraphRankOne

open Anchor CutSpace QuotientBridge GraphPrice GraphReduction QuotientSymmetry FiniteGame

def Carries {n : ℕ} (s : List ℕ) (i j : Point → Fin n) : Prop :=
  ∃ e : Fin s.length ↪ Fin n, ∀ a (v : Slot), (s.get a).testBit v.val = true →
    e a=i (numbered v) ∨ e a=j (numbered v)

theorem carries_stars {n : ℕ} (hats : List (Fin n)) (hd : hats.Nodup)
    (tag : Fin n → ℕ) (i j : Point → Fin n)
    (hc : ∀ k (s : Slot), (tag k).testBit s.val =
      (decide (k=i (numbered s)) != decide (k=j (numbered s)))) :
    Carries (hats.map tag) i j := by
  let pick (a : Fin (hats.map tag).length) : Fin hats.length := ⟨a.val,by simpa using a.isLt⟩
  let e : Fin (hats.map tag).length ↪ Fin n := ⟨fun a => hats.get (pick a),fun a b h =>
    Fin.ext (congrArg (fun k : Fin hats.length => k.val) (hd.get_inj_iff.mp h))⟩
  refine ⟨e,?_⟩
  intro a v h
  have hg : (hats.map tag).get a = tag (e a) := by
    simp [e,pick,List.get_eq_getElem]
  rw [hg] at h
  rw [hc] at h
  by_cases ha : e a = i (numbered v) <;> by_cases hb : e a = j (numbered v) <;> simp_all

structure Transport (source target : List ℕ) where
  basis : Four ≃ₗ[Bit] Four
  vertex : Fin target.length ↪ Fin source.length
  incidence : ∀ (a : Fin target.length) (v : Slot), (target.get a).testBit v.val = true →
    (source.get (vertex a)).testBit (numbered.symm (points basis (numbered v))).val = true

theorem transport {n : ℕ} {s t : List ℕ} (h : Transport s t) (i j : Point → Fin n)
    (f : Word n → Four →ₗ[Bit] Bit) (hc : Carries s i j) (hh : GraphRelabel.High i j f) :
    ∃ (a b : Point → Fin n) (g : Word n → Four →ₗ[Bit] Bit),
      Carries t a b ∧ GraphRelabel.High a b g := by
  obtain ⟨e,he⟩ := hc
  let c : GraphRelabel.Change := ⟨h.basis,0,false⟩
  have head (a b : Point → Fin n) : c.head a b = a ∘ points h.basis := by
    funext v
    simp [GraphRelabel.Change.head,GraphRelabel.Change.swap,c,member,dot,Function.comp]
  refine ⟨_,_,c.selector f,⟨h.vertex.trans e,?_⟩,GraphRelabel.high_change c i j f hh⟩
  intro a v hv
  have h1 := he (h.vertex a) _ (h.incidence a v hv)
  simpa only [head,Function.comp_apply,Equiv.apply_symm_apply,Function.Embedding.trans_apply] using h1

def names (s : List ℕ) (R : Row s.length) : Prop :=
  ∀ v, (R.edge v).1 ≠ (R.edge v).2 ∧
    (s.get (R.edge v).1).testBit v.val = true ∧ (s.get (R.edge v).2).testBit v.val = true

theorem realize {n : ℕ} {s : List ℕ} (R : Row s.length) (hn : names s R)
    {i j : Point → Fin n} (hs : Carries s i j) :
    ∃ (e : Fin s.length ↪ Fin n) (o : Slot → Bool), R.realized e i j o := by
  obtain ⟨e,he⟩ := hs
  refine ⟨e,fun v => decide (e (R.edge v).1 = j (numbered v)),?_⟩
  intro v
  obtain ⟨hne,ha,hb⟩ := hn v
  have hne' := e.injective.ne hne
  rcases he _ v ha with h₁ | h₁ <;> rcases he _ v hb with h₂ | h₂
  · exact False.elim (hne' (h₁.trans h₂.symm))
  · have h : e (R.edge v).1 ≠ j (numbered v) := fun hx => hne' (hx.trans h₂.symm)
    simp only [h,decide_false,Bool.false_eq_true,if_false]
    exact Prod.ext h₁.symm h₂.symm
  · simp [h₁,h₂]
  · exact False.elim (hne' (h₁.trans h₂.symm))

end Levine.GraphRankOne
