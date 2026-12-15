# "Nothing can be known for certain": a machine-checked analysis

## The results

**1. The retreat leads to the cogito.** Suppose someone says "Nothing can be known for certain,
and that is my belief." Saying "that is my belief" sincerely means believing the report "I believe
this", and one inference takes the speaker from "I believe this" to "I have a belief" (`retreat_gives_cogito`,
`retreat_conditional_necessary`). Whoever believes that they have a belief knows that claim for
certain, because believing "I have a belief" makes the claim true (`hasBelief_infallible`,
`cogito_infallible`, `cogito_internal`). So "nothing can be known for certain" is false of that
person (`retreat_refutes_infallible`, `cogito_refutes_infallible`, `cogito_refutes_internal`). On
the hallucination reading the same holds for the softer ways of speaking, such as "it only appears
so to me", "I'm unsure" and "for all I can tell, it might be": whatever such a hedge is about, the
hedge is a claim about the speaker's own mind, and a hedge held truly is known for certain
(`hedges_internal_for_every_claim`, `true_belief_about_self_refutes`). The core of this route is
old: Augustine and Descartes argued that a thinker cannot be wrong that they think. What this
project adds is the bookkeeping, which traces each kind of retreat to a claim of this kind.

**2. The sentence refutes itself for anyone whose standard of certainty counts what cannot
possibly be false as certain.** On such a standard, either the sentence is false, or the person
whose knowledge the sentence is about could never believe the sentence
(`cannotKnow_false_or_unbelievable`). If that person could believe the sentence in even one
situation, the sentence is false in every situation (`cannotKnow_false_if_believable`). Two common
readings of "certain" count what cannot possibly be false as certain because of what the readings
mean: the reading "no hallucination could make it false" (`internalCert_countsNecessary`) and the
reading "I could not believe it and be wrong" (`infallibleCert_countsNecessary`).

**3. Which result applies depends on the person's reason for doubting.**

- If the reason is "I could be hallucinating", the reason supports only the narrower claim
  "nothing about the outside world can be known for certain" (`restricted_thesis_true_internal`).
  A hallucination never makes a necessary truth false, never makes a true claim about one's own
  mind false, and never reaches the sentence "nothing can be known for certain" itself
  (`not_touched_of_necessary`, `not_touched_of_internal`, `cannotKnow_not_touched_of_true`).
- A person who holds the full sentence anyway needs a different reason, such as "my own reasoning
  might be faulty". On that reason, a truth that cannot possibly be false need not be certain, so
  result 2 may not apply. The main model cannot fully represent that reason, because the main
  model identifies a claim with the situations in which the claim is true, so two necessary truths
  cannot differ in how certain they are. The only version of that reason the main model contains is
  the extreme standard on which nothing at all is certain (`hyperbolic_escape`). Result 1 does not
  depend on the premise of result 2.
- A finer-grained model represents that reason directly. In the finer-grained model a claim is a
  sentence, and the person may be unable to rule out situations that are in fact impossible, such
  as a situation in which an unnoticed slip makes a false arithmetic claim look true. Result 2
  holds there when no impossible option remains (`fine_selfRefutation`), and can fail otherwise,
  even for a person to whom 2 + 2 = 4 is certain (`fine_selfRefutation_fails`). Result 1 holds there
  whenever the meaning of "I have a belief" holds in every situation the person cannot rule out,
  impossible ones included (`fine_cogito`, `fine_cogito_refutes`), and can fail if that meaning
  fails in such a situation (`fine_cogito_fails`). Both conditions are stated as named assumptions,
  `NoImpossibleOptions` and `BeliefMeaningEverywhere`. The main model is the special case in which
  no impossible option remains (`ofFrame_noImpossibleOptions`).
- Result 1 has its own limit. On the hallucination reading, the cogito needs situations that look
  the same from the inside to agree on what the person believes (`cogito_relational`). If a person
  cannot always tell from the inside what they believe, for example cannot tell believing from
  merely entertaining an idea, the cogito can fail on that reading
  (`cogito_needs_beliefPreserving`). On the reading "I could not believe it and be wrong", the
  cogito needs no such condition (`cogito_infallible`).

**4. The proofs are short.** As with any self-refutation argument, the logic does little of the
work, and the premises do most of it. The premises are listed next, so that each premise can be
accepted or rejected on its own.

## What the proofs rest on

The cogito route (result 1) rests on three premises:

1. Knowing something for certain means believing something true that is certain for you
   (`Knows`).
2. A claim that cannot be believed falsely counts as certain (`infallibleCert`), or, on the
   hallucination reading, a true fact about one's own mind is certain (`internal_certain`).
3. For the retreat version, the person draws the inference from "I believe this" to "I have a
   belief" (`retreat_gives_cogito`).

The cogito theorems use no axioms at all, not even the law of excluded middle
([`docs/axiom-audit.txt`](docs/axiom-audit.txt)).

The self-refutation route (result 2) rests on four premises:

1. Classical logic, in which a claim and its denial cannot both be true and one of the two is
   true.
2. Knowing something for certain means believing something true that is certain for you
   (`Knows`).
3. Anything that cannot possibly be false, such as 2 + 2 = 4, counts as certain
   (`CountsNecessaryCertain`).
4. The person could believe the sentence.

The theorem `cannotKnow_false_if_believable` uses no axioms. The either/or form
`cannotKnow_false_or_unbelievable` uses only Lean's three standard axioms, because its proof uses
the law of excluded middle.

If someone adds a further requirement to "knowing for certain", such as having good reasons,
result 2 still holds, provided that truths which cannot possibly be false meet that requirement
(`knows_and`, `countsNecessaryCertain_and`). On a standard on which nothing is certain, not even
2 + 2 = 4, the sentence is true of everyone in every situation (`hyperbolic_thesis_true`). On that
standard the sentence excludes no situation, as truths of logic also exclude none
(`hyperbolic_rules_out_nothing`), and the standard gives the same verdict, "knows nothing", to a
person who believes only what cannot possibly be false and to a person who believes an
impossibility (`hyperbolic_ignores_error`). Whether these consequences count against such a
standard is left to the reader.

> **Scope.** The results concern the sentence "nothing can be known for certain" as stated.
> "Knowing something for certain" is taken to mean believing something true that is certain for
> you, the meaning the sentence's own words carry. The results do not assume that knowledge in
> general requires certainty. Most accounts of knowledge, such as justified true belief and its
> refinements, do not require certainty. For someone who holds such an account, "nothing can be
> known for certain" does not imply "nothing can be known"
> (`restricted_compatible_with_fallible_knowledge`). If someone adds a further requirement to
> "knowing for certain", such as having good reasons, the results still hold, provided 2 + 2 = 4
> meets that requirement (`countsNecessaryCertain_and`).

## How the results are organised

The results follow from one rule and a ladder of building blocks. The rule is that a claim is
false whenever believed if believing the claim supplies exactly what the claim denies
(`selfFalsifying_of_denies`). For example, believing any claim supplies a belief, and the sentence
"I believe nothing" denies having a belief, so the sentence "I believe nothing" is false whenever
believed (`noBeliefs_selfFalsifying`).

[`docs/building-blocks.md`](docs/building-blocks.md) sets out the results as a ladder. The bottom
rung needs no conditions, and each higher rung adds one condition and proves more. The same page
gives a test of three questions, which decides most new sentences of this kind:

1. Does the sentence imply "I believe nothing"? If so, the sentence is false whenever believed
   (`selfFalsifying_of_implies_noBeliefs`).
2. Does the sentence have the same truth value in every situation, and does the sentence imply
   "nothing can be known for certain"? If both hold, the sentence is false whenever believed
   (`selfFalsifying_of_implies_cannotKnow`).
3. Is the sentence a "for all I can tell, … might be true" version of a sentence about one's own
   mind, or of an all-or-nothing sentence? If so, the sentence is true exactly when the version
   without "might" is true, so the answer for the version without "might" carries over
   (`mightBe_iff_of_internal`, `mightBe_iff_of_allOrNothing`).

The headline result is also an instance of a general theorem about every thesis at once. A thesis
that rules out its own being known with certainty, and that is certain whenever it is true, is
false wherever it is believed (`master`). "Nothing can be known for certain" is such a thesis on
every standard of certainty that counts necessary truths as certain (`cannotKnow_selfIncluding`,
`cannotKnow_selfCertifying`).

A plain-language summary of every result is in [`docs/summary.md`](docs/summary.md).
[`docs/translation-table.md`](docs/translation-table.md) puts every definition next to its English
sentence, and every main theorem next to its English statement. The literature and sources are in
[`docs/research.md`](docs/research.md).

## What survives, and at what price

Three positions survive. The first surviving position is the restricted claim "nothing about the
outside world can be known for certain", which is true by its holder's own definitions and can be
held consistently (`restricted_thesis_true_internal`, `restricted_position_consistent`). The
restricted claim concedes that logic and one's own mind can be known for certain: the
hallucination premise never reaches a necessary truth (`not_touched_of_necessary`), and a true
belief about one's own mind is known for certain (`internal_true_believed_known`). The second
surviving position is Pyrrhonian suspension of judgement, which is consistent both with beliefs
only about how things appear and with no beliefs at all (`urbane_pyrrhonian`,
`rustic_pyrrhonian`). The price of Pyrrhonism is that a Pyrrhonist may believe nothing that the
Pyrrhonist's own inner state leaves open (`pyrrhonist_no_open_belief`). The third surviving
position is the hyperbolic standard, on which nothing is certain, not even 2 + 2 = 4. On the
hyperbolic standard the sentence can be believed truly (`hyperbolic_escape`); the consequences of
that standard are listed above.

These three positions are not refuted here. The project proves the price of each one. A person
whose reason for doubting is that their own reasoning might be faulty is treated in the
finer-grained model: the self-refutation can fail for that person (`fine_selfRefutation_fails`),
and the cogito route still applies under a named assumption (`fine_cogito_refutes`).

## The position examined

The position examined is that of a person who believes, without claiming to know it, that nothing
can be known for certain, where knowing something means being 100% certain of something true.
The person grants that we could be hallucinating, keeps believing claims about the world, and says
that the situation is the same for everyone. Section 1 of [`docs/research.md`](docs/research.md)
identifies this position as mitigated Academic skepticism (Metrodorus, Philo of Larissa), combined
with Peter Unger's premise that knowledge requires certainty and with the Cartesian possibility of
hallucination as its ground.

## Headlines in plain English

Two labels are used below. **N** is the claim "Nothing can be known for certain." **M** is the
claim "I believe N": the retreat "it's just my belief". "Knowing for certain" means what people
who hold N mean by it: believing something true with no possibility of being wrong. The
theorem behind each headline is named in brackets. Headlines 1 to 4 and 7 assume a standard of
certainty that counts what cannot possibly be false as certain (result 2 above).

### N and the retreat to belief

1. **Whoever believes N believes something false.** N says that in *no possible* situation is
   anything known for certain, so it does not change from one situation to another
   [`cannotKnow_necessary_of_true`]. If it were true, it would be true no matter what, so its
   holder could not be wrong about it. Then whoever believes it would know it for certain, which
   is exactly what N says cannot happen [`believing_cannotKnow_false`].
2. **N can be true of a person only if that person could not possibly believe it.** If believing
   N is possible for the person in even one situation, N is false in every situation, including
   those in which they do not believe it [`cannotKnow_false_if_believable`,
   `cannotKnow_true_only_if_unbelievable`]. So either N is false, or the person could never
   believe N [`cannotKnow_false_or_unbelievable`].
3. **"N, and that's just my belief" can never be true.** Calling N a belief instead of knowledge
   changes nothing: the trouble is not a claim to know, but that a true belief in N would
   automatically be certain knowledge. This holds whether "certain" means "no hallucination could
   make it false", "I could not be wrong about it" or "100% probability"
   [`retreat_sentence_inconsistent`, `believing_cannotKnow_false_internal`,
   `believing_cannotKnow_false_infallible`, `believing_cannotKnow_false_prob`].
4. **Nobody can know N for certain** [`not_knows_cannotKnow`].
5. **Said sincerely, M is itself something known for certain**, when "certain" means "no
   hallucination could make it false". Hallucination opens a gap between the mind and the world,
   and M is about the mind. So whoever believes N, and believes M, knows M for certain, and N is
   false [`retreat_known`, `retreat_refutes`, `knowsNothing_of_cannotKnow`].
6. **Retreating a second time collapses.** On the same reading, "I believe that I believe it, but
   I'm not certain that I believe it" implies "I don't believe it" [`second_retreat_collapses`].
7. **Someone whose confidence follows the rules of probability cannot be "85% sure" of N.**
   Because N is all-or-nothing, that confidence must be 100% or 0% [`thesis_credence_extreme`].

### Softer ways of speaking

The hedges are: "I believe X", "I am unsure whether X", "It appears to me that X", "For all I can
tell, X might be true", and "Given my evidence, X is doubtful". "I doubt X" is covered when it
means "I am unsure whether X" or "given my evidence, X is doubtful"; read as "X is objectively
unlikely", it is a claim about the world, not a hedge [`Suspends`, `DoubtfulGivenEvidence`].

8. **Whatever X is about, every hedge on X is a claim about the speaker's own mind.** X may be
   about tigers, determinism or anything else: the theorem assumes nothing about X
   [`hedges_internal_for_every_claim`].
9. **Held and true, every hedge is known for certain** (when "certain" means "no hallucination
   could make it false") [`unsure_known`, `appears_known`, `mightBe_known`, `doubtful_known`,
   `retreat_known`].
10. **The certainty comes from the hedge, not from X.** In the tigers example, the person could be
    hallucinating about whether tigers are orange; yet he knows for certain that it appears to him
    that they are, that he is unsure whether they are, that for all he can tell they might be,
    and that given his evidence it is doubtful [`tiger_contrast`].
11. **A hedge is a problem only for N.** "It appears to me that tigers are orange" is harmless on
    its own. But held truly, it is something known for certain, so N is false
    [`true_belief_about_self_refutes`, `appears_refutes`, `unsure_refutes`, `mightBe_refutes`,
    `doubtful_refutes`]. No retreat to a softer way of speaking gets below certainty.

### What it takes for N to be true of someone

12. **"I know nothing for certain" is true of a person exactly when every single thing they
    believe is something they could be hallucinating about** [`knowsNothing_iff_all_touched`]. For
    N, the same must hold in every situation counted as possible [`cannotKnow_iff_all_touched`].
13. **So such a person holds no true belief about their own mind, no true hedge, and no logical
    truth** [`knowsNothing_no_true_inner_belief`, `knowsNothing_no_necessary_belief`]. Not even "I
    have a belief" [`cogito_refutes_internal`]. They can still believe things about the world: a
    person who believes "there is a chair here" and nothing else is such a person
    [`worldOnly_knowsNothing`].

### "I could be hallucinating"

14. **"I could be hallucinating" can only make claims about the outside world uncertain.** It never
    reaches logic or arithmetic, claims about one's own mind, or N itself
    [`not_touched_of_necessary`, `not_touched_of_internal`, `cannotKnow_not_touched_of_true`].
15. **The narrower claim "nothing about the outside world can be known for certain" survives.** It
    is true by its holder's own definitions, it does not apply to itself, and it allows beliefs
    about the world, only not certain knowledge of them [`restricted_thesis_true_internal`,
    `restricted_thesis_known`, `restricted_position_consistent`].
16. **It holds for everyone alike.** Every valid argument anyone gives for a claim they could be
    hallucinating about has a premise they could be hallucinating about [`uncertainty_inherits`].
    Put the other way round: nothing one could be hallucinating about follows from premises one
    could not be hallucinating about [`barrier`].

### Pyrrhonism: suspending judgement

17. **A Pyrrhonist stays consistent only by believing nothing that his own inner state leaves
    open: nothing about the outside world** [`pyrrhonist_no_open_belief`].
    - He may not believe, for example, "Determinism is true", "You are wrong about X", "There is a
      chair here" or "AI could predict anything", as long as these are things he cannot settle
      from the inside, which is what the hallucination premise says [`pyrrhonist_no_open_belief`].
    - He may believe claims about his own mind, for example "It appears to me that there is a
      chair" or "I am not taking a position on determinism": such claims are never left open by
      his inner state [`internal_not_open`, `believes_internal`]. Each such claim, held truly, is
      known for certain (headlines 8 to 11).
    - If he believes N, headline 1 applies to him like anyone else [`believing_cannotKnow_false`].
    - If he has no beliefs at all, he cannot even believe that he has none: believing "I have no
      beliefs" makes it false [`believing_noBeliefs_false`, `noBeliefs_not_believed`,
      `rustic_noBeliefs`].
18. **Holding back from a claim when challenged, while believing it at the same moment, is a
    contradiction** [`mixed_stance_inconsistent`].
19. **A Pyrrhonist with no beliefs at all is consistent, and so is one who believes only how
    things appear to him** [`rustic_pyrrhonian`, `urbane_pyrrhonian`].

### Appearing versus believing

20. **"It appears to me that X" is a different claim from "X".** The first is about one's own
    mind; the second is about the world. A person can know for certain how things appear while
    holding no view on how they are [`urbane_knows_appearance`, `urbane_suspends_world`].
21. **Only believing X makes a person answerable for X.** Someone who says "it appears to me that
    N" without believing N is not caught by headline 1, because he does not believe N
    [`urbane_suspends_thesis`].
22. **The appearance report does not rescue N either.** It is a hedge, so if it is true and
    believed, it is known for certain, and N is false of that person
    [`appears_refutes`, `urbane_not_knowsNothing`, `urbane_cannotKnow_false`]. A Pyrrhonist does
    not mind, because he never asserted N.
23. **That "it appears" can differ from "I believe" is assumed for the Pyrrhonist, not proved.**
    The project shows the assumption is consistent [`urbane_pyrrhonian`]. If someone's "it
    appears" is belief under another name, headlines 1 and 3 apply to him in full
    [`believing_cannotKnow_false`].

### What all of this depends on

24. **The holder's own definition: believing something true, with certainty, is knowing it.**
    Adding further conditions to knowing changes the results only if the added condition can fail
    even for logic and arithmetic [`knows_and`, `countsNecessaryCertain_and`].
25. **If "certain" is set so high that not even logic meets it, N survives.** N is then true of
    every person in every situation, whatever they believe and whatever the world is like
    [`hyperbolic_thesis_true`]. N then excludes no situation, as truths of logic also exclude none
    [`hyperbolic_rules_out_nothing`]. The standard gives the same verdict, "knows nothing", to a
    person who believes only what cannot possibly be false and to a person who believes something
    that cannot possibly be true [`hyperbolic_ignores_error`].

## Results by variant

"Readings" refers to the readings of "certain" in `Skepticism/Frame.lean`, `Probability.lean` and
`Luminosity.lean`. The "Strength" column grades each result on a scale of four levels:

1. **Contradiction:** the position's own commitments cannot all be true.
2. **Self-defeat:** holding the position makes it false, or holding it breaks a principle the
   holder accepts.
3. **Forfeiture:** holding the position takes away something the holder actually uses.
4. **Cost list:** what the position gives up.

| Variant | Strongest result | Strength | Theorems |
|---|---|---|---|
| **Negative dogmatism**: "I *know* nothing can be known for certain" | Impossible, on every standard whatever. | 1 | `not_knows_cannotKnow`, `not_knows_knowsNothing` |
| **The root, stated with the retreat**: "Nothing can be known for certain, and that is my belief" | The sentence can never be true, on every standard that counts necessary truths as certain. | 1 | `retreat_sentence_inconsistent` |
| **The root, held as a belief**, on a standard that counts what cannot possibly be false as certain | The belief is false whenever it is held. | 2 | `believing_cannotKnow_false` (+ `_internal`, `_infallible`, `_prob`, `_rel`), `cannotKnow_belief_implies_negation` |
| **Knowledge needs more than certain true belief** (justification, proper basing) | The headline holds whenever necessary truths meet the extra condition. If they do not, the thesis can survive, as on the hyperbolic standard below; if the reason is that *no* belief meets the condition, it is an undermining thesis (below). | 2 (when the condition holds of necessary truths) | `knows_and`, `countsNecessaryCertain_and`; `hyperbolic_escape` |
| **"Probably nothing can be known"** (coherent credences) | Credence in the thesis must be the top value or the bottom value. With the top value plus belief, the headline theorem applies. | 1 | `thesis_credence_extreme`, `believing_cannotKnow_false_prob` |
| **First person, "I know nothing for certain"**, hallucination reading | False whenever believed; "…and that is my belief" can never be true. | 1 | `believing_knowsNothing_false`, `retreat_sentence_inconsistent_firstPerson`, `equivalence_refutes` |
| Same, infallibility reading | Survives being believed. Falls for anyone who believes they have a belief, which a sincere "that is my belief" gives with one modus ponens. | 2 (given that inference) | `infallible_escape`; `cogito_refutes_infallible`, `retreat_refutes_infallible` |
| Same, with a non-transitive "indistinguishable" (anti-luminosity) | Survives being believed. Falls for anyone who believes they have a belief. | 2 (given that belief) | `nonEquivalence_escape`; `cogito_refutes_relational` |
| **Iterated retreat**: "I'm not certain even that I believe it" | Hallucination reading: "I believe that I believe it" and "I'm not certain I believe it" together imply "I don't believe it". Infallibility reading: survives. | 1 / survives | `second_retreat_collapses`, `retreat_known`; `infallible_report_not_known` |
| **The root, held because one's own reasoning might be faulty** | In the finer-grained model: survives being believed when an impossible option remains, even with 2 + 2 = 4 certain. The cogito route still refutes the root, provided the meaning of "I have a belief" holds in every option, impossible ones included. | 4 / 2 (given that assumption) | `fine_selfRefutation_fails`; `fine_cogito_refutes`, `fine_cogito_fails` |
| **Hyperbolic standard**: not even necessary truths are certain | Survives. The hallucination premise cannot be its ground. On this standard N holds of everyone always, excludes no situation, and gets the same verdict for someone who cannot be wrong as for someone who believes an impossibility. | 4 | `hyperbolic_escape`; `not_touched_of_necessary`, `hyperbolic_thesis_true`, `hyperbolic_rules_out_nothing`, `hyperbolic_ignores_error` |
| **Restricted thesis**: "nothing I could be hallucinating about can be known for certain" | Survives; it is true by definition. Its costs are proved (see the escape routes below). | 4 | `restricted_thesis_true_internal`, `restricted_thesis_true_infallible`, `restricted_position_consistent` |
| **Pyrrhonism**: suspend judgement on everything one's mind leaves open | Survives; it does not hold the thesis. Cost: it may not believe any claim about the world that its mind leaves open. | 3 | `urbane_pyrrhonian`, `rustic_pyrrhonian`, `pyrrhonist_no_open_belief` |
| **The mixed stance**: Pyrrhonist when challenged, believer otherwise | Contradiction. | 1 | `mixed_stance_inconsistent` |
| **Undermining thesis**: "determinism (or evolution) strips every belief of good grounds" | Given the bridge premise: a belief in it with good grounds is false, and whoever believes only on good grounds believes it falsely. Without the bridge premise: nothing. | 2 (conditional) | `undermining_self_defeat`, `norm_self_defeat`; `undermining_needs_bridge` |
| **Accept the conclusion, classically** | Whoever also reasons by modus ponens believes both the thesis and its negation. | 1 | `accepting_the_theorem`, `accepting_the_theorem_false_belief` |
| **Accept the contradiction (LP logic)** | Consistent in LP; cost: "you are wrong" no longer rules out "you are right". | 3 | `lp_denial_compatible`, `lp_exclusion_iff` |

## Escape routes and their proved costs

| Route | What it costs |
|---|---|
| **"It's just my belief"**, read as changing *what* is claimed ("I'm only reporting my belief") | The report is compatible with the opposite of what it reports, whenever one could be hallucinating about it (`report_excludes_nothing`, `report_does_not_entail`). So "I believe you are wrong" does not conflict with "you are right". On the hallucination reading a true report that one believes is known with certainty (`retreat_known`), which refutes "I know nothing for certain" (`retreat_refutes`). And for the root thesis, the report's being true makes the thesis false (`believing_cannotKnow_false`). |
| **"It's just my belief"**, read as changing only the *attitude* ("I still say it, I just don't claim to know it") | Every contradiction among the contents stays: whoever believes claims that cannot all be true believes something false, whatever the attitude is called (`attitude_independent`). For the root thesis the retreated sentence is itself a contradiction (`retreat_sentence_inconsistent`). |
| **"I don't know that either; it's also a belief"** (the retreat applied to itself) | Hallucination reading: collapses after one step (`second_retreat_collapses`). Infallibility reading: survives (`infallible_report_not_known`). |
| **"Not 100%"** (narrowing to certainty) | If knowledge requires certainty, this is the root thesis (see the variants above). If not, "nothing is 100% certain" is compatible with knowing the very claims it calls uncertain (`restricted_compatible_with_fallible_knowledge`). |
| **"We could be hallucinating"** | It never reaches a necessary truth, a true claim about one's own mind, or the thesis itself (`not_touched_of_necessary`, `not_touched_of_internal`, `cannotKnow_not_touched_of_true`). It supports exactly the restricted thesis (`restricted_thesis_true_internal`), and on its own terms a claim one could be hallucinating about follows validly only from premises one could be hallucinating about (`uncertainty_inherits`, `barrier`). |
| **Restrict the thesis to the world outside one's mind** | Survives (`restricted_position_consistent`). Costs: nothing about the world is known with certainty, including "you are wrong" and "determinism is true" (`touched_not_known_internal`, `touched_not_known_infallible`). Every valid argument for such a claim rests on a premise one could be hallucinating about (`uncertainty_inherits`, `classification_arguments`). |
| **"It's the same for everyone"** | True of the restricted thesis for every person, by definition (`restricted_thesis_true_internal`, stated for an arbitrary frame and person). It gives the skeptic no advantage: the same theorems apply to the opponent. The root thesis is false whenever believed, by anyone (`believing_cannotKnow_false`). |
| **Probabilistic reasoning instead of deduction** | Root thesis: falls (`believing_cannotKnow_false_prob`, `thesis_credence_extreme`). Restricted thesis: survives, since probability needs no contingent certainty (`lewis_strong_fails`, `count_half`). |
| **Suspend judgement instead of believing (Pyrrhonism)** | Survives (`urbane_pyrrhonian`, `rustic_pyrrhonian`). It forfeits belief in every claim one's mind leaves open (`pyrrhonist_no_open_belief`), so it cannot be combined with believing determinism (`mixed_stance_inconsistent'`). |
| **Raise the standard so that even logic is uncertain** | Survives (`hyperbolic_escape`). It cannot then appeal to hallucination as its ground (`not_touched_of_necessary`). N becomes true of everyone in every situation (`hyperbolic_thesis_true`), excludes no situation, as truths of logic also exclude none (`hyperbolic_rules_out_nothing`), and the standard no longer tells apart someone who cannot be wrong from someone who believes an impossibility (`hyperbolic_ignores_error`). |
| **Retreat to a softer way of speaking** ("I'm unsure whether X", "it appears to me that X", "for all I can tell, X might be") | Whatever X is about, each hedge is a claim about oneself (`hedges_internal_for_every_claim`). Held truly, it is known for certain (`unsure_known`, `appears_known`, `mightBe_known`, `doubtful_known`), even when X is not (`tiger_contrast`), so N is false (`true_belief_about_self_refutes`). |
| **Indistinguishability is not transitive (anti-luminosity)** | Saves only the first-person form, and only for someone who does not believe they have a belief (`nonEquivalence_escape`, `three_no_cogito`, `cogito_refutes_relational`). The root thesis still falls (`believing_cannotKnow_false_rel`). |
| **"My own reasoning might be faulty"** | In the finer-grained model, the self-refutation can fail (`fine_selfRefutation_fails`), and the cogito still refutes the root whenever the meaning of "I have a belief" holds in every option the person cannot rule out (`fine_cogito_refutes`, `fine_cogito_fails`). On an indistinguishability reading, the cogito needs indistinguishable situations to agree on what the person believes (`cogito_relational`, `cogito_needs_beliefPreserving`). |
| **Simply accept the conclusion** | Classically: contradictory beliefs (`accepting_the_theorem`). In LP: denial stops excluding (`lp_denial_compatible`). |
| **Hold oneself to believing only what is certain** | Then one cannot believe "I know nothing for certain" at all (`knowledge_norm_excludes_thesis`). |

## Limits

Each item is a proved counterexample or limit.

- **"I believe nothing can be known" is not a contradiction by itself.** It is satisfiable
  (`classification_hypotheses_consistent`). What is contradictory is the believed thesis together
  with its truth (`retreat_sentence_inconsistent`). Each half is satisfiable on its own
  (`retreat_sentence_halves_consistent`).
- **The first-person thesis survives on the infallibility reading** (`infallible_escape`) and with
  a non-transitive or belief-changing indistinguishability relation (`nonEquivalence_escape`,
  `nonPreserving_escape`).
- **The second retreat survives on the infallibility reading** (`infallible_report_not_known`).
- **In the main model, a claim is the set of situations in which the claim is true.** So every
  necessary truth is the same claim, and two necessary truths cannot differ in how certain they
  are. Doubt that comes from possibly faulty reasoning about necessary matters is represented in the
  main model only in its extreme form (`hyperbolic_escape`). The finer-grained model in
  `Skepticism/FineGrained.lean` removes this limit (`fine_selfRefutation_fails`, `fine_cogito`).
- **On an indistinguishability reading, the cogito can fail** if indistinguishable situations
  disagree about what the person believes (`cogito_needs_beliefPreserving`).
- **A standard on which nothing is certain makes the root thesis true and believable**
  (`hyperbolic_escape`). The hypothesis "necessary truths count as certain" cannot be dropped
  (`hyperbolic_not_countsNecessary`).
- **The restricted thesis cannot be refuted from its holder's premises.** It is true by definition
  (`restricted_thesis_true_internal`, `restricted_thesis_true_infallible`).
- **The hallucination barrier of the Hume's law project `KERYGIUM/is-ought-theorem` carries over,
  but on the skeptic's side.** The barrier proves that nothing one could be hallucinating about
  follows from premises about one's own mind (`barrier`). The barrier holds for every person.
- **Determinism-style undermining needs its bridge premise** (`undermining_needs_bridge`).
- **C. I. Lewis's "if anything is probable, something must be certain" is true only in its weak
  form** (`lewis_weak`, `lewis_strong_fails`).
- **Pyrrhonism survives** (`urbane_pyrrhonian`, `rustic_pyrrhonian`).

## The form of the main argument

The main argument has the form of a retorsion argument: it argues from something the opponent
concedes ("I believe N") to what must then be true ("N is false")
(`cannotKnow_belief_implies_negation`).

## Files

| File | Contents |
|---|---|
| `Skepticism.lean` | The root module, which imports every file below. |
| `Skepticism/Frame.lean` | The setting: situations, mental states, belief, standards of certainty, knowledge, the theses. |
| `Skepticism/Core.lean` | Master theorem, classification, the headline, first-person form, cogito, retreat, accepting the result. |
| `Skepticism/Scope.lean` | Reach of the hallucination premise, restricted thesis, barrier, the two readings of the retreat. |
| `Skepticism/Luminosity.lean` | Arbitrary indistinguishability relations; the anti-luminosity counterexample. |
| `Skepticism/Necessity.lean` | Counterexamples: infallibility, belief-changing relation, hyperbolic standard, reports. |
| `Skepticism/Probability.lean` | Credence readings, Lewis's dictum, extreme credence in the thesis. |
| `Skepticism/Pyrrhonism.lean` | Suspension, the urbane and rustic Pyrrhonist, the mixed stance. |
| `Skepticism/Blocks.lean` | The building blocks: the one rule, and the ladder of claims that are false whenever believed. |
| `Skepticism/Hedges.lean` | Softer ways of speaking: every hedge, on every claim, is about oneself; the tigers example. |
| `Skepticism/Undermining.lean` | Undermining theses (determinism, evolution) and their bridge premise. |
| `Skepticism/Paraconsistent.lean` | The LP escape. |
| `Skepticism/FineGrained.lean` | The finer-grained model: claims as sentences, impossible options, and the named assumptions each route needs. |
| `Skepticism/Models.lean` | Non-vacuity: a model for the hypotheses of every main theorem. |
| `Skepticism/Axioms.lean`, `Skepticism/AxiomCheck.lean` | Axiom audit; the build fails on any non-standard axiom or `sorry`. |
| `docs/summary.md` | A plain-language summary of every result. |
| `docs/building-blocks.md` | The results as a ladder of building blocks, with a test for new sentences. |
| `docs/translation-table.md` | Every definition and main theorem next to its English sentence. |
| `docs/research.md` | The position examined, the literature, and where the formal results meet it. |
| `docs/axiom-audit.txt` | The axioms each theorem depends on. |
| `scripts/` | The check scripts described below. |

## Building and checking

The toolchain is pinned (`lean-toolchain`: Lean 4.36.0); no Mathlib is used. With
[elan](https://github.com/leanprover/elan) installed:

```bash
lake build
```

`warningAsError` is on, so any warning (including an unfinished proof) fails the build.
`Skepticism/Axioms.lean` fails the build if any theorem uses an axiom beyond `propext`,
`Classical.choice` and `Quot.sound`.

```bash
scripts/axiom-audit.sh --check
```

```bash
scripts/check-english.sh
```

```bash
scripts/check-names.sh
```

The first script checks that `docs/axiom-audit.txt` is current. The second script checks that
every English definition sentence in the Lean files appears word for word in the summary and the
translation table. The third script checks that every Lean name cited in the documentation
exists. `scripts/gen-axioms.sh` regenerates `Skepticism/Axioms.lean` after theorems are added.

## License

The project is released under the MIT license; see [LICENSE](LICENSE).
