---
title: "ADI-T015 Project Creation, Import & Adoption"
version: "0.1"
status: "FUNCTIONAL_REQUIREMENTS_CONFIRMED_DETAILS_PROPOSED"
source_original: "ADI_T015_Project_Onboarding_Import_Adoption_Spec_v0.1.tex"
date: "2026-11-27"
conversion: "format-only, normative status unchanged"
---

# ADI-T015 Project Creation, Import & Adoption — v0.1

**Status:** cele patru funcționalități de onboarding sunt confirmate; detaliile tehnice T015 v0.1, inclusiv precizarea P0-R1 privind preview-ul, rămân PROPUSE, în așteptarea aprobării explicite.

# Obiectiv și poziționare

GUI-ul ADI va oferi patru acțiuni direct vizibile: **Create New Project**, **Import Agentic Project**, **Import Legacy Project** și **Continue / Maintain Project**. Fiecare trebuie să poată primi sau solicita documentație, specificații, audituri, istoric tehnic și informații de setup. Scopul nu este copierea fișierelor, ci constituirea unui *Project Intake Dossier* verificabil și admiterea controlată în ADI.

Acest contract completează ADI-T014 (GUI), ADI-T010 (obligații canonice), ADI-T003 (autoritate), ADI-T004 (izolare), ADI-T005 (recuperare), ADI-T006 (verificare), ADI-T007 (blocaje/GEC) și ADI-T011 (pilot independent). Toate fluxurile utilizează un singur model de proiect și un singur scheduler Gas City.

# Cele patru intrări vizibile în GUI

| **Mod** | **Intrări tipice** | **Rezultat al onboardingului** |
| --- | --- | --- |
| New project | Idee, obiective, constrângeri, specificații existente sau drafturi. Codul poate lipsi. | Specificație aprobată/în curs de aprobare, obligații, arhitectură propusă, condiții de acceptare, plan justificat. |
| Agentic import | Git și artefacte agentice anterioare: planuri, Beads, sesiuni Codex/alte sisteme, prompturi, transcripturi, rapoarte. | Stare importată cu identități și proveniență; distincție între lucrul demonstrat și afirmațiile agentului anterior; reconciliere. |
| Legacy import | Git sau surse locale, build, teste, aplicație existentă, documentație deseori incompletă. | Inventar, audit al comportamentului actual, specificație reconstruită ca *draft*, gap analysis și plan de adopție agentică non-distructivă. |
| Continue / maintain | Proiect anterior ori extern, release/commit de referință, issues, incidente, solicitări de schimbare, eventual producție. | Baseline verificat, scope de mentenanță/continuare, compatibilitate, regresii, risc și plan cu obligații noi și existente. |

**Regulă conceptuală:** *agentic versus legacy* este o dimensiune de proveniență; *continuare sau mentenanță* descrie scopul preluării. GUI expune cele patru alegeri cerute, în timp ce domeniul intern utilizează un model comun cu atribute distincte, fără patru motoare paralele.

# Project Intake Wizard: contract UX

1.  **Choose path:** selectarea uneia dintre cele patru operațiuni. Clarificarea proiectului țintă și scopului; nu solicită informații deja cunoscute.

2.  **Source:** folder local, repository Git local sau URL Git verificabil, arhivă, set de documente; asociere posibilă cu un proiect ADI existent. Browse pentru fișiere/directoare, fără CLI.

3.  **Materials:** catalog vizual pentru surse și dovezi; drag-and-drop, selecție multiplă, import din foldere; afișare statutul *available / missing / optional / disputed / not applicable*.

4.  **Pre-capture metadata preview (PROPUS):** doar metadate minim necesare și sigure (identitate sursă, tip generic, estimare volum, risc evident de sursă), fără parsare de conținut, hooks sau execuție. Analiza de secrete, symlinks, submodule/LFS, duplicate și riscuri din conținut se face după captură, pe copia izolată.

5.  **Capture & read-only reconnaissance:** construiește un snapshot izolat, îl identifică și inventariază conținutul acestuia fără executarea scripturilor din proiect.

6.  **Audit & reconciliation:** stabilește ce este verificat, ce este inferat, ce este contradictoriu, ce documente trebuie cerute și ce constrângeri sunt aplicabile.

7.  **Execution proposal:** prezintă proiectul și obligațiile candidate, graf de dependențe, criterii de acceptare, gates neîndeplinite și blocaje; se poate salva proiectul ca draft fără execuție.

8.  **Admission:** numai după satisfacerea gates, se activează lucrul agentic autorizat; butonul nu poate ocoli securitatea/costul.

Ecranul oferă în permanență **Save Draft**, **Attach Material**, **Inspect Findings**, **View Missing Materials** și revenirea la pasul precedent fără pierderea informațiilor. Nu trebuie să existe un formular obligatoriu masiv. Toate informațiile inferabile se descoperă automat; operatorul intervine numai pentru date externe ori alegeri de autoritate nedelegate.

## Mockup logic: Projects / Onboarding

    +-----------------------------------------------------------------------+
    | ADI  Projects                          [Create / Import Project]       |
    +-----------------------------------------------------------------------+
    | New project            | Import agentic        | Import legacy          |
    | Continue / maintain   |                                                   |
    +-----------------------------------------------------------------------+
    | ONBOARDING: PROJECT-017                                                  |
    | Source snapshot       VERIFIED    Git HEAD: 4e7...                     |
    | Specs                 3 present / 2 missing (1 inferred draft)          |
    | Audits                1 imported / 2 generated / 1 stale                |
    | Setup                 Toolchains detected / credentials excluded         |
    | Contract              7 normative / 12 hypotheses / 2 conflicts        |
    | Execution gate        BLOCKED: contract clarification + sandbox test     |
    |                                                                       |
    | [Documents] [Audits] [Obligations] [Environment] [Decisions] [Git]      |
    | [Add material] [Export dossier] [Save draft] [Review admission]         |
    +-----------------------------------------------------------------------+

# Artifact Intake: ce poate primi sau solicita ADI

| **Categorie** | **Exemple și reguli** |
| --- | --- |
| Specifications | Cerințe funcționale, nonfuncționale, povești de utilizator, interfețe, API/DB contracts, arhitectură, SLA; surse Markdown, LaTeX, documente, diagrame etc. |
| Decisions | ADR-uri, decizii aprobate, restricții, risk acceptances, changelogs normative, delimitări de autoritate. |
| Audits | Audit cod, securitate, performanță, UX, accesibilitate, testare, release, arhitectură; data și baza auditului obligatorii dacă sunt cunoscute. |
| Setup | Sisteme de build, SDK/toolchain, manifesturi de pachete, lockfiles, versiuni OS, CI, configurări exemplu, scripturi de bootstrap *doar inspectate*. |
| Project code | Repository și istoric Git, worktrees, submodules, LFS, patch-uri, bundle-uri sau arhive, cu proveniență și integritate. |
| Agentic state | AGENTS.md, skills, goals, plans, task backlog, prior prompts, rezumate, turn/operation receipts, raportări Codex sau alte platforme. |
| Quality evidence | Test suites, rezultate, fixtures, rapoarte de regresie, coverage, issue trackers, release artifacts, benchmarkuri. |
| Data architecture | Scheme DB, migrații, date sintetice, contracte de retenție, strategii de backup/restore, interfețe de integrare. |
| Operations | Runbooks, configurații sanitizate, incidente, mentenanță, vulnerabilități, lifecycle și cerințe de deploy. |

**Nu se solicită credentiale ca documente:** parole, tokenuri ChatGPT, chei SSH/API, secrete din `.env`, date de producție brute sau documente confidențiale fără scop explicit. Se pot solicita *referințe protejate*, configurații sanitizate ori exemple de schemă fără valori secrete; permisiunile sunt guvernate de T003/T004 și proveniența de T010.

# Artifact Registry și proveniență

Pentru fiecare sursă sau informație extrasă se păstrează: `artifact_id`, `project_id`, tip, URI/path sau descriptor de locație, hash unde este posibil, versiune/revizie, data observației, autor/origine dacă este cunoscută, statut de încredere, nivel de sensibilitate, domeniu de aplicare, relațiile cu obligațiile, metoda de extragere și raport de validare.

Separăm trei dimensiuni care nu pot fi reduse la un boolean *trusted*: (1) **proveniență factuală**, (2) **autoritate normativă**, (3) **încredere operațională pentru execuție**. Un document poate avea proveniență validă și poate fi totuși doar o propunere; un repository poate aparține operatorului și poate conține cod nesigur de executat.

Stările informative recomandate: `NORMATIVE`, `VERIFIED_FACT`, `UNVERIFIED_CLAIM`, `HYPOTHESIS`, `STALE`, `CONFLICTED`, `REJECTED`. Valorile normative au versiune de autoritate explicită. Importul nu le poate transforma automat.

# Audit automat, diferențe și documente lipsă

La import, ADI produce o *Project Adoption Assessment* cu: inventar tehnologic, build/test discoverability, dependențe și licențe, structură modulară, risc de secrete, starea documentației, compatibilitate toolchain, configurații periculoase, statutul istoricului Git, și discrepanțele observabile dintre implementare și specificația verificată.

1.  **Import supplied:** acceptă o sursă cu provenance și validitate temporală.

2.  **Discover automatically:** citește structuri, teste și metadate într-un sandbox read-only, fără să ruleze arbitrar cod.

3.  **Generate draft:** poate produce audituri, diagrame, specificații candidate și setup guides, marcate *derived / unapproved*.

4.  **Request missing:** identifică materialele care nu se pot deduce, precizând motivul și impactul, nu doar afișând „missing”.

5.  **Batch normative ambiguities:** păstrează blocajele și continuă analiza independentă; solicită intervenție prin documentul consolidat ADI-T007 dacă progresul autonom este epuizat.

Nu se înlocuiește o cerință normativă absentă cu presupuneri. Lipsa unui audit nu împiedică rularea altor audituri posibile; lipsa unei specificații relevante poate însă împiedica admiterea activităților care depind de ea.

# Reguli per mod

## Create New Project

Se permite inițierea cu idee liberă și documente parțiale. ADI construiește *draft* de specificație și întrebări normative; nu se începe implementarea care ar presupune alegeri nedelegate. Planul inițial trebuie să includă arhitectura, obligațiile, criteriile de acceptare, setupul reproductibil și gates de securitate. O specificație aprobată poate fi completată incremental, cu propagarea schimbărilor conform T010.

## Import Agentic Project

Preservă codul și starea agentică accesibilă. Importă separat *reported done*, *verified*, *accepted* și *promoted*; nu echivalează statusul altui agent cu verdictul ADI. Transcripturile, Goals și prompturile sunt dovezi istorice, nu autoritate normativă. Identitățile de sesiune externe nu garantează reluarea aceluiași context Codex; continuitatea se reconstruiește din contract și artefacte verificate. Nu se rulează automat AGENTS.md, hooks sau alte instrucțiuni din sursă.

## Import Legacy Project

Analizează fără mutații: commit de bază, limbaje/frameworkuri, dependințe, build, teste, arhitectură, istoricul deciziilor și defecte cunoscute. Reconstrucția specificației din cod rămâne *inferred behavior draft*; codul arată ce există, nu ce a fost dorit. Adoptarea înseamnă adăugarea stratului ADI de obligații și dovezi, nu rescriere automată a proiectului, migrări sau schimbarea arhitecturii.

## Continue / Maintain Project

Acceptă proiecte interne ADI sau externe, agentice sau legacy. Fixați baseline-ul: release/version/commit verificat, defecte deschise, probleme de securitate, contracte încă aplicabile, dependențe și nivel de suport. Obiectivul de mentenanță este explicit (corecții, actualizare dependențe, continuarea funcțiilor, modernizare, remediere incident). Nu redeschide un PCR complet ca și cum proiectul ar fi incomplet; creează un ciclu nou, cu propriile obligații și dovezi. Dacă proiectul era deja în ADI, reatașarea este idempotentă și reconciliază starea fără creare duplicată.

# Securitatea importului și protecția sursei

1.  **Capture before content inspection:** după previzualizarea minimală de metadate (fără parsare), importul propriu-zis începe pe un snapshot/copie izolată, cu sursa originală nemodificată. Numai după stabilirea autorității pot fi făcute modificări intenționate în proiectele reale.

2.  **Archive safety:** previne path traversal, symlink escapes, arhive cu volum excesiv, tipuri de fișiere periculoase și execuția conținutului importat.

3.  **Git trust:** metadata `.git`, hooks, filters, credential helpers și configurațiile din copii/arhive sunt neîncredere până la sanitizare; nu se setează global `safe.directory=*`. Clonele sanitizate se verifică înaintea folosirii ca input operațional.

4.  **No setup execution at intake:** nu rulează automat `postinstall`, build hooks, database migrations, scripturi de installer, CI joburi ori shell din README. Testarea care execută cod începe doar în sandbox autorizat.

5.  **No silent external access:** remote URL, submodule, LFS, registre de pachete și cloud resources necesită permisiunile relevante; credențialele nu sunt copiate în materialele importate.

6.  **No secret propagation:** secret scanning, sanitizare și jurnal protejat; orice suspiciune este diagnosticată fără a tipări valorile secrete.

7.  **Preserve before cleanup:** fișierele, fixture-urile, artefactele și dovezile persistente sunt păstrate conform T005/T008 și ADI-028.

# Stări de onboarding și gates

| **Stare** | **Semnificație** |
| --- | --- |
| DRAFT | Datele introduse sau descoperite sunt încă incomplete; pot fi salvate și editate. |
| SNAPSHOT_CAPTURED | Sursele au fost capturate și identificate, fără activarea codului importat. |
| INVENTORIED | Structura și artefactele cunoscute au fost catalogate. |
| AUDIT_IN_PROGRESS | Au loc verificări autorizate și reconstrucție de informație. |
| SPEC_RECONCILING | Cerințele și diferențele sunt corelate cu contractul și autoritatea. |
| ENVIRONMENT_PROBED | Capabilitățile de build și setup au fost evaluate în mediu izolat. |
| PLAN_VERIFIED | DAG-ul și criteriile de acceptare sunt justificate și auditate. |
| READY_FOR_EXECUTION | Gates de securitate, cost, autoritate și spec aplicabile sunt satisfăcute. |
| BLOCKED / QUARANTINED | Blocaje normative ori condiții de siguranță care nu permit admiterea afectată. |

Stările sunt reprezentări conceptuale; schema finală va defini tranzițiile exacte și proprietățile de recuperare. **Import completed** nu este sinonim cu **Ready for unattended execution**. Este permisă evaluarea read-only și pregătirea proiectelor în stări parțiale, însă executarea pe proiecte reale rămâne blocată până la gates T011, T004 și T009.

# API și persistență

GUI-ul folosește endpointuri tipizate pentru proiecte, surse, upload/import, artefacte, audituri, spec drafts, identități de baseline, blocaje, planuri și admitere. Nucleul ADI protejează fiecare mutație conform T003 și persistă operațiunile conform T005. API-ul poate avea funcții precum `CreateProjectDraft`, `AttachSource`, `ImportArtifacts`, `BeginAssessment`, `ProposeObligations`, `ReviewAdmission` și `ResumeOnboarding`; acestea sunt nume conceptuale, nu API-uri deja disponibile.

Importul este idempotent: aceeași sursă și revizie nu creează implicit duplicate; schimbarea sursei provoacă evaluarea impactului. Sistemul diferențiază importul aceleiași identități de proiect de crearea intenționată a unui fork sau a unui proiect nou. Snapshoturile și dovezile au retenție și proveniență; pierderea interfeței nu pierde operațiunile.

# Integrarea cu prompturile live T014

După admitere, operatorul poate trimite instrucțiuni live Codex și modifica obiectivul operațional. În timpul onboardingului poate transmite cerințe, clarificări și materiale noi, dar nu poate utiliza *live steer* pentru a modifica unilateral contractul protejat sau a ocoli gates de securitate. O modificare semnificativă a specificației activează analiza de impact și actualizarea DAG-ului, conform T010.

# Matrice de acceptare ADI-T015

| **Test** | **Condiție obligatorie** |
| --- | --- |
| ONB-01 | GUI oferă toate cele patru operațiuni fără a necesita consolă. |
| ONB-02 | Un proiect nou poate începe fără repository sau documentație completă. |
| ONB-03 | Importul agentic păstrează proveniența și nu promovează automat afirmații la ACCEPTED. |
| ONB-04 | Importul legacy nu modifică sursa și nu confundă codul actual cu specificația aprobată. |
| ONB-05 | Continuarea unui proiect ADI existent nu dublează project identity, backlogul sau certificările. |
| ONB-06 | Maintenance după PCR creează ciclu nou, fără revocarea artificială a PCR-ului vechi. |
| ONB-07 | Materialele pot fi cerute/importate în mai multe etape, cu statut și impact clar. |
| ONB-08 | Specificațiile și audituri generate de ADI sunt marcate *draft*, fără autoritate normativă implicită. |
| ONB-09 | Contradicțiile dintre surse sunt detectate; nu sunt rezolvate prin selecție arbitrară. |
| ONB-10 | Absența unui document nu oprește activitățile independente care pot progresa legitim. |
| ONB-11 | O arhivă cu path traversal sau symlink escape este refuzată în mod sigur. |
| ONB-12 | Metadata Git neîncredere nu poate executa hooks/config în procesul privilegiat. |
| ONB-13 | Importul nu rulează scripturi setup/postinstall/migrare înaintea autorizării. |
| ONB-14 | Credentialele și secretele nu sunt expuse în preview, transcript sau export. |
| ONB-15 | Importul remote nu accesează rețeaua sau resurse private fără autoritate. |
| ONB-16 | Schimbarea codului importat invalidează selective dovezile care depind de versiunea anterioară. |
| ONB-17 | Draftul și progresul onboardingului se recuperează după restart/crash. |
| ONB-18 | Importul nu activează execuția Codex cu model AI fără verificările T004/T009/T011; inventarierea offline/fake și proiectele sintetice nu reprezintă admitere la execuția reală. |
| ONB-19 | GUI permite vizualizarea auditului, a documentelor lipsă, a blocajelor și a deciziilor. |
| ONB-20 | O comandă de import repetată cu cheie identică este idempotentă. |
| ONB-21 | Proiectele fără Git, cu submodule/LFS sau cu istoric incomplet sunt diagnosticate fără presupuneri. |
| ONB-22 | Datele sintetice persistente și fixtures sunt conservate la adoptare și cleanup. |
| ONB-23 | Blocajele normative sunt consolidate conform T007, nu prezentate ca aprobări separate pentru fiecare artefact. |
| ONB-24 | Admiterea și generarea DAG-ului respectă contractul canonic T010 și independența verificării T006. |

# Ordine de implementare și condiții

GUI poate avea create/import wizard cu date simulate încă din prototipul T014. Intake API read-only, snapshotting și audit determinist pot fi dezvoltate înaintea Codex, sub autoritate și izolare validate. Importul efectiv al datelor reale se permite numai când cerințele de protecție aplicabile sunt satisfăcute. Codex poate participa la analiza semantică doar după controlul financiar și de securitate. Admiterea proiectelor reale în execuție autonomă necesită certificarea pilotului T011.

# Surse de referință

- [Gas City: cityinit](https://github.com/gastownhall/gascity/blob/main/internal/cityinit/cityinit.go) – scaffolding/registration service, nu onboarding semantic complet.

- [Gas City: rig provision](https://github.com/gastownhall/gascity/blob/main/internal/rig/provision.go) – înregistrare și atașare de repository-uri cu rollback.

- [Gas City: importsvc](https://github.com/gastownhall/gascity/blob/main/internal/importsvc/manifest.go) – *pack imports*, nu import de proiecte software.

- [Git security documentation](https://git-scm.com/docs/git) – Git metadata și hooks neîncredere.

- [Git configuration](https://git-scm.com/docs/git-config) – `safe.directory` și setări protejate.

- [OWASP secrets management](https://owasp.github.io/www-project-devsecops-guideline/latest/01a-Secrets-Management) – prevenirea expunerii credentialelor în repository.

# Text propus pentru aprobare

**ADI-T015:** ADI va oferi prin GUI patru fluxuri explicite de proiect: creare nouă, import agentic, import legacy și mentenanță/continuare. Fiecare va permite ingestia progresivă și solicitarea motivată a specificațiilor, auditurilor, instrucțiunilor, configurațiilor de setup, istoricului și dovezilor. Importul va produce un dosar persistent de proveniență și audit, distingând fapte observate, afirmații externe, drafturi și cerințe normative. Codul și metadatele importate vor fi tratate ca neîncredere până la validare; prima fază va fi non-distructivă. Aprobările și ambiguitățile normative vor respecta contractul canonic și intervenția umană consolidată, iar activarea execuției agentice va necesita gates de securitate, cost și verificare independentă. Un singur model de proiect și un singur orchestrator vor susține toate cele patru fluxuri.

*Document de analiză și specificare. Nu constituie autorizare de implementare.*
