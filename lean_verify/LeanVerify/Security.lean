import LeanVerify.Invariants
namespace LeanVerify
theorem dingo_gossip_stream_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : dingo_gossip_streamMint st amt val = none := by
  simp [dingo_gossip_streamMint, hLock]

theorem dingo_gossip_stream_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * dingo_gossip_streamUnitCostWei) : dingo_gossip_streamMint st amt val = none := by
  unfold dingo_gossip_streamMint
  simp [Nat.not_le_of_lt hUnder]

theorem dingo_gossip_stream_zero_owner_rejected (st : ContractState) :
    dingo_gossip_streamAcceptOwner st 0 = none := by
  simp [dingo_gossip_streamAcceptOwner]
end LeanVerify
