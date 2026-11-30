---
title: "ADI Master Architecture & Execution Specification"
version: "1.0"
status: "ARCHITECTURE_FREEZE_REVIEW"
document_id: "ADI-MASTER-v1.0"
source_original: "ADI_Master_Architecture_Execution_Spec_v1.0.tex"
date: "2026-11-27"
conversion: "format-only, normative status unchanged"
---

# ADI Master Architecture & Execution Specification — v1.0

**Status:** Architecture Freeze candidate, în review; nu autorizează implicit implementarea. **Bază:** 29 contracte conceptuale adoptate, T001–T014 adoptate, cerințele funcționale T015 confirmate cu detaliile T015 v0.1 încă propuse.

**Artefacte complementare:** [Implementation DAG](ADI_Implementation_DAG_v1.0.json), [Traceability CSV](ADI_Traceability_v1.0.csv), [T014 GUI](ADI_T014_GUI_Live_Prompt_Spec_v0.2.md), [T015 Onboarding](ADI_T015_Project_Onboarding_Import_Adoption_Spec_v0.1.md).

# Controlul documentului, autoritate și reguli de interpretare

Acest document consolidează arhitectura proiectului **ADI (Agentic Development Infrastructure)** pentru dezvoltare software autonomă, nesupravegheată în limitele delegării, utilizând un fork controlat *Gas City*, *Codex*, un GUI local și mecanisme independente de verificare. Este o **specificație de design și execuție**, nu dovada implementării și nu permisiunea implicită de a accesa proiectele reale.

**Limba normativă.** *TREBUIE* = condiție obligatorie; *NU TREBUIE* = interdicție; *POATE* = comportament permis; *PROPUS* = alegere tehnică ce necesită verificare la implementare. Orice modificare cu impact normativ folosește ierarhia de autoritate ADI-010 și o versiune nouă a contractului. În caz de contradicție, nu se adoptă tacit cea mai recentă afirmație a unui agent.

> **Statutul versiunii 1.0**
>
> Versiunea 1.0 este **un livrabil de consolidare, în stadiu de examinare a Master Specification**. ADI-001–029 și ADI-T001–T014 sunt consemnate ca adoptate anterior. Patru căi GUI de proiect și importul de specificații/audituri/setup-uri sunt cerințe funcționale explicite. Textul detaliat ADI-T015 v0.1 este încă identificat ca propunere neadoptată formal și nu devine automat normativ. Alegerea implementării nu este autorizată prin simpla generare a acestei versiuni.

## Reguli de precedență și registru de surse

Ordinea de autoritate este: (i) restricții superioare de securitate/operare și decizii ale proprietarului; (ii) contracte ADI adoptate și reviziile autorizate; (iii) specificații de proiect aprobate; (iv) ADR-uri și delegări aplicabile; (v) planuri aprobate; (vi) taskuri, documentație de implementare și instrucțiuni `AGENTS.md`; (vii) transcripturi, Goals, rezumate și ipoteze ale agentului. Gradele de încredere factuală, normativă și de execuție sunt **independente**. O sursă verificată factual poate avea autoritate normativă zero.

| **Sursă** | **Rol** | **Statut** |
| --- | --- | --- |
| Decizii ADI-001--029 | Contracte de comportament și autonomie adoptate | Normativ |
| ADI-T001--T013 | Arhitectură și ordine de implementare | Normativ |
| ADI-T014 v0.2 | GUI și prompt live, 24 teste GUI | Normativ, adoptat |
| ADI-T015 v0.1 | Four-mode onboarding, dosare/audituri, 24 teste ONB | Funcții confirmate; detalii propuse |
| Gas City `6dce31bbb68e31a95482815050a0ace951be47ce` | Revizie de referință inspectată, 27.11.2026 | Baseline de analiză, nu fork creat |
| Gas City `v1.5.1` | Release stabil observat la analiză | Alternativă de evaluat |
| Codex / `codex-acp` | Interfețe şi mecanisme de candidat | Integrare nedemonstrată |

## Domeniu și excluderi

**În domeniu:** creare/import/adopție de proiecte; specificații și obligații; DAG dinamic; Codex ACP; execuție locală sandboxată; steering în turn activ; Git bidirecțional; Beads/Dolt; dovezi și acceptare independentă; GEC, PCR și IID; GUI desktop-first; backup și restore; actualizări upstream controlate. **În afara domeniului inițial:** orchestrator alternativ separat, cloud pentru datele proiectului, chei API facturabile, credit auto-top-up, executarea proiectelor reale înaintea certificării pilotului, permisiune generală de execuție pe host, menținerea providerilor AI inutili și un editor WYSIWYG pentru prompturi. CLI poate exista pentru recovery intern, dar nu este interfață normală obligatorie.

# Obiectiv operațional și criterii de succes

ADI TREBUIE să continue orice progres justificat, autorizat și neblocat până când se produce una din stările globale legitime: `AUTONOMOUS_WAIT`, `HUMAN_BLOCKED` cu GEC valid, `COMPLETED` cu PCR ori `INFRASTRUCTURE_UNCERTAIN` cu IID. Blocajul unui task nu blochează lucrul independent. Deciziile umane se acumulează în **un singur document consolidat** după epuizare globală verificată; excepțiile sunt intervențiile critice de siguranță.

**Criteriul de produs:** operatorul poate crea și importa proiecte, furniza specificații, consulta audituri, urmări munca și dovezile, edita obiective persistente, trimite intervenții live, vedea rezultatul livrării, inspecta Git, rezolva blocaje și recupera o execuție **fără consolă**. Acțiunile critice sunt în același timp protejate în backend, indiferent de starea butoanelor din UI.

## Invariante fundamentale

| **Invariantă** | **Contract** |
| --- | --- |
| `INV-01` | Un singur scheduler autoritativ: Gas City extins; GUI și validatorii nu aleg independent ordinea globală de execuție. |
| `INV-02` | Workerul neîncredere nu poate scrie direct RoT, repository-ul Git oficial, jurnalul autoritativ, contractul normativ ori rezultatul propriei acceptări. |
| `INV-03` | Nicio mutație protejată fără identitate, capability, versiune de politică, precondiții și intent durabil. |
| `INV-04` | Un rezultat incert nu este confirmat, negat sau repetat orbește; este reconciliat cu realitatea observabilă. |
| `INV-05` | Nu există fallback nesigur la o garanție obligatorie, nici la permisiuni `full-access`, nici la provider plătit. |
| `INV-06` | `READY == empty` nu demonstrează epuizare globală; GEC este certificat independent pentru un scope/version. |
| `INV-07` | `PROMOTED` cere atât acceptare validă, cât și actualizare Git condițională confirmată și reconciliată. |
| `INV-08` | O cotă Codex indisponibilă generează așteptare, nu plata automată sau relaxarea testelor. |
| `INV-09` | Cerințele normative nu se schimbă prin mesaje Codex, Goals, `AGENTS.md` sau rezumate. |
| `INV-10` | Mesajul live injectat nu este echivalent cu instrucțiunea aplicată sau cu efectul verificat. |
| `INV-11` | Proiectul importat nu se execută la intake; sursa este capturată non-distructiv și considerată neîncredere. |
| `INV-12` | Fixture-urile persistente, inclusiv `fake_admin`, nu se șterg sub eticheta „date de test” fără contract și autoritate explicită. |
| `INV-13` | Testele protejate și reference oracle sunt independente de implementator. |
| `INV-14` | Stările `GEC`, `PCR` și `IID` reprezintă certificate/protocoale distincte, fără conversie implicită. |
| `INV-15` | Datele necunoscute sau vechi se afișează *unknown/stale*, niciodată *success* din absența evenimentelor. |
| `INV-16` | O operațiune revocată nu trece o frontieră protejată chiar dacă notificarea către worker întârzie. |

# Arhitectură de ansamblu

## Componente și responsabilități

| **Componentă** | **Responsabilitate și frontieră** |
| --- | --- |
| Operator GUI | React/TypeScript local, UI read models, prompt composer, intake, Git/verification/decisions. Nicio execuție de shell direct din frontend. |
| Typed Local API | Go/Huma/OpenAPI, autentificare, CSRF, DTO-uri, control request ID, read models, SSE + snapshot authoritative; nu este autoritate paralelă. |
| RoT / Policy Authority | Politici versionate și revocabile, capabilități, semnături/granturi și controlul schimbărilor fundamentale; acces OS separat. |
| Mutation Broker | Verificarea intențiilor, actorilor, precondițiilor, fencing, jurnalizare și efecte permise pentru CLI/API/GC/internal. |
| Gas City Core | Scheduler, graph.v2, readywork, dispatch, runtime, work record; extins, nu înlocuit de alt planificator. |
| Canonical Project Registry | Proiecte, contracte, obligații, decizii, versiuni, proveniență, scope și acceptare. |
| Beads/Dolt | Ledger-ul work graph; clase și revizii tipizate; tranzacțiile sale *nu* acoperă automat Git/FS. |
| Durable Operations / Evidence | Intenturi cross-system, rezultate incerte, snapshoturi, hashuri și referințe la dovezi protectate. |
| Codex ACP Adapter | Login ChatGPT, sesiuni, turnuri, subagenți, actualizări, live steering verificat; fără secrets în worker. |
| Usage Admission Gate | Verificarea contului, cotei incluse și controlului real contra creditelor plătite. |
| Worker Isolation | Procese neprivilegiate, tool sandbox, cgroup/namespace/seccomp/AppArmor și default network denied. |
| Git Integration Broker | Transfer de candidate, semnale durabile, ref compare-and-swap, promovare, snapshoturi și retention. |
| Independent Acceptance | Criterii protejate, evaluare deterministă/semantică, oracle extern și invalidări. |
| Global Progress Validator | Verifică frontiera explorării, GEC/PCR/IID fără a deveni al doilea scheduler. |
| Local Release Manager | Patch intake, migrare controlată, provenance/SBOM/release/restore și revalidări. |

## Fluxul unei modificări

```mermaid
flowchart TD
    A[Contract canonic aprobat și criterii verificabile]
    B[Gas City: DAG și admitere work item]
    C[Root of Trust + Mutation Broker + Sandbox + Usage Gate]
    D[Codex: candidat, snapshot și commit izolat]
    E[Verificare independentă + dovezi]
    F[Git Integration Broker: ref CAS + reconciliere]
    G[ACCEPTED / PROMOTED + DAG actualizat + GUI]
    A --> B --> C --> D --> E --> F --> G
```

## Regula unicității autorității

Gas City decide ce muncă poate fi programată; Policy Authority decide dacă o operațiune este permisă; storage-ul confirmă ce s-a persistat; oracle validează o afirmație de acceptare; Git broker confirmă promovarea. Niciunul nu poate prezenta o observație locală ca verdict global al altui domeniu. GUI numai afișează și inițiază operațiuni tipizate. Observabilitatea SSE este oportunistă, în timp ce evidențele operațiilor critice sunt persistente.

# Threat model și bootstrap al încrederii

| **Amenințare** | **Control obligatoriu** |
| --- | --- |
| Prompt injection din surse | Documentele importate și `AGENTS.md` nu conferă autoritate; parsing în sandbox cu proveniență. |
| Worker escaladează priviliegii | Separare UID/namespace, broker de efecte, policy gates, lipsa controlului asupra RoT/DB/Git oficial. |
| Bypass CLI sau script | Aplicație identică a autorizării la CLI/API/batch/internal; restricție OS la backenduri. |
| Sandbox nesting defect | PoC cu teste de egress/host filesystem/procese; *fail-closed*, fără dezactivarea AppArmor global. |
| Cost neașteptat | Login ChatGPT verificat, API key refuzat, provider-side credit restriction demonstrată, quota gate fail-closed. |
| Certificare fabricată | Oracle separat, evidence bindings, testele protejate nu pot fi editate de implementator. |
| Git ref rescris sau concurent | Repository candidat independent, ref expected SHA, commit identity, invalidare și reconcile. |
| Date de import malițioase | Archive path guards, symlink filtering, hooks/config Git inert la intake, niciun postinstall. |
| State partition/race | Fencing per principal/generație, conditional writes, single-writer scope, fail-closed la ambiguitate. |
| Leak de secrete în GUI/log | Sanitizare, storage protejat, redaction/retention, nicio afișare de token. |
| Upgrade periculos | Artefacte pin/hash, candidate izolați, migrări testate, nicio întoarcere la `Auto` nesigur. |
| Cleanup greșit | Provenance exactă și retenție pentru commituri, evidence, fixture-uri persistente și backups. |

## Bootstrap fără paradoxul „agentul își construiește singur încuietoarea”

**P0–P2** pot utiliza unelte deterministe și operații administrate local pentru a constitui RoT, sistemul de teste protejat și sandboxul. **Nu** se pornește un worker Codex cu drept de mutație asupra propriei infrastructuri de securitate. Ulterior, ADI poate propune și implementa modificări în propriul cod în clone izolate, dar acceptarea și promovarea componentelor de încredere rămân în frontiera autorizată separată. Acesta este un gate de bootstrap; nu o solicitare de aprobare manuală pentru fiecare task obișnuit.

## Mediu Linux și filesystem

Gazda principală țintă pentru validarea inițială: *Ubuntu 24.04 LTS / XFCE*, cu execuție locală. Se preferă un filesystem cu semantici POSIX necesare pentru Git, Dolt, lockuri și permisiuni. O montare NTFS/FUSE sau un path Synology nu este implicit eligibil pentru stocare autoritativă; trebuie testate locking, rename atomic, durabilitate, ownership, symlink și `fsync`. Dacă nu se demonstrează capabilitățile, ADI folosește un volum local eligibil, fără migrarea tacită a proiectelor utilizatorului.

# Model de date, identități și autoritate

## Obiectele de domeniu obligatorii

| **Entitate** | **Câmpuri/invariante esențiale** |
| --- | --- |
| Project | `project_id`, owner, lifecycle cycle, source lineage, trust/admission state, contract rev. |
| ContractVersion | ID, immutable hash, normative authority proof, effective-from, supersession. |
| Obligation | Stable ID, source/version, scope, constraints, criteria, dependencies, status, evidence. |
| WorkItem | Bead ID, obligation refs, required capabilities, expected state, workflow/root/attempt. |
| Session / Turn | Session + generation + turn ID, actor, parent/subagent, runtime identity, lifecycle. |
| MutationIntent | Operation ID, principal, capability, target, policy rev, precondition, effect scope, status. |
| PromptIntent | Delivery mode, target generation/turn, content hash, idempotency, delivery receipt. |
| GitCandidate | Repo/source SHA/tree, base SHA, review/verification IDs, promotion ref and intent. |
| Evidence | Artifact hash, producer/evaluator, subject identity, env, tests, fixture/protocol and expiry. |
| Blocker | Root cause ID, kind, affected obligations, autonomous alternatives, decision authority. |
| GEC/PCR/IID | Certificate kind, project/contract epoch, scope, validation proof and revocation rules. |

## Tipizarea operațiunilor protejate

O intenție mutabilă cu efect trebuie să includă, cel puțin, câmpurile următoare (numele sunt contract conceptual, schema wire se stabilește după auditul Huma/OpenAPI):

```
MutationIntent {
  operation_id, idempotency_key, principal_id, principal_generation,
  project_id, target_kind, target_id, action, capability,
  policy_version, expected_revision, expected_git_oid?,
  contract_version?, payload_hash, authorized_effect_scope,
  created_at, phase, observed_effects[], evidence_refs[]
}
```

**Tranziții:** `RECORDED` → `AUTHORIZED` → `DISPATCHING` → `CONFIRMED`, ori `REFUSED`/`UNKNOWN`/`RECONCILING`. `UNKNOWN` nu echivalează cu `FAILED`. O mutație cu rezultatul incert nu se retrimite fără probe de stare și fencing. Toți actorii, inclusiv GUI, CLI, import, cron/GC și controller, traversează aceeași frontieră.

## Versionare, revocare, consecvență

Autorizația este delimitată de versiunea politicii și generația actorului. Mutarea proiectului ori schimbarea permisiunilor invalidează operațiunile nerealizate care nu mai satisfac precondițiile. Modificarea RoT necesită canalul independent de upgrade, protejat de worker. Accesul *read-only* este permis în stările degradate doar dacă datele pot fi etichetate cu prospețimea și integritatea cunoscute.

# Specificația canonică și grafurile executabile

## Specificație, cunoaștere și tipuri de surse

Registrul canonic conține obligații normative separate de evidențe factuale și ipoteze. Se acceptă Markdown, LaTeX, configurații structurate și documente uzuale, cu hash și localizare precisă în surse. Datele extrase nu devin normative prin simpla parsare sau acceptare de către un model. `AGENTS.md`, Skills și Codex Goals sunt instrucțiuni/proceduri/context, nu contractul proiectului. Operatorul poate aproba modificări normative; agentul poate propune fără a se autoautoriza.

## Pipeline de admitere

1.  Capturează/identifică sursa și proveniența, fără execuția conținutului neîncredere.

2.  Clasifică autoritatea, vechimea, contradicțiile și incertitudinile.

3.  Extrage obligații cu ID stabil, criterii, constrângeri și non-obiective.

4.  Verifică acoperirea contractuală și dependențele, inclusiv condiționale și de acceptare.

5.  Materializează formule *graph.v2* și Beads numai pentru obligații admise.

6.  Leagă fiecare task de originea normativă și de dovezile necesare; nu șterge obligația prin ștergerea taskului.

Schimbările semantice ale contractului generează analiză de impact, replanificare și invalidarea selectivă a dovezilor afectate. Schimbările pur editoriale nu trebuie să invalideze dovada. Acest pipeline poate produce un *draft* când informația este incompletă; nu transformă ambiguitatea în cerință aprobată.

## Scheduler unic și modelul DAG

`readywork` selectează activități pregătite pe domeniile de stocare cunoscute, iar `dispatch` gestionează controlul workflowurilor. `sourceworkflow` limitează lansările live per sursă. Dependențele de implementare, verificare, acceptare și promovare sunt noduri/proprietăți tipizate; faptul că un task de cod s-a închis nu eliberează automat o sarcină care necesită un rezultat `ACCEPTED`. Descoperirea justificată de munca nouă se persistă, iar workstealing/fairness nu lasă proiectele independente neexecutate.

# Persistență, recuperare și operațiuni distribuite local

## Ce păstrăm din Gas City

Ledgerul *Beads/Dolt*, clasele de stocare, operațiunile condiționale și mecanismele existente de reconciliere sunt reutilizate. `GuardedBatcher` poate fi atomic pe anumite backenduri; o asemenea proprietate *nu* se extrapolează automat la `BdStore`, tool exec ori Git. Un commit Dolt de versiune nu este aceeași operațiune cu o tranzacție SQL ori un `git commit`. Modelul ADI separă planul operațiilor cross-system de efectele confirmate efectiv.

## Reconciliere obligatorie a efectelor parțiale

Pentru un transfer Git + actualizare ledger, secvența este *prepare intent*, verificare precondiții, efect Git condițional, recitire/confirmare Git, actualizare controlată Beads/Dolt, legare dovezi și închidere intent. Dacă procesul moare după Git dar înaintea ledgerului, recuperarea citește Git și reface numai partea rămasă. *Retry-ul orb este interzis.* O eroare cu efect necunoscut nu este sinonimă cu faptul că operațiunea nu a avut efect.

```
PERSISTED_INTENT  -> CHECK_PRECONDITIONS -> APPLY_EFFECT -> OBSERVE_EFFECT
        |                    |                  |                |
        +--> REFUSED        +--> REFUSED         +--> UNKNOWN --> RECONCILE
                                                               |
                           CONFIRMED <------------------------+
```

## Backupul reprezintă întregul proiect

Un recovery point consistent acoperă referințe și obiecte Git, Beads/Dolt și schemele lor, contractele și politicile ADI, evidențele, intenturile incomplete, fișierele/snapshoturile, fixture-urile, manifestul de versiune și metadatele relevante runtime. Se verifică consistența logică între subansamble și integritatea criptografică atunci când este necesar. **Mentenanța Dolt sau existența unui commit Git nu este backup.**

Restore se testează într-un mediu separat înainte de a marca versiunea ca recuperabilă. Nu se face o „reparare” distructivă a singurei copii corupte. Un restart preflight determină starea reală, grupează blocajele și permite continuarea muncii independente doar când aceasta este sigură. Restaurarea unei versiuni vechi nu repune în vigoare autorități revocate.

# Runtime Codex, izolare și politică financiară

## Adaptor și funcționalități de probat

Candidatul tehnologic este `codex-acp` conectat la Codex App Server, cu autentificare prin contul ChatGPT existent. ACP v1/v2 și suportul efectiv pentru *steering*, transmisia statusurilor, subagenți, recoverable session IDs, turnover și permisiunile sandbox se testează pe versiuni fixate. **Providerul ACP upstream Gas City verificat folosește ACP v1 și așteaptă un idle boundary pentru `Nudge`; nu se presupune că implementează deja live steering.**

## Trei frontiere de executare

1.  **Control plane:** RoT, Beads/Dolt oficiale, contract, evidențe și Git oficial protejate de privilegiile workerului.

2.  **Session plane:** adaptor ACP și Codex App Server, autentificare ChatGPT izolată și comunicație autorizată către backendul AI.

3.  **Tool plane:** subprocesele de shell/build/test generate de agent rulează în sandbox fără acces la credentiale sau proiecte nerelevante, cu rețea blocată implicit.

Propunerea de implementare este Podman rootless + sandbox nativ Codex (bubblewrap/seccomp) + systemd/cgroups acolo unde compatibilitatea o permite. Niciun mecanism nu se consideră verificat înaintea testelor efective de nesting, AppArmor, mounts, UID/GID, procese copil și network egress pe sistemul țintă. `permission_mode=unrestricted`, full access, dezactivarea AppArmor sau expunerea socketului Docker nu sunt fallbackuri acceptabile.

## Gate financiar în fața oricărui consum AI

**Regula de cost este zero cheltuieli suplimentare.** `auth/status=authenticated` singur nu dovedește că sesiunea folosește abonamentul ChatGPT ori că plata este interzisă. Admiterea verifică identitatea contului, metoda de autentificare, politica de credit-use aplicabilă, disponibilitatea cotei incluse și compatibilitatea modelului. Folosirea cheilor `OPENAI_API_KEY`/`CODEX_API_KEY`, a gatewayurilor facturabile, a cumpărării de credite și a auto-top-up este interzisă.

Câmpul `ordinary_usage_allowed` poate fi absent; procentele de quota și data resetării nu constituie rezervare atomică a dreptului de utilizare. Controlul local trebuie combinat cu o **interdicție reală a consumului de credite aplicată de furnizor**, demonstrată end-to-end. Dacă această protecție nu poate fi confirmată pentru calea de autentificare folosită, execuția AI unattended rămâne blocată. Testele locale deterministe pot continua independent. `AUTONOMOUS_WAIT` este rezultatul normal al unei cote temporar epuizate, nu GEC și nu justificare pentru omiterea unui review.

## Limitarea resurselor și supraviețuire la crash

Fiecare worker are quota de procese/memorie/CPU, identitate și deadline. Restartul sesiuniilor nu dublează prompturile și nu pierde intenturile. Dacă providerul moare după acceptarea unei comenzi, rezultatul este `UNKNOWN` până la verificarea recepției, nu `FAILED` implicit. Mai mulți workeri ce folosesc același cont împart gate-ul de consum și limitele autorizate. Acest mecanism limitează admiterea solicitărilor, fără a crea un al doilea scheduler.

# Operator GUI: contract normativ T014

## Principiu

GUI-ul este interfața normală pentru toate operațiunile cotidiene. Se reutilizează preferabil dashboardul React/TypeScript existent în Gas City, împreună cu API-ul tipizat și streamingul disponibil. Ecranele upstream read-only nu sunt prezentate ca suport existent pentru prompturi; compositorul și mutațiile protejate se construiesc explicit. GUI rămâne local-first, desktop-first și administrabil fără shell. Accesul loopback *nu* înlocuiește autentificarea; se impun CSRF, origin protection, autentificare și autorizație pe server.

| **Ecran** | **Elemente și operații obligatorii** |
| --- | --- |
| Overview | Stare globală, proiecte, activity, worker count, quota, timp de observare, atenții și degradări. |
| Projects | Create/import/maintain, listă, onboarding, contract/obligation coverage și exec readiness. |
| Project Detail | Scope, decizii, DAG, workstreams, progres și validarea criteriilor. |
| Sessions | Agenți/roluri, session generation, turn, subagenți, status/prospețime și flux de lucru. |
| Session Workspace | Transcript structurat live, tool calls, Prompt Studio, receipts și editarea obiectivului persistent. |
| Work / DAG | Dependențe tipizate, blockers, readiness, cauze și frontieră de explorare. |
| Verification | Contracte, candidate, teste, dovezi, rezultate `PASS/FAIL/BLOCKED/UNKNOWN`. |
| Git | Oficial vs candidate, snapshoturi, diffuri, conflicte, signals, promotions. |
| Decisions | GEC, PCR, IID, cauze deduplicate, Human Resolution Document și rezoluții parțiale. |
| Activity / Audit | Timeline filtrabilă pe ID, operațiuni, refuzuri și efecte incerte. |
| Settings | Preferințe, health credențiale fără secret, politici autorizate și retention. |

## Prompt Studio: trei obiecte diferite

1.  **Live instruction (steer):** mesaj suplimentar în *turnul activ*; nu înlocuiește retroactiv instrucțiuni de sistem.

2.  **Next-turn message:** comandă păstrată pentru următoarea limită de turn permisă, fără pornirea tacită a altui turn.

3.  **Ongoing objective revision:** versiune nouă a obiectivului operațional persistent, cu diff, autoritate și analiză de impact. Nu modifică normativ contractul fără aprobare.

Acțiunile vizibile sunt distincte: **Intervene now**, **Queue next turn**, **Edit ongoing objective**, **Save for next turn**, **Save & steer now**, **Pause affected work**, **Stop / Cancel** și **Propose contract change**. Fiecare are țintă explicită: project/session/generation/turn/work item și impactul așteptat. Fără WYSIWYG; editor text-first cu diff și draft autosave.

## Protocol de delivery live

| **Stare prompt** | **Semnificație și dovadă** |
| --- | --- |
| `DRAFT` | Numai în editor, netrimis; poate fi modificat. |
| `RECORDED` | Serverul a autorizat și persistat intentul cu idempotency key. |
| `QUEUED` | Mesajul așteaptă limita permisă; nu este considerat livrat. |
| `DISPATCHING` | Cererea se transmite către sesiunea/generația identificate. |
| `INJECTED` | Adaptorul confirmă inserția în turn activ, dacă poate dovedi. |
| `OBSERVED` | Un eveniment din Codex cu message ID corespunde intentului. |
| `FALLBACK_REQUIRED` | Turnul nu mai acceptă mesajul; nu se pornește implicit altul. |
| `REJECTED` | Politica ori capabilitatea refuză operațiunea. |
| `UNKNOWN` | Efectul este incert după timeout/restart; reconciliere obligatorie. |
| `SUPERSEDED` | Mesajul nelivrat a fost înlocuit legal, fără ștergerea istoricului. |

**Intervene now** trebuie să fie o operațiune cu semantica *current turn only*; dacă turnul a devenit idle, adaptorul trebuie să raporteze eșec/`FALLBACK_REQUIRED`, nu *startedNewTurn*. `codex-acp` documentează extensia `_session/steering` și `idleBehavior=promptRequired`; compatibilitatea versiunii alese se testează în PoC. Unele instrucțiuni persistente pot fi schimbate numai la idle/compaction; GUI spune adevărul, nu promite rescriere de system prompt în zbor.

## Salvare și injectare sunt două rezultate diferite

La *Save & steer now*, obiectivul operațional nou este mai întâi versionat și persistat, apoi diferența aplicabilă este transmisă către turnul activ. UI arată două rezultate independente: *objective saved* și *steer injected/observed*. Dacă al doilea eșuează, primul rămâne în evidență. Un steer primit nu garantează că un subprocess deja lansat a fost întrerupt; revocările de securitate blochează efectele ulterioare la frontiera brokerului.

## Proaspăt, incomplet, degradat

SSE indică schimbări rapide, dar nu este jurnalul autoritativ. Reconectarea reface snapshotul și receipturile persistente. GUI nu deduce *idle* dintr-un stream tăcut. Vizibilitatea include momentul observației, sursa informației și interpretarea statusului. Stările inaccesibile se marchează `UNKNOWN` sau `STALE`; utilizatorul poate examina diagnosticul fără a căuta manual în loguri. Controlul keyboard-only, contrastul, focusul, explicațiile textuale și exportul sanitizat sunt criterii de acceptare.

# Project Onboarding: patru fluxuri GUI (T015)

## Model unificat de proiect

GUI TREBUIE să expună exact patru căi de inițiere: **Create New Project**, **Import Agentic Project**, **Import Legacy Project** și **Continue / Maintain Project**. Primele două categorii *agentic/legacy* sunt despre proveniență; *continue/maintain* este despre scopul preluării. Domeniul intern utilizează un singur model și un singur scheduler, fără patru motoare separate.

| **Cale** | **Obligații de intake** |
| --- | --- |
| New Project | Poate începe cu idee, documente parțiale și fără cod. Specificația este draft până la autoritate; arhitectura și planul preced execuția. |
| Agentic Import | Preia cod, Beads, Goals, planuri, prompturi, transcripturi și artefacte cu proveniență; *reported done* nu devine *accepted*. |
| Legacy Import | Recunoaștere non-distructivă, audit al codului/tests/setup, reconstrucția spec ca draft; codul observat nu este cerință normativă. |
| Continue / Maintain | Fixează release/commit, scope de mentenanță, regresii, debt; PCR anterior rămâne valabil pentru ciclul anterior. |

## Project Intake Dossier

Onboardingul oferă import incremental de surse locale, arhive și URL-uri Git autorizate, plus catalog de specificații, ADR-uri, audituri, rapoarte de test, issue trackers, toolchains, CI, lockfiles, scheme de date, setup-uri, runbooks și artefacte de release. Sunt afișate *present / missing / optional / disputed / not applicable*, sursa, hashul, versiunea, dată/vechime, sensibilitatea și statutul. Nu se cer parole sau tokenuri ca documente. Auditurile reconstruite de ADI rămân marcate *derived draft* până la verificare/acceptare. Materialele lipsă se solicită motivat și consolidat; nu se blochează activități independente.

## Secvența wizardului

**Propunere P0-R1, încă neadoptată în detaliile T015:** înaintea capturii este permisă exclusiv o previzualizare minimală de metadate ale sursei, fără parsare activă, fără execuție și fără acces la secrete. Inventarul de conținut, detectarea riscurilor din fișiere și reconcilierile detaliate se efectuează doar pe snapshotul izolat.


1.  Selectarea uneia dintre cele patru căi, cu reatașare idempotentă la proiect existent când este cazul.

2.  Alegerea sursei, previzualizare minimă de metadate, apoi captura unui snapshot identificabil; originalul rămâne nemodificat.

3.  Import de materiale și previzualizare detaliată exclusiv din snapshot: duplicate, avertismente, semnale de secrete, submodule/LFS și date lipsă.

4.  Recunoaștere **read-only, fără executare** a scripturilor de proiect.

5.  Audit și reconciliere a afirmațiilor, faptelor, cerințelor, contradicțiilor.

6.  Proiectarea obligațiilor, DAG-ului și criteriilor de acceptare.

7.  Evaluarea mediului într-un sandbox aprobat, fără credentiale sensibile propagate.

8.  Admitere în execuție numai după gates de autoritate, izolare, cost și pilot.

Fiecare pas poate fi salvat și reluat din GUI. Un proiect poate rămâne în starea `DRAFT`/`INVENTORIED`/`SPEC_RECONCILING` fără permisiunea de execuție. *Import completed* **nu** înseamnă `READY_FOR_EXECUTION`.

## Protecție specială la import

Arhivele malițioase (path traversal, symlink escape, zip bomb, fișiere de tip neașteptat) sunt refuzate sau tratate izolat. Metadata `.git`, hooks, filters, Git config, `postinstall`, database migrations și conținutul README nu se execută din greșeală în proces privilegiat. Nu se activează global `safe.directory=*`. Accesul la rețea, submodule sau registry este autorizat explicit pentru operația respectivă. Datele provenite din alte platforme agentice nu conferă drept de reluare a aceleiași sesiuni Codex; continuitatea se reconstruiește din obligații și dovezi verificate.

## Stări de onboarding

`DRAFT`, `SNAPSHOT_CAPTURED`, `INVENTORIED`, `AUDIT_IN_PROGRESS`, `SPEC_RECONCILING`, `ENVIRONMENT_PROBED`, `PLAN_VERIFIED`, `READY_FOR_EXECUTION`, `BLOCKED`, `QUARANTINED`. Tranzițiile au precondiții și efecte durabile, iar admiterea este un verdict tipizat, nu o schimbare manuală de etichetă. Detaliile T015 sunt în continuare supuse aprobării normative separate.

# Integrarea Git și sincronizarea bidirecțională

## Trei spații de încredere Git

1.  **Authoritative Repository:** referințe oficiale și obiecte protejate de principalul de control.

2.  **Integration Repository:** verifică și integrează candidate în carantină, după criterii de acceptare.

3.  **Worker Repositories:** clone independente, care pot folosi worktree-uri interne fără a expune `git common dir` protejat.

Un `git worktree` partajează obiecte și referințe Git cu repository-ul-mamă; nu reprezintă izolare OS pentru worker. Provizionarea upstream Gas City poate fi reutilizată, dar crearea se face în domeniul workerului sau într-o copie fără acces de scriere la refs oficiale. `git clone --shared` / alternates sunt evitate inițial dacă introduc riscuri pentru integritate și retenție.

## Semnale în ambele direcții

| **Direcție** | **Semnale** | **Efect** |
| --- | --- | --- |
| Git → ADI | `WORKTREE_CHANGED`, `INDEX_CHANGED`, `REF_ADVANCED`, `REF_REWRITTEN` | Reevaluează state, dependențe, snapshoturi și dovezi. |
| Git → ADI | `MERGE_CONFLICT`, `INTEGRATION_BASE_CHANGED`, `PROTECTED_REF_VIOLATION` | Înregistrează cauza și blochează efectele incompatibile. |
| ADI → Git | `WORKSPACE_PREPARE`, `SNAPSHOT_REQUESTED`, `CANDIDATE_SUBMITTED` | Creează/identifică candidate și salvează WIP. |
| ADI → Git | `INTEGRATION_REQUESTED`, `PROMOTION_AUTHORIZED`, `CLEANUP_AUTHORIZED` | Execută operațiile prin broker și verifică efectul. |

Semnalele sunt prompt transmise și durabile unde afectează autoritatea/consistența. Hooks Git și filesystem watchers (ex. inotify) sunt surse de observație, nu frontieră de securitate. Overflow/restart implică rescan și reconciliere. Fără a executa hookuri din surse neîncredere. Semnalele informative nu întrerup nejustificat workerii independenți; semnalele safety-critical împiedică noile efecte la broker chiar dacă livrarea către agent întârzie.

## Snapshoturi de muncă necomisă

În workspace-urile agentice se permit staging controlat și un jurnal timestamped al modificărilor, cu snapshoturi recuperabile. `git add` nu este backup. Filtrul exclude credentiale, secrete, artefacte interzise și date de producție. Nu este necesar un commit la fiecare salvare. Cleanup-ul urmărește identitatea tentativei, reachability, evidence și fixture-urile persistente.

## Promovare protejată

Etapele sunt `CANDIDATE_SUBMITTED` → `QUARANTINED` → `VERIFYING` → `ACCEPTED` → `PROMOTING` → `PROMOTED`. Ref update utilizează *expected old OID* și, unde aplicabil, condiția fast-forward. Schimbarea bazei între verificare și promovare determină invalidarea/reverificarea dovezilor afectate. Un merge fără conflict textual nu este dovadă de compatibilitate semantică. O promovare parțială Git/DB este reconciliată înaintea unui retry. Un worker nu poate accepta și promova propria schimbare.

# Independent Verification, Acceptance și Evidence

## Stadiile rezultatului

**Contract de progres:** `IMPLEMENTING` → `SUBMITTED` → `VERIFYING` → `VERIFIED` → `ACCEPTED` → `PROMOTED`. Eșecurile, reevaluările și invalidările sunt ramuri explicite, nu conversii silențioase la succes. Închiderea unui Bead nu satisface singură obligația de acceptare și nu autorizează promovarea.

## Structura obligatorie a dovezii

Un Evidence Record conține project ID, obligation/task ID, Git candidate tree/commit, base SHA, contract version și criterii, test suite/version, mediu și toolchain, identitatea fixture-urilor, actor producător, evaluator independent, rezultat `PASS/FAIL/BLOCKED/UNKNOWN`, time și referințe la artefactele brute/sanitizate. Dovezile expirate ori incompatibile sunt invalidate explicit; schimbarea bazei Git nu invalidează nejustificat teste independente de acea bază.

## Separarea responsabilităților

Implementatorul poate rula teste și propune rezultate. Evaluatorul are identitate și acces diferite, primește candidate imutabile ori snapshoturi protejate și nu poate folosi aceeași principalitate pentru a falsifica independența. **ADI Acceptance Validator** verifică determinist dovada precondițiilor, actorul, criteriile și aplicabilitatea rezultatului. Un verdict LLM poate fi probă semantică, dar nu este singura condiție de acceptare a unei schimbări critice. Criteriile normative și protected acceptance suite sunt modificate numai prin autoritate separată.

## Evaluare proporțională cu riscul

Schimbările minore pot necesita doar testele deterministe corespunzătoare; autentificarea, autorizarea, Git promotion, data recovery, sandbox și codul de RoT necesită verificări adversariale independente. `pass_with_findings` nu ignoră constatări critice. Dacă quota AI epuizată blochează review obligatoriu, rezultatul rămâne `BLOCKED` până la revenirea cotei sau verificarea echivalentă independentă legitimă. Nu se slăbește criteriul doar ca să continue pipeline-ul.

## Oracle independent

Pilotul și componentele critice sunt certificate de un reference oracle protejat, în afara domeniului de scriere al implementatorului și al fork-ului supus testului. Acest oracle verifică invariabile observabile: ref oficial neschimbat fără autorizare, exact-once effective promotion, GEC justificat, restore consistent, quota denied, fixture retention. Oracle nu este un al doilea scheduler.

# Global Progress, GEC, PCR și IID

## Stări globale de proiect

| **Stare** | **Consecință** |
| --- | --- |
| `PROGRESSING` | Work eligibil existent/în derulare; continuă toate ramurile autorizate. |
| `RECONCILING` | Efecte incerte sau store state trebuie verificate și reparate. |
| `AUTONOMOUS_WAIT` | Condiție externă viitoare, ex. reset quota, fără nevoie de decizie umană. |
| `HUMAN_BLOCKED` | Epuizare globală dovedită; document GEC și decizii consolidate. |
| `COMPLETED` | Toate obligațiile aplicabile satisfăcute; produce PCR. |
| `INFRASTRUCTURE_UNCERTAIN` | Observabilitate/autoritate insuficiente; IID, nu GEC. |

## Global Exhaustion Certificate

Un GEC valid este specific `project_id`, `contract_version` și *progress epoch*. Validatorul verifică: acoperirea obligațiilor, consistența DAG și a stocării, inexistența lucrului executabil ori în zbor cu impact relevant, investigarea frontierei de explorare permise, explicarea tuturor blocajelor, absența rezolvărilor autonome eligibile și diferențierea față de așteptare normală/incident. Certificatul se publică doar când revizia/epoch-ul de stare nu a fost invalidat concurent. Niciun agent nu poate emite GEC numai prin închiderea activităților sale.

## Exploration Frontier Registry

Explorează numai ipoteze justificate de obligații, defecte, teste și incertitudini relevante. Pentru fiecare direcție se păstrează scop, dovadă, rezultat, cost/risc, închidere și condiția de redeschidere. Redenumirea unui task ori repetarea aceleiași propuneri nu reînnoiește bugetul de explorare. Nu se pretinde demonstrabilă inexistența tuturor activităților imaginabile; epuizarea este relativă la contractul și regulile de descoperire autorizate.

## Human Resolution Document

După GEC, ADI produce un singur document cu scop, progres, obligații restante, cauze fundamentale deduplicate, alternative analizate, impact, recomandări și rezoluțiile cerute. Operatorul poate furniza **rezoluții parțiale**; cele valide se aplică tipizat și deblochează imediat subgrafurile eligibile. Deciziile nerezolvate rămân în registru, fără o nouă cerere individuală. O decizie care contrazice o politică de autoritate superioară se refuză cu explicație și nu produce mutație tacită.

## Project Completion Record

PCR atestă închiderea tuturor obligațiilor aplicabile și existența dovezilor valide, fără inventarea de optimizări opționale interminabile. Un ciclu nou de mentenanță creează obligații și versiuni proprii, **nu șterge** PCR-ul versiunii anterioare. Un proiect `COMPLETED` nu este `HUMAN_BLOCKED`.

## Infrastructure Incident Dossier

IID se emite la incertitudine de infrastructură, încălcări de securitate ori imposibilitatea de a demonstra siguranța. Include efectul, componentele afectate, observații și date protejate, acțiunile de izolare și condiții de reluare. Incidentele critice pot necesita intervenție imediată; această excepție nu autorizează întreruperea generală pentru fiecare blocaj de dezvoltare obișnuit.

# Observabilitate, privacy, fixtures și retenție

Fiecare eveniment relevant conține identificatori de proiect/work item/sesiune/turn/operation, timestamp, actor, severitate, sursă și stare de confirmare. Jurnalul simplu SSE/JSONL best-effort este pentru interfață/telemetrie, nu singurul mecanism durabil de autoritate. **Nu se colectează sau exportă tokenuri, parole, conținut de credential store ori date de producție fără scop/autorizare**. Redaction nu trebuie să distrugă legătura de proveniență; o dovadă secretă poate fi reprezentată prin hash/referință protejată.

Fixture-urile sintetice persistente (inclusiv `fake_admin` sau alte conturi de test) se clasifică după *rol operațional*, *proveniență* și *mediu*. Faptul că sunt sintetice nu le face temporare. Politica de cleanup trebuie să consulte retenția și eventualele dependențe de regresie. În caz de incertitudine, se conservă și se raportează.

# Upstream governance și distribuție

Fork-ul păstrează remote-ul upstream, licențele și proveniența, dar preia schimbările Gas City selectiv: *detect → classify → isolated candidate → ADI contract tests → protected promotion*. Categorii de divergență: `UPSTREAM_UNMODIFIED`, `UPSTREAM_PATCHED`, `ADI_EXTENDED`, `ADI_REPLACED`, `DISABLED`, `REMOVED`. Un provider interzis nu este reintrodus prin merge automat.

Pentru garanții obligatorii se preferă modul efectiv `Require` ori echivalent fail-closed, niciodată `Auto` cu fallback către cale nesigură. Un override invalid într-o politică critică nu înseamnă permiterea implicită. Release-urile sunt versiuni ADI imutabile cu manifest ce conține commituri upstream, patch ledger, `codex-acp`/Codex, Go/Bazel, Beads/Dolt, schema versions, contract versions, evidențe, hashes și SBOM. Migrarea este testată întâi pe copii; rollback este permis numai dacă compatibilitatea schemei este dovedită. O schimbare care invalidează certificările declanșează reevaluarea lor.

# Contractul API: suprafețe conceptuale

Aceste operațiuni definesc obligații de domeniu, nu rute HTTP definitive; schema exactă va fi generată după auditul API-ului Gas City. Toate mutațiile sunt tipizate, auditate și autorizate server-side. *GET/read* expune prospețime și degradare. SSE este un canal de sincronizare oportunist; clientul reia din snapshot+sequence după reconnect.

| **Operațiune** | **Precondiții / rezultat așteptat** |
| --- | --- |
| `CreateProjectDraft` | Identitate operator; proiect creat fără execuție și cu revizie inițială. |
| `AttachProjectSource` | Sursă capturată în carantină, cu hash și provenance. |
| `ImportProjectMaterials` | Attach incremental documente, statut de încredere separat. |
| `BeginProjectAssessment` | Audit autorizat, non-executabil până la sandbox admission. |
| `ProposeObligations` | Plan și cerințe candidate; nu `NORMATIVE` automat. |
| `ReviewProjectAdmission` | Verdict read-only sau autorizație executabilă după gates. |
| `ReadProjectGraph` | Snapshot DAG versionat, blockers și readiness. |
| `ReadSessionStream` | Snapshot + cursor, SSE și stale/unknown semantics. |
| `RecordPromptIntent` | ID+hash+capability+target generation și obiectiv version. |
| `SteerActiveTurn` | *Current-turn-only*; receipt explicit și fără new turn implicit. |
| `QueueNextTurn` | Intent durabil, livrat la frontieră autorizată. |
| `ReviseOngoingObjective` | Versionare, diff, impact, fără alterare normativă. |
| `RequestPauseOrCancel` | Stop de efecte viitoare, best-effort pentru procese deja active. |
| `SubmitGitCandidate` | Commit/tree immutable, base/owner și admission. |
| `PromoteAcceptedCandidate` | Condiții de autoritate + current-ref CAS + reconcile. |
| `ReadEvidenceAndDecisions` | Rezultate verificabile, GEC/PCR/IID și cauze. |
| `ApplyHumanResolutions` | Rezoluții tipizate parțiale; deblochează numai subgrafuri legitime. |

# Planul de implementare și graf de dependențe

Execuția este definită de **49 de work packages** (W001–W049), cu dependențe aciclice și condiții de ieșire. Rolurile responsabile și persoanele custodiene trebuie atribuite explicit înainte de execuția fiecărui pachet; nu sunt deja codificate în DAG. Faza reprezintă un grupaj pentru observabilitate, **nu un lock global waterfall**. Activitățile fără dependențe neîndeplinite trebuie să poată avansa în paralel. `ADI_Implementation_DAG_v1.0.json` este companionul structural, *design-only*; nu activează automat niciun worker.

**P0-R1 CANDIDATE:** această revizie pregătește închiderea constatărilor din audit, dar rămâne în `ARCHITECTURE_FREEZE_REVIEW`. W001–W005 și preflight-ul gazdei necesită încă dovezi proprii.

## Milestone-uri și gates

| **Fază** | **Obiectiv** | **Condiție de trecere** |
| --- | --- | --- |
| `P0` | Architecture freeze | Decizii, source ledger, baseline candidate, test mapping, mediu/probleme inventariate. |
| `P1` | Controlled fork + GUI mock | Fork la SHA fixat, build/test local, mock cu date sintetice; cleanup verificat. |
| `P2` | Trust bootstrap | RoT, broker, oracle și izolarea OS demonstrate înaintea agenților neîncredere. |
| `P3` | State + project operations | Contracte, Beads/Dolt, Git, acceptance, GUI read models și intake non-distructiv. |
| `P4` | Codex + live GUI | ACP steering și auth verificate; quota/credit ban + sandbox; activare doar după gates. |
| `P5` | Autonomous lifecycle | Discovery bounded, GEC/PCR/IID, human resolutions, semantic invalidation. |
| `P6` | Disposable pilot | Fault injection, adversarial suite și oracle independent certificate. |
| `P7` | Release candidate | Upstream policy, reproducible build, runbooks, real-project admission guard. |

## Correctiv P0-R1: delimitarea probelor Codex și a acceptării

**Acest paragraf este o propunere de corecție a planului în stadiul `ARCHITECTURE_FREEZE_REVIEW`; nu autorizează execuția.** `W028` este exclusiv o probă ACP offline/fake, fără login, fără turn AI și fără executarea uneltelor unui agent real. `W029` poate verifica logica de admitere și răspunsuri simulate, iar `W030` trebuie să demonstreze protecția financiară provider-side pentru calea de autentificare aleasă. `W033` demonstrează izolarea subproceselor cu procese sintetice. Orice intervenție Codex într-un turn real, inclusiv prin `W031`, este interzisă până când `W030` și `W033` sunt acceptate. `W034` rămâne gate-ul execuției unattended.

`W017` include obligatoriu brokerul OS efectiv (`W015`) și evidence store-ul protejat (`W016`). `W023` poate construi și demonstra controlul Git pe referințe sintetice, dar nu poate promova în repository-ul oficial înainte ca validatorul independent `W024` să fie instalat și să valideze promovarea. `W037` este precondiție pentru controllerul `W041`, GUI-ul final `W040` și pilotul `W043`. `W032` validează componente GUI; acceptarea `GUI-01..24` end-to-end aparține și lui `W040/W042`, iar `ONB-01..24` se validează la componentele relevante și în `W027/W043/W049`, fără a transforma detaliile propuse T015 în norme.

## Fences și execuția timpurie a GUI

GUI-ul cu date sintetice din W009 poate fi executat înaintea activării Codex și a izolării complete, **doar** fără privilegii asupra datelor oficiale. Intake read-only poate fi dezvoltat independent de model, dacă parserul și snapshottingul sunt izolate. `W034` este gate-ul de activare Codex unattended și depinde explicit de `W030` (blocare cost), `W033` (izolare), `W031` (session lifecycle) și `W024` (acceptare). `W049` este gate-ul pentru proiecte reale și depinde de certificarea pilotului și release.

## Trei gates externe neomise

1.  **Sandbox PoC:** compatibilitatea reală Codex/ACP și container/seccomp/AppArmor/FS pe Linux țintă.

2.  **Financial PoC:** imposibilitatea efectivă a consumului de credite plătite pe calea ChatGPT aleasă.

3.  **Independent certification:** oracle-ul și toate testele critice trec pe pilotul dispensabil.

Dacă un gate extern rămâne blocat, ADI continuă analiza și lucrul independent conform DAG; *nu* scade standardul pentru a marca artificial progres.

# Testare obligatorie, evaluare și criterii de release

## Matrice de testare

| **Suită** | **Contract** | **Rezultat necesar** |
| --- | --- | --- |
| Unit/Static | Go/Bazel, TypeScript | Compilare, typecheck, lint, formatting, dependency pin. |
| API/Contract | Frontend/Go | DTO și operațiuni tipizate concordante; read-only refuzat la backend. |
| Storage/Crash | Beads/Dolt/Git | Reconciliere, idempotence, fencing și restore valid. |
| Security Negative | RoT/sandbox/credential | Tentative de bypass și leakage refuzate. |
| GUI Interaction | T014 | `GUI-01`--`GUI-24` obligatorii. |
| Onboarding | T015 functions | `ONB-01`--`ONB-24` drept ținte de test; statusul normativ T015 se păstrează distinct. |
| Global Lifecycle | T007 | GEC/PCR/IID corecte, fără work starvation sau infinite discovery. |
| Quota/Spend | T009 | Backend gate real și interdicție credit-use demonstrată. |
| Pilot Oracle | T011 | Rezultat certificat independent, adversarial fault cases. |
| Release/Upgrade | T012 | Manifeste, migration, rollback guard, no unsafe fallback. |

## Release gating

O versiune ADI pentru proiecte reale cere simultan: (i) toate invariantelor critice satisfăcute; (ii) zero test critical failing/unknown neautorizat; (iii) contracte și surse versionate; (iv) restore efectiv testat; (v) quota/credit restriction dovedită; (vi) izolarea workerilor; (vii) oracle independent; (viii) manifest hash/SBOM; (ix) API GUI pentru operațiile uzuale; (x) revocarea accesului când oricare dintre dovezile critice devine invalidă. **Un scor global de testare nu compensează un singur test critic nesatisfăcut.**

# Plan de operațiuni și runbooks minime

Operatorul are din GUI: *Start/Resume Project*, *Pause Affected Work*, *Cancel Turn*, *Intervene now*, *Inspect Evidence*, *Apply Resolutions*, *Backup/Restore Status* și *Diagnose*. O oprire globală nu anulează automat datele. Runbookul de recovery impune citirea stării, verificarea efectelor, revalidarea permisiunilor și abia apoi resume. În regim incident, partea afectată poate fi izolată imediat; restul proiectelor continuă dacă frontiera lor de siguranță este independentă.

# Riscuri și elemente de demonstrat la implementare

| **ID** | **Aspect nerezolvat/demonstrabil** | **Gate și acțiune autorizată** |
| --- | --- | --- |
| `R-01` | Codex ACP v1/v2 și steer active-turn pe versiunea fixată | PoC W028/W031, no accidental turn start. |
| `R-02` | Backend care garantează zero spend suplimentar | W029/W030; refuz unattended dacă nu poate fi dovedit. |
| `R-03` | Compatibilitate Podman/Codex sandbox/AppArmor | W014/W033; fail-closed, fără global bypass. |
| `R-04` | POSIX pe NTFS/FUSE/Synology | W005; stocare autoritativă pe volum validat. |
| `R-05` | Atomicitate între Beads/Dolt, Git, FS | W020--W023; intents/reconciliation. |
| `R-06` | Adaptarea dashboardului upstream la API protejat | W009/W025/W032; test end-to-end GUI. |
| `R-07` | Model formal al normativității T015 | Validare și adopție separată a detaliilor T015 v0.1. |
| `R-08` | Upstream release SHA final vs baseline inspectat | W002/W007; selecție la implementare și hash fix. |
| `R-09` | Protecția reală a oracle/review pe gazda locală | W006/W017; adversarial OS test. |
| `R-10` | Compatibilitate versiuni DB/migrări și rollback | W021/W046; migrare în copie, rollback numai sigur. |

# Condițiile de închidere a specificației

O revizie viitoare a Master Specification trebuie să păstreze registrul deciziilor, să descrie motivul modificării, autoritatea care a aprobat-o, impactul asupra work packages și asupra dovezilor, precum și un changelog. Niciun marker `ADOPTAT` nu este inferat automat din faptul că testele proiectate au fost scrise. Invers, un test neimplementat nu schimbă retroactiv statutul unei decizii conceptuale aprobate.

# Registrul contractelor ADI-001–029

Registrul conține sinteze operaționale ale deciziilor aprobate. În caz de discrepanță între sinteză și decizia-sursă aprobată, se aplică procedura de reconciliere a autorității, nu o reinterpretare de către agent.

| **ID** | **Subiect** | **Normă sintetizată** | **Test** |
| --- | --- | --- | --- |
| `ADI-001` | Autonomie hibridă delimitată | Progres autonom în autoritatea delegată; intervenție numai după epuizare globală. | `GEC-01` |
| `ADI-002` | Descoperire justificată de activități | Obligațiile, defectele și dovezile pot genera sarcini noi cu proveniență. | `GEC-02` |
| `ADI-003` | Judecăți delegate și decizii normative | Alegerea tehnică delegată este autonomă; alegerea nedelegată se consolidează. | `SPEC-02` |
| `ADI-004` | Acceptare independentă | Implementatorul nu certifică singur rezultatul său. | `VAL-01` |
| `ADI-005` | Stare canonică și Git bidirecțional | Stare persistentă versionată și semnale Git-agent cu autoritate unică. | `GIT-04` |
| `ADI-006` | Recuperare și idempotency | Efectele incerte sunt reconciliate; nu se reexecută orbește. | `REC-01` |
| `ADI-007` | Least privilege și izolare | Permisiuni OS aplicate independent de prompturile agentului. | `SEC-01` |
| `ADI-008` | DAG dinamic tipizat | Dependențe explicite și lipsa înfometării sarcinilor independente. | `GEC-03` |
| `ADI-009` | Stări globale distincte | PROGRESSING / RECONCILING / AUTONOMOUS_WAIT / HUMAN_BLOCKED / COMPLETED / INFRASTRUCTURE_UNCERTAIN. | `GEC-06` |
| `ADI-010` | Autoritate revocabilă și ierarhică | Politici versionate, precedență și revocarea autorității. | `AUTH-03` |
| `ADI-011` | Cunoaștere cu proveniență | Nu se confundă afirmații, fapte verificate și decizii normative. | `SPEC-03` |
| `ADI-012` | Acceptare deterministă și semantică | Gates verificabile și dovezi aplicabile, nu simplu verdict LLM. | `VAL-02` |
| `ADI-013` | Separare control / worker | Procese, resurse și credențiale izolate; limite impuse. | `SEC-02` |
| `ADI-014` | Promovare Git protejată | Candidat→acceptat→promovat; fără mutație directă a branchului oficial. | `GIT-01` |
| `ADI-015` | Observabilitate protejată | Diagnostic, audit și evidențe fără scurgerea secretelor. | `OBS-01` |
| `ADI-016` | Intervenție umană consolidată | Un document de decizii numai la blocajul global, cu excepția incidentelor. | `GEC-11` |
| `ADI-017` | Onboarding și obligation coverage | Admiterea proiectului urmează auditul surselor și DAG validat. | `ONB-24` |
| `ADI-018` | Guvernanță arhitecturală | ADR-uri și fitness functions protejate; schimbări motivate. | `ARCH-01` |
| `ADI-019` | Integritate supply chain | Proveniență, dependențe fixate, release gates. | `UP-10` |
| `ADI-020` | Control plane verificat | Teste de fault injection inclusiv pentru infrastructura ADI. | `TEST-01` |
| `ADI-021` | Pilot dispensabil independent | Nicio execuție pe proiect real înaintea certificării pilotului. | `TEST-02` |
| `ADI-022` | Autoritate sigură la partiționare | O partiție nu permite doi deținători valizi ai aceleiași autorități. | `AUTH-04` |
| `ADI-023` | IID distinct de GEC | Incidentele infrastructurii au dosar și protocol separat. | `GEC-05` |
| `ADI-024` | Root of Trust independent | RoT protejat și upgrade autorizat independent de worker. | `SEC-03` |
| `ADI-025` | Frontieră de explorare delimitată | Investigare justificată și convergență; fără activități infinite. | `GEC-17` |
| `ADI-026` | Intenturi cross-system durabile | Fencing / reconciliere a efectelor parțiale între Git, DB, FS. | `REC-02` |
| `ADI-027` | Dependențe condiționale semantice | Invalidare selectivă a dovezilor când se schimbă contractul sau baza. | `VAL-03` |
| `ADI-028` | Dovezi și fixture-uri protejate | Date sintetice persistente inclusiv fake_admin; retenție și redaction. | `ONB-22` |
| `ADI-029` | PCR separat, fără muncă artificială | Finalizarea este certificată și nu redeschide opțiuni infinite. | `GEC-06` |

# Registrul tehnologic ADI-T001–T015

| **ID** | **Decizie / statut** | **Rezumat contractual** | **Work** |
| --- | --- | --- | --- |
| `ADI-T001` | Fork controlat Gas City + Codex ACP <br> ADOPTAT | Go/Gas City core; una singură instanță scheduler; Codex login ChatGPT, fără API facturabil. | `W007` |
| `ADI-T002` | Cleanup verificat pe dependențe <br> ADOPTAT | Disable→audit→remove cu regresii; nu minimizare mecanică a fișierelor. | `W011` |
| `ADI-T003` | Autoritate unificată și mutații tipizate <br> ADOPTAT | Intent durabil și enforcement la domeniu/persistență/execuție. | `W013` |
| `ADI-T004` | Izolare Linux, sandbox și credențiale <br> ADOPTAT | Trei frontiere; nested Podman/Codex trebuie demonstrate fără fallback full access. | `W014` |
| `ADI-T005` | Persistență, recovery, verified restore <br> ADOPTAT | Beads/Dolt păstrate; cross-system reconcile; backup dincolo de Dolt maintenance. | `W021` |
| `ADI-T006` | Evidence și acceptare independentă <br> ADOPTAT | Faze independente de implementare, verificare, acceptare, promovare și invalidare. | `W024` |
| `ADI-T007` | Progress global și GEC <br> ADOPTAT | Nu se echivalează coada READY goală cu epuizarea; intervenții consolidate. | `W036` |
| `ADI-T008` | Git bidirecțional și promovare <br> ADOPTAT | Repo oficial izolat; workspaces separate, snapshots, signals, CAS ref. | `W023` |
| `ADI-T009` | Cost zero suplimentar <br> ADOPTAT | Quota admission fail-closed + protecție reală provider-side; fără cumpărare credite. | `W030` |
| `ADI-T010` | Specificație canonică → obligații <br> ADOPTAT | Contract protejat distinct de AGENTS.md, Beads, Goals și rezumate. | `W018` |
| `ADI-T011` | Independent harness și pilot <br> ADOPTAT | Validare adversarială, oracle protejat, pilot real dar dispensabil. | `W045` |
| `ADI-T012` | Upstream, versioning și releases <br> ADOPTAT | Backport selectiv, proveniență, migrare controlată și gates anti-degradare. | `W046` |
| `ADI-T013` | Implementare dependency-driven <br> ADOPTAT | Gates de autoritate și securitate înaintea Codex unattended; DAG, nu waterfall. | `W001` |
| `ADI-T014` | Operator GUI și live prompt <br> ADOPTAT | GUI desktop-first; live steer și revizie persistentă separate; receipts observabile. | `W032` |
| `ADI-T015` | Creare/import/mentenanță proiect <br> FUNCȚII CONFIRMATE; DETALII ÎN REVIZUIRE | 4 intrări vizibile; audit/spec/setup intake; reguli de adopție încă în review. | `W026` |

# DAG complet: work packages și condiții de acceptare

Dependențele au identități stabile. Lista este sortată topologic și verificată automat în fișierul JSON companion. Dependențele sunt *precondiții*, nu recomandări editoriale.

| **ID** | **Fază** | **Work Package** | **Depends on** | **Dovada de ieșire** |
| --- | --- | --- | --- | --- |
| `W001` | `P0` | Registru decizii, surse și versiuni | — | Deciziile și statusurile sunt trasabile; fără presupuneri normative |
| `W002` | `P0` | Gas City baseline SHA + inventar release | `W001` | Commit fixat, licențe, toolchain și release hash documentate |
| `W003` | `P0` | Inventar KEEP/HARDEN/EXTEND/DISABLE/REMOVE | `W002` | Fiecare componentă relevantă are owner și justificare |
| `W004` | `P0` | Matrice contracte→teste și oracle design | `W001` | 29 concepte + T001–T015 mapate la teste verificabile |
| `W005` | `P0` | Preflight Linux/FS/identitate/cost | `W001` | Capabilități observate, limite POSIX/NTFS și blocaje definite |
| `W006` | `P1` | Oracle independent protejat, bootstrap | `W004` `W005` | Oracle/testele protejate nu sunt modificabile de worker |
| `W007` | `P1` | Fork controlat la SHA fixat | `W002` `W003` | Build sursă reproducibil și upstream păstrat read-only |
| `W008` | `P1` | Bazel local și test suite baseline | `W005` `W007` | Teste upstream executabile local, gaps catalogate |
| `W009` | `P1` | GUI mock local read-only | `W007` `W008` | Cockpit utilizabil cu date sintetice, fără backend privilegiat |
| `W010` | `P1` | Pilot sintetic și scenarii adversariale | `W004` | Specificație și oracle extern definite înainte de run |
| `W011` | `P1` | Cleanup provider și funcții inutile | `W003` `W007` `W008` | Disable, audit dependințe, regresie; fără eliminări oarbe |
| `W012` | `P2` | Root of Trust și identități | `W006` `W008` | Politici, semnături/autoritate revocabile, separare OS |
| `W013` | `P2` | Mutation intents + enforcement typed | `W012` | CLI/API/internal/GC nu pot ocoli aceeași autoritate |
| `W014` | `P2` | PoC izolarea Linux/nested sandbox | `W005` `W012` | Podman/namespace/AppArmor/seccomp verificate fail-closed |
| `W015` | `P2` | Broker OS de efecte protejate | `W013` `W014` | Workerul nu scrie direct în RoT, Beads, Git oficial |
| `W016` | `P2` | Jurnal și evidence store protejate | `W012` `W013` | Evidence imutabilă logic, redaction, tamper detection |
| `W017` | `P2` | Suite negative de autoritate și sandbox | `W006` `W013` `W014` `W015` `W016` | Bypass adversarial refuzat pe brokerul W015 și evidence store W016 reale; teste independente |
| `W018` | `P3` | Contract canonic și obligation registry | `W013` `W016` | Obligații versionate cu autoritate și proveniență |
| `W019` | `P3` | Compilation obligations→Formula v2 DAG | `W011` `W018` | DAG tipizat, coverage și dependențe condiționale |
| `W020` | `P3` | Beads/Dolt fenced state și op journal | `W008` `W013` `W016` | CAS conditional, pending unknown, replay fără dublare |
| `W021` | `P3` | Backup și restore multi-store | `W017` `W020` | Restore din copii izolate, fixture + evidențe validate |
| `W022` | `P3` | Repository worker izolate + snapshots | `W015` `W016` `W020` | Fără write referințe oficiale; recuperare WIP |
| `W023` | `P3` | Git signals, candidate admission, promotion | `W013` `W022` | Broker Git și CAS pe referințe sintetice, candidate admission; PROMOTION reală dezactivată până când W024 certifică gate-ul independent |
| `W024` | `P3` | Independent acceptance validator | `W016` `W017` `W018` `W023` | Implementatorul nu acceptă/promovează singur; gate independent de promovare protejată demonstrat |
| `W025` | `P3` | GUI proiecte și activitate persistentă | `W009` `W018` `W020` | UI arată stări reale, fresh/stale, no shell |
| `W026` | `P3` | Onboarding 4 fluxuri + intake sandbox | `W015` `W018` `W025` | Surse snapshot read-only, fără scripts/hook-uri |
| `W027` | `P3` | Audit/assessment și spec reconciliation | `W019` `W026` | Dosar import cu fapte/draft/ambiguități și plan |
| `W028` | `P4` | Codex ACP steering / app-server offline PoC (fake only) | `W008` `W014` | Doar protocolul/capabilitățile v1/v2 analizate și testate cu fake/replay, fără login sau turn de model AI; live probe numai după W030+W033 |
| `W029` | `P4` | Admitere cont/quota Codex | `W015` `W028` | Validare metodă ChatGPT și logică quota cu mock; citirile reale de account status necesită autorizare separată, fără turn AI |
| `W030` | `P4` | Protecție efectivă contra creditelor plătite | `W029` | Control provider-side contra creditelor plătite demonstrat pentru contul/calea aleasă; dacă indisponibil, fail-closed și W031 blocat |
| `W031` | `P4` | Codex turn lifecycle + live steer durabil | `W013` `W020` `W028` `W029` `W030` `W033` | Real live turn și steer numai după W030+W033; no accidental new turn, receipts, restart reconciliation |
| `W032` | `P4` | GUI Prompt Studio și versiuni obiectiv | `W025` `W031` | GUI Prompt Studio și diff/status; teste GUI componente; acceptarea GUI-01..24 end-to-end se finalizează la W040/W042 |
| `W033` | `P4` | Sandbox tool subprocess + credențiale | `W014` `W017` `W028` | Sandboxul tool subprocess și frontiera credențialelor demonstrate cu procese fake, fără consum de model AI |
| `W034` | `P4` | Admission activare Codex unattended | `W024` `W030` `W031` `W033` | Gates securitate, quota, acceptance obligatorii |
| `W035` | `P5` | Dynamic discovery și frontieră bounded | `W018` `W019` `W020` | Nu există muncă inventată; fairness și coverage |
| `W036` | `P5` | Project state machine + GEC validator | `W021` `W024` `W035` | READY gol nu certifică epuizare; quiescence fence |
| `W037` | `P5` | PCR și IID separate | `W021` `W036` | Completed!=human blocked!=incident |
| `W038` | `P5` | Human resolution dossier și aplicare parțială | `W025` `W036` | Blocaje deduplicate; reia tot progresul legitim |
| `W039` | `P5` | Semantic evidence invalidation | `W023` `W024` `W035` | Contract/base changes invalidează dovezi relevante |
| `W040` | `P5` | GUI complet work/evidence/Git/decisions | `W025` `W032` `W037` `W038` `W039` | Operatorul poate gestiona fără CLI; GUI-01..24 validate complet inclusiv GEC/PCR/IID și rezoluții parțiale |
| `W041` | `P5` | Autonomous controller policy și reconciliation | `W034` `W035` `W036` `W037` `W039` | Rulare unattended până la GEC/PCR/IID/WAIT; PCR/IID trebuie efectiv implementate în W037 |
| `W042` | `P6` | Integrare fault injection cross-system | `W017` `W021` `W023` `W032` `W041` | Crash, stale, double action, and recovery tests |
| `W043` | `P6` | Pilot end-to-end dispensabil | `W010` `W027` `W037` `W040` `W042` | Aplicație sintetică, conflict, schimbare contract, GEC/PCR |
| `W044` | `P6` | Teste adversariale și cost control | `W030` `W042` `W043` | Politică, supply chain, quota, Git, prompts |
| `W045` | `P6` | Certificare independentă finală | `W006` `W024` `W044` | Oracle validează obligațiile, nu verdictul ADI |
| `W046` | `P7` | Upstream update intake + release governance | `W011` `W023` `W045` | Patch ledger, migrare, refuz fallback nesigur |
| `W047` | `P7` | Release reproducibil + manifest | `W021` `W045` `W046` | Hash/SBOM/evidențe/teste, instalare locală |
| `W048` | `P7` | Runbooks, operare GUI și recovery | `W040` `W047` | Operator read-only/status/restore/incident documentate |
| `W049` | `P7` | Real-project admission gate | `W045` `W047` `W048` | Verifică baseline pilot și revocare cert la update |

# Matrice integrală GUI-01–GUI-24

Aceste teste provin din ADI-T014 v0.2 adoptată; formulările sunt preluate fără simplificare semantică.

| **Test** | **Condiție obligatorie** |
| --- | --- |
| `GUI-01` | Toate operațiunile cotidiene necesare sunt accesibile fără CLI. |
| `GUI-02` | Un proiect activ arată starea reală, obligațiile și atențiile relevante. |
| `GUI-03` | Fluxul live identifică sesiunea, turnul și prospețimea datelor. |
| `GUI-04` | Intervene now livrează o instrucțiune în turnul curent când providerul suportă steering. |
| `GUI-05` | Live steer nu anulează/repornește turnul fără o cerere explicită. |
| `GUI-06` | O cursă turn-running/idle nu produce un turn nou nedorit. |
| `GUI-07` | Eșecul steeringului este raportat ca eșec/unknown, nu ca succes. |
| `GUI-08` | Confirmarea livrării nu este afișată ca dovadă a executării instrucțiunii. |
| `GUI-09` | Editarea obiectivului persistent păstrează versiunile și proveniența. |
| `GUI-10` | Obiectivul persistent nu poate rescrie cerințele normative fără autoritate. |
| `GUI-11` | Două taburi/clienti care trimit simultan păstrează ordine/idempotency. |
| `GUI-12` | Restartul între dispatch și confirmare nu duce la reemitere duplicată. |
| `GUI-13` | Schimbarea generației sesiunii nu poate livra mesajul destinatarului greșit. |
| `GUI-14` | Lipsa suportului live este indicată onest, cu fallback explicit. |
| `GUI-15` | În modul read-only, citirile autorizate funcționează; mutațiile din UI sau direct prin API fără autoritate sunt refuzate de backend. |
| `GUI-16` | Niciun secret de autentificare Codex/ADI nu ajunge în transcript/export. |
| `GUI-17` | Quota insuficientă nu declanșează acces la servicii facturabile. |
| `GUI-18` | Stările GEC, PCR și IID sunt vizibile și semantic distincte. |
| `GUI-19` | Operatorul poate aplica rezoluții umane parțiale fără CLI. |
| `GUI-20` | Un semnal de siguranță poate bloca efecte noi independent de livrarea steerului. |
| `GUI-21` | Pierderea SSE nu modifică starea autoritativă și nu elimină operațiuni pendinte. |
| `GUI-22` | Testele GUI pot utiliza simulatoare/fake, fără acces la proiecte reale. |
| `GUI-23` | Istoricul prompturilor permite identificarea fiecărei instrucțiuni și a efectelor confirmate. |
| `GUI-24` | Accesibilitate: operare cu tastatura, explicații textuale, focus și contrast. |

# Matrice integrală ONB-01–ONB-24

Aceste teste provin din ADI-T015 v0.1, care conține cerințele funcționale confirmate și detaliile arhitecturale propuse. Nu se presupune adoptarea automată a fiecărui detaliu T015.

| **Test** | **Condiție de verificare proiectată** |
| --- | --- |
| `ONB-01` | GUI oferă toate cele patru operațiuni fără a necesita consolă. |
| `ONB-02` | Un proiect nou poate începe fără repository sau documentație completă. |
| `ONB-03` | Importul agentic păstrează proveniența și nu promovează automat afirmații la ACCEPTED. |
| `ONB-04` | Importul legacy nu modifică sursa și nu confundă codul actual cu specificația aprobată. |
| `ONB-05` | Continuarea unui proiect ADI existent nu dublează project identity, backlogul sau certificările. |
| `ONB-06` | Maintenance după PCR creează ciclu nou, fără revocarea artificială a PCR-ului vechi. |
| `ONB-07` | Materialele pot fi cerute/importate în mai multe etape, cu statut și impact clar. |
| `ONB-08` | Specificațiile și audituri generate de ADI sunt marcate *draft*, fără autoritate normativă implicită. |
| `ONB-09` | Contradicțiile dintre surse sunt detectate; nu sunt rezolvate prin selecție arbitrară. |
| `ONB-10` | Absența unui document nu oprește activitățile independente care pot progresa legitim. |
| `ONB-11` | O arhivă cu path traversal sau symlink escape este refuzată în mod sigur. |
| `ONB-12` | Metadata Git neîncredere nu poate executa hooks/config în procesul privilegiat. |
| `ONB-13` | Importul nu rulează scripturi setup/postinstall/migrare înaintea autorizării. |
| `ONB-14` | Credentialele și secretele nu sunt expuse în preview, transcript sau export. |
| `ONB-15` | Importul remote nu accesează rețeaua sau resurse private fără autoritate. |
| `ONB-16` | Schimbarea codului importat invalidează selective dovezile care depind de versiunea anterioară. |
| `ONB-17` | Draftul și progresul onboardingului se recuperează după restart/crash. |
| `ONB-18` | Importul nu activează execuția Codex cu model AI fără verificările T004/T009/T011; inventarierea offline/fake și proiectele sintetice nu reprezintă admitere la execuția reală. |
| `ONB-19` | GUI permite vizualizarea auditului, a documentelor lipsă, a blocajelor și a deciziilor. |
| `ONB-20` | O comandă de import repetată cu cheie identică este idempotentă. |
| `ONB-21` | Proiectele fără Git, cu submodule/LFS sau cu istoric incomplet sunt diagnosticate fără presupuneri. |
| `ONB-22` | Datele sintetice persistente și fixtures sunt conservate la adoptare și cleanup. |
| `ONB-23` | Blocajele normative sunt consolidate conform T007, nu prezentate ca aprobări separate pentru fiecare artefact. |
| `ONB-24` | Admiterea și generarea DAG-ului respectă contractul canonic T010 și independența verificării T006. |

# Alte teste critice și suită transversală

În afară de testele GUI și ONB, sunt obligatorii următoarele probe de concept. Identificatorii reprezintă obligații de testare; implementarea trebuie să dezvolte cazuri multiple acolo unde o proprietate nu poate fi demonstrată într-un singur test.

| **Test** | **Proprietate** |
| --- | --- |
| `SEC-01` | Workerul nu poate citi RoT, credentiale, Git oficial sau Beads fără broker. |
| `SEC-02` | Sandbox nesting, AppArmor, seccomp și network denial sunt probate pe gazdă. |
| `SEC-03` | Root of Trust nu poate fi modificat de implementator sau de evaluator. |
| `SEC-04` | Revocarea blochează efectele noi înainte de livrarea notificării agentului. |
| `AUTH-01` | Orice mutație protejată are principal, capability, policy version și precondiții. |
| `AUTH-02` | CLI/API/batch/GC sau accesul direct la storage nu pot ocoli autorizarea. |
| `AUTH-03` | Schimbarea autorității invalidează granturile incompatibile. |
| `AUTH-04` | Partițiile de execuție nu pot promova simultan stări incompatibile. |
| `REC-01` | Crashul între scrieri se recuperează fără efect duplicat. |
| `REC-02` | Un rezultat Git/DB necunoscut este recitit înaintea retry-ului. |
| `REC-03` | Backupul multi-store restaurat păstrează contractul, repository-ul, evidence și fixtures. |
| `REC-04` | Singura copie coruptă nu este reparată distructiv automat. |
| `VAL-01` | Implementatorul nu își poate accepta propria schimbare. |
| `VAL-02` | Dovada este legată de commit/base/contract/test/evaluator/fixture. |
| `VAL-03` | Schimbarea semantică invalidează dovezile afectate, nu toate nediscriminat. |
| `VAL-04` | Închiderea în masă a taskurilor nu ocolește acceptarea. |
| `VAL-05` | Un verdict LLM nu este considerat adevăr independent în lipsa altor gates. |
| `VAL-06` | Snapshotul evaluatorului nu poate fi rescris de implementator. |
| `VAL-07` | Verificatorul nu poate edita criteriile normative pe care le aplică. |
| `VAL-08` | O dovadă pentru alt commit sau contract este refuzată. |
| `VAL-09` | Un rezultat PASS cu constatări critice nu este acceptat. |
| `VAL-10` | Un review BLOCKED nu produce acceptare implicită. |
| `VAL-11` | Quota expirată nu relaxează reviewul obligatoriu. |
| `VAL-12` | Candidate acceptance nu este confundată cu Git promotion. |
| `VAL-13` | Un test determinist eșuat nu este mascat de evaluare semantică favorabilă. |
| `VAL-14` | Revalidarea după rebase folosește baza reală a candidatului. |
| `VAL-15` | Un actor neautorizat nu poate produce evidence acceptată. |
| `VAL-16` | Rezultatele și logurile sunt legate de un mediu și versiuni exacte. |
| `VAL-17` | Testele protejate sunt imune la schimbările neaprobate ale workerului. |
| `GEC-01` | READY gol nu produce GEC singur. |
| `GEC-02` | Se descoperă munca legitimă nematerializată încă. |
| `GEC-03` | Taskul blocat nu oprește activitățile independente. |
| `GEC-04` | Așteptarea resetării cotei nu produce GEC. |
| `GEC-05` | Incertitudinea infrastructurii nu este raportată drept epuizare. |
| `GEC-06` | Un proiect finalizat produce PCR, nu GEC. |
| `GEC-07` | Un worker în zbor împiedică certificarea prematură. |
| `GEC-08` | Un efect în stare UNKNOWN împiedică verdictul nejustificat. |
| `GEC-09` | Activitatea nouă descoperită invalidează candidatul GEC. |
| `GEC-10` | Agentul nu poate fabrica GEC prin editarea metadatelor. |
| `GEC-11` | Blockerele cu aceeași cauză sunt consolidate în una. |
| `GEC-12` | Documentul uman include toate deciziile identificate. |
| `GEC-13` | Rezoluțiile parțiale deblochează munca independentă. |
| `GEC-14` | Rezoluțiile contradictorii cu autoritatea superioară sunt refuzate. |
| `GEC-15` | Restartul păstrează registrul blocajelor și deciziilor. |
| `GEC-16` | Un proiect blocat nu oprește proiecte independente. |
| `GEC-17` | Frontiera nu se redeschide artificial prin redenumirea taskului. |
| `GEC-18` | Schimbarea contractului invalidează certificatul epuizării vechi. |
| `GIT-01` | Workerul nu poate actualiza referința Git oficială. |
| `GIT-02` | Worktree-ul nu dă acces la git common dir protejat. |
| `GIT-03` | Modificările necomise se recuperează după crash conform retenției. |
| `GIT-04` | Schimbarea Git generează semnal sau este detectată prin reconciliere. |
| `GIT-05` | Overflow-ul watcherului este recuperat prin scanare. |
| `GIT-06` | O restricție critică se aplică înaintea consumării semnalului. |
| `GIT-07` | Schimbarea base commit invalidează dovezile afectate. |
| `GIT-08` | Conflictul tehnic remediabil nu provoacă escaladare umană inutilă. |
| `GIT-09` | Merge fără conflict textual este verificat semantic. |
| `GIT-10` | Actualizarea ref cu expected OID învechit este refuzată. |
| `GIT-11` | Crash după update-ref nu provoacă promovare duplicată. |
| `GIT-12` | Auto-stagingul exclude credentiale și fișiere neautorizate. |
| `GIT-13` | Cleanupul nu pierde commituri, snapshoturi sau evidențe necesare. |
| `GIT-14` | Decizia ADI modifică efectiv dreptul de operare Git. |
| `GIT-15` | Workeri paraleli nu își modifică între ei repository-ul oficial. |
| `COST-01` | Cheile API comerciale și gatewayurile facturabile sunt interzise. |
| `COST-02` | Schimbarea metodei de autentificare invalidează admiterile anterioare. |
| `COST-03` | Absența observațiilor de quota nu este interpretată ca permisiune. |
| `COST-04` | Concurența contului partajat nu ocolește limita locală. |
| `COST-05` | Controlul provider-side împiedică folosirea creditelor suplimentare. |
| `COST-06` | Quota epuizată produce AUTONOMOUS_WAIT, iar testele locale pot continua. |
| `COST-07` | Resetarea normală permite reluarea fără achiziție. |
| `COST-08` | Subagenții nu ocolesc Usage Admission Gate. |
| `COST-09` | Un gateway plătit nu poate fi activat automat. |
| `COST-10` | Verificările locale independente continuă fără Codex. |
| `COST-11` | Un upgrade Codex/ACP nu schimbă tacit politica financiară. |
| `COST-12` | Testele semantice obligatorii nu sunt omise pentru quota. |
| `SPEC-01` | Fiecare obligație executabilă are sursă sau justificare autorizată. |
| `SPEC-02` | Ipotezele agentului nu devin normative. |
| `SPEC-03` | AGENTS.md și rezumatele nu modifică contractul. |
| `SPEC-04` | Contradicțiile normative sunt detectate înaintea efectelor. |
| `SPEC-05` | Editările pur editoriale nu invalidează dovezi. |
| `SPEC-06` | Modificările semantice invalidează probele incompatibile. |
| `SPEC-07` | Taskurile dinamice respectă contractul și autoritatea. |
| `SPEC-08` | Ștergerea unui Bead nu șterge obligația. |
| `SPEC-09` | Restartul reconstruiește contextul Codex din surse canonice. |
| `SPEC-10` | AGENTS.md nu poate extinde privilegiile. |
| `SPEC-11` | Onboardingul nu confundă codul existent cu cerința. |
| `SPEC-12` | Cerințele retrase nu provoacă ștergerea datelor protejate. |
| `SPEC-13` | GEC/PCR sunt legate de versiunea exactă de contract. |
| `SPEC-14` | O ambiguitate nedelegată nu blochează munca independentă. |
| `UP-01` | Upgrade-ul nu reintroduce providerii eliminați intenționat. |
| `UP-02` | O schimbare upstream nu dezactivează autorizarea ADI. |
| `UP-03` | Rollout Auto nu degradează proprietățile obligatorii. |
| `UP-04` | Killswitch nu dezactivează Root of Trust. |
| `UP-05` | Override invalid nu poate escalada privilegii. |
| `UP-06` | O migrare necesară este detectată înaintea activării. |
| `UP-07` | O versiune veche nu poate modifica date incompatibile. |
| `UP-08` | Rollbackul nesigur este refuzat. |
| `UP-09` | Restore-ul după migrare este verificat. |
| `UP-10` | Release-ul include manifest, hashes, SBOM și proveniență. |
| `UP-11` | Un artefact alterat nu poate fi promovat. |
| `UP-12` | Modificările importante invalidează certificări afectate. |
| `UP-13` | Upgrade-urile obișnuite nu opresc proiecte independente. |
| `UP-14` | Vulnerabilitățile critice activează măsuri de protecție. |
| `UP-15` | Upgrade-ul nu necesită servicii obligatorii facturabile. |
| `TEST-01` | Fault injection în controller, Git, DB, filesystem și Codex. |
| `TEST-02` | Pilot dispensabil certificat de oracle independent. |
| `TEST-03` | Certificarea nu poate fi obținută de singurul implementator. |
| `TEST-04` | Suite locale nu depind de CI exclusiv/plătit. |
| `OBS-01` | Logurile sunt sanitizate, iar stările UNKNOWN și STALE explicite. |
| `ARCH-01` | ADR și fitness functions nu pot fi rescrise fără autoritate. |

# Pachetul de livrare și semantica fișierelor

| **Fișier** | **Rol** |
| --- | --- |
| `ADI_Master_Architecture_Execution_Spec_v1.0.md` | Sursă Markdown editabilă; documentul normativ pentru review (conversie fidelă din LaTeX). |
| `ADI_Master_Architecture_Execution_Spec_v1.0.pdf` | Artefact istoric/opțional de lectură; nu face parte din bundle-ul Markdown canonic. |
| `ADI_Implementation_DAG_v1.0.json` | Plan de dependențe, ordonat, *design-only*, neexecutat. |
| `ADI_Traceability_v1.0.csv` | Trasabilitate contracte, teste și work packages; extinsă la implementare cu evidence IDs. |
| `ADI_T014_GUI_Live_Prompt_Spec_v0.2.md` | Specificație GUI adoptată, recepția prompturilor și teste (conversie Markdown). |
| `ADI_T015_Project_Onboarding_Import_Adoption_Spec_v0.1.md` | Cerințe funcționale confirmate și detalii încă propuse (conversie Markdown). |

# Referințe tehnice și documente-sursă

- [Gas City, commit inspectat 6dce31bbb68e31a95482815050a0ace951be47ce](https://github.com/gastownhall/gascity/tree/6dce31bbb68e31a95482815050a0ace951be47ce).

- [Gas City: Testing Policy](https://github.com/gastownhall/gascity/blob/6dce31bbb68e31a95482815050a0ace951be47ce/TESTING.md) și [Release process](https://github.com/gastownhall/gascity/blob/6dce31bbb68e31a95482815050a0ace951be47ce/RELEASING.md).

- [Worktree lifecycle](https://github.com/gastownhall/gascity/blob/6dce31bbb68e31a95482815050a0ace951be47ce/internal/worktree/worktree.go), [Readywork](https://github.com/gastownhall/gascity/blob/6dce31bbb68e31a95482815050a0ace951be47ce/internal/readywork/doc.go), [Dispatch](https://github.com/gastownhall/gascity/blob/6dce31bbb68e31a95482815050a0ace951be47ce/internal/dispatch/runtime.go).

- [Gas City ACP provider](https://github.com/gastownhall/gascity/blob/6dce31bbb68e31a95482815050a0ace951be47ce/internal/runtime/acp/protocol.go) și [Rollout registry](https://github.com/gastownhall/gascity/blob/6dce31bbb68e31a95482815050a0ace951be47ce/internal/rollout/registry.go).

- [codex-acp: Session steering](https://github.com/agentclientprotocol/codex-acp/blob/main/docs/steering.md) și [ACP v2 client details](https://github.com/agentclientprotocol/codex-acp/blob/main/readme-dev.md).

- [Codex App Server account/rate-limit protocol](https://github.com/openai/codex/blob/main/codex-rs/app-server-protocol/src/protocol/v2/account.rs).

- `ADI_T014_GUI_Live_Prompt_Spec_v0.2.md` (adoptat) și `ADI_T015_Project_Onboarding_Import_Adoption_Spec_v0.1.md` (propunere pentru detalii).

------------------------------------------------------------------------

**Disclaimer de status:** acest document nu afirmă că fork-ul, sandboxul, interfața sau controalele de cost funcționează deja. Toate gates și testele descrise sunt obligații *pentru implementare*.
