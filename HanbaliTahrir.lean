import HanbaliFormalKernel
import Usul.Reconcile

/-! Source-reviewed descriptive attribution. This does not select a fatwa or
claim the late school has one universal deterministic precedence algorithm. -/
namespace Hanbali.Tahrir

structure Attribution where
  positionId : Nat
  holderId : Nat
  grade : Usul.Reconcile.Grade
  source : Hanbali.SourceRef
  status : Hanbali.EvidenceStatus

def allAttested : List Attribution → Bool
  | [] => true
  | a :: as =>
    Hanbali.candidateAttested (⟨(), a.source, a.status⟩ : Hanbali.Candidate Unit) &&
      allAttested as

/-- A source pass must reconcile repeated attributions by the same holder for the
same position before counting them. This prevents counting scans or copies as votes. -/
def containsKey (a : Attribution) : List Attribution → Bool
  | [] => false
  | b :: bs =>
    decide (a.positionId = b.positionId ∧ a.holderId = b.holderId) ||
      containsKey a bs

def uniqueKeys : List Attribution → Bool
  | [] => true
  | a :: as => !containsKey a as && uniqueKeys as

/-- Invoke the existing descriptive annotation convention only on reviewed data.
'Favourites' are not a judgment about the strength of legal proofs. -/
def labelsFavourite (coverage : Hanbali.Coverage)
    (rows : List Attribution) : Option Nat :=
  match coverage with
  | .incomplete => none
  | .certified =>
      if allAttested rows && uniqueKeys rows then
        Usul.Reconcile.prevail (rows.map fun a => (a.positionId, a.grade))
      else none

theorem incomplete_withheld (rows : List Attribution) :
    labelsFavourite .incomplete rows = none := rfl

theorem duplicate_holder_position_withheld (a b : Attribution) (as : List Attribution)
    (hp : a.positionId = b.positionId) (hh : a.holderId = b.holderId) :
    labelsFavourite .certified (a :: b :: as) = none := by
  simp [labelsFavourite, uniqueKeys, containsKey, hp, hh]

theorem contested_head_withheld (a : Attribution) (as : List Attribution)
    (h : a.status = .contested) :
    labelsFavourite .certified (a :: as) = none := by
  simp [labelsFavourite, allAttested, Hanbali.candidateAttested, h]

theorem reviewed_as_upstream (rows : List Attribution)
    (ha : allAttested rows = true) (hu : uniqueKeys rows = true) :
    labelsFavourite .certified rows =
      Usul.Reconcile.prevail (rows.map fun a => (a.positionId, a.grade)) := by
  simp [labelsFavourite, ha, hu]

#print axioms incomplete_withheld
#print axioms duplicate_holder_position_withheld
#print axioms reviewed_as_upstream


-- Synthetic annotation fixtures, no claim of historical attribution.
private def sampleRef : Hanbali.SourceRef :=
  ⟨1, List.replicate 32 0, 100, 8, 12, List.replicate 32 0⟩
private def a : Attribution := ⟨1, 1, .nass, sampleRef, .attested⟩
private def b : Attribution := ⟨2, 2, .tashih, sampleRef, .attested⟩
#guard labelsFavourite .certified [a, b] == some 2
#guard labelsFavourite .certified [b, a] == some 2
example : labelsFavourite .certified [a, a, b] = none := by decide
#guard labelsFavourite .certified [a, { b with grade := .nass }] == none
example : labelsFavourite .certified
    [a, { b with source := { sampleRef with passageEnd := 101 } }] = none := by decide
example : labelsFavourite .certified [a, { b with status := .contested }] = none := by decide

end Hanbali.Tahrir
