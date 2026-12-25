{-# OPTIONS --no-import-sorts --without-K #-}
module topos where

-- The topos of presheaves on the category  1 → 0,  computed by hand.
--
-- 0 is "now" and 1 is "later". The only arrow but the identities, 1 → 0, looks back:
-- later recalls now. A presheaf reverses arrows, so it is a set at 0, a set at 1, and
-- a function from the first to the second: what is known now is still known later.
-- Nothing here is postulated, and no funext is used: equality of maps is pointwise
-- (_≗_). Only Agda's own built-in modules are imported, nothing of the stdlib.

open import Agda.Primitive renaming (Set to Type)
open import Agda.Builtin.Bool using (Bool; true; false)
open import Agda.Builtin.Equality using (_≡_; refl)
open import Agda.Builtin.Sigma using (Σ; _,_; fst; snd)
open import Agda.Builtin.Unit using (⊤; tt)


------------------------------------------------------------------------
-- 0. What the stdlib would have given

infixr 2 _×_
_×_ : Type -> Type -> Type
A × B = Σ A (λ _ -> B)

data ⊥ : Type where

infix 3 ¬_
¬_ : Type -> Type
¬ A = A -> ⊥

-- J, the elim rule of _≡_: to prove C y p for every y and p : x ≡ y, prove C x refl.
J : {A : Type} {x : A} (C : (y : A) -> x ≡ y -> Type)
  -> C x refl -> {y : A} (p : x ≡ y) -> C y p
J C c refl = c

-- J for a family that ignores the proof p.
transport : {A : Type} (P : A -> Type) {x y : A} -> x ≡ y -> P x -> P y
transport P p u = J (λ y _ -> P y) u p

sym : {A : Type} {x y : A} -> x ≡ y -> y ≡ x
sym {x = x} p = transport (λ y -> y ≡ x) p refl

trans : {A : Type} {x y z : A} -> x ≡ y -> y ≡ z -> x ≡ z
trans {x = x} p q = transport (λ y -> x ≡ y) q p

cong : {A B : Type} (f : A -> B) {x y : A} -> x ≡ y -> f x ≡ f y
cong f {x} p = transport (λ y -> f x ≡ f y) p refl

-- Any two proofs of an equality in Bool are equal. Matching both on refl would need
-- axiom K; this is Hedberg's argument, from J. As equality in Bool is decidable, every
-- proof can be replaced by a chosen one (norm), and yet is equal to its replacement.
norm : (a b : Bool) -> a ≡ b -> a ≡ b
norm true  true  _ = refl
norm false false _ = refl
norm true  false p = p                      -- no such p
norm false true  p = p                      -- no such p

norm-const : (a b : Bool) (p q : a ≡ b) -> norm a b p ≡ norm a b q
norm-const true  true  _ _ = refl
norm-const false false _ _ = refl
norm-const true  false ()
norm-const false true  ()

norm-refl : (a : Bool) -> norm a a refl ≡ refl
norm-refl true  = refl
norm-refl false = refl

norm-id : {a b : Bool} (p : a ≡ b) -> norm a b p ≡ p
norm-id {a} = J (λ b p -> norm a b p ≡ p) (norm-refl a)

uip : {a b : Bool} (p q : a ≡ b) -> p ≡ q
uip {a} {b} p q = trans (sym (norm-id p)) (trans (norm-const a b p q) (norm-id q))


------------------------------------------------------------------------
-- 1. The category: presheaves on 1 → 0, and natural maps

record Ṗsh : Type₁ where
   field
      now   : Type
      later : Type
      res   : now -> later                  -- restriction along 1 → 0
open Ṗsh

record Ṁap (X Y : Ṗsh) : Type where
   field
      atNow   : now X -> now Y
      atLater : later X -> later Y
      nat     : (x : now X) -> res Y (atNow x) ≡ atLater (res X x)
open Ṁap

infix 4 _≗_
_≗_ : {X Y : Ṗsh} -> Ṁap X Y -> Ṁap X Y -> Type
_≗_ {X} f g = ((x : now X) -> atNow f x ≡ atNow g x)
            × ((x : later X) -> atLater f x ≡ atLater g x)

infixr 9 _∘_
_∘_ : {X Y Z : Ṗsh} -> Ṁap Y Z -> Ṁap X Y -> Ṁap X Z
atNow   (g ∘ f) x = atNow g (atNow f x)
atLater (g ∘ f) x = atLater g (atLater f x)
nat     (g ∘ f) x = trans (nat g (atNow f x)) (cong (atLater g) (nat f x))

𝟙 : Ṗsh                                     -- terminal object
now 𝟙 = ⊤
later 𝟙 = ⊤
res 𝟙 _ = tt

! : {X : Ṗsh} -> Ṁap X 𝟙
atNow ! _ = tt
atLater ! _ = tt
nat ! _ = refl

!-unique : {X : Ṗsh} (f : Ṁap X 𝟙) -> f ≗ !  -- any map to 𝟙 is !
!-unique f = (λ _ -> refl) , (λ _ -> refl)

infixr 5 _⊗_
_⊗_ : Ṗsh -> Ṗsh -> Ṗsh                     -- binary product
now   (X ⊗ Y) = now X × now Y
later (X ⊗ Y) = later X × later Y
res   (X ⊗ Y) (x , y) = res X x , res Y y


------------------------------------------------------------------------
-- 2. Truth values: two later, three now
--
-- Ω at a stage is its set of sieves: sets of arrows into it, closed under
-- precomposition. Into 1 there is only id₁, so: { } or { id₁ }. Into 0 there are
-- id₀ and 1 → 0, so: { }, { 1 → 0 } or { id₀ , 1 → 0 }.

data Ṫruth : Type where
   no   : Ṫruth                             -- the empty sieve: never true
   soon : Ṫruth                             -- { 1 → 0 }: not true now, true later
   yes  : Ṫruth                             -- the full sieve: true now, hence later

Ω : Ṗsh
now   Ω = Ṫruth
later Ω = Bool
res   Ω no   = false
res   Ω soon = true
res   Ω yes  = true

True : Ṁap 𝟙 Ω
atNow   True _ = yes
atLater True _ = true
nat     True _ = refl


------------------------------------------------------------------------
-- 3. Ω classifies subobjects
--
-- Agda is constructive, so a two-valued / three-valued Ω can classify only the
-- subobjects whose membership is decidable; classically that is all of them.

record Ṡub (X : Ṗsh) : Type where
   field
      inNow   : now X -> Bool
      inLater : later X -> Bool
      stable  : (x : now X) -> inNow x ≡ true -> inLater (res X x) ≡ true
open Ṡub

-- The subobject as a presheaf of its own, with its inclusion.
⟪_⟫ : {X : Ṗsh} -> Ṡub X -> Ṗsh
now   (⟪_⟫ {X} S) = Σ (now X) (λ x -> inNow S x ≡ true)
later (⟪_⟫ {X} S) = Σ (later X) (λ x -> inLater S x ≡ true)
res   (⟪_⟫ {X} S) (x , p) = res X x , stable S x p

incl : {X : Ṗsh} (S : Ṡub X) -> Ṁap ⟪ S ⟫ X
atNow   (incl S) = fst
atLater (incl S) = fst
nat     (incl S) _ = refl

-- The truth value now, from membership now and membership later.
sieve : Bool -> Bool -> Ṫruth
sieve true  _     = yes
sieve false true  = soon
sieve false false = no

sieve-res : (a b : Bool) -> (a ≡ true -> b ≡ true) -> res Ω (sieve a b) ≡ b
sieve-res true  b     p = sym (p refl)
sieve-res false true  p = refl
sieve-res false false p = refl

-- The characteristic map of a subobject ...
χ : {X : Ṗsh} -> Ṡub X -> Ṁap X Ω
atNow   (χ {X} S) x = sieve (inNow S x) (inLater S (res X x))
atLater (χ S) = inLater S
nat     (χ {X} S) x = sieve-res (inNow S x) (inLater S (res X x)) (stable S x)

-- ... and the subobject a map to Ω cuts out: the pullback of True.
isYes : Ṫruth -> Bool
isYes yes  = true
isYes soon = false
isYes no   = false

isYes-res : (t : Ṫruth) -> isYes t ≡ true -> res Ω t ≡ true
isYes-res yes _ = refl

comprehend : {X : Ṗsh} -> Ṁap X Ω -> Ṡub X   -- { x : X | φ x }
inNow   (comprehend φ) x = isYes (atNow φ x)
inLater (comprehend φ) = atLater φ
stable  (comprehend φ) x p = trans (sym (nat φ x)) (isYes-res (atNow φ x) p)

-- Sub X ≅ Hom X Ω: the two are inverse.
isYes-sieve : (a b : Bool) -> isYes (sieve a b) ≡ a
isYes-sieve true  _     = refl
isYes-sieve false true  = refl
isYes-sieve false false = refl

sieve-isYes : (t : Ṫruth) -> sieve (isYes t) (res Ω t) ≡ t
sieve-isYes no   = refl
sieve-isYes soon = refl
sieve-isYes yes  = refl

comprehend-χ : {X : Ṗsh} (S : Ṡub X)
             -> ((x : now X) -> inNow (comprehend (χ S)) x ≡ inNow S x)
              × ((x : later X) -> inLater (comprehend (χ S)) x ≡ inLater S x)
comprehend-χ {X} S = (λ x -> isYes-sieve (inNow S x) (inLater S (res X x))) , (λ _ -> refl)

χ-comprehend : {X : Ṗsh} (φ : Ṁap X Ω) -> χ (comprehend φ) ≗ φ
χ-comprehend φ =
   (λ x -> trans (cong (sieve (isYes (atNow φ x))) (sym (nat φ x))) (sieve-isYes (atNow φ x)))
   , (λ _ -> refl)

-- The square is a pullback. It commutes:
square : {X : Ṗsh} (S : Ṡub X) -> χ S ∘ incl S ≗ True ∘ !
square {X} S = (λ { (x , p) -> cong (λ a -> sieve a (inLater S (res X x))) p }) , snd

-- a map h into X on which χ S is true factors through S:
sieve-yes : (a b : Bool) -> sieve a b ≡ yes -> a ≡ true
sieve-yes true  _     _ = refl
sieve-yes false true  ()
sieve-yes false false ()

pair-≡ : {A : Type} {f : A -> Bool} {x y : A} {p : f x ≡ true} {q : f y ≡ true}
       -> x ≡ y -> _≡_ {A = Σ A (λ a -> f a ≡ true)} (x , p) (y , q)
pair-≡ {p = p} {q} refl = cong (_ ,_) (uip p q)

factor : {X Z : Ṗsh} (S : Ṡub X) (h : Ṁap Z X) -> χ S ∘ h ≗ True ∘ ! -> Ṁap Z ⟪ S ⟫
atNow   (factor S h (n , l)) z = atNow h z , sieve-yes _ _ (n z)
atLater (factor S h (n , l)) z = atLater h z , l z
nat     (factor S h (n , l)) z = pair-≡ (nat h z)

factor-incl : {X Z : Ṗsh} (S : Ṡub X) (h : Ṁap Z X) (t : χ S ∘ h ≗ True ∘ !)
            -> incl S ∘ factor S h t ≗ h
factor-incl S h t = (λ _ -> refl) , (λ _ -> refl)

-- and in only one way, since incl S is mono:
incl-mono : {X Z : Ṗsh} (S : Ṡub X) (k k' : Ṁap Z ⟪ S ⟫)
          -> incl S ∘ k ≗ incl S ∘ k' -> k ≗ k'
incl-mono S k k' (n , l) = (λ z -> pair-≡ (n z)) , (λ z -> pair-≡ (l z))

-- χ S is the only map to Ω that cuts out S:
χ-unique : {X : Ṗsh} (S : Ṡub X) (φ : Ṁap X Ω)
         -> ((x : now X) -> inNow (comprehend φ) x ≡ inNow S x)
         -> ((x : later X) -> atLater φ x ≡ inLater S x)
         -> φ ≗ χ S
χ-unique {X} S φ n l = (λ x -> go x) , l
   where
   go : (x : now X) -> atNow φ x ≡ sieve (inNow S x) (inLater S (res X x))
   go x rewrite sym (n x) | sym (l (res X x)) | sym (nat φ x) = sym (sieve-isYes (atNow φ x))


------------------------------------------------------------------------
-- 4. The logic of Ω

infixr 7 _∧_ _∧ᵇ_
infixr 6 _∨_ _∨ᵇ_
infixr 5 _⇒_ _⇒ᵇ_

_∧_ _∨_ _⇒_ : Ṫruth -> Ṫruth -> Ṫruth

no   ∧ q    = no
yes  ∧ q    = q
soon ∧ no   = no
soon ∧ soon = soon
soon ∧ yes  = soon

no   ∨ q    = q
yes  ∨ q    = yes
soon ∨ no   = soon
soon ∨ soon = soon
soon ∨ yes  = yes

no   ⇒ q    = yes
yes  ⇒ q    = q
soon ⇒ no   = no                            -- p will hold later and q will not
soon ⇒ soon = yes
soon ⇒ yes  = yes

∼_ : Ṫruth -> Ṫruth                         -- negation
∼ p = p ⇒ no

_∧ᵇ_ _∨ᵇ_ _⇒ᵇ_ : Bool -> Bool -> Bool        -- the same, later: classical
true  ∧ᵇ q = q
false ∧ᵇ q = false
true  ∨ᵇ q = true
false ∨ᵇ q = q
true  ⇒ᵇ q = q
false ⇒ᵇ q = true

-- Each connective is a map Ω ⊗ Ω → Ω: it commutes with restriction.
And Or Imp : Ṁap (Ω ⊗ Ω) Ω
atNow   And (p , q) = p ∧ q
atLater And (p , q) = p ∧ᵇ q
nat     And (no , q) = refl
nat     And (yes , q) = refl
nat     And (soon , no) = refl
nat     And (soon , soon) = refl
nat     And (soon , yes) = refl
atNow   Or (p , q) = p ∨ q
atLater Or (p , q) = p ∨ᵇ q
nat     Or (no , q) = refl
nat     Or (yes , q) = refl
nat     Or (soon , no) = refl
nat     Or (soon , soon) = refl
nat     Or (soon , yes) = refl
atNow   Imp (p , q) = p ⇒ q
atLater Imp (p , q) = p ⇒ᵇ q
nat     Imp (no , q) = refl
nat     Imp (yes , q) = refl
nat     Imp (soon , no) = refl
nat     Imp (soon , soon) = refl
nat     Imp (soon , yes) = refl

-- Entailment is inclusion of sieves.
infix 3 _≤_
data _≤_ : Ṫruth -> Ṫruth -> Type where
   no≤   : {q : Ṫruth} -> no ≤ q
   soon≤ : soon ≤ soon
   ≤yes  : {p : Ṫruth} -> p ≤ yes

-- Implication is right adjoint to conjunction: intro and elim.
⇒-intro : (r p q : Ṫruth) -> r ∧ p ≤ q -> r ≤ p ⇒ q
⇒-intro r    no   q    _  = ≤yes
⇒-intro no   p    q    _  = no≤
⇒-intro yes  yes  q    h  = h
⇒-intro soon yes  q    h  = h
⇒-intro yes  soon soon _  = ≤yes
⇒-intro yes  soon yes  _  = ≤yes
⇒-intro soon soon soon _  = ≤yes
⇒-intro soon soon yes  _  = ≤yes

⇒-elim : (r p q : Ṫruth) -> r ≤ p ⇒ q -> r ∧ p ≤ q
⇒-elim no   p    q    _  = no≤
⇒-elim yes  no   q    _  = no≤
⇒-elim soon no   q    _  = no≤
⇒-elim yes  yes  q    h  = h
⇒-elim soon yes  q    h  = h
⇒-elim yes  soon soon _  = soon≤
⇒-elim yes  soon yes  _  = ≤yes
⇒-elim soon soon soon _  = soon≤
⇒-elim soon soon yes  _  = ≤yes

-- Excluded middle and double negation fail, both at soon.
soon-or-not : soon ∨ ∼ soon ≡ soon
soon-or-not = refl

no-excluded-middle : ¬ ((p : Ṫruth) -> p ∨ ∼ p ≡ yes)
no-excluded-middle lem with lem soon
... | ()

no-double-negation : ¬ ((p : Ṫruth) -> (∼ ∼ p) ⇒ p ≡ yes)
no-double-negation dne with dne soon
... | ()

-- What survives is stronger than bare intuitionistic logic, as Ω is a chain:
weak-excluded-middle : (p : Ṫruth) -> ∼ p ∨ ∼ ∼ p ≡ yes
weak-excluded-middle no   = refl
weak-excluded-middle soon = refl
weak-excluded-middle yes  = refl

linear : (p q : Ṫruth) -> (p ⇒ q) ∨ (q ⇒ p) ≡ yes
linear no   q    = refl
linear yes  no   = refl
linear yes  soon = refl
linear yes  yes  = refl
linear soon no   = refl
linear soon soon = refl
linear soon yes  = refl


------------------------------------------------------------------------
-- 5. Dependent types: Σ and Π
--
-- A type over Γ is a family at each stage, with restriction over that of Γ.

record Ṫy (Γ : Ṗsh) : Type₁ where
   field
      Now   : now Γ -> Type
      Later : later Γ -> Type
      Res   : (γ : now Γ) -> Now γ -> Later (res Γ γ)
open Ṫy

record Ṫm (Γ : Ṗsh) (A : Ṫy Γ) : Type where    -- a term: a section of A
   field
      tmNow   : (γ : now Γ) -> Now A γ
      tmLater : (γ : later Γ) -> Later A γ
      tmNat   : (γ : now Γ) -> Res A γ (tmNow γ) ≡ tmLater (res Γ γ)
open Ṫm

infixl 4 _▷_
_▷_ : (Γ : Ṗsh) -> Ṫy Γ -> Ṗsh               -- context extension
now   (Γ ▷ A) = Σ (now Γ) (Now A)
later (Γ ▷ A) = Σ (later Γ) (Later A)
res   (Γ ▷ A) (γ , a) = res Γ γ , Res A γ a

-- Σ is computed stage by stage.
Σ̇ : {Γ : Ṗsh} (A : Ṫy Γ) -> Ṫy (Γ ▷ A) -> Ṫy Γ
Now   (Σ̇ A B) γ = Σ (Now A γ) (λ a -> Now B (γ , a))
Later (Σ̇ A B) γ = Σ (Later A γ) (λ a -> Later B (γ , a))
Res   (Σ̇ A B) γ (a , b) = Res A γ a , Res B (γ , a) b

-- Π is not: a function now must also say what it does later, compatibly.
record Π̇Now {Γ : Ṗsh} (A : Ṫy Γ) (B : Ṫy (Γ ▷ A)) (γ : now Γ) : Type where
   field
      fnNow   : (a : Now A γ) -> Now B (γ , a)
      fnLater : (a : Later A (res Γ γ)) -> Later B (res Γ γ , a)
      fnNat   : (a : Now A γ) -> Res B (γ , a) (fnNow a) ≡ fnLater (Res A γ a)
open Π̇Now

Π̇ : {Γ : Ṗsh} (A : Ṫy Γ) -> Ṫy (Γ ▷ A) -> Ṫy Γ
Now   (Π̇ A B) γ = Π̇Now A B γ
Later (Π̇ A B) γ = (a : Later A γ) -> Later B (γ , a)
Res   (Π̇ A B) γ f = fnLater f

-- Intro and elim: terms of B over Γ ▷ A are terms of Π̇ A B over Γ.
lam : {Γ : Ṗsh} {A : Ṫy Γ} {B : Ṫy (Γ ▷ A)} -> Ṫm (Γ ▷ A) B -> Ṫm Γ (Π̇ A B)
fnNow   (tmNow (lam b) γ) a = tmNow b (γ , a)
fnLater (tmNow (lam {Γ} b) γ) a = tmLater b (res Γ γ , a)
fnNat   (tmNow (lam b) γ) a = tmNat b (γ , a)
tmLater (lam b) γ a = tmLater b (γ , a)
tmNat   (lam b) γ = refl

app : {Γ : Ṗsh} {A : Ṫy Γ} {B : Ṫy (Γ ▷ A)} -> Ṫm Γ (Π̇ A B) -> Ṫm (Γ ▷ A) B
tmNow   (app f) (γ , a) = fnNow (tmNow f γ) a
tmLater (app f) (γ , a) = tmLater f γ a
tmNat   (app {A = A} f) (γ , a) =
   trans (fnNat (tmNow f γ) a) (cong (λ g -> g (Res A γ a)) (tmNat f γ))

-- β and η, on the values at each stage.
β-now : {Γ : Ṗsh} {A : Ṫy Γ} {B : Ṫy (Γ ▷ A)} (b : Ṫm (Γ ▷ A) B) (x : now (Γ ▷ A))
      -> tmNow (app {B = B} (lam b)) x ≡ tmNow b x
β-now b x = refl

β-later : {Γ : Ṗsh} {A : Ṫy Γ} {B : Ṫy (Γ ▷ A)} (b : Ṫm (Γ ▷ A) B) (x : later (Γ ▷ A))
        -> tmLater (app {B = B} (lam b)) x ≡ tmLater b x
β-later b x = refl

η-now : {Γ : Ṗsh} {A : Ṫy Γ} {B : Ṫy (Γ ▷ A)} (f : Ṫm Γ (Π̇ A B)) (γ : now Γ)
      -> (fnNow (tmNow (lam {B = B} (app f)) γ) ≡ fnNow (tmNow f γ))
       × (fnLater (tmNow (lam {B = B} (app f)) γ) ≡ fnLater (tmNow f γ))
η-now f γ = refl , sym (tmNat f γ)

η-later : {Γ : Ṗsh} {A : Ṫy Γ} {B : Ṫy (Γ ▷ A)} (f : Ṫm Γ (Π̇ A B)) (γ : later Γ)
        -> tmLater (lam {B = B} (app f)) γ ≡ tmLater f γ
η-later f γ = refl


------------------------------------------------------------------------
-- 6. Choice fails: a surjection with no section
--
-- Two points stay apart in Y, but in Z they become equal later. Choosing a
-- preimage of each point now cannot be consistent with choosing one later.

Y Z : Ṗsh
now Y = Bool
later Y = Bool
res Y b = b
now Z = Bool
later Z = ⊤
res Z _ = tt

merge : Ṁap Y Z
atNow   merge b = b
atLater merge _ = tt
nat     merge _ = refl

merge-surjective : ((z : now Z) -> Σ (now Y) (λ y -> atNow merge y ≡ z))
                 × ((z : later Z) -> Σ (later Y) (λ y -> atLater merge y ≡ z))
merge-surjective = (λ z -> z , refl) , (λ _ -> true , refl)

no-section : ¬ (Σ (Ṁap Z Y) (λ s -> (z : now Z) -> atNow merge (atNow s z) ≡ z))
no-section (s , p) = true≢false (trans (sym (value true)) (value false))
   where
   value : (z : Bool) -> atLater s tt ≡ z
   value z = trans (sym (nat s z)) (p z)
   true≢false : ¬ (true ≡ false)
   true≢false ()
