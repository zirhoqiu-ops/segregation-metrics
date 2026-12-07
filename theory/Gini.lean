import Dissimilarity
open Dissimilarity

/-! For a common denominator M, c.1/M and c.2/M are the group
distributions over contexts. The two scores are gapSum s/(2M) and
gapSum (pairs s s)/(2M²). Products and bounds are checked exactly. -/
namespace GraphGini
def pairs (s t : List Cell) : List Cell :=
  s.flatMap fun a => t.map fun b => (a.1*b.2, a.2*b.1)

def overlap (s : List Cell) := total (fun c => min c.1 c.2) s

theorem total_append (f : Cell → Nat) (s t : List Cell) :
    total f (s++t) = total f s + total f t := by
  induction s with
  | nil => simp [total]
  | cons c s ih =>
    change f c + total f (s++t) = (f c + total f s) + total f t
    omega

theorem row_total (a : Cell) (t : List Cell) :
    let row := t.map fun b => (a.1*b.2,a.2*b.1)
    total Prod.fst row = a.1 * total Prod.snd t ∧
    total Prod.snd row = a.2 * total Prod.fst t := by
  induction t with
  | nil => simp [total]
  | cons b t ih =>
    simp only [List.map_cons,total,List.sum_cons,Nat.mul_add] at *
    exact ⟨by omega,by omega⟩

theorem pair_totals (s t : List Cell) :
    total Prod.fst (pairs s t) = total Prod.fst s * total Prod.snd t ∧
    total Prod.snd (pairs s t) = total Prod.snd s * total Prod.fst t := by
  induction s with
  | nil => simp [pairs,total]
  | cons a s ih =>
    have h := row_total a t
    simp only [pairs,List.flatMap_cons,total_append] at *
    simp only [total,List.map_cons,List.sum_cons,Nat.add_mul] at *
    exact ⟨by omega,by omega⟩

theorem row_overlap (a : Cell) (t : List Cell) :
    min a.1 a.2 * overlap t ≤
    overlap (t.map fun b => (a.1*b.2,a.2*b.1)) := by
  induction t with
  | nil => simp [overlap,total]
  | cons b t ih =>
    have h₁ := Nat.mul_le_mul (Nat.min_le_left a.1 a.2) (Nat.min_le_right b.1 b.2)
    have h₂ := Nat.mul_le_mul (Nat.min_le_right a.1 a.2) (Nat.min_le_left b.1 b.2)
    simp only [overlap,total,List.map_cons,List.sum_cons,Nat.mul_add] at *
    omega

theorem overlap_product (s t : List Cell) :
    overlap s * overlap t ≤ overlap (pairs s t) := by
  induction s with
  | nil => simp [pairs,overlap,total]
  | cons a s ih =>
    have h := row_overlap a t
    simp only [pairs,List.flatMap_cons,overlap,total_append] at *
    simp only [total,List.map_cons,List.sum_cons,Nat.add_mul] at *
    omega

theorem gap_of_totals (s : List Cell) :
    gap (total Prod.fst s) (total Prod.snd s) ≤ gapSum s := by
  induction s with
  | nil => decide
  | cons c s ih =>
    exact Nat.le_trans (merge_bound c.1 c.2 (total Prod.fst s) (total Prod.snd s))
      (Nat.add_le_add_left ih _)

theorem lower_bound (s t : List Cell) (m : Nat)
    (hx : total Prod.fst t = m) (hy : total Prod.snd t = m) :
    gapSum s * m ≤ gapSum (pairs s t) := by
  induction s with
  | nil => simp [gapSum,total,pairs]
  | cons a s ih =>
    let row := t.map fun b => (a.1*b.2,a.2*b.1)
    have hr := gap_of_totals row
    have ⟨h₁,h₂⟩ := row_total a t
    change total Prod.fst row = _ at h₁
    change total Prod.snd row = _ at h₂
    rw [h₁,h₂,hx,hy] at hr
    have scale : gap (a.1*m) (a.2*m) = gap a.1 a.2 * m := by
      simp [gap,Nat.sub_mul,Nat.add_mul]
    rw [scale] at hr
    change (gap a.1 a.2 + gapSum s)*m ≤ gapSum (row ++ pairs s t)
    rw [Nat.add_mul]
    unfold gapSum
    rw [total_append]
    exact Nat.add_le_add hr ih

-- Equivalent to G ≤ 1 − (1−D)², since overlap(s)/m = 1−D.
theorem upper_bound (s : List Cell) (m : Nat)
    (hx : total Prod.fst s = m) (hy : total Prod.snd s = m) :
    gapSum (pairs s s) + 2*(overlap s * overlap s) ≤ 2*(m*m) := by
  have h := accounting (pairs s s)
  have ⟨h₁,h₂⟩ := pair_totals s s
  rw [h₁,h₂,hx,hy] at h
  have ho := overlap_product s s
  unfold overlap at *
  omega

def twoCliques : Nat → List Nat := fun u =>
  if u < 4 then [0,1,2,3] else [4,5,6,7]
def edgeAndIsolates : Nat → List Nat := fun u =>
  if u < 2 then [0,1] else [u]

theorem lower_sharp_example :
    let s := graphCells twoCliques [0,1,2,3,4,5,6,7] [0,1,2,4] [3,5,6,7] 16
    gapSum s = 16 ∧ gapSum (pairs s s) = 256 := by decide

theorem upper_sharp_example :
    let s := graphCells edgeAndIsolates [0,1,2,3] [0,2] [1,3] 4
    gapSum s = 4 ∧ gapSum (pairs s s) = 24 := by decide

end GraphGini
