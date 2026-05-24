// Build once:  typst compile ebook.typ
// Live reload: typst watch ebook.typ
// Output: ebook.pdf (next to this file)

#import "template.typ": *

#show: book.with(
  title: "Quiet Nights",
  author: "Matt Platts",
)

#cover(
  title: "Quiet Nights",
  subtitle: "The 90-second routine and gut-health protocol that calmed my reflux",
  author: "Matt Platts",
  cover-image: "assets/cover-v1.jpg",
)

#disclaimer-page()

#{
  show outline.entry.where(level: 1): it => {
    v(0.4em)
    set text(size: 11pt, weight: "semibold")
    it
  }
  outline(title: [Contents], depth: 1, indent: auto)
}

= Introduction

For [N] years, my evenings followed the same script.

[Open with a specific scene — what you ate, what time it was, what woke you
up at 2am. Specifics land; vague suffering doesn't. If the real story is
thin, keep it thin. Don't pad. Cut what isn't true.]

I tried what most people try: [list — antacid brands you actually bought,
sleeping wedged on pillows, cutting coffee, the trigger-food guessing game,
whatever else]. Some of it helped a little. None of it stuck.

What you're holding is the routine that actually quieted things down for me.
Three parts: a 90-second movement I do before each meal, a daily supplement
that supports the gut lining, and a slow shift in how I eat the rest of the
day. That's it.

#callout(title: "What this guide is")[
  A personal protocol, written down. Not a treatment plan, not a study, not a
  list of fifty things to try where maybe three might work. The 90-second
  routine came from a published case report. The supplement came from
  research on broccoli sprouts and the Nrf2 pathway. The food layer came
  from a slow, stubborn rebuild of how I eat. All three are credited
  properly at the end.
]

== Who this is for

People with mild-to-moderate heartburn who:

- Are tired of reaching for an antacid most nights
- Want a lifestyle path before, or alongside, prescription medication
- Are willing to do something small, every day, for a few weeks before judging it

== Who this is _not_ for

If any of the following sound like you, close this guide and call a doctor. I
mean it. Not because I'm being cautious for legal reasons (although I am),
but because nothing in here is appropriate for any of them:

- Difficulty or pain when you swallow
- Vomiting blood, or stools that look black or tarry
- Weight you didn't mean to lose
- Chest pain, or pain spreading to your arm or jaw
- A diagnosis of Barrett's esophagus, peptic ulcer, hiatal hernia, or H. pylori
- Symptoms that are getting worse, not better

== About medication

If you're on prescription medication — particularly a PPI like omeprazole,
esomeprazole, or pantoprazole — *do not change anything* based on what's in
here. Coming off PPIs the wrong way causes rebound acid hypersecretion, which
is real and miserable. If you and your doctor decide together to try
tapering, you'll do it under their supervision. Nothing in this guide
changes that.

== What you'll find next

#callout(title: "The shape of the book")[
  - *Chapter 2* — the 90-second pre-meal routine, with diagrams.
  - *Chapter 3* — broccoli sprout extract (sulforaphane): what it is, how
    I take it, and what the research actually says.
  - *Chapter 4* — the slow food layer: the 30-plant idea, fermented foods,
    and what I removed and added back in.
  - *Chapter 5* — a tracker to print, fill in, and bring to your doctor at
    your next appointment.
  - *Chapter 6* — credit to the researchers whose work made any of this
    possible.
]

Read it in order or skip ahead. But don't skip Chapter 5 if you want to know
whether this is doing anything for you.

= The routine

== How to do it

The routine has two positions and one rule: chew in position one, swallow in
position two.

#figure(
  image("assets/diagrams/position-01-kneeling.jpg", width: 85%),
  caption: [Position one. Kneel upright on a low platform about six inches
    (15 cm) high. Take a normal mouthful and chew it the way you'd chew
    anything — no special instructions here.],
)

#figure(
  image("assets/diagrams/position-02-head-down.jpg", width: 85%),
  caption: [Position two. Lower yourself forward: forearms flat on the floor
    in front of you, backs of the hands facing up, head resting gently on
    your hands. Knees stay on the platform. Your head is now lower than your
    stomach. Swallow from here.],
)

The whole sequence takes about 90 seconds for a normal-sized bite. You'll do
it once per mouthful. Yes, it feels odd. Yes, you'll feel self-conscious in
front of other people. That part fades.

== When to do it

== What to expect in the first week

#red-flag[
  *Stop and see your doctor* if you experience pain swallowing, vomit blood,
  pass black or tarry stools, lose weight without trying, or have chest pain.
  These are not reflux symptoms — they need real medical attention.
]

= The second layer: sulforaphane

After [N weeks] of doing the routine, my reflux was [much improved / down to
the occasional bad night / gone most evenings]. I wasn't all the way there
though, and I wanted to know whether anything I could add would push it the
rest of the way. That's how I ended up reading about broccoli sprouts.

== What sulforaphane actually is

Sulforaphane is a small sulfur-containing molecule the body uses to switch
on a gene regulator called Nrf2. Nrf2 tells your cells to produce more of
their own antioxidant and detoxification machinery. Sulforaphane itself
isn't an antioxidant — it's the messenger telling your body to make more
of its own.

The plant doesn't store sulforaphane directly. It stores an inactive
precursor called _glucoraphanin_ alongside an enzyme called _myrosinase_.
When you damage the plant — by chewing a sprout, by chopping a floret —
the two meet and within seconds you get sulforaphane.

The catch: heat destroys myrosinase. Steamed or boiled broccoli has the
precursor sitting in it with no enzyme to activate it, so most of its
theoretical sulforaphane is never made. Raw sprouts work. Properly
formulated supplements (glucoraphanin paired with active myrosinase) work.
A bowl of boiled broccoli florets, mostly, doesn't.

== Why broccoli sprouts, not broccoli

In 1997, Jed Fahey, Yuesheng Zhang, and Paul Talalay at Johns Hopkins
published a paper in _PNAS_ showing that three-day-old broccoli sprouts
contain roughly 10 to 100 times more glucoraphanin per gram than the
mature vegetable, depending on the cultivar. That single finding is why
every modern sulforaphane supplement is built around sprouts and not
florets. You'll often see "20 to 50 times" quoted online — that's a fair
midpoint of Fahey's range, not a separate study.

== The honest evidence base

I'm going to be straight with you because the wellness internet isn't.

There is *no published randomised controlled trial of sulforaphane for
acid reflux specifically*. None. If anyone tells you otherwise, ask them
for the citation.

What there is:

- A small Japanese trial (Yanaka and colleagues, _Cancer Prevention
  Research_, 2009) put 48 _H. pylori_-positive adults on 70 g/day of
  broccoli sprouts for 8 weeks. The sprout group showed reductions in
  markers of _H. pylori_ infection. Critically, those markers returned to
  baseline two months after the sprouts stopped. The sprouts suppressed
  the infection. They did not eradicate it.

- A 2015 Korean trial (Chang and colleagues, _Gut and Liver_) of broccoli
  sprout extract for 4 weeks found *no* reduction in _H. pylori_ density.
  The authors did, however, measure a reduction in gastric mucosal lipid
  peroxidation — a marker of oxidative damage to the stomach lining. So
  whatever sulforaphane is doing in the upper gut, it isn't just bacterial.

That's the body of human evidence on stomachs and sulforaphane. The rest
is mice, cells in dishes, and proposed mechanisms.

I included it in my own routine because, mechanistically, switching on
the body's antioxidant defences in the upper gut sounded like it might
take the edge off whatever inflammation reflux was creating. After
[N weeks] of adding it, I noticed [INSERT — calmer mornings? less burning
at the back of the throat? no obvious shift but stuck with it because the
side-effect profile is mild?]. Take that for exactly what it is: n of 1.

== How I take it: Sproutly

#callout(title: "What I use")[
  *Sproutly* broccoli sprout extract capsules — two capsules with
  breakfast, every day. Their formula pairs glucoraphanin (the precursor)
  with active myrosinase from sprouts plus a mustard-seed booster, which
  matches what the research suggests is the more useful delivery format.
  About 30 mg of bioactive sulforaphane per daily serving. [Edit to match
  what you actually take, including any periods you cycled off.]
]

A few practical notes if you're going to try it:

- Look for products that pair *glucoraphanin with active myrosinase*. Some
  supplements deliver pre-formed sulforaphane, which is unstable and
  degrades in heat and moisture. Glucoraphanin plus myrosinase is the
  more reliable form.

- Individual response varies more than you'd expect. Sulforaphane
  absorption appears to depend partly on your gut bacteria, and the
  amount actually getting into your bloodstream can vary by 5 to 10
  times between two people taking the same dose. Don't assume you're a
  non-responder if you don't notice anything in the first month.

- Take it with food, ideally with some fat. It absorbs better that way.

- Don't take it *instead* of anything. Take it alongside the routine and
  whatever you and your doctor have already agreed on. This is the
  layer, not the foundation.

== What this is not

Sulforaphane is not a cure for anything. The supplement industry sells it
adjacent to claims about cancer, heart disease, autism, and Alzheimer's.
The underlying research on those topics is genuinely interesting and
genuinely preliminary. If you decide to add it to your routine, do it
because the biological logic is sound and the side-effect profile is
mild — not because someone on Instagram told you it would change your
life.

#red-flag[
  *Talk to your doctor first* if you are on prescription medication,
  taking blood thinners, pregnant, breastfeeding, or have a thyroid
  condition. Cruciferous compounds can interact with anticoagulants and
  thyroid medications.
]

= The third layer: a calmer way of eating

The routine handled the mechanics of swallowing. The supplement supported
the lining of the gut. The third piece mattered as much as either of
them: what I ate, how often I ate it, and how varied it was.

This is the slowest of the three. It is also the part I'm most stuck
with — the kneeling slips if I get lazy, the supplement stops when I run
out, but the food changes have stayed.

== The 30-plant target

The idea: in any given week, try to eat 30 different plant species.

It traces to the American Gut Project — McDonald and colleagues,
_mSystems_, 2018 — a citizen-science cohort of about 11,000 people. The
researchers compared the 42 people in the cohort eating more than 30
plant species a week against the 43 eating fewer than 10. The high-plant
group had measurably more diverse gut microbiomes. The number 30 was an
analytical cutoff for comparing extremes — *not* a clinically tested dose.

Tim Spector and ZOE popularised it. That's how the number ended up on
Instagram. It's a useful heuristic. It's not a prescription. The real
point is variety, not a magic threshold.

#callout(title: "What counts as a plant")[
  - Vegetables, fruits, whole grains, legumes, nuts, seeds, herbs, and
    spices all count.
  - Different varieties count separately: red onion and white onion = two.
  - A pinch of cinnamon counts. A teaspoon of cumin counts.
  - Highly processed flours and refined sugars don't count, even if they
    started life as a plant.
]

I keep a tally on the fridge for the first month of any new attempt and
then stop counting. The point isn't the number. The point is that the
act of counting forces variety onto the shopping list.

== Fermented foods

The strongest single piece of human evidence on fermented foods came out
of the Sonnenburg lab at Stanford. Wastyk and colleagues (_Cell_, 2021)
ran a small randomised trial — 36 healthy adults, 18 per arm, ten weeks.
One group worked up to six servings a day of fermented foods: yoghurt,
kefir, kimchi, kombucha, fermented cottage cheese, vegetable brine
drinks. The other group worked up to a high-fibre diet.

The fermented-food group showed a steady increase in gut microbial
diversity and a drop in 19 inflammatory proteins, including IL-6. The
high-fibre group, surprisingly, didn't show increased diversity at
all — though the immune response varied by whether the participant's
baseline microbiome was already diverse enough to ferment the fibre.

The honest read of that study:

- It's small. Eighteen people per arm. Don't treat it as settled science.
- Participants worked up to six servings a day, which is more than most
  people will manage day-to-day.
- It's the best human evidence we have on the question, and it's enough
  for me to keep fermented foods in my daily intake.

What I eat: [INSERT — kefir most mornings? yoghurt at lunch? kimchi with
dinner? sauerkraut on whatever?]. None of it tasted great at first. Most
of it does now.

== What I removed (and what came back in)

I cut [INSERT — coffee? alcohol? late dinners? specific trigger foods?]
hard at the start, expecting one of them to be the smoking gun. None of
them was. What actually helped was [INSERT — eating earlier? smaller
portions? slower meals? something else?].

Six months in, I was able to bring [INSERT — coffee? wine? spicy food?]
back into rotation without symptoms, as long as the rest of the routine
held. That surprised me. I'd written some of those off.

#callout(title: "What I keep out anyway")[
  Even six months in, a few things stay out most of the time. [INSERT
  your actual list — be specific. Patterns that work as examples:
  late-night meals after 8pm, deep-fried food, large alcohol portions,
  fizzy drinks on an empty stomach.]
]

== A note on what's not in this chapter

I'm not going to give you a low-FODMAP elimination plan, a histamine
protocol, or a list of trigger foods to avoid. The evidence for those
patterns in reflux specifically is thinner than people pretend, and the
psychological cost of food anxiety is real and underappreciated. What
you've just read is the slower, more boring approach. It's the one that
stuck for me.

If you want a name for the eating pattern this ended up as, it's roughly
Mediterranean. Lots of vegetables. Plenty of olive oil. Fish a couple of
times a week. Beans and lentils. Smaller portions of meat. Very little
ultra-processed food. There's observational evidence that this pattern
is associated with less reflux (Mone and colleagues, _Diseases of the
Esophagus_, 2016), and a retrospective study from Northwell Health
(Zalvan and colleagues, _JAMA Otolaryngology_, 2017) found that
laryngopharyngeal-reflux patients on a plant-based Mediterranean diet
plus alkaline water had outcomes comparable to patients on PPIs. Don't
read that second study as proof the diet replaces medication — it was
retrospective, two different patient groups across different years, with
the diet bundled with alkaline water. Read it as: this dietary pattern
shows up in the peer-reviewed literature alongside symptom improvement,
not just in wellness Instagram.

= Tracking progress

The next four pages are blank trackers. Print them, fill them in, and share
them with your doctor at your next appointment.

= Credit where it's due

I synthesised this protocol from other people's work. Here is who.

== Karrfalt 2022 — the kneeling routine

#citation[
  The pre-meal positional technique in chapter 2 is adapted from a case
  report by Karrfalt E, published in _Cureus_ in 2022 ("A Self-Reported
  Cure of Chronic Gastroesophageal Reflux Disease" — PMC9106553). The
  author cured his own reflux via a positional protocol validated with pH
  and manometry testing. This guide is a practical walkthrough of how I
  incorporated that idea into daily life.
]

== Fahey, Zhang, Talalay 1997 — broccoli sprouts vs broccoli

#citation[
  Fahey JW, Zhang Y, Talalay P. _Proceedings of the National Academy of
  Sciences USA_, 1997 ("Broccoli sprouts: An exceptionally rich source of
  inducers of enzymes that protect against chemical carcinogens" —
  PMID 9294217). Established that three-day-old broccoli sprouts contain
  roughly 10 to 100 times the glucoraphanin of mature broccoli, depending
  on the cultivar. The reason chapter 3 talks about sprouts rather than
  florets.
]

== Yanaka 2009 — the H. pylori suppression trial

#citation[
  Yanaka A, Fahey JW, Fukumoto A, et al. _Cancer Prevention Research_,
  2009 — PMID 19349290. Randomised controlled trial: 48 _H. pylori_-positive
  adults received 70 g/day of broccoli sprouts (≈420 µmol glucoraphanin)
  or alfalfa-sprout placebo for 8 weeks. The sprout group showed reductions
  in urea breath test, stool antigen, and serum pepsinogen markers. Those
  markers returned to baseline two months after treatment stopped.
  Suppression, not eradication. Not a GERD study.
]

== Chang 2015 — the negative trial worth knowing about

#citation[
  Chang YW, Jang JY, Kim YH, et al. _Gut and Liver_, 2015 —
  PMC4477992 / PMID 25287166. Double-blind randomised trial of broccoli
  sprout extract (1,000 µg sulforaphane twice daily) for 4 weeks in 89
  patients. Did *not* reduce _H. pylori_ density. Did reduce gastric
  mucosal lipid peroxidation. Cited in chapter 3 deliberately — including
  studies that didn't work matters.
]

== Wastyk 2021 — fermented foods and inflammation

#citation[
  Wastyk HC, Fragiadakis GK, Perelman D, Sonnenburg JL, Sonnenburg ED,
  Gardner CD, et al. _Cell_, 2021 — PMID 34256014. From the Sonnenburg
  lab at Stanford. Randomised parallel-arm trial, n=36 (18 per arm), 10
  weeks. A high-fermented-food diet increased gut microbial diversity
  and decreased 19 inflammatory proteins including IL-6. Small but the
  best human evidence to date on the topic.
]

== McDonald 2018 — the 30 plants idea

#citation[
  McDonald D, Hyde E, Debelius JW, et al. _mSystems_, 2018 —
  PMC5954204 / PMID 29795809. The American Gut Project. Observational
  cohort of about 11,000 people. People eating more than 30 plant species
  per week (n=42) had more diverse gut microbiomes than those eating
  fewer than 10 (n=43). The "30 plants" target popularised by Tim Spector
  and ZOE traces back to this paper. Observational — correlation, not
  causation. The 30 was an analytical cutoff for comparing extremes, not
  a clinically tested dose.
]

== Zalvan 2017, Mone 2016 — Mediterranean diet and reflux

#citation[
  Zalvan CH, Hu S, Greenberg B, Geliebter J. _JAMA Otolaryngology — Head
  and Neck Surgery_, 2017 — PMC5710251. Retrospective chart review:
  laryngopharyngeal-reflux patients on a plant-based Mediterranean diet
  plus alkaline water (n=99) compared to patients on PPIs (n=85). 62.6%
  vs 54.1% achieved ≥6-point reduction in the Reflux Symptom Index over
  6 weeks. Retrospective, not an RCT — different patient groups across
  different years, self-reported adherence, and the diet was bundled
  with alkaline water so the dietary contribution can't be isolated.

  Mone I, Kraja B, Bregu A, et al. _Diseases of the Esophagus_, 2016 —
  PMID 26175057. Cross-sectional study. Adherence to a Mediterranean
  dietary pattern was associated with lower GERD risk.
]

== My results were my own

#citation[
  Reading the same papers I read will not necessarily give you the same
  results. The protocol that worked for me is a synthesis of these
  researchers' work, my own n of 1, and a willingness to keep doing
  something quiet and boring for long enough to know whether it was
  working. Yours may differ. Talk to your doctor.
]
