-- trureturing-ref: 6a75e45ffa17e072af804ba14016546336421869
import Target
import D5.S3.Combinatorics.Graph.EdgeColouring.IntervalOrder23.Optimum23

/-!
Lin, arXiv:2612.05310v1, §11 (printed p. 31), asks which odd orders
satisfy M(n) = W*(n). Lemma 3.6 gives q = 5 and D(23) = 5 since
23 ≤ 3 * 2^(5-2) = 24. Thus W*(23) = 39. Theorems 1.1–1.2 give
38 ≤ M(23) ≤ 39.

The finite vertex set Fin 23 includes isolates and all components. Increasing
endpoint pairs in a Finset encode simple undirected edges bijectively after
labeling the vertices. The palette and covers fields enforce that exactly
the colors 1 through span are used globally. Properness forbids two distinct
incident edges of the same color. The spectrum condition expresses an
integer interval at each vertex, allowing an empty interval for an isolate.
Positive span and covers imply the graph has at least one edge.

The following equivalence compares the frozen predicate with the team's
upstream model at every natural span. Upstream permits span zero too, so
we explicitly intersect its attainable spans with the positive naturals.
The repository-derived exactOptimum23 establishes attainment at 38 and
an upper bound for every attainable span. These two facts give IsGreatest
for the original positive-span model, and hence disprove the frozen equality.
-/

private theorem lin23Attainable_iff (span : ℕ) :
    lin23Attainable span ↔
      0 < span ∧ Nonempty (IntervalColoring.Coloring 23 span) := by
  constructor
  · rintro ⟨hpos, edges, color, first, stop, ordered, palette, proper, covers, spectrum⟩
    exact ⟨hpos, ⟨{
      edges := edges
      color := color
      ordered := ordered
      palette := palette
      proper := proper
      covers := covers
      first := first
      stop := stop
      spectrum := spectrum
    }⟩⟩
  · rintro ⟨hpos, ⟨G⟩⟩
    exact ⟨hpos, G.edges, G.color, G.first, G.stop, G.ordered, G.palette,
      G.proper, G.covers, G.spectrum⟩

private theorem lin23ExactMaximum :
    IsGreatest {span : ℕ | lin23Attainable span} 38 := by
  refine ⟨(lin23Attainable_iff 38).2 ⟨by decide, IntervalOrder23.exactOptimum23.1⟩, ?_⟩
  intro span hspan
  exact IntervalOrder23.exactOptimum23.2 ((lin23Attainable_iff span).1 hspan).2

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  have hle : (39 : ℕ) ≤ 38 := lin23ExactMaximum.2 h.1
  omega
