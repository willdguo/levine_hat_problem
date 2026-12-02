import Levine.SevenProductTerms

/-! A pruned exhaustive search on ordered pairs of hats. The two pruning
rules add previously proved support bounds. Each recursive step introduces
all possible new endpoints, with the seven chart hats kept fixed. -/

namespace Levine.SevenProduct
open CutSpace FiniteGame

structure Search where
  cost : List Term → Option ℤ
  high : Square → ℤ
  target : ℤ

def Search.singles (V : Search) : Bool :=
  (List.finRange 8).all fun u => (choices 7 (by decide)).all fun f =>
    match V.cost [Term.ofPair u f.pair] with
    | some c => decide (c≤V.high u)
    | none => false

def Search.check (V : Search) : List Square → ℕ → List Term → ℤ → Bool
  | [],_,_,previous => decide (previous≤V.target)
  | u::todo,m,pre,previous =>
    if positive : 0<m then
      let rest := (todo.map V.high).sum
      (choices m positive).all fun f =>
        let t := Term.ofPair u f.pair
        match V.cost [t.single] with
        | none => false
        | some c =>
          if previous+c+rest≤V.target then true else
            match V.cost (pre++[t]) with
            | none => false
            | some d =>
              if d+rest≤V.target then true else V.check todo f.count (pre++[t]) d
    else false

structure Search.Model {n : ℕ} (V : Search) (core : Fin 7 ↪ Fin n)
    (edges : Square → Fin n × Fin n) (P : List Square → ℤ → Prop) : Prop where
  empty : P [] 0
  mono {l a b} : P l a → a≤b → P l b
  append {l h a b} : P l a → P h b → P (l++h) (a+b)
  offer {m} (e : Fin m ↪ Fin n) (ts : List Term) (c : ℤ) :
    Named core edges e ts → V.cost ts=some c → P (ts.map Term.slot) c

private theorem Search.single_high {n : ℕ} {V : Search} {core : Fin 7 ↪ Fin n}
    {edges : Square → Fin n × Fin n} {P : List Square → ℤ → Prop}
    (M : V.Model core edges P) (S : V.singles=true) (u : Square) : P [u] (V.high u) := by
  obtain ⟨f,hf,e,H⟩ := (Named.empty core edges).step u (by decide)
  have ck := List.all_eq_true.mp (List.all_eq_true.mp S u (List.mem_finRange u)) f hf
  cases z : V.cost [Term.ofPair u f.pair] with
  | none => simp [z] at ck
  | some c =>
    simp only [z,decide_eq_true_eq] at ck
    exact M.mono (M.offer e _ c (by simpa only [List.nil_append] using H) z) ck

private theorem Search.remaining {n : ℕ} {V : Search} {core : Fin 7 ↪ Fin n}
    {edges : Square → Fin n × Fin n} {P : List Square → ℤ → Prop}
    (M : V.Model core edges P) (S : V.singles=true) (todo : List Square) :
    P todo (todo.map V.high).sum := by
  induction todo with
  | nil => exact M.empty
  | cons u todo ih => exact M.append (V.single_high M S u) ih

theorem Search.sound {n : ℕ} {V : Search} {core : Fin 7 ↪ Fin n}
    {edges : Square → Fin n × Fin n} {P : List Square → ℤ → Prop} (M : V.Model core edges P)
    (S : V.singles=true) (todo : List Square) {m : ℕ} (e : Fin m ↪ Fin n) (pre : List Term) (c : ℤ)
    (H : Named core edges e pre) (price : P (pre.map Term.slot) c) (test : V.check todo m pre c=true) :
    P (pre.map Term.slot++todo) V.target := by
  induction todo generalizing m pre c with
  | nil =>
    simpa only [List.append_nil] using M.mono price (of_decide_eq_true test)
  | cons u todo ih =>
    have pos : 0<m := by
      obtain ⟨i,_,_⟩ := H.1 (0:Fin 7)
      omega
    unfold Search.check at test
    simp only [dif_pos pos] at test
    obtain ⟨f,hf,e',H'⟩ := H.step u pos
    have specific := List.all_eq_true.mp test f hf
    let t := Term.ofPair u f.pair
    have present : t∈pre++[t] := List.mem_append_right pre (by simp)
    obtain ⟨w,ez,named⟩ := single_named H'.1 (H'.2 t present)
    have tailPrice := V.remaining M S todo
    let rest := (todo.map V.high).sum
    change (match V.cost [t.single] with
      | none => false
      | some a => if c+a+rest≤V.target then true else
        match V.cost (pre++[t]) with
        | none => false
        | some b => if b+rest≤V.target then true else V.check todo f.count (pre++[t]) b)=true at specific
    cases s : V.cost [t.single] with
    | none => simp [s] at specific
    | some a =>
      simp only [s] at specific
      by_cases fits : c+a+rest≤V.target
      · have one : P [u] a := M.offer ez [t.single] a named s
        simpa only [List.append_assoc,List.singleton_append] using
          M.mono (M.append (M.append price one) tailPrice) fits
      · simp only [if_neg fits] at specific
        cases j : V.cost (pre++[t]) with
        | none => simp [j] at specific
        | some b =>
          simp only [j] at specific
          have offer := M.offer e' (pre++[t]) b H' j
          by_cases all : b+rest≤V.target
          · simpa only [List.map_append,List.map_cons,List.map_nil,List.append_assoc,
              List.singleton_append,Term.ofPair,t] using M.mono (M.append offer tailPrice) all
          · simp only [if_neg all] at specific
            simpa only [List.map_append,List.map_cons,List.map_nil,List.append_assoc,
              List.singleton_append,Term.ofPair,t] using ih e' (pre++[t]) b H' offer specific

theorem Search.covers {n : ℕ} {V : Search} {core : Fin 7 ↪ Fin n}
    {edges : Square → Fin n × Fin n} {P : List Square → ℤ → Prop} (M : V.Model core edges P)
    (S : V.singles=true) (order : List Square) (H : V.check order 7 [] 0=true) :
    P order V.target := by
  exact V.sound M S order core [] 0 (Named.empty _ _) M.empty H

end Levine.SevenProduct
