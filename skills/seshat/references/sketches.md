# Plans and hints: `--sketch`

A person's plan is often what a hard statement needs. The file's extension decides how it is read. In both cases the
file is a suggestion: Lean checks everything, and it never changes the approved statement.

## A plan in Lean: `plan.lean`

Lemmas left to `sorry`, then the theorem proved from them:

```lean
import Mathlib

/-- The first step. -/
lemma aux_a (n : ℕ) : 0 + n = n := by
  sorry

-- uses: aux_a
lemma aux_b (n : ℕ) : n * 1 = n := by
  sorry

theorem my_target (n : ℕ) : 0 + n * 1 = n := by
  rw [aux_a, aux_b]
```

```sh
pnpm harness solve problem.lean --sketch plan.lean --max-usd 2 --yes --as "USER NAME"
```

What Seshat requires:

- The last declaration is the target, with exactly the approved statement, and its proof has no `sorry` of its own.
- Every name before it starts with `aux_`. Lemmas may be left to `sorry` or proved; `def` and `abbrev` are allowed.
- `-- uses: aux_a` above a lemma says what it relies on. A lemma that nothing uses is dropped.
- No other import than Mathlib, no `axiom`, `native_decide`, `#eval` or other command.

A plan that breaks a rule is refused before anything is spent, and the message says why. Seshat has Lean check that the
target follows from the lemmas, then works on each lemma.

### Writing a good plan

1. Check that it compiles with the user's Lean, or say that it has not been checked.
2. Test every lemma on small cases: one false lemma wastes the whole plan.
3. Prefer several lemmas of similar size to one that hides the difficulty.
4. If you wrote the plan, tell the user it is yours, and show it with the statement before asking for the yes.

## A hint in prose: `idea.txt`

An informal proof or an idea, 20,000 characters at most. The provers read it as an unchecked note.

```sh
pnpm harness solve problem.lean --sketch idea.txt --max-usd 2 --yes --as "USER NAME"
```

## More

`documentation/human.md` in the checkout, under "A person's sketch" and "A person's Lean sketch". If the format has
changed, the project's repository is the reference: <https://github.com/Kdevos12/seshat>.
