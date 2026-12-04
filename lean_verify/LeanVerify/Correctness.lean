import LeanVerify.Security
namespace LeanVerify
theorem labx_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : labxMint st amt val = some st') :
    st'.totalSupply <= labxMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold labxMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem labx_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : labxMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold labxMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
