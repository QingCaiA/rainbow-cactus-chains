import Rainbow.Results
import Mathlib.Data.Finset.Max
open Finset
namespace Rainbow.ChainRate

def DegTwo {W : Type*} (X : Finset W) (G : W → W → Prop) [DecidableRel G] : Prop :=
  (∀ T ⊆ X, T.Nonempty → ∃ v ∈ T, (T.filter (G v)).card ≤ 2) ∧
  ∃ T ⊆ X, T.Nonempty ∧ ∀ v ∈ T, 2 ≤ (T.filter (G v)).card

theorem chain_degree : DegTwo univ Graph.Chain := by
  constructor
  · intro T _ ne
    let v := T.min' ne
    refine ⟨v,T.min'_mem ne,?_⟩
    have sub : T.filter (Graph.Chain v) ⊆
        univ.filter (fun w : Fin 7 => v ≤ w ∧ Graph.Chain v w) := by
      intro w hw
      obtain ⟨a,b⟩ := mem_filter.mp hw
      exact mem_filter.mpr ⟨mem_univ _,T.min'_le w a,b⟩
    have aux : ∀ x : Fin 7,
        (univ.filter (fun w => x ≤ w ∧ Graph.Chain x w)).card ≤ 2 := by decide
    exact (card_le_card sub).trans (aux v)
  · exact ⟨univ,Subset.rfl,⟨0,mem_univ _⟩,by decide⟩

namespace Mixed
abbrev Label := Fin 7 ⊕ (ℕ × ℕ)
noncomputable def old : Fin 7 → Label := Sum.inl
noncomputable def cycle (L : ℕ → ℕ) (m i : ℕ) : Label :=
  if i = 0 ∨ i = L m then old 2 else Sum.inr (m,i)
noncomputable def vertices (L : ℕ → ℕ) : ℕ → Finset Label :=
  Nat.rec (motive := fun _ => Finset Label) (base old)
    (fun m X => X ∪ (range (L m)).image (cycle L m))
noncomputable def arcs (L : ℕ → ℕ) : ℕ → Finset (Label × Label) :=
  Nat.rec (motive := fun _ => Finset (Label × Label)) (edges old)
    (fun m E => E ∪ ringEdges (L m) (cycle L m))

private lemma vertices_next (L : ℕ → ℕ) (m : ℕ) :
    vertices L (m+1) = vertices L m ∪ (range (L m)).image (cycle L m) := rfl

private lemma arcs_next (L : ℕ → ℕ) (m : ℕ) :
    arcs L (m+1) = arcs L m ∪ ringEdges (L m) (cycle L m) := rfl

def graph (L : ℕ → ℕ) (m : ℕ) (x y : Label) : Prop :=
  (x,y) ∈ arcs L m ∨ (y,x) ∈ arcs L m

lemma index {i t m : ℕ} {L : ℕ → ℕ} (p : Sum.inr (i,t) ∈ vertices L m) : i < m := by
  induction m with
  | zero => simp [vertices,base,old] at p
  | succ m ih =>
    rw [vertices_next] at p
    rcases mem_union.mp p with a|a
    · exact Nat.lt_succ_of_lt (ih a)
    obtain ⟨j,_,e⟩ := mem_image.mp a
    unfold cycle old at e
    split at e
    · contradiction
    simp at e
    omega

lemma build (L : ℕ → ℕ) (m : ℕ) (hL : ∀ i < m, 3 ≤ L i) :
    Petals old (vertices L m) (arcs L m) ∧ 7+2*m ≤ (vertices L m).card := by
  induction m with
  | zero =>
    rw [show vertices L 0 = base old from rfl,show arcs L 0 = edges old from rfl]
    refine ⟨.start,?_⟩
    rw [base,card_image_of_injective _ (show Function.Injective old from Sum.inl_injective),
      card_univ,Fintype.card_fin]
  | succ m ih =>
    obtain ⟨p,s⟩ := ih (fun i hi => hL i (by omega))
    have hl := hL m (by omega)
    have inj : Set.InjOn (cycle L m) ↑(range (L m)) := by
      intro i hi j hj e
      simp only [mem_coe,mem_range] at hi hj
      unfold cycle old at e
      by_cases a : i = 0
      · by_cases b : j = 0
        · exact a.trans b.symm
        simp [a,b,hj.ne] at e
      · by_cases b : j = 0
        · simp [a,b,hi.ne] at e
        simpa [a,b,hi.ne,hj.ne] using e
    have root : cycle L m 0 = old 2 := by simp [cycle]
    have cl : cycle L m (L m) = cycle L m 0 := by simp [cycle]
    have fresh : ∀ i < L m, i ≠ 0 → cycle L m i ∉ vertices L m := by
      intro i hi ni
      simp only [cycle,ni,hi.ne,or_self,if_false]
      exact fun e => (lt_irrefl m) (index e)
    have mem : cycle L m 0 ∈ vertices L m := by
      rw [root]
      exact p.general.mono.1 (base_mem old 2)
    rw [vertices_next,arcs_next]
    exact ⟨p.add hl _ cl inj root fresh,by have := petal_card hl inj mem fresh; omega⟩

/-- Explicit witnesses with an arbitrary finite list of additional lengths. -/
theorem mixed_order (L : ℕ → ℕ) (m : ℕ) (hL : ∀ i < m, 3 ≤ L i) :
    7+2*m ≤ (vertices L m).card ∧ Order (vertices L m) (graph L m) := by
  obtain ⟨p,size⟩ := build L m hL
  have inj : Function.Injective old := Sum.inl_injective
  have ends := (p.general.info (base_info inj).1 (base_info inj).2.1).2
  refine ⟨size,family_order ⟨old,_,_,_,inj,p,.start,?_⟩⟩
  intro x y
  constructor
  · intro e
    rcases e with xy|yx
    · exact ⟨(ends _ xy).1,(ends _ xy).2,Or.inl xy⟩
    · exact ⟨(ends _ yx).2,(ends _ yx).1,Or.inr yx⟩
  exact fun e => e.2.2
end Mixed
end Rainbow.ChainRate
