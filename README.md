# Lean 4 Study Repository (`lean-study`)

A structured, self-contained **Lean 4** study workspace designed for learning both functional programming and formal theorem proving from scratch.

## Quick Setup (Local Machine)

1. **Install `elan` (Lean's version manager, like `rustup`):**
   - **macOS / Linux / WSL:**
     ```bash
     curl https://raw.githubusercontent.com/leanprover/elan/master/elan-init.sh -sSf | sh
     ```
   - **Windows (PowerShell):**
     ```powershell
     winget install Leanprover.elan
     ```
2. **Open in VS Code:**
   - Install the official **lean4** extension (`leanprover.lean4`).
   - Open this folder (`lean-study`). The **Lean Infoview** panel (`Ctrl+Shift+Enter` / `Cmd+Shift+Enter`) will show live types, `#eval` outputs, and proof goals as you move your cursor.
3. **Build / Check from Terminal:**
   ```bash
   lake build
   ```

## Lesson Roadmap

1. `LeanStudy/01_Basics.lean` — Values, functions, `#eval`, `#check`, recursion, `Option`
2. `LeanStudy/02_TypesAndInductives.lean` — `structure`, `inductive` types, pattern matching
3. `LeanStudy/03_PropositionsAndProofs.lean` — Propositions as types (`Prop`), term-mode proofs (`And`, `Or`, `Not`, `Iff`)
4. `LeanStudy/04_TacticsAndInduction.lean` — Tactic mode (`by`): `intro`, `exact`, `apply`, `rw`, `simp`, `cases`, `induction`, `rfl`
5. `LeanStudy/05_PracticeExercises.lean` — Guided `sorry` exercises with hints to solve in the Lean Infoview
