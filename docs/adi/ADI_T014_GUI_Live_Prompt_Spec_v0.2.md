---
title: "ADI-T014 Operator GUI & Live Prompt Control"
version: "0.2"
status: "ADOPTED"
source_original: "ADI_T014_GUI_Live_Prompt_Spec_v0.2.tex"
date: "2026-11-27"
conversion: "format-only, normative status unchanged"
---

# ADI-T014 Operator GUI & Live Prompt Control — v0.2

**Status:** ADOPTATĂ. Conversie de format din specificația aprobată; nu autorizează implicit implementarea.

# Poziționare și obiectiv

Interfața grafică (GUI) este o componentă fundamentală ADI și precede, ca specificație, definitivarea planului general de implementare. Funcționarea obișnuită nu va necesita terminal, memorarea comenzilor CLI sau interpretarea manuală a fișierelor de log. Interfața va fi **desktop-first, local-first, centrată pe operator**, cu stări verificabile, explicații și controale explicite.

**Cerință dominantă:** operatorul poate trimite instrucțiuni către un agent Codex *în timp ce acesta execută un turn*, fără oprire sau restart, printr-un mecanism real de live steering; actualizările persistente ale obiectivului/promptului reprezintă o operațiune separată, versionată. GUI-ul nu va pretinde că un mesaj a fost aplicat doar pentru că a fost primit de server.

# Condiții normative de bază

1.  Interfața expune starea globală a infrastructurii, proiectelor, sesiunilor și activităților, inclusiv degradările și incertitudinile; nu transformă lipsa datelor în succes.

2.  Toate mutațiile inițiate în GUI sunt supuse ADI-T003: identitate, autoritate, precondiții, versiune de politică și jurnal durabil.

3.  GUI-ul nu constituie o a doua autoritate și nu implementează un al doilea scheduler. Este un client/proiecție tipizată a nucleului ADI.

4.  Utilizarea este locală, fără cloud pentru datele proiectului și fără servicii cu plată, în afara comunicării Codex deja autorizate prin ChatGPT.

5.  Nu există bypass vizual pentru sandbox, verificări, acceptare, promovare, cost control sau Root of Trust.

6.  Nicio stare vizibilă nu va avea o semnificație mai puternică decât dovezile care o susțin.

7.  Orice comandă cu efect nedeterminat rămâne interogabilă după deconectarea GUI sau restart.

8.  Operatorul poate inspecta și controla proiectele fără să citească loguri brute. Logurile brute/sanitizate rămân disponibile pentru diagnostic.

# Strategie tehnologică propusă

Extinderea aplicației existente Gas City Dashboard (React/TypeScript, client OpenAPI, SSE/session peek) este varianta preferată. Serverul local Go furnizează API-ul tipizat și interfața. Accesul implicit este numai pe loopback, printr-un mecanism de autentificare/autoritate locală verificabil; loopback singur nu este identitate. Posibilitatea împachetării ulterioare într-o fereastră desktop nativă rămâne deschisă. Nu se introduce Electron doar pentru a obține o fereastră.

Puncte de reutilizare verificate: `internal/api/dashboardspa/web/frontend/src/App.tsx`, `routes/AgentDetail.tsx`, `components/LiveSessionPeek.tsx`. Pagina AgentDetail upstream este read-only, deci mutațiile și composer-ul live sunt funcționalități noi și trebuie susținute de API-uri protejate.

# Structura informației și navigația

| **Ecran** | **Informație și acțiuni** |
| --- | --- |
| Overview | Starea ADI, siguranță, conexiune, proiecte, workeri, quota inclusă, activități curente, atenții importante; indicator al prospețimii informației. |
| Projects | Lista proiectelor cu stare ADI-009, progresul obligațiilor, blocaje, execuție activă, ultima verificare; căutare și filtrare. |
| Project Detail | Obiective, obligații canonice, graful de dependențe, workstreams, istoricul deciziilor, rezultate acceptate și restante. |
| Sessions | Sesiuni Codex, agent, rol, task, generație, stare curentă, turn activ, flux live, token usage și constrângeri. |
| Session Workspace | Transcript structurat, acțiuni/terminale/MCP, prompt composer, live steer, obiectiv persistent, stări de livrare, prompt history, sesiuni copil. |
| Work / DAG | Taskuri, obligații, readiness, blocaje, motivul fiecărei dependențe, cauze de nedisponibilitate. |
| Verification | Criterii, candidați, dovezi, testele efectiv executate, rezultate PASS/FAIL/BLOCKED/UNKNOWN, acceptare și invalidări. |
| Git | Repository oficial versus workspace candidat, commituri, semnale, conflicte, promovări, snapshoturi și retenție. |
| Decisions | Registrul blocajelor, GEC, documentul consolidat, rezoluții umane parțiale, PCR și IID. |
| Activity / Audit | Timeline persistent filtrabilă după proiect, sesiune, operațiune și severitate; inclusiv acțiuni refuzate și efecte incerte. |
| Settings | Preferințe vizuale, configurații autorizate și verificabile, securitate, retenție, politici și credential health fără afișarea secretelor. |

# Layoutul principal

Pe desktop: bară de navigație la stânga, antet cu proiectul activ și starea infrastructurii, zonă centrală context-dependent și panou lateral de detalii/atenții unde există spațiu. Nu se vor afișa badge-uri decorative ori estimări prezentate ca fapte. Stările vor fi însoțite de text și explicații, nu transmise doar prin culoare.

## Mockup logic: Session Workspace

    +--------------------------------------------------------------------------+
    | ADI  Project: PILOT   Healthy | Codex included: available | Live         |
    +-------------+-----------------------------------+------------------------+
    | Navigation  | Session: worker-07                | Context                |
    | Overview    | Task: OBL-042 / implementation    | Contract: v3           |
    | Projects    | State: RUNNING / turn 18          | Base: commit 9ad...    |
    | Sessions    |-----------------------------------| Active dependencies    |
    | Work / DAG  | Live timeline                     | Verification gates     |
    | Evidence    | - Reading module A                | Pending interactions   |
    | Git         | - Running tests                   | Last prompt receipt    |
    | Decisions   | - Tool output ...                 |                        |
    | Audit       |-----------------------------------|                        |
    | Settings    | LIVE INSTRUCTION COMPOSER         |                        |
    |             | [Draft multi-line instructions]   |                        |
    |             | [Intervene now] [Queue next turn] |                        |
    |             | [Edit objective / Save & steer]  |                        |
    |             | Delivery: INJECTED / turn 18      |                        |
    +-------------+-----------------------------------+------------------------+

# Prompt Studio: model conceptual

Cuvântul *prompt* desemnează în interfață trei obiecte diferite, care nu trebuie confundate:

1.  **Live instruction (steer):** instrucțiune suplimentară adresată turnului Codex curent. Nu modifică retroactiv mesajele sau instrucțiunile normative existente.

2.  **Next-turn message:** mesaj persistent, destinat unei execuții viitoare, livrat la limita de turn potrivită, cu proprietar și ordine explicite.

3.  **Ongoing objective revision:** nouă versiune a obiectivului de lucru sau a instrucțiunilor operaționale persistente. Necesită versionare, analiză de impact și propagare controlată; nu are voie să schimbe cerințele normative fără autorizarea corespunzătoare.

Operatorul va vedea explicit ținta (proiect, sesiune, rol, task, turn/generație) și efectul estimat înainte de trimitere. Mesajele sunt **append-only** după emitere; corectarea lor ulterioară creează un nou eveniment legat de versiunea inițială, nu rescrie auditul.

## Comenzi distincte, cu nume clare

| **Acțiune** | **Semnificație** |
| --- | --- |
| Intervene now | Încearcă steering în turnul activ. Nu pornește tacit un turn nou în caz de cursă. |
| Queue next turn | Păstrează mesajul ca operațiune durabilă pentru următoarea limită de execuție permisă. |
| Edit ongoing objective | Deschide editorul obiectivului persistent, cu diff și versionare; oferă separat Save for next turn și Save & steer now. |
| Save & steer now | Persistă noua versiune a obiectivului și transmite diferența relevantă drept steer către turnul activ, cu două confirmări distincte. |
| Pause affected work | Împiedică inițierea de noi efecte protejate pentru domeniul afectat; nu garantează oprirea instantanee a unui subprocess deja pornit. |
| Stop / Cancel | Întrerupe turnul sau sesiunea potrivit autorității și cu reconcilierea efectelor. |
| Propose contract change | Deschide o propunere normativă; nu modifică automat contractul canonic. |

## Protocolul real al steeringului

Codex App Server are `turn/steer`. `codex-acp` implementează extensia pre-standard `_session/steering` și, în ACP v2, steering pentru mesaje obișnuite `session/prompt` către turnuri active. Pentru comportamentul strict al butonului *Intervene now*, integrarea va favoriza o cale care nu creează automat un turn nou dacă sesiunea a devenit idle (de exemplu extensia cu `idleBehavior=promptRequired`), cu verificarea capabilității și versiunii reale la handshake.

Providerul Gas City ACP verificat folosește ACP v1 și așteaptă starea nudgeable înainte de `session/prompt`; această cale trebuie extinsă. Nu se consideră că suportul adaptorului garantează automat funcționalitatea GUI end-to-end.

**Cerință UX:** editarea obiectivului în timpul execuției va avea un buton explicit *Save & steer now*. Operațiunea persistă o versiune nouă și transmite un mesaj live către turnul activ, fără să rescrie mesajul inițial sau să întrerupă execuția. GUI afișează separat succesul salvării și succesul injectării; un eșec al celui de-al doilea nu anulează tăcut prima operațiune.

## Contract de livrare a instrucțiunii

| **Stare UI** | **Definiție bazată pe dovezi** |
| --- | --- |
| DRAFT | Text local, netrimis; încă poate fi editat. |
| RECORDED | Serverul a validat, autorizat și persistat intenția, cu cheie de idempotency. |
| QUEUED | Mesajul așteaptă o limită/condiție autorizată; nu este prezentat ca livrat. |
| DISPATCHING | Solicitarea este transmisă către sesiunea/turnul identificat. |
| INJECTED | Adaptorul a confirmat intrarea în turnul curent, când aceasta este demonstrabilă. |
| OBSERVED | Evenimentul de mesaj a fost observat în fluxul Codex și corelat cu identificatorul mesajului. |
| FALLBACK_REQUIRED | Turnul nu mai acceptă input; mesajul rămâne sub control ADI și nu se execută implicit în alt turn. |
| REJECTED | Politica, autoritatea, capabilitatea ori precondițiile au refuzat operațiunea. |
| UNKNOWN | După timeout/restart nu se poate confirma efectul. Reconciliere înaintea unui retry. |
| SUPERSEDED | Intenția nelivrată a fost înlocuită valid prin altă versiune; istoricul rămâne. |

Nu va exista eticheta *APPLIED* ca sinonim pentru INJECTED. Codex poate primi o instrucțiune fără să fi executat încă vreo acțiune ca răspuns. *Acknowledgement* al adaptorului nu dovedește executarea/completarea schimbării cerute.

## Integritate, identitate și ordine

O intenție de prompt trebuie să includă cel puțin: `operation_id`, `project_id`, `session_id`, `session_generation`, `target_turn_id` când există, `expected_phase`, `actor`, `capability`, `policy_version`, `content_hash`, `created_at`, `delivery_mode`, `idempotency_key` și `status`. Identificatorii se leagă de starea efectivă Codex; sesiunile vechi sau înlocuite nu pot primi accidental o instrucțiune destinată noii generații. Livrarea pentru aceeași sesiune păstrează ordinea intențiilor concurente.

Un request care a pierdut conexiunea poate fi reluat doar după reconcilierea operațiunii și a dovezilor Codex; nu se presupune că reemiterea este inofensivă. În caz de turn terminat între click și livrare, rezultatul este explicit (fallback/queue), nu o conversație nouă pornită tacit.

## Nu există "live system prompt replacement" garantat

Actualizarea în mijlocul turnului este un mesaj de steering, nu rescrierea retroactivă a promptului de sistem. `codex-acp` respinge anumite schimbări ale instrucțiunilor persistente când sesiunea are lucru activ; unele schimbări de context pot deveni efective abia la compaction/reload. GUI trebuie să reflecte acest adevăr și să permită: (a) steer imediat; (b) versiune persistentă pentru următoarele turnuri; (c) acțiune combinată explicită, când este permisă.

## Limită importantă: procese deja pornite

Un steer confirmat în timpul unui test/shell nu oprește automat procesul extern deja lansat. Dacă operatorul schimbă o cerință care afectează securitatea ori autorizarea, noua politică trebuie să poată opri *noi* efecte la frontieră și, unde este necesar, să anuleze controlat activitatea în curs. UI va afișa distinct "instruction delivered" și "affected operation safely halted".

# Vizibilitate operațională

1.  Stare granulară: proiect, workflow, task, sesiune, turn, subagent, efect Git, acceptare, GEC/PCR/IID.

2.  Fiecare blocaj are motiv, dependențe afectate, clasificare și posibilitatea de remediere autonomă.

3.  Flux live structurat: mesaje, tool calls, progresul testelor, rezultate de review, copii sanitizate de stdout/stderr, cu timestamp și sursă.

4.  Utilizarea cotei AI și sursa autentificării sunt vizibile ca observații, nu ca promisiuni de cost zero. Nu se afișează tokenuri sau secrete.

5.  Orice stare incompletă/degradată afișează explicit ultima observație validă, cauza incertitudinii și acțiunea sigură disponibilă.

6.  Reconectarea GUI reface snapshotul autoritativ și istoricul operațiunilor; fluxurile SSE sunt pentru actualizare promptă, nu singura dovadă durabilă.

# Mutații și API tipizat

Comenzile GUI trebuie implementate prin endpointuri tipizate ale domeniului ADI; frontendul nu execută shell direct și nu scrie în fișierele Beads/Dolt sau Git oficial. API-ul trebuie să ofere: inspectarea stării, fluxuri live, crearea și interogarea intențiilor de prompt, inițierea steeringului, revizia obiectivului, pauză/anulare autorizată, dovezi, intervenție consolidată și export diagnostic. Numele endpointurilor exacte și schemelor wire se vor fixa în etapa de proiectare API, după auditul reutilizării Huma/OpenAPI upstream.

Interfața trebuie să poată funcționa în mod read-only când identitatea nu are autoritate de modificare. Întreaga autorizare se face pe server; ascunderea unui buton nu reprezintă control de securitate. Sunt obligatorii protecții față de CSRF, acces local neautorizat, scurgeri de secrete, comenzi duplicate din două taburi și modificări de stare concurente.

# Modelul experienței pentru operator

1.  Un operator poate deschide direct proiectul și sesiunea activă, fără comenzi CLI.

2.  Poate identifica în câteva secunde ce se execută, ce a eșuat, ce a fost verificat și ce necesită atenție.

3.  Poate introduce o instrucțiune în editor și poate selecta *Intervene now*, văzând progresul livrării și rezultatul corelat cu turnul.

4.  Poate revizui obiectivul persistent fără să falsifice istoricul prompturilor anterioare.

5.  Poate vedea diferența dintre instrucțiune livrată, instrucțiune observată și rezultat efectiv verificat.

6.  Poate consulta motivele unui refuz și acțiunile sigure disponibile, fără să ghicească ce a făcut backendul.

7.  Poate completa un Human Resolution Document, inclusiv parțial, și relua munca deblocată prin procedura ADI-T007.

# Comportamentul în stare degradată

| **Eveniment** | **Răspuns UI obligatoriu** |
| --- | --- |
| SSE pierdut | Reconnect și refetch; nu afirmă că agenții sunt idle pe baza lipsei mesajelor. |
| ACP steering indisponibil | Intervene now este marcat indisponibil; mesajul poate fi pus în așteptare explicit, fără execuție fals live. |
| Turn terminat în timpul steeringului | Raportează fallback; operatorul/politica alege noul turn explicit. |
| Codex blocat într-o interacțiune | Explică ce se așteaptă, fără să confunde blocked cu idle. |
| Codex quota epuizată | Indică AUTONOMOUS_WAIT pentru activitățile AI; nu oferă cumpărare de credite. |
| Stocare indisponibilă | Refuză mutațiile neconfirmabile, permite diagnostic, activează regulile IID. |
| Control plane restart | Restaurează intențiile și statusurile, fără retransmisie oarbă. |
| Schimbare de politică | Revalidează operațiunile pendinte; un steer nu ocolește contractele normative. |

# Cerințe UX și accesibilitate

Interfața este utilizabilă complet cu tastatura, oferă focus vizibil, contrast adecvat, căutare, filtrare, copiere de identificatori și diagnostice, timestamps locale plus identificator temporal canonic, indicator al prospețimii datelor, mesaje de eroare inteligibile și navigație directă la obiectul afectat. Confirmarea este obligatorie pentru efecte distructive, nu pentru editarea legitimă a unui draft. Nu se vor folosi statusuri care depind exclusiv de culoare. Prompt editorul este text-first, cu autosave local al draftului și diferențe între versiuni; nu presupune WYSIWYG.

# Matrice inițială de acceptare

| **Test** | **Criteriu obligatoriu** |
| --- | --- |
| GUI-01 | Toate operațiunile cotidiene necesare sunt accesibile fără CLI. |
| GUI-02 | Un proiect activ arată starea reală, obligațiile și atențiile relevante. |
| GUI-03 | Fluxul live identifică sesiunea, turnul și prospețimea datelor. |
| GUI-04 | Intervene now livrează o instrucțiune în turnul curent când providerul suportă steering. |
| GUI-05 | Live steer nu anulează/repornește turnul fără o cerere explicită. |
| GUI-06 | O cursă turn-running/idle nu produce un turn nou nedorit. |
| GUI-07 | Eșecul steeringului este raportat ca eșec/unknown, nu ca succes. |
| GUI-08 | Confirmarea livrării nu este afișată ca dovadă a executării instrucțiunii. |
| GUI-09 | Editarea obiectivului persistent păstrează versiunile și proveniența. |
| GUI-10 | Obiectivul persistent nu poate rescrie cerințele normative fără autoritate. |
| GUI-11 | Două taburi/clienti care trimit simultan păstrează ordine/idempotency. |
| GUI-12 | Restartul între dispatch și confirmare nu duce la reemitere duplicată. |
| GUI-13 | Schimbarea generației sesiunii nu poate livra mesajul destinatarului greșit. |
| GUI-14 | Lipsa suportului live este indicată onest, cu fallback explicit. |
| GUI-15 | În modul read-only, citirile autorizate funcționează; mutațiile din UI sau direct prin API fără autoritate sunt refuzate de backend. |
| GUI-16 | Niciun secret de autentificare Codex/ADI nu ajunge în transcript/export. |
| GUI-17 | Quota insuficientă nu declanșează acces la servicii facturabile. |
| GUI-18 | Stările GEC, PCR și IID sunt vizibile și semantic distincte. |
| GUI-19 | Operatorul poate aplica rezoluții umane parțiale fără CLI. |
| GUI-20 | Un semnal de siguranță poate bloca efecte noi independent de livrarea steerului. |
| GUI-21 | Pierderea SSE nu modifică starea autoritativă și nu elimină operațiuni pendinte. |
| GUI-22 | Testele GUI pot utiliza simulatoare/fake, fără acces la proiecte reale. |
| GUI-23 | Istoricul prompturilor permite identificarea fiecărei instrucțiuni și a efectelor confirmate. |
| GUI-24 | Accesibilitate: operare cu tastatura, explicații textuale, focus și contrast. |

# Project onboarding: extensie de interfață

Operatorul trebuie să poată începe din ecranul *Projects* patru fluxuri explicite: **Create New Project**, **Import Agentic Project**, **Import Legacy Project**, **Continue / Maintain Project**. Toate au nevoie de un *Project Intake Wizard* și de un *Project Intake Dossier* care leagă sursele de cod, specificațiile, auditurile, setupurile, dovezile, autoritatea și blocajele de proiectul canonic ADI.

În onboarding, GUI oferă import de fișiere/foldere, surse Git, atașarea documentelor în etape, inventarul materialelor disponibile/lipsă, inspectarea constatărilor și auditului, comparația specificațiilor, starea mediului și gates de admitere. Importurile sunt inițial read-only și nu rulează automat scripturi din proiect. Lipsa materialelor generează cereri motivate și blocaje persistente fără a opri analizarea părților independente.

Detalierea normativă propusă pentru aceste patru fluxuri este în **ADI-T015, Project Creation, Import & Adoption, v0.1**. Cerințele operațiilor explicite sunt furnizate de operator; arhitectura și politicile T015 rămân propuneri până la aprobarea separată. Interfața nu va prezenta *import completed* drept *authorized for unattended development*.

# Ordine de implementare recomandată

1.  **GUI contract & prototype:** model de ecrane, stări, componente și mock server cu date sintetice; fără execuție Codex reală.

2.  **Read-only cockpit:** integrare cu observațiile Gas City și snapshoturi autoritative, cu tratarea degradărilor.

3.  **Protected command API:** intenții persistente, identitate, autorizare, istoric și reconciliere; fake-runtime adversarial.

4.  **ACP steering integration:** capabilitate negociată, livrare în turn, confirmări, fallback, race tests; fără a ocoli ADI-T004 și T009.

5.  **Goal versioning & project controls:** obiective persistente și integrarea obligațiilor ADI-T010.

6.  **End-to-end GUI pilot:** verificări independente ale întregii experiențe fără console operaționale.

Prototipul GUI va include de la început un wizard simulat pentru creare/import/adoptare, fără acces la proiecte reale. GUI-ul trebuie proiectat înaintea specificației principale de execuție și introdus devreme în proiectul-pilot. Un shell funcțional poate fi construit cu runtime fake înaintea mecanismelor sensibile. **Nu** se activează scrierea reală sau steeringul unattended până la validarea frontierelor de autoritate, izolare și cost.

# Decizii deschise și limitări demonstrate

- Versiunea exactă ACP și metoda de steering se fixează după proba end-to-end între Gas City fork și `codex-acp`. `_session/steering` este extensie pre-standard, deci nu se bazează invarianta pe o interfață presupus stabilă.

- Forma exactă a UI local (browser sau wrapper desktop opțional) rămâne supusă testelor UX și de securitate; reutilizarea Dashboard React este preferința tehnică actuală.

- Nu este demonstrată încă interdicția efectivă a creditelor suplimentare pentru metoda de autentificare selectată. GUI nu poate compensa singur această limită.

- Actualizările tip *steer* nu pot garanta oprirea unei acțiuni externe deja începute; autorizarea efectelor rămâne la control plane.

- Lista de endpointuri, schemele OpenAPI și corespondentul exact cu `opjournal` sunt contracte de implementare de definit după analiza impactului din fork.

# Surse de referință și trasabilitate

- [codex-acp: steering](https://github.com/agentclientprotocol/codex-acp/blob/main/docs/steering.md)

- [codex-acp: developer reference](https://github.com/agentclientprotocol/codex-acp/blob/main/readme-dev.md)

- [Gas City: ACP runtime](https://github.com/gastownhall/gascity/blob/main/internal/runtime/acp/acp.go)

- [Gas City: ACP protocol](https://github.com/gastownhall/gascity/blob/main/internal/runtime/acp/protocol.go)

- [Gas City Dashboard: AgentDetail](https://github.com/gastownhall/gascity/blob/main/internal/api/dashboardspa/web/frontend/src/routes/AgentDetail.tsx)

- [Gas City Dashboard: LiveSessionPeek](https://github.com/gastownhall/gascity/blob/main/internal/api/dashboardspa/web/frontend/src/components/LiveSessionPeek.tsx)

# Textul adoptat (formulare inițială păstrată)

**ADI-T014:** ADI va furniza un GUI desktop-first, local-first, ca interfață operațională principală, fără dependență de utilizarea unei console pentru fluxurile normale de lucru. GUI-ul va oferi vizibilitate asupra proiectelor, sesiunilor, taskurilor, dependențelor, dovezilor, Git, costurilor, incidentelor și deciziilor. Operatorul va putea trimite instrucțiuni *în timpul execuției* prin mecanisme native de steering negociate și verificate, fără oprire sau restart necerut. Revizia obiectivelor persistente va fi separată și versionată. Toate operațiunile vor avea identitate, autoritate, jurnal și stări de livrare verificabile. Interfața nu va confunda un mesaj înregistrat, livrat, observat sau executat și nu va ocoli politicile de securitate, acceptare ori cost. GUI-ul va fi specificat și prototipat înaintea implementării autonome și validat independent în pilot.

*ADI-T014 v0.2 este ADOPTATĂ; implementarea rămâne supusă gates-urilor separate ale Masterului.*
