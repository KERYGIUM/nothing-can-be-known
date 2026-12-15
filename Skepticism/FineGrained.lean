/-
Copyright (c) 2026. Released under the MIT license.
-/
import Skepticism.Paraconsistent

/-!
# A finer-grained model: claims that are more than sets of situations

In the main model a claim is the set of situations in which the claim is true, so every necessary
truth is the same claim, and two necessary truths cannot differ in how certain they are. This file
drops that identification. Claims become *sentences*. Besides the genuinely possible situations
there are *epistemic situations*: the situations the person cannot rule out from the inside. Some
epistemic situations may be impossible, for example a situation in which an unnoticed slip in the
person's reasoning makes a false arithmetic claim look true. Certainty quantifies over epistemic
situations, so a necessary truth need not be certain.

Two named assumptions mark exactly what each route of the main model needs.

* `NoImpossibleOptions`: every epistemic situation with the same inner state as a possible
  situation is itself possible. Under this assumption every necessary sentence is certain
  (`necessary_certain_of_noImpossibleOptions`), and the self-refutation of "nothing can be known
  for certain" holds (`fine_selfRefutation`). Without this assumption the self-refutation fails: a
  person can believe "nothing can be known for certain" truly, while 2 + 2 = 4 is certain for that
  person (`fine_selfRefutation_fails`).
* `BeliefMeaningEverywhere`: at every epistemic situation, impossible ones included, the sentence
  "I have a belief" holds exactly when the inner state there believes some sentence. Under this
  assumption the cogito holds (`fine_cogito`) and makes "nothing can be known for certain" false
  (`fine_cogito_refutes`), with no use of `NoImpossibleOptions`. Without this assumption the cogito
  fails (`fine_cogito_fails`).

The main model's hallucination reading is the special case in which sentences are claims and every
epistemic situation is possible (`ofFrame_noImpossibleOptions`, `ofFrame_certain_iff`).
-/

namespace Skepticism.Fine

universe u

/-- English: “A fine-grained frame consists of the possible situations, the epistemic situations
(the situations the person cannot rule out, some of which may be impossible), the sentences, the
epistemic situation that each possible situation is, the person's inner state at each epistemic
situation, which sentences hold at each epistemic situation, and what each inner state
believes.” -/
structure FFrame where
  /-- The genuinely possible situations. -/
  Sit  : Type u
  /-- The epistemic situations. -/
  Epi  : Type u
  /-- The inner states. -/
  Mind : Type u
  /-- The sentences. -/
  Sent : Type u
  /-- The epistemic situation that each possible situation is. -/
  poss : Sit → Epi
  /-- The person's inner state at each epistemic situation. -/
  mind : Epi → Mind
  /-- Which sentences hold at each epistemic situation. -/
  holds : Epi → Sent → Prop
  /-- What each inner state believes. -/
  bel  : Mind → Sent → Prop

variable {F : FFrame.{u}}

/-- English: “A sentence is true at a possible situation if the sentence holds at that
situation.” -/
def TrueAt (s : F.Sent) (w : F.Sit) : Prop := F.holds (F.poss w) s

/-- English: “At a possible situation, the person believes a sentence if the person's inner state
there includes believing the sentence.” -/
def BelievesAt (s : F.Sent) (w : F.Sit) : Prop := F.bel (F.mind (F.poss w)) s

/-- English: “A sentence is necessary if the sentence is true at every possible situation.” -/
def NecessaryS (s : F.Sent) : Prop := ∀ w, TrueAt s w

/-- English: “At a possible situation, a sentence is certain for the person if the sentence holds
at every epistemic situation with the same inner state.” -/
def CertainAt (s : F.Sent) (w : F.Sit) : Prop :=
  ∀ e, F.mind e = F.mind (F.poss w) → F.holds e s

/-- English: “At a possible situation, the person knows a sentence for certain if the sentence is
true there, the person believes the sentence, and the sentence is certain for the person.” -/
def KnowsAt (s : F.Sent) (w : F.Sit) : Prop := TrueAt s w ∧ BelievesAt s w ∧ CertainAt s w

/-- English: “A sentence means "nothing can be known for certain" if, at every possible situation,
the sentence is true exactly when no sentence is known for certain at any possible situation.” -/
def MeansNothingKnowable (n : F.Sent) : Prop :=
  ∀ w, TrueAt n w ↔ ∀ (u : F.Sit) (s : F.Sent), ¬ KnowsAt s u

/-- English: “A sentence means "I have a belief" at the possible situations if, at every possible
situation, the sentence is true exactly when the person believes some sentence there.” -/
def MeansHasBelief (h : F.Sent) : Prop := ∀ w, TrueAt h w ↔ ∃ s, BelievesAt s w

/-- **Named assumption.** English: “No impossible option remains if every epistemic situation with
the same inner state as a possible situation is itself a possible situation.” -/
def NoImpossibleOptions (F : FFrame.{u}) : Prop :=
  ∀ (w : F.Sit) (e : F.Epi), F.mind e = F.mind (F.poss w) → ∃ v, F.poss v = e

/-- **Named assumption.** English: “The meaning of "I have a belief" holds everywhere if, at every
epistemic situation, impossible ones included, the sentence holds exactly when the inner state
there believes some sentence.” -/
def BeliefMeaningEverywhere (h : F.Sent) : Prop :=
  ∀ e, F.holds e h ↔ ∃ s, F.bel (F.mind e) s

/-! ## The self-refutation route needs `NoImpossibleOptions` -/

/-- If no impossible option remains, every necessary sentence is certain. -/
theorem necessary_certain_of_noImpossibleOptions (hno : NoImpossibleOptions F) {s : F.Sent}
    (hs : NecessaryS s) (w : F.Sit) : CertainAt s w := by
  intro e he
  obtain ⟨v, hv⟩ := hno w e he
  subst hv
  exact hs v

/-- A sentence that means "nothing can be known for certain" and is true at one possible situation
is true at every possible situation. -/
theorem nothingKnowable_necessary {n : F.Sent} (hn : MeansNothingKnowable n) {w : F.Sit}
    (ht : TrueAt n w) : NecessaryS n :=
  fun v => (hn v).mpr ((hn w).mp ht)

/-- **The self-refutation, recovered.** If no impossible option remains, whoever believes a
sentence that means "nothing can be known for certain" believes something false. -/
theorem fine_selfRefutation (hno : NoImpossibleOptions F) {n : F.Sent}
    (hn : MeansNothingKnowable n) {w : F.Sit} (hb : BelievesAt n w) : ¬ TrueAt n w := by
  intro ht
  have hk : KnowsAt n w :=
    ⟨ht, hb, necessary_certain_of_noImpossibleOptions hno (nothingKnowable_necessary hn ht) w⟩
  exact (hn w).mp ht w n hk

/-! ## The cogito route needs `BeliefMeaningEverywhere`, and nothing else -/

/-- **The cogito, fine-grained.** If the meaning of "I have a belief" holds everywhere, whoever
believes "I have a belief" knows it for certain. -/
theorem fine_cogito {h : F.Sent} (hm : BeliefMeaningEverywhere h) {w : F.Sit}
    (hb : BelievesAt h w) : KnowsAt h w := by
  refine ⟨(hm (F.poss w)).mpr ⟨h, hb⟩, hb, ?_⟩
  intro e he
  exact (hm e).mpr ⟨h, by rw [he]; exact hb⟩

/-- **The cogito refutes "nothing can be known for certain", fine-grained.** If the meaning of "I
have a belief" holds everywhere, and the person believes "I have a belief", then a sentence that
means "nothing can be known for certain" is false at every possible situation. No use is made of
`NoImpossibleOptions`. -/
theorem fine_cogito_refutes {h n : F.Sent} (hm : BeliefMeaningEverywhere h)
    (hn : MeansNothingKnowable n) {w : F.Sit} (hb : BelievesAt h w) : ∀ v, ¬ TrueAt n v :=
  fun v hv => (hn v).mp hv w h (fine_cogito hm hb)

/-! ## Counterexamples -/

/-- Two sentences: "2 + 2 = 4" and "nothing can be known for certain". -/
inductive ESent
  | two | nk

/-- One possible situation and one impossible epistemic situation with the same inner state. The
sentence "2 + 2 = 4" holds at both; the sentence "nothing can be known for certain" holds only at
the possible one. The person believes only "nothing can be known for certain". -/
def escapeFrame : FFrame.{0} where
  Sit := Unit
  Epi := Bool
  Mind := Unit
  Sent := ESent
  poss := fun _ => true
  mind := fun _ => ()
  holds := fun e s => match s with
    | .two => True
    | .nk => e = true
  bel := fun _ s => s = ESent.nk

theorem escape_nothing_known (u : escapeFrame.Sit) (s : escapeFrame.Sent) :
    ¬ KnowsAt (F := escapeFrame) s u := by
  intro hk
  cases s with
  | two => exact ESent.noConfusion (hk.2.1 : ESent.two = ESent.nk)
  | nk => exact Bool.noConfusion (hk.2.2 false rfl : false = true)

/-- **Without `NoImpossibleOptions`, the self-refutation fails.** In `escapeFrame`, "nothing can be
known for certain" means what it says, is necessary, is believed and is true; "2 + 2 = 4" is
necessary and certain; and an impossible option remains. -/
theorem fine_selfRefutation_fails :
    MeansNothingKnowable (F := escapeFrame) ESent.nk ∧
      NecessaryS (F := escapeFrame) ESent.nk ∧ NecessaryS (F := escapeFrame) ESent.two ∧
      CertainAt (F := escapeFrame) ESent.two () ∧
      BelievesAt (F := escapeFrame) ESent.nk () ∧ TrueAt (F := escapeFrame) ESent.nk () ∧
      ¬ NoImpossibleOptions escapeFrame := by
  refine ⟨fun _ => ⟨fun _ => escape_nothing_known, fun _ => rfl⟩, fun _ => rfl,
    fun _ => trivial, fun _ _ => trivial, rfl, rfl, ?_⟩
  intro h
  obtain ⟨v, hv⟩ := h () false rfl
  exact Bool.noConfusion (hv : true = false)

/-- Two sentences: "I have a belief" and "nothing can be known for certain". -/
inductive CSent
  | hb | nk

/-- One possible situation and one impossible epistemic situation with the same inner state. Both
sentences hold only at the possible one. The person believes both sentences. -/
def cogitoFailFrame : FFrame.{0} where
  Sit := Unit
  Epi := Bool
  Mind := Unit
  Sent := CSent
  poss := fun _ => true
  mind := fun _ => ()
  holds := fun e _ => e = true
  bel := fun _ _ => True

theorem cogitoFail_nothing_known (u : cogitoFailFrame.Sit) (s : cogitoFailFrame.Sent) :
    ¬ KnowsAt (F := cogitoFailFrame) s u :=
  fun hk => Bool.noConfusion (hk.2.2 false rfl : false = true)

/-- **Without `BeliefMeaningEverywhere`, the cogito fails.** In `cogitoFailFrame`, "I have a belief"
means what it says at the possible situation, but not at the impossible one. The person believes
"I have a belief" without knowing it for certain, and believes "nothing can be known for certain"
truly. -/
theorem fine_cogito_fails :
    MeansHasBelief (F := cogitoFailFrame) CSent.hb ∧
      ¬ BeliefMeaningEverywhere (F := cogitoFailFrame) CSent.hb ∧
      BelievesAt (F := cogitoFailFrame) CSent.hb () ∧
      ¬ KnowsAt (F := cogitoFailFrame) CSent.hb () ∧
      MeansNothingKnowable (F := cogitoFailFrame) CSent.nk ∧
      BelievesAt (F := cogitoFailFrame) CSent.nk () ∧ TrueAt (F := cogitoFailFrame) CSent.nk () := by
  refine ⟨fun _ => ⟨fun _ => ⟨CSent.hb, trivial⟩, fun _ => rfl⟩, ?_, trivial,
    cogitoFail_nothing_known () CSent.hb,
    fun _ => ⟨fun _ => cogitoFail_nothing_known, fun _ => rfl⟩, trivial, rfl⟩
  intro h
  exact Bool.noConfusion ((h false).mpr ⟨CSent.hb, trivial⟩ : false = true)

/-! ## Non-vacuity -/

/-- One situation, which is the only epistemic situation. "2 + 2 = 4" holds; "nothing can be known
for certain" does not. The person believes both sentences. -/
def selfRefFrame : FFrame.{0} where
  Sit := Unit
  Epi := Unit
  Mind := Unit
  Sent := ESent
  poss := fun _ => ()
  mind := fun _ => ()
  holds := fun _ s => match s with
    | .two => True
    | .nk => False
  bel := fun _ _ => True

/-- The hypotheses of `fine_selfRefutation` hold together. -/
theorem fine_selfRefutation_hypotheses_consistent :
    NoImpossibleOptions selfRefFrame ∧ MeansNothingKnowable (F := selfRefFrame) ESent.nk ∧
      BelievesAt (F := selfRefFrame) ESent.nk () := by
  refine ⟨fun _ e _ => ⟨(), by cases e; rfl⟩, fun _ => ⟨False.elim, fun h => ?_⟩, trivial⟩
  exact (h () ESent.two ⟨trivial, trivial, fun _ _ => trivial⟩).elim

/-- One situation, which is the only epistemic situation. "I have a belief" holds; "nothing can be
known for certain" does not. The person believes both sentences. -/
def cogitoFrame : FFrame.{0} where
  Sit := Unit
  Epi := Unit
  Mind := Unit
  Sent := CSent
  poss := fun _ => ()
  mind := fun _ => ()
  holds := fun _ s => match s with
    | .hb => True
    | .nk => False
  bel := fun _ _ => True

/-- The hypotheses of `fine_cogito_refutes` hold together. -/
theorem fine_cogito_hypotheses_consistent :
    BeliefMeaningEverywhere (F := cogitoFrame) CSent.hb ∧
      MeansNothingKnowable (F := cogitoFrame) CSent.nk ∧
      BelievesAt (F := cogitoFrame) CSent.hb () := by
  refine ⟨fun _ => ⟨fun _ => ⟨CSent.hb, trivial⟩, fun _ => trivial⟩,
    fun _ => ⟨False.elim, fun h => ?_⟩, trivial⟩
  exact (h () CSent.hb ⟨trivial, trivial, fun _ _ => trivial⟩).elim

/-! ## The main model as a special case -/

/-- The main model as a fine-grained frame: sentences are claims, and every epistemic situation is
a possible situation. -/
def ofFrame (F0 : Skepticism.Frame.{u, u}) : FFrame.{u} where
  Sit := F0.Sit
  Epi := F0.Sit
  Mind := F0.Mind
  Sent := Skepticism.Claim F0
  poss := id
  mind := F0.mind
  holds := fun e φ => φ e
  bel := F0.bel

/-- In the main model no impossible option remains. -/
theorem ofFrame_noImpossibleOptions (F0 : Skepticism.Frame.{u, u}) :
    NoImpossibleOptions (ofFrame F0) :=
  fun _ e _ => ⟨e, rfl⟩

/-- In the main model, fine-grained certainty is the hallucination reading of certainty. -/
theorem ofFrame_certain_iff (F0 : Skepticism.Frame.{u, u}) (φ : Skepticism.Claim F0)
    (w : F0.Sit) : CertainAt (F := ofFrame F0) φ w ↔ Skepticism.internalCert φ w :=
  Iff.rfl

end Skepticism.Fine
