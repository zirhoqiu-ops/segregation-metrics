import Std

/-! Lean 4.19.0, core library only. Each pair stores the two normalized
group masses at one context, multiplied by a common positive denominator.
The score is gapSum / (2 * denominator), interpreted as a rational. -/
namespace Dissimilarity

abbrev Cell := Nat × Nat
def gap (a b : Nat) := (a-b) + (b-a)
def total (f : Cell → Nat) (s : List Cell) := (s.map f).sum
def gapSum := total (fun c => gap c.1 c.2)

theorem accounting (s : List Cell) :
    gapSum s + 2 * total (fun c => min c.1 c.2) s =
    total Prod.fst s + total Prod.snd s := by
  induction s with
  | nil => rfl
  | cons c s ih =>
    simp only [gapSum, total, List.map_cons, List.sum_cons] at *
    unfold gap at *
    omega

theorem bounds (s : List Cell) (m : Nat)
    (hx : total Prod.fst s = m) (hy : total Prod.snd s = m) :
    0 ≤ gapSum s ∧ gapSum s ≤ 2*m := by
  have h := accounting s
  omega

theorem zero_iff (s : List Cell) :
    gapSum s = 0 ↔ ∀ c ∈ s, c.1 = c.2 := by
  induction s with
  | nil => simp [gapSum,total]
  | cons c s ih =>
    change gap c.1 c.2 + gapSum s = 0 ↔ _
    simp only [Nat.add_eq_zero_iff, ih, List.forall_mem_cons]
    unfold gap
    constructor <;> intro h <;> exact ⟨by omega, h.2⟩

theorem overlap_zero (s : List Cell) :
    total (fun c => min c.1 c.2) s = 0 ↔ ∀ c ∈ s, c.1 = 0 ∨ c.2 = 0 := by
  induction s with
  | nil => simp [total]
  | cons c s ih =>
    change min c.1 c.2 + total _ s = 0 ↔ _
    simp only [Nat.add_eq_zero_iff, ih, List.forall_mem_cons]
    constructor <;> intro h <;> exact ⟨by omega, h.2⟩

theorem maximum_iff (s : List Cell) (m : Nat)
    (hx : total Prod.fst s = m) (hy : total Prod.snd s = m) :
    gapSum s = 2*m ↔ ∀ c ∈ s, c.1 = 0 ∨ c.2 = 0 := by
  rw [← overlap_zero]
  have h := accounting s
  omega

theorem merge_bound (a b c d : Nat) :
    gap (a+c) (b+d) ≤ gap a b + gap c d := by unfold gap; omega

-- A clique of k vertices receives equal shares (a,b) at each vertex.
-- Pooling its vertices gives tract masses (k*a,k*b).
theorem uniform_split (k a b : Nat) :
    gapSum (List.replicate k (a,b)) = gap (k*a) (k*b) := by
  simp [gapSum,total,gap,List.map_replicate,List.sum_replicate_nat,
    Nat.mul_sub,Nat.mul_add]

theorem clique_partition (blocks : List (Nat × Cell)) :
    gapSum (blocks.flatMap fun (k,c) => List.replicate k c) =
    gapSum (blocks.map fun (k,c) => (k*c.1,k*c.2)) := by
  induction blocks with
  | nil => rfl
  | cons block bs ih =>
    obtain ⟨k,a,b⟩ := block
    simp only [List.flatMap_cons,List.map_cons]
    have hadd (l r : List Cell) : gapSum (l++r) = gapSum l + gapSum r := by
      induction l with
      | nil => simp [gapSum,total]
      | cons c l hl =>
        change gap c.1 c.2 + gapSum (l++r) = (gap c.1 c.2 + gapSum l) + gapSum r
        omega
    rw [hadd, uniform_split, ih]
    rfl

-- Compute graph masses from closed neighborhoods. m is chosen divisible
-- by group size times every source neighborhood size in that group.
def mass (closed : Nat → List Nat) (group : List Nat) (m v : Nat) :=
  (group.map fun u => if (closed u).contains v then
    m / (group.length * (closed u).length) else 0).sum

def graphCells (closed : Nat → List Nat) (vertices xs ys : List Nat) (m : Nat) :=
  vertices.map fun v => (mass closed xs m v, mass closed ys m v)

def matching (u : Nat) := if u < 2 then [0,1] else [2,3]
def path (u : Nat) := match u with
  | 0 => [0,1] | 1 => [0,1,2] | 2 => [1,2,3] | _ => [2,3]

theorem cross_edge_example :
    gapSum (graphCells matching [0,1,2,3] [0,2] [1,3] 12) = 0 ∧
    gapSum (graphCells path [0,1,2,3] [0,2] [1,3] 12) = 8 := by decide

-- For closed neighborhoods, purity is equivalent to agreement of the
-- labels at both ends of every edge. near includes the reflexive diagonal.
theorem closed_purity {α : Type} (near : α → α → Prop)
    (self : ∀ v, near v v) (label : α → Bool) :
    (∀ v u w, near u v → near w v → label u = label w) ↔
    (∀ u v, near u v → label u = label v) := by
  constructor
  · intro pure u v huv
    exact pure v u v huv (self v)
  · intro agree v u w huv hwv
    exact (agree u v huv).trans (agree w v hwv).symm

theorem label_swap (s : List Cell) :
    gapSum (s.map Prod.swap) = gapSum s := by
  induction s with
  | nil => rfl
  | cons c s ih =>
    change gap c.2 c.1 + gapSum (s.map Prod.swap) = gap c.1 c.2 + gapSum s
    unfold gap
    omega

end Dissimilarity
