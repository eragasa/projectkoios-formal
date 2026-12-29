import ProjectKoios.Numerics.Search.ParallelWorkAccounting

open ProjectKoios.Numerics.Search.BoundedParallel

private abbrev Job := ℕ × ℕ
private def ticket : Job → ℕ := Prod.fst
private def job : Job := (7, 3)
private def samePayload : Job := (8, 3)
private def differentPayload : Job := (7, 9)
private def idle : Fin 1 → Option Job := fun _ => none

private def queued : State Job 1 := ⟨[job], [], idle⟩
private def dispatched : State Job 1 := ⟨[], [.source job], idle⟩
private def copied : State Job 1 := ⟨[], [.copied job], idle⟩
private def assigned : State Job 1 := ⟨[], [], Function.update idle 0 (some job)⟩
private def finished : State Job 1 := ⟨[], [], Function.update assigned.workers 0 none⟩

private lemma hEnqueue : Step 1 1 (initial : State Job 1) queued := .enqueue initial job (by decide)
private lemma hDispatch : Step 1 1 queued dispatched := .dispatch job [] [] idle (by decide)
private lemma hCopy : Step 1 1 dispatched copied := .copy dispatched job [] [] rfl
private lemma hDeliver : Step 1 1 copied assigned := .deliver copied job [] [] 0 rfl rfl
private lemma hFinish : Step 1 1 assigned finished := .finish assigned 0 job (by simp [assigned])

-- The handoff doubles live copies without introducing another ticket.
example : dispatched.pendingRecordCount = 1 ∧ copied.pendingRecordCount = 2 ∧
    copied.liveTickets ticket = ({7} : Multiset ℕ) := by
  simp [dispatched, copied, State.pendingRecordCount, Handoff.recordCount,
    State.liveTickets, workerTickets, handoffTicket, ticket, job, idle]

-- A copy cannot be misreported as a logical retirement.
example : ¬ (WorkEvent.retire (7 : ℕ)).Balances
    (dispatched.liveTickets ticket) (copied.liveTickets ticket) := by
  intro h
  have hmove : (WorkEvent.internal : WorkEvent ℕ).Balances
      (dispatched.liveTickets ticket) (copied.liveTickets ticket) := rfl
  cases WorkEvent.eq_of_balances h hmove

private def admittedOnly (s : State Job 1) : LedgerState Job ℕ 1 := ⟨s, {7}, 0⟩
private def done : LedgerState Job ℕ 1 := ⟨finished, {7}, {7}⟩

private lemma admitted_reachable : LedgerReachable ticket 1 1 (admittedOnly assigned) := by
  have h₀ : LedgerReachable ticket 1 1 (initialLedger : LedgerState Job ℕ 1) := .refl
  have h₁ : LedgerReachable ticket 1 1 (admittedOnly queued) := by
    have step := LedgerStep.account (ticket := ticket) initialLedger queued (.submit 7) hEnqueue
      (by simp [WorkEvent.Balances, WorkEvent.retirements, WorkEvent.admissions, State.liveTickets,
        queued, initial, initialLedger, idle, workerTickets, job, ticket]) (by simp [initialLedger])
    simpa [LedgerReachable, initialLedger, admittedOnly, WorkEvent.admissions, WorkEvent.retirements]
      using h₀.tail step
  have h₂ : LedgerReachable ticket 1 1 (admittedOnly dispatched) := by
    have step := LedgerStep.account (ticket := ticket) (admittedOnly queued) dispatched .internal hDispatch
      (by simp [WorkEvent.Balances, WorkEvent.retirements, WorkEvent.admissions, State.liveTickets,
        admittedOnly, queued, dispatched, handoffTicket])
      (by simp [WorkEvent.admissions, Multiset.disjoint_left])
    simpa [LedgerReachable, admittedOnly, WorkEvent.admissions, WorkEvent.retirements] using h₁.tail step
  have h₃ : LedgerReachable ticket 1 1 (admittedOnly copied) := by
    have step := LedgerStep.account (ticket := ticket) (admittedOnly dispatched) copied .internal hCopy
      rfl (by simp [WorkEvent.admissions, Multiset.disjoint_left])
    simpa [LedgerReachable, admittedOnly, WorkEvent.admissions, WorkEvent.retirements] using h₂.tail step
  have step := LedgerStep.account (ticket := ticket) (admittedOnly copied) assigned .internal hDeliver
    (by simp [WorkEvent.Balances, WorkEvent.retirements, WorkEvent.admissions, State.liveTickets,
      admittedOnly, assigned, copied, workerTickets, handoffTicket, idle, ticket, job])
    (by simp [WorkEvent.admissions, Multiset.disjoint_left])
  simpa [LedgerReachable, admittedOnly, WorkEvent.admissions, WorkEvent.retirements] using h₃.tail step

private lemma done_reachable : LedgerReachable ticket 1 1 done := by
  have step := LedgerStep.account (ticket := ticket) (admittedOnly assigned) finished (.retire 7) hFinish
    (by simp [WorkEvent.Balances, WorkEvent.retirements, WorkEvent.admissions, State.liveTickets,
      admittedOnly, assigned, finished, workerTickets, ticket, job])
    (by simp [WorkEvent.admissions, Multiset.disjoint_left])
  simpa [LedgerReachable, admittedOnly, done, WorkEvent.admissions, WorkEvent.retirements]
    using admitted_reachable.tail step

-- An actual admissible execution has one retirement and retains the storage proof.
example : done.completed.Nodup ∧ Disjoint (done.scheduler.liveTickets ticket) done.completed ∧
    done.scheduler.pendingRecordCount ≤ 3 := by
  obtain ⟨hn, hd⟩ := completed_nodup_disjoint_live done_reachable
  exact ⟨hn, hd, (reachable_queue_record_bounds done_reachable.scheduler_reachable).2.2⟩

-- The raw queue accepts the same ticket again once it has space; the guarded ledger
-- rejects this even if the new payload differs and the original ticket is no longer live.
example : Step 1 1 finished { finished with ready := [differentPayload] } ∧
    ¬ ∃ t, LedgerStep ticket 1 1 done t ∧ t.scheduler = { finished with ready := [differentPayload] } := by
  refine ⟨.enqueue finished differentPayload (by decide), ?_⟩
  rintro ⟨t, hs, he⟩
  have hf : 7 ∉ t.scheduler.liveTickets ticket :=
    completed_not_live_after done_reachable (.tail .refl hs) (by simp [done])
  apply hf
  rw [he]
  simp [State.liveTickets, ticket, differentPayload]

-- A new ticket with an equal payload is allowed after retirement of the first ticket.
example : ∃ t : LedgerState Job ℕ 1,
    LedgerReachable ticket 1 1 t ∧ t.scheduler.liveTickets ticket = {8} ∧ t.completed = {7} := by
  have h : Step 1 1 finished { finished with ready := [samePayload] } :=
    .enqueue finished samePayload (by decide)
  have step := LedgerStep.account (ticket := ticket) done { finished with ready := [samePayload] }
    (.submit 8) h
    (by simp [WorkEvent.Balances, WorkEvent.retirements, WorkEvent.admissions, State.liveTickets,
       done, finished, workerTickets, samePayload, ticket])
    (by simp [done, WorkEvent.admissions, Multiset.disjoint_left])
  refine ⟨_, done_reachable.tail step, ?_, ?_⟩
  · simp [State.liveTickets, finished, workerTickets, samePayload, ticket]
  · simp [done, WorkEvent.retirements]
