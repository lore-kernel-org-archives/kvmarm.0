Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796056981;
	b=3S09J3Vhm884HdIW5EFbVI4dX76RruA4nip4xY1EVPkB06AxEmbTwRlmYOajuJ958ZGb
	 k8A3gcspcLqJapJakMnwB5gOZazxc/4WIRmtZrILG6RgLQmfbMbpMmUXPyJYTPXK7ARKc
	 iU0bg/JplLnPnaISmX2y7ZzM/QF4k1jxiTRpL8AUuzXZIcwPXNoIS1O8FmFlhmkTlpY9k
	 Pn9ruDYl/t80jyRolMn5fMr5FfeVI10ZiaG2nyfXm36DaoMRrTIqd7Y0QqG8tKWqSWo9b
	 mTJaACGPR2cSc5mnZMSkWIxFFuY7+QHIkDZ52hawZ4aqxoXdVSEDJBnXaRXhQKEkvGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796056981;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=R4k40Dg2Xlr9yzdtq27VYxGtVvLsE6sGPUZRWvJXUXg=;
	b=RaVxPvHaAeJS/oFYy7NmWkLUgNjHjZI8t/ouRVbclxxQMGoigKRFjQb6x6wl/s6rIutF
	 W5X8JdFex+OvszK6KBRY/iOvi32mkg9b2VqQY43WkAgudpt8xm6mhL9vImLcXbdbiEQM3
	 BNSbZfagCiQTnlEDTSu0vAg4eEtc2BTHtW5utImbUuiG4Q46424HCnOZ6W3UUtAo1zXbF
	 14PFeoeTibZzT2KzgNVycUJ0pyACoyd5tKjOyl+dMgvDyCl+ZPaKZ33Mhldq4Ms9sDmgr
	 9IhBnHmSvcwQmSidu5G6fZu1s/v+f/i9g/Kbh27ruVCd8nVQsAdZT1NvfuqUSwVvuuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KLvHS0Xe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66ADA606A31C;
	Mon, 30 Nov 2026 16:43:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KLvHS0Xe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B1CA1F00896;
	Mon, 30 Nov 2026 16:42:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796056981;
	bh=R4k40Dg2Xlr9yzdtq27VYxGtVvLsE6sGPUZRWvJXUXg=;
	h=From:Subject:Date:To:Cc;
	b=KLvHS0XeyajSkh8bf/Ih6+ZxSKwbiYgkQNfL+MEdvndyDmmW1ynK9HhV/mExZKPqX
	 EW2RSqh7CflBwOuw7Lkii4elYTishUUS/Jy/MESpSBDUVeorWw07v0A6tIHQVCKGlp
	 h9/pcSifAGMN9mFXK5IHLGw6CyO4jdn4378uJ+eUC41r1Q2cEfAc2ffhOyMQJR0C54
	 7sPpwuEJpvROCc1M3EEs44tHI62zU92DAaYaSJkJToDEZVMkLZrImid6zCnU2DlQnp
	 ngrG6e7Lp2u82HDpufWjpuczB5tCvwMRwTfN28QrN9WwTYkqplzTZqZzfHAS+06aCd
	 P+tOHCPVdWwDw==
From: Mark Brown <broonie@kernel.org>
Subject: [PATCH v22 00/16] KVM: arm64: Provide guest support for GCS
Date: Mon, 30 Nov 2026 16:35:41 +0000
Message-Id: <20261130-arm64-gcs-v22-0-80454edf47ea@kernel.org>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAN+lDWsC/23US27bMBAG4KsEWlfFzPA5XfUeRRd82kIbO5ACo
 UXgu5dMUIsMDa1E6CM5w596m7a0Lmmbvj29TWval225XsoL0ZenKZzd5ZTmJZaBiYAElGd267O
 W8ylscxKIzkO0hngq33u3pdmv7hLOVbw+v9TRlzXl5c/7Ej9+lvfzsr1e17/vK+5YRz/mNqibu
 XecYfZZaZNZeO/0919pvaTfX6/raarT7NRQki2lQmOggFHKQMkPVDRUYEtFoSHGzJktRLYDlQe
 1YFoqC9U2ZCfKlkHzQFVDiVqqCuWU0WKMWpAcqL5TBOCW6kKNTUrF5JyMcaDmoNivagolwCCt8
 NEYNVD7n0qg7uB3W9vEOQVjtBEpD5QPqkm1lAuFrIWUmr3NMFCEw1roTgeh9pg5kY+EDOPJIja
 4LxdroiR6iyxNCn6sF6nFXZuxZkpSqbhgKbQb8T1UspxRv+2aKiLyxpa7klIasWxx1y+suVIlU
 BCiBqYHNd+Dpcq2ocM1WSoJIaND6+2YLNQHZuwbVrOlpVBJpSBMfLDyPVz680VC87EyBwfoUT6
 o2R7Y9vHCmq8cbZCQlYt2vIbIDf607ZowRlCuzEDWhfHPAQfm/qioJiwLNAp8zO5BzYQNFl23q
 SZMKKV1+e9EJtPh2+32D7wgYOduBQAA
X-Change-ID: 20230303-arm64-gcs-e311ab0d8729
To: Catalin Marinas <catalin.marinas@arm.com>, 
 Will Deacon <will@kernel.org>, Marc Zyngier <maz@kernel.org>, 
 Joey Gouly <joey.gouly@arm.com>, Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Shuah Khan <shuah@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Leonardo Bras <leo.bras@arm.com>, Wei-Lin Chang <weilin.chang@arm.com>, 
 Yao Yuan <yaoyuan@linux.alibaba.com>, linux-arm-kernel@lists.infradead.org, 
 linux-doc@vger.kernel.org, kvmarm@lists.linux.dev, 
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Mark Brown <broonie@kernel.org>, "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, 
 Thiago Jung Bauermann <thiago.bauermann@linaro.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=13025; i=broonie@kernel.org;
 h=from:subject:message-id; bh=ectSnUJUJdYpU2ZgY/kWW0tMEnSntzAJKanVS2kzeXE=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLJ5l7f93nbpxJoJhb9868MW3F/+UC9zVhxHq2U0a7bKg
 +KrFndiO0pZGMS4GGTFFFnisrhf1pe8XsN3cGEbzBxWJpAhDFycAjCR5BqG/+kxFzYoHvjFIr11
 2dWYeM3PJlJl3yaErptxIPoSo5yMfiwjw/Pq/YbbPl1j/iFTtF9XRf7dSV/+uaHmZjZ71e8IFJy
 T5gcA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

The arm64 Guarded Control Stack (GCS) feature provides support for
hardware protected stacks of return addresses, intended to provide
hardening against return oriented programming (ROP) attacks and to make
it easier to gather call stacks for applications such as profiling.

When GCS is active a secondary stack called the Guarded Control Stack is
maintained, protected with a memory attribute which means that it can
only be written with specific GCS operations.  The current GCS pointer
can not be directly written to by userspace.  When a BL is executed the
value stored in LR is also pushed onto the GCS, and when a RET is
executed the top of the GCS is popped and compared to LR with a fault
being raised if the values do not match.  GCS operations may only be
performed on GCS pages, a data abort is generated if they are not.

The combination of hardware enforcement and lack of extra instructions
in the function entry and exit paths should result in something which
has less overhead and is more difficult to attack than a purely software
implementation like clang's shadow stacks.

This series implements support for managing GCS for KVM guests.

Signed-off-by: Mark Brown <broonie@kernel.org>
---
Changes in v22:
- Rebase onto v7.4-rc5, there are dependencies on several fixes merged
  in this -rc.
- Drop handling of EXLOCK for SPSR_EL1 and ELR_EL1, this could only be
  reached with guest HCR_EL2.NV1 set but as of 0f1bdabb82be ("KVM:
  arm64: Force HCR_EL2.NV1 to RES0 unconditionally") that can never
  happen.  Instead drop the unreachable accessors.
- Add GCS specific handling to the stage 1 walker.
- Handle ISS2.GCS for memory faults.
- Don't be quite so enthusiastic about issuing GCSB DSYNC.
- Ensure we don't inherit a bad EXLOCK configuration from other guests.
- Further simplify the EXLOCK emulation code to a minimal set.
- Cover more cases in the EXLOCK test case, using HVC to force handling
  through the hypervisor and covering more host injected cases.
- Run the guest before injecting exceptions in gcs_exceptions.c.
- Refresh the esr.h sync.
- Clarifications and corrections to commit logs.
- Link to v21: https://patch.msgid.link/20260930-arm64-gcs-v21-0-3556644cd927@kernel.org

Changes in v21:
- Drop "KVM: arm64: Fix FGT mapping for HFGITR_EL2.nGCSEPP" which was
  applied as 089e4f3c4862.
- Reject creation of guests with GCS without S1PIE, or S1PIE/S1POE
  without TCR2.  Add selftest coverage for this.
- Flip order of GCSPR_EL2 and GCSCR_EL2 in el2_reg in get-reg-list.
- Remove ineffective selftest cases with HFGITR_EL2.ERET set.
- Formatting and clarity tweaks.
- Link to v20: https://patch.msgid.link/20260901-arm64-gcs-v20-0-f31750bdfadb@kernel.org

Changes in v20:
- Rebase onto v7.3-rc1.
- Relax GCSB DSYNCs, remove them when loading the vCPU and move them to
  vcpu_put() on the outgoing path.
- Make kvm_check_illegal_exlock_returns() mode change checks more
  similar to compute_exlock().
- Use kvm_has_gcs() in ctxt_has_gcs().
- Move some EL2 register saves under S1PIE checks.
- Link to v19: https://patch.msgid.link/20260812-arm64-gcs-v19-0-9105afd828ac@kernel.org

Changes in v19:
- Fix accessor for GCSCR_EL2 in emulation.
- Correct locate_direct_register() for EL0 registers.
- Don't check for GCS without S1PIE when restoring vEL2.
- Move barriers to align better with nearby dsbs.
- Link to v18: https://patch.msgid.link/20260803-arm64-gcs-v18-0-fd8c40f5ad88@kernel.org

Changes in v18:
- Reinject all GCS exceptions from nested guests.
- Include GCSCRE0_EL1 and GCSPR_EL0 in the live CPU register accessors.
- Sort el2_regs in get-reg-list.
- Link to v17: https://patch.msgid.link/20260731-arm64-gcs-v17-0-5e39ca01b14e@kernel.org

Changes in v17:
- Rebase onto v7.2-rc4.
- Fix mapping of HFGITR_EL2.nGCSEPP.
- Implement a test for NV emulation around EXLOCK.
- Fix NV exception emulation issues.
- Add GCS[PC]R_EL1 to locate_direct_register().
- Add barriers.
- Add ID_AA64PFR1_EL1.GCS to set_id_regs.
- Comment updates.
- Link to v16: https://lore.kernel.org/r/20250912-arm64-gcs-v16-0-6435e5ec37db@kernel.org

Changes in v16:
- Rebase onto v6.17-rc3.
- Also expose the feature to nested guests.
- Implement emulation of EXLOCK when returning from nested guests.
- Rename enter_exception_gcs() to compute_exlock().
- Move all ID_AA64PFR1_EL1 handling to the final kernel patch.
- Drop unneeded forwarding of GCS exceptions.
- Commit and cover message updates.
- Link to v15: https://lore.kernel.org/r/20250820-arm64-gcs-v15-0-5e334da18b84@kernel.org

Changes in v15:
- Rebase onto v6.17-rc1.
- Link to v14: https://lore.kernel.org/r/20241005-arm64-gcs-v14-0-59060cd6092b@kernel.org

Changes in v14:
- Rebase onto arm64/for-next/gcs which includes all the non-KVM support.
- Manage the fine grained traps for GCS instructions.
- Manage PSTATE.EXLOCK when delivering exceptions to KVM guests.
- Link to v13: https://lore.kernel.org/r/20241001-arm64-gcs-v13-0-222b78d87eee@kernel.org

Changes in v13:
- Rebase onto v6.12-rc1.
- Allocate VM_HIGH_ARCH_6 since protection keys used all the existing
  bits.
- Implement mm_release() and free transparently allocated GCSs there.
- Use bit 32 of AT_HWCAP for GCS due to AT_HWCAP2 being filled.
- Since we now only set GCSCRE0_EL1 on change ensure that it is
  initialised with GCSPR_EL0 accessible to EL0.
- Fix OOM handling on thread copy.
- Link to v12: https://lore.kernel.org/r/20240829-arm64-gcs-v12-0-42fec947436a@kernel.org

Changes in v12:
- Clarify and simplify the signal handling code so we work with the
  register state.
- When checking for write aborts to shadow stack pages ensure the fault
  is a data abort.
- Depend on !UPROBES.
- Comment cleanups.
- Link to v11: https://lore.kernel.org/r/20240822-arm64-gcs-v11-0-41b81947ecb5@kernel.org

Changes in v11:
- Remove the dependency on the addition of clone3() support for shadow
  stacks, rebasing onto v6.11-rc3.
- Make ID_AA64PFR1_EL1.GCS writeable in KVM.
- Hide GCS registers when GCS is not enabled for KVM guests.
- Require HCRX_EL2.GCSEn if booting at EL1.
- Require that GCSCR_EL1 and GCSCRE0_EL1 be initialised regardless of
  if we boot at EL2 or EL1.
- Remove some stray use of bit 63 in signal cap tokens.
- Warn if we see a GCS with VM_SHARED.
- Remove rdundant check for VM_WRITE in fault handling.
- Cleanups and clarifications in the ABI document.
- Clean up and improve documentation of some sync placement.
- Only set the EL0 GCS mode if it's actually changed.
- Various minor fixes and tweaks.
- Link to v10: https://lore.kernel.org/r/20240801-arm64-gcs-v10-0-699e2bd2190b@kernel.org

Changes in v10:
- Fix issues with THP.
- Tighten up requirements for initialising GCSCR*.
- Only generate GCS signal frames for threads using GCS.
- Only context switch EL1 GCS registers if S1PIE is enabled.
- Move context switch of GCSCRE0_EL1 to EL0 context switch.
- Make GCS registers unconditionally visible to userspace.
- Use FHU infrastructure.
- Don't change writability of ID_AA64PFR1_EL1 for KVM.
- Remove unused arguments from alloc_gcs().
- Typo fixes.
- Link to v9: https://lore.kernel.org/r/20240625-arm64-gcs-v9-0-0f634469b8f0@kernel.org

Changes in v9:
- Rebase onto v6.10-rc3.
- Restructure and clarify memory management fault handling.
- Fix up basic-gcs for the latest clone3() changes.
- Convert to newly merged KVM ID register based feature configuration.
- Fixes for NV traps.
- Link to v8: https://lore.kernel.org/r/20240203-arm64-gcs-v8-0-c9fec77673ef@kernel.org

Changes in v8:
- Invalidate signal cap token on stack when consuming.
- Typo and other trivial fixes.
- Don't try to use process_vm_write() on GCS, it intentionally does not
  work.
- Fix leak of thread GCSs.
- Rebase onto latest clone3() series.
- Link to v7: https://lore.kernel.org/r/20231122-arm64-gcs-v7-0-201c483bd775@kernel.org

Changes in v7:
- Rebase onto v6.7-rc2 via the clone3() patch series.
- Change the token used to cap the stack during signal handling to be
  compatible with GCSPOPM.
- Fix flags for new page types.
- Fold in support for clone3().
- Replace copy_to_user_gcs() with put_user_gcs().
- Link to v6: https://lore.kernel.org/r/20231009-arm64-gcs-v6-0-78e55deaa4dd@kernel.org

Changes in v6:
- Rebase onto v6.6-rc3.
- Add some more gcsb_dsync() barriers following spec clarifications.
- Due to ongoing discussion around clone()/clone3() I've not updated
  anything there, the behaviour is the same as on previous versions.
- Link to v5: https://lore.kernel.org/r/20230822-arm64-gcs-v5-0-9ef181dd6324@kernel.org

Changes in v5:
- Don't map any permissions for user GCSs, we always use EL0 accessors
  or use a separate mapping of the page.
- Reduce the standard size of the GCS to RLIMIT_STACK/2.
- Enforce a PAGE_SIZE alignment requirement on map_shadow_stack().
- Clarifications and fixes to documentation.
- More tests.
- Link to v4: https://lore.kernel.org/r/20230807-arm64-gcs-v4-0-68cfa37f9069@kernel.org

Changes in v4:
- Implement flags for map_shadow_stack() allowing the cap and end of
  stack marker to be enabled independently or not at all.
- Relax size and alignment requirements for map_shadow_stack().
- Add more blurb explaining the advantages of hardware enforcement.
- Link to v3: https://lore.kernel.org/r/20230731-arm64-gcs-v3-0-cddf9f980d98@kernel.org

Changes in v3:
- Rebase onto v6.5-rc4.
- Add a GCS barrier on context switch.
- Add a GCS stress test.
- Link to v2: https://lore.kernel.org/r/20230724-arm64-gcs-v2-0-dc2c1d44c2eb@kernel.org

Changes in v2:
- Rebase onto v6.5-rc3.
- Rework prctl() interface to allow each bit to be locked independently.
- map_shadow_stack() now places the cap token based on the size
  requested by the caller not the actual space allocated.
- Mode changes other than enable via ptrace are now supported.
- Expand test coverage.
- Various smaller fixes and adjustments.
- Link to v1: https://lore.kernel.org/r/20230716-arm64-gcs-v1-0-bf567f93bba6@kernel.org

---
Mark Brown (16):
      arm64/gcs: Ensure FGTs for EL1 GCS instructions are disabled
      KVM: arm64: Drop the SPSR_EL1 and ELR_EL1 trap accessors
      KVM: arm64: Manage GCS access and registers for guests
      KVM: arm64: Ensure GCS memory effects are visible
      KVM: arm64: Set PSTATE.EXLOCK when entering an exception
      KVM: arm64: Validate GCS exception lock when emulating ERET
      KVM: arm64: Forward GCS exceptions to nested guests
      KVM: arm64: Preserve ISS2.GCS when injecting a Data Abort
      KVM: arm64: Fully implement GCS in the stage-1 walker
      KVM: arm64: Allow GCS to be enabled for guests
      KVM: selftests: arm64: Check invalid feature combination handling
      KVM: selftests: arm64: Add GCS registers to get-reg-list
      KVM: selftests: arm64: Add GCS to set_id_regs
      KVM: selftests: arm64: Only restore SPSR_EL1 and ELR_EL1 if they change
      tools: Synchronise the kernel esr.h
      KVM: selftests: arm64: Add GCS EXLOCK exception emulation test

 arch/arm64/include/asm/el2_setup.h                 |   5 +
 arch/arm64/include/asm/kvm_emulate.h               |  13 +
 arch/arm64/include/asm/kvm_host.h                  |  14 +
 arch/arm64/include/asm/kvm_nested.h                |  32 ++
 arch/arm64/include/asm/vncr_mapping.h              |   2 +
 arch/arm64/include/uapi/asm/ptrace.h               |   1 +
 arch/arm64/kvm/arm.c                               |  18 +
 arch/arm64/kvm/at.c                                |   4 +-
 arch/arm64/kvm/config.c                            |  14 +
 arch/arm64/kvm/emulate-nested.c                    |  11 +-
 arch/arm64/kvm/handle_exit.c                       |  18 +-
 arch/arm64/kvm/hyp/exception.c                     |  40 +-
 arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h         |  39 ++
 arch/arm64/kvm/hyp/nvhe/hyp-main.c                 |   7 +
 arch/arm64/kvm/hyp/vhe/switch.c                    |   4 +
 arch/arm64/kvm/hyp/vhe/sysreg-sr.c                 |  20 +
 arch/arm64/kvm/inject_fault.c                      |   6 +-
 arch/arm64/kvm/nested.c                            |   6 +-
 arch/arm64/kvm/sys_regs.c                          |  72 +--
 tools/arch/arm64/include/asm/esr.h                 | 146 +++++-
 tools/testing/selftests/kvm/Makefile.kvm           |   1 +
 tools/testing/selftests/kvm/arm64/gcs_exceptions.c | 500 +++++++++++++++++++++
 tools/testing/selftests/kvm/arm64/get-reg-list.c   |  12 +
 tools/testing/selftests/kvm/arm64/set_id_regs.c    | 105 +++++
 tools/testing/selftests/kvm/lib/arm64/handlers.S   |  10 +
 25 files changed, 1048 insertions(+), 52 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git fs-current
change-id: 20230303-arm64-gcs-e311ab0d8729

Best regards,
--  
Mark Brown <broonie@kernel.org>

