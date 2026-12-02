import Levine.OldProfile
import Levine.Terminal.Signature

/-! The old seven positions are the same in every extension of a fixed
anchor. Their repeated unordered edges can distinguish terminal graphs. -/

namespace Levine.OldProfile

open Anchor CutSpace FiniteGame QuotientBridge QuotientSymmetry Terminal

def seven : Signature := ⟨0,[26214,22713,8385,266,20,5376,2560]⟩

/-- Bit `s` of `normals a b` is set whenever two different old slots
with normal `s` connect vertices `a` and `b`. A common set bit for
the three sides witnesses the only possible collision. -/
structure Screen where
  row : Signature
  size : ℕ
  edge : Slot → Fin size × Fin size
  size_eq : row.stars.length = size
  decode : ∀ v : Slot, GraphRecord.ends row.orientation row.stars (v.val+1) =
    [(edge v).1.val,(edge v).2.val]
  normals : Fin size → Fin size → ℕ
  symmetric : ∀ a b, normals a b = normals b a
  contains : ∀ v w, v ≠ w → joins (edge w) (edge v).1 (edge v).2 →
    ∀ s, old s v → old s w → (normals (edge v).1 (edge v).2).testBit s.val = true
  shared : ∀ a b c, let bits := normals a b &&& normals b c &&& normals a c
    bits = 0 ∨ (bits = 32 ∧ row = seven)

theorem Screen.bit_of_twice (p : Screen) {s : Slot} {a b : Fin p.size}
    (ht : twice (old s) p.edge a b) : (p.normals a b).testBit s.val = true := by
  obtain ⟨v,w,hw,hv,hu,e₁,e₂⟩ := ht
  rcases e₁ with ⟨h₁,h₂⟩|⟨h₁,h₂⟩
  · have he : joins (p.edge w) (p.edge v).1 (p.edge v).2 := by simpa only [h₁,h₂] using e₂
    simpa only [h₁,h₂] using p.contains v w hw he s hv hu
  · have he : joins (p.edge w) (p.edge v).1 (p.edge v).2 := by
      rw [h₁,h₂]
      rcases e₂ with h|h
      · exact Or.inr h
      · exact Or.inl h
    simpa only [h₁,h₂,p.symmetric b a] using p.contains v w hw he s hv hu

theorem Screen.only_seven (p : Screen) {s : Slot} (hh : triangle (old s) p.edge) :
    p.row = seven ∧ s.val = 5 := by
  obtain ⟨a,b,c,_,_,_,ab,bc,ac⟩ := hh
  let bits := p.normals a b &&& p.normals b c &&& p.normals a c
  have h : bits.testBit s.val = true := by
    simp only [bits,Nat.testBit_and,p.bit_of_twice ab,p.bit_of_twice bc,p.bit_of_twice ac,
      Bool.and_self]
  rcases p.shared a b c with hz | ⟨he,hr⟩
  · change bits = 0 at hz
    simp [hz] at h
  · change bits = 32 at he
    rw [he] at h
    exact ⟨hr,(by decide : ∀ t : Slot, (32:ℕ).testBit t.val=true → t.val=5) s h⟩

theorem Screen.placement {n : ℕ} (p : Screen) {i j : Point → Fin n} (hs : p.row.Realizes i j) :
    ∃ e : Fin p.size ↪ Fin n, ∀ v : Slot,
      i (numbered v) = e (p.edge v).1 ∧ j (numbered v) = e (p.edge v).2 := by
  obtain ⟨place,hinj,hends⟩ := hs
  have hr (a : Fin p.size) : a.val ∈ {k | k<p.row.stars.length} := by
    simpa only [Set.mem_setOf_eq,p.size_eq] using a.isLt
  let e : Fin p.size ↪ Fin n := ⟨fun k => place k.val,
    fun a b h => Fin.ext (hinj (hr a) (hr b) h)⟩
  refine ⟨e,fun v => ?_⟩
  specialize hends v
  rw [p.decode] at hends
  simp only [List.map_cons,List.map_nil,List.cons.injEq,and_true] at hends
  exact ⟨hends.1.symm,hends.2.symm⟩

theorem canonical_profile {n : ℕ} (hn : 0<n) (g : Strategy n)
    (T : Three →ₗ[Bit] Observations n) (y : Observations n) (d : GraphRelabel.Change) :
    let i := OrderedChart.head hn g (extend T y)
    let j := OrderedChart.tail hn g (extend T y)
    triangle (old (Triangle.oldSlot d)) (fun v => (d.head i j (numbered v),d.head j i (numbered v))) ↔
      triangle (fun v : Point => v.1.2=0) (Triangle.anchorEdges hn g T) := by
  dsimp only
  let S := extend T y
  let i := OrderedChart.head hn g S
  let j := OrderedChart.tail hn g S
  let p := numbered.trans (points d.basis)
  have ho (v : Slot) : old (Triangle.oldSlot d) v ↔ (p v).val.2=0 := Triangle.oldSlot_old d v
  apply transport p _ _ _ _ ho
  intro v h a b
  have obs : S (p v).val=T (p v).val.1 := by simp [S,extend,(ho v).mp h]
  cases hd : d.swap (numbered v) <;>
    simp [GraphRelabel.Change.head,hd,OrderedChart.head,OrderedChart.tail,Triangle.anchorEdges,p,joins,
      show extend T y (points d.basis (numbered v)).val=T (p v).val.1 from obs,or_comm,and_comm]

theorem Screen.from_fixed_triangle {n : ℕ} (hn : 0<n) (g : Strategy n)
    (T : Three →ₗ[Bit] Observations n) (y : Observations n) (d : GraphRelabel.Change) (p : Screen)
    (hp : let i := OrderedChart.head hn g (extend T y)
          let j := OrderedChart.tail hn g (extend T y)
          p.row.Realizes (d.head i j) (d.head j i))
    (h : triangle (fun v : Point => v.1.2=0) (Triangle.anchorEdges hn g T)) :
    p.row=seven ∧ (Triangle.oldSlot d).val=5 := by
  have ht := (canonical_profile hn g T y d).mpr h
  obtain ⟨e,he⟩ := p.placement hp
  let i := OrderedChart.head hn g (extend T y)
  let j := OrderedChart.tail hn g (extend T y)
  have he' : (fun v => (d.head i j (numbered v),d.head j i (numbered v))) =
      (fun v => (e (p.edge v).1,e (p.edge v).2)) :=
    funext fun v => Prod.ext (he v).1 (he v).2
  rw [he'] at ht
  exact p.only_seven (reflect e _ _ ht)

end Levine.OldProfile
