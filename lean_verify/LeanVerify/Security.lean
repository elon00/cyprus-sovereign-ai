import LeanVerify.Invariants
namespace LeanVerify
theorem cyprus_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : cyprus_sovereign_aiExecute st n c sig = none := by
  simp [cyprus_sovereign_aiExecute, hP]

theorem cyprus_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    cyprus_sovereign_aiExecute st n c false = none := by
  simp [cyprus_sovereign_aiExecute]

theorem cyprus_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : cyprus_sovereign_aiExecute st n c sig = none := by
  unfold cyprus_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
