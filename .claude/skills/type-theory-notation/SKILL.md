---
name: type-theory-notation
description: Use whenever writing about type theory, homotopy type theory, univalence, identity types or proof assistants, or writing Agda, in this repository or its conversations. Fixes the notation for propositional and definitional equality, refl, and the universe Type.
---

# Type theory notation

Apply these rules in prose, formulas, tables and Agda code.

## Rules

1. **`≡` is always the propositional identity type**, and always carries its type as a subscript: `x ≡_A y`, in LaTeX `x \equiv_{A} y`. This includes nested types: `p ≡_{x ≡_A y} q`, and types in the universe: `A ≡_Type B`.
2. **`=` is always definitional (judgmental) equality**: `(λ x → b) a = b[a/x]`. Never use `=` for the identity type, or `≡` for definitional equality. This is the reverse of the HoTT Book.
3. **`refl` always carries its element and type**: `refl_{x:A} : x ≡_A x`, in LaTeX `\mathsf{refl}_{x:A}`.
4. **The universe is `Type`**, never `Set` or `𝒰`: `A : Type`, `Type : Type₁`. The word "set" is kept for types of h-level 2.
5. When quoting a source or tool output that uses other notation, translate it, or say that it is verbatim.

## Agda

Rename the universe at the top of every file:

```agda
{-# OPTIONS --without-K --no-import-sorts #-}
open import Agda.Primitive renaming (Set to Type)
```

Agda has no subscripts for arguments, so write the type in brackets:

```agda
infix 4 Id
Id : {l : Level} (A : Type l) → A → A → Type l
Id A x y = _≡_ {A = A} x y
syntax Id A x y = x ≡[ A ] y

rfl : {l : Level} (A : Type l) (x : A) → x ≡[ A ] x
rfl A x = refl
syntax rfl A x = refl[ x ∶ A ]
```

- `x ≡[ A ] y` stands for `x ≡_A y`, and `refl[ x ∶ A ]` for `refl_{x:A}`.
- The `∶` in `refl[ x ∶ A ]` is U+2236 (`\:` in agda-mode), because `:` is reserved.
- Bare `refl` is allowed only as a pattern, where Agda accepts nothing else, and in the definition of `rfl`.
- Agda's `=` in definitions is already definitional, which agrees with rule 2.

## Check before sending

Look at every `=`, `≡`, `refl` and `Set`: each `=` is definitional, each `≡` and `refl` is annotated, and `Set` does not appear as the universe.
