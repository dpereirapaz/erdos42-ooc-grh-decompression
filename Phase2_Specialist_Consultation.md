# Phase 2 — Informal specialist consultations (REWRITTEN per David's real-world pattern)

**Philosophy (from David's own precedent, the Rosenfeld thread):** before any formal move,
send informal queries to experts in the relevant fields, linking the repository where all
progress is visible, apologizing for taking their time, and making clear the focus is the
ETHICS of the process — not publishing the mathematical result, even if it has value.
Questions stay "is it known?" and "does it matter?", co-authorship is offered once with no
pressure, and every email ends with "no need to reply" so the cost is explicitly optional.

**Key structural changes vs. the old draft:**
1. Informal-first, personal-tone emails — not institutional queries.
2. The ethics framing leads; the result is the pretext, the process is the subject.
3. The repo link carries the evidence (no attachments needed); only statements summary
   linked, never the full proof dump.
4. Explicit "I haven't submitted this anywhere" + "I won't name the result publicly until
   I've heard from people in the field."
5. Closing follow-up (if a specialist reports "known, never published"): a second short
   email so they don't spend more time, pivoting to the ethics questions that survived —
   this is the pattern of the Rosenfeld update.

---

## 2.1 Email A — optical codes / combinatorial design specialist

Subject: A Lean-verified connection to OOC capacity — mostly an ethics question

Dear [name],

I'm writing in a humble spirit. I'm not a coding theorist — I work in data & AI — and over
the last few weeks I've been testing, as a non-expert, how far an AI system can take
someone on a real open question. I picked Erdős #42 (Sidon sets, recently solved by
GPT-5.5 Pro with H. Sandhu) because of its connection to optical orthogonal codes.

The result is narrow, and it may well not be news to you. What is machine-checked is that
the standard bridge (no shared differences ⇒ auto/cross-correlation ≤ 1) holds in any
abelian group, and — using the recent proof, recompiled unmodified — that against ANY
maximal Sidon design in {1..N} a new non-interfering codeword of weight M always exists:
"one more user always fits", for every design, as a formal corollary. I assume the
correlation part itself is classical [Chung–Salehi–Wei 1989], and my first literature pass
confirms OOC constructions from Sidon sets already exist [Ruiz–Delgado–Trujillo 2020]. If
it's already known, a pointer would be very welcome.

Everything is here, including the AI-use declaration and where the AI went wrong along the
way: https://github.com/dpereirapaz/erdos42-ooc-grh-decompression

Why I'm really writing: my interest is ethical. Someone with no training in the field can
now reach a machine-checked result in a few days. That raises questions I usually discuss
in the abstract: how to disclose the AI's role, who is accountable for a proof its author
can't fully defend, how to avoid putting the burden of validation on people like you, and
how credit should work. I'd value your view on how to do this properly, starting with this
case.

On credit, to be clear: I'm not after any. Whatever merit this has belongs to the people
whose work it builds on, yours included. If you think the formalization angle deserves to
be published, I'd be delighted to do that with you, in whatever form and role you think
right. If you'd rather take it forward yourself, or think it isn't worth it, that's
perfectly fine too.

I haven't submitted this to any journal, preprint server or proof registry. I may mention
publicly that I've been working on an open problem with AI, but I won't name the problem
or the result until I've heard from people in the field.

Thank you for your time — and apologies for adding to the pile.

Best regards,
David
[CONTACT]

---

## 2.2 Email B — formal cryptography / verified crypto-library specialist

Subject: A verified GRH → point-decompression chain — mostly an ethics question

Dear [name],

Same spirit as above: I'm not a cryptographer. With an AI assistant I built a Lean 4 chain:
the certified GRH for Dirichlet L-functions (Lean FRO / Mathlib Initiative, Nov 2026 — NOT
recompiled by us) ⇒ least nonresidue ≤ (log p)² [LLS 2015; third-party Lean chain
recompiled: 18,455 tasks, 0 errors] ⇒ verified Tonelli–Shanks ⇒ elliptic-curve point
decompression, proven to succeed for EVERY prime p ≥ 5 within that budget. Validated on
P-256 / secp256k1 / P-384 / Wei25519 (401/401). I know this buys certification, not speed:
on standard curves n_p is 2–19.

It may well not be news to you — a pointer to anything similar would be very welcome.

Everything, including the AI-use declaration and the errors made along the way:
https://github.com/dpereirapaz/erdos42-ooc-grh-decompression

Why I'm really writing: my interest is ethical — see the paragraph in the previous email's
sibling; in short: disclosure, accountability for a proof its author can't fully defend,
not putting validation cost on people like you, and how credit should work. Your view on
doing this properly, starting with this case, would mean a lot.

On credit: not after any. Co-authorship offered if you see value; taking it forward
yourself or judging it not worth it is equally fine.

Nothing submitted anywhere; I won't name the result publicly until I've heard from people
in the field. No need to reply — and apologies for adding to the pile.

Best regards,
David
[CONTACT]

---

## 2.3 Follow-up email (the Rosenfeld pattern) — when a specialist reports "known"

Send within a few days of a reply like "this is known" (even better: "known but never
published because considered too weak"). Purpose: release them from spending more time,
and pivot the thread to the ethics research question.

Subject: Re: [same thread] — thank you, no need to look further

Dear Dr [name],

A short update, mainly so that you don't spend any time on my earlier message: [state the
outcome — e.g. a specialist in the field has told me the result was already known, though
never published because it was considered too weak. So there is nothing to check.]

I think the outcome is the interesting part, and it is why the ethical side matters to me.
Every step that could be automated worked. The AI produced the proof, the kernel accepted
it with only the standard axioms, and the agents searched the literature and flagged a
high risk that the result was already known. But no search could confirm it, because the
answer had never been written down. The only way left to find out was to ask people like
you — and I've learned that specialists now receive messages like mine almost every day.
The step that failed was exactly the one that pushed the cost onto experts.

That is what I'd like to study now, from the ethics side: why AI-assisted novelty checks
miss known results, how much of that comes from what never gets published and how much
from how agents search, and what could reduce the load on experts.

There's no need to reply. Apologies for adding to the pile, and thank you.

Best regards,
David

---

## 2.4 Logistics (updated)

- **Send order:** informal queries FIRST — before the formal phases 0–1 gates if David
  prefers the informal route (his own precedent says yes: "antes de mover nada formal").
  The v1.0 freeze still happens, but the specialist consultation no longer waits for it.
- **Repo must be reachable** to the recipients: if the pilot repo is not yet pushed
  publicly (phase 4), share a private/unlisted link or the zip — the emails promise
  "everything is here", so the link must work.
- Track replies below; 5-week deadline → publish as process material stating plainly
  whom we asked. Empty rows stay.

| Date | Specialist (A/B) | Reply summary | Effect on plan |
|------|------------------|---------------|----------------|
|      |                  |               |                |
