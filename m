Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447254;
	b=G6yuxkJPf4cOQTPdqj7hoLzgrVBYIqljbe3rzNHUTj5EDl+ko0DAaCkDqM+6FPHbVfFx
	 LGn7tMDrUd6+4YCbLxveSiL5Iqt4EZSBj5y0A6+Pmzn2o5fi3pbjosAidr4IfwbuBmlB6
	 7RzC+kFCleG9rv6ZmJCqdkx94diyBNj4vJejSDQnGvOtK8GYvTe3D9NhRS27dsTUuv/nm
	 5OPeLvpCo2eVq9pEEqFv9KwJ3I7smPjAclrs91aGF1tZURFYU8Bmqdc0DJTsTJxJkOTVR
	 L7iRbbtl/AFoQbtjO2C1CrqGOWKyk3l1ik+7Cpru4/LWz1ONRZvvGB5R4Uj5f5x8ITA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447254;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=8HRm6fC7OnYD4A1f3r2Dl2e9fEP/HeUPdmqrzMfHFtU=;
	b=EvmzzXQLGTtcgWQajnr+0cqiDUeZaVNjbzcZg/R49kRAuZIbjgU0kQ/gOFbqdPXKIoiQ
	 PnOWXkrqYV/MQfFyhwkTEpb5pE31ALyhZ9JV02e6nUoCmQ7Msznf7puvhNGJBj3bzAkE+
	 f+tcHb9Qx7+8eQxX2ncak/JRYz9iIv9la0unJZEkZy3FOl6etzQOAhGZnuzcgJ0H9hn+D
	 Maf/ZvzH1++x9Hs61WPGg1/o3LDlqWfUO9TkTZ58/D6XTBZiCcoRQPl+9XV79bDfZHKeb
	 ATNxMCKXR3TpzDNKLbrbPKSyKuw9y/iNnThahCLpGomvEzrqQGOElJwVJR57EomdFow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OqnUk7IA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F703606A32D;
	Wed, 16 Dec 2026 18:54:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OqnUk7IA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ABB451F01565;
	Wed, 16 Dec 2026 18:54:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797447253;
	bh=8HRm6fC7OnYD4A1f3r2Dl2e9fEP/HeUPdmqrzMfHFtU=;
	h=Date:From:To:Cc:Subject;
	b=OqnUk7IAzYdEfKVLLOwPBDUO/5QvsRjgglGRrKNozNgnTn7j0+qNRFJUPv423FxbD
	 Dv3yaSv+Oa80ghGay3Y2OW/0kgvcff+zlisOrsDj400h4L/deyvqiws50SzB9DOYBR
	 YNkm7W4ZGtRgbSaDBLlfEwUC5Vnjym/MUkWXz+ujG4IH8YGQBjuO1vi7ODAclDIoy3
	 5rD8bBu5egGsQI42QS9CWAiyvKcwqz6rFihb9r2Cp9VAJ+nnNvFl+gBxsLzC9pNbYX
	 8GJgbVNYomDudpSLjZjGHlqhcuIBdeyr/6yd+zjlxLpjILEWxY7x43o1/ITZK+VoeN
	 jsfSuGMogI7MA==
Date: Wed, 16 Dec 2026 10:54:12 -0800
From: Oliver Upton <oupton@kernel.org>
To: Paolo Bonzini <pbonzini@redhat.com>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Marc Zyngier <maz@kernel.org>,
	Claudio Imbrenda <imbrenda@linux.ibm.com>,
	Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>, linux-kernel@vger.kernel.org
Subject: [GIT PULL] KVM/arm64 updates for 7.5
Message-ID: <ayLeVEx03Kp3adBG@kernel.org>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi Paolo,

Here's the bulk of the KVM/arm64 changes for 7.5. Well, if you could call
it that. The deluge of fixes continues which mixed poorly with bandwidth
limitations, leading to this release being quite thin.

The biggest update we have here is the sysreg infrastructure is now shared
with S390. Included here is the arm64 patch prefix which is on a topic
branch appearing in both ours and the KVM/s390 pull [1]. Besides that, we've
picked a bunch of new architectural features for protected VMs and various
minor fixes and improvements throughout the shop.

I do not see the fix volume decreasing, so please anticipate several pull
requests coming your way this release cycle. Also, I notice you haven't
pulled Marc's final batch of fixes yet [2]. Ideally that goes into 7.4,
if you want me to pull the fixes and re-tag then please let me know.

Hope you get to have a restful holiday break. Please pull :)

Thanks,
Oliver

[1]: https://lore.kernel.org/kvm/20261210154702.50581-1-borntraeger@linux.ibm.com/
[2]: https://lore.kernel.org/kvmarm/20261211135514.2777344-1-maz@kernel.org/

The following changes since commit fe6ff8d5d675c01793b9f051d16055dd4aa75244:

  Linux 7.4-rc5 (2026-11-29 14:20:14 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/kvmarm/kvmarm.git/ tags/kvmarm-7.5

for you to fetch changes up to fac859ecd6fe989a322ca8c9e8dfb2a3428bf207:

  Merge branch 'kvm-arm64/optimize-pagesplit' into kvmarm/next (2026-12-15 22:00:06 -0800)

----------------------------------------------------------------
KVM/arm64 changes for 7.5

 - Expand the set of CPU features exposed to protected VMs, adding
   support for self-hosted debug and SVE alongside a laundry list of
   previously hidden features that already have hypervisor support

 - Minor restructuring of KVM/arm64's sysreg emulation and associated
   headers so they can be shared with the arm64 variant of KVM on s390

 - Optimize hugepage splitting by allowing page table walks to limit
   how far down the hierarchy they descend, avoiding unnecessary visits
   of level-3 PTEs and improving dirty log ioctl latency

 - Additional stage-2 MMU optimizations, resuming page table teardown
   at the next valid IPA and fast-failing PMD promotion for non-PMD
   folios to avoid an unnecessary host stage-1 walk

 - Improvements to pKVM hyp tracing, adding tracepoints for guest and
   host HVCs along with ESR exception class reporting in hyp_enter

 - Various fixes across KVM/arm64, including stricter enforcement of
   disallowed AArch32 execution, clearing VDISR_EL2 when FEAT_RAS is
   hidden, skipping empty TLBIs on unmap, enforcing the 16-bit INTID
   limit on the GICv5 IRS, topping up the MMU memcache on stage-2
   faults, and always trapping MPAM registers

 - Debugging improvements to the set_id_regs selftest

----------------------------------------------------------------
Atish Patra (1):
      KVM: arm64: Skip deferred TLB invalidation for empty unmaps

Fuad Tabba (28):
      KVM: arm64: Resume stage-2 teardown where the walk stopped
      KVM: arm64: Resume a pKVM stage-2 teardown at the next mapping
      KVM: arm64: Only allow ptrauth for a pVM on a system with full ptrauth
      KVM: arm64: Don't advertise the host's MTE_frac to protected VMs
      KVM: arm64: Add support for self-hosted debug in protected guests
      KVM: arm64: Remove redundant kern_hyp_va() calls from the pKVM FP sync
      KVM: arm64: Allocate a protected vCPU's SVE state at EL2
      KVM: arm64: Advertise ID_AA64ZFR0_EL1 to protected VMs
      KVM: arm64: Allow protected VMs to use SVE
      KVM: arm64: Move the VM's FGU initialisation into config.c
      KVM: arm64: Report an incomplete feature map with WARN_ON()
      KVM: arm64: Advertise the GICv3 CPU interface to protected VMs on GICv5
      KVM: arm64: Compute a protected vCPU's fine-grained traps at EL2
      KVM: arm64: Advertise TCR2, SCTLR2, S1PIE and S1POE to protected VMs
      KVM: arm64: Advertise MOPS to protected VMs
      KVM: arm64: Advertise FPMR to protected VMs
      KVM: arm64: Advertise HBC, CLRBHB, RPRFM, CSSC and LUT to protected VMs
      KVM: arm64: Advertise FAMINMAX, LSFE, LSUI and FPRCVT to protected VMs
      KVM: arm64: Advertise AFP and RPRES to protected VMs
      KVM: arm64: Advertise ECBHB, TIDCP1, TTST and LVA to protected VMs
      KVM: arm64: Advertise FP8 and F16MM to protected VMs
      KVM: arm64: Advertise ECV, HAFT and ETS3 to protected VMs
      KVM: arm64: Trap guest MPAM accesses whenever MPAM is implemented
      KVM: arm64: gic-v5: Limit IRS_IDR2.ID_BITS to 16 bits
      KVM: arm64: Kill the VM if a guest enters AArch32 when it isn't allowed
      KVM: arm64: Remove AArch32 from the host's view of protected VMs
      KVM: arm64: Update the host's copy of a protected vCPU's mode on every exit
      KVM: arm64: Use the VM's ID_AA64PFR0_EL1 to check if AArch32 is allowed

Leonardo Bras (3):
      KVM: arm64: Avoid re-testing walk_continue
      KVM: arm64: Add support for early termination of table walk recursion
      KVM: arm64: Make stage2_split_walker() skip unnecessary walks

Lorenzo Stoakes (ARM) (1):
      KVM: arm64: Unconditionally top up the mmu memcache on user fault

Marc Zyngier (1):
      KVM: arm64: Mandate CONFIG_ARM64_RAS_EXTN for KVM support

Mark Brown (3):
      KVM: selftests: arm64: Report set_id_reg reads of test registers as tests
      KVM: selftests: arm64: Report register reset tests individually
      KVM: selftests: arm64: Make set_id_regs bitfield validity checks non-fatal

Minhang Zhang (2):
      KVM: arm64: Clear the guest's view of DISR_EL1 when RAS is hidden
      KVM: arm64: Only clamp MTE_frac when the VM has MTE

Oliver Upton (7):
      Merge branch 'kvm-arm64/mmu-misc-7.5' into kvmarm/next
      Merge branch 'kvm-arm64/pkvm-cpu-features' into kvmarm/next
      Merge branch 'kvm-arm64/hyp-trace-7.5' into kvmarm/next
      Merge branch 'kvm-arm64/selftests-7.5' into kvmarm/next
      Merge branch 'kvm-arm64/sysregs-s390' into kvmarm/next
      Merge branch 'kvm-arm64/fixes-7.5' into kvmarm/next
      Merge branch 'kvm-arm64/optimize-pagesplit' into kvmarm/next

Steffen Eiden (11):
      KVM: arm64: Route VM ID register accesses through helpers
      KVM: arm64: Refactor idreg caching into dedicated structure
      KVM: arm64: Extract number of sys_reg_desc into a constant
      arm64: sysreg: Convert OSLSR to automatic register generation
      arm64: vdso: Define ARM64_S390_COMMON=1 for all vdso builds
      arm64: Prepare headers for sysreg sharing with s390
      arm64: Share system register related headers and functions with s390
      KVM: s390: arm64: Prepare for sharing arm64 SVE and ftr-reg code
      KVM: arm64: Prepare sys_regs.c for sharing with s390
      KVM: arm64: Share system register code with s390
      KVM: arm64: Remove unused gicv5 include

Vincent Donnefort (6):
      KVM: arm64: Fast fail transparent_hugepage_adjust() for non-PMD folios
      KVM: arm64: Add missing exception classes to kvm_arm_exception_class
      KVM: arm64: Use HYP_REASON_ERET_HOST on trace_hyp_exit from PSCI_CPU_ON
      KVM: arm64: Add ESR class to the hyp_enter hyp event
      KVM: arm64: Add guest_hvc hyp event
      KVM: arm64: Add host_hvc hyp event

 Documentation/arch/arm64/asymmetric-32bit.rst   |   4 +-
 Documentation/virt/kvm/arm/pkvm.rst             |  13 +-
 arch/arm64/include/asm/cache.h                  |   3 +
 arch/arm64/include/asm/cputype.h                |   3 +
 arch/arm64/include/asm/kvm_arm.h                |  13 +-
 arch/arm64/include/asm/kvm_emulate.h            |   5 +-
 arch/arm64/include/asm/kvm_host.h               | 105 ++++---
 arch/arm64/include/asm/kvm_hyp.h                |   6 +
 arch/arm64/include/asm/kvm_hypevents.h          |  55 +++-
 arch/arm64/include/asm/kvm_pgtable.h            |  11 +-
 arch/arm64/include/asm/kvm_pkvm.h               |  16 +-
 arch/arm64/include/asm/spectre.h                |  13 +-
 arch/arm64/include/asm/sysreg.h                 |  12 +-
 arch/arm64/kernel/vdso32/Makefile               |   2 +
 arch/arm64/kvm/Kconfig                          |   1 +
 arch/arm64/kvm/arm.c                            |  34 ++-
 arch/arm64/kvm/config.c                         |  36 ++-
 arch/arm64/kvm/guest.c                          |  11 +-
 arch/arm64/kvm/hyp/include/hyp/switch.h         |  10 +-
 arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h      |  15 +-
 arch/arm64/kvm/hyp/include/nvhe/pkvm.h          |   1 +
 arch/arm64/kvm/hyp/nvhe/Makefile                |   4 +-
 arch/arm64/kvm/hyp/nvhe/hyp-main.c              |  31 +--
 arch/arm64/kvm/hyp/nvhe/pkvm.c                  |  73 +++--
 arch/arm64/kvm/hyp/nvhe/psci-relay.c            |   2 +-
 arch/arm64/kvm/hyp/nvhe/switch.c                |  18 +-
 arch/arm64/kvm/hyp/nvhe/sys_regs.c              | 355 ++++++++++++++++++++++--
 arch/arm64/kvm/hyp/pgtable.c                    |  71 ++++-
 arch/arm64/kvm/hyp_trace.c                      |  52 +++-
 arch/arm64/kvm/mmu.c                            |  67 +++--
 arch/arm64/kvm/pkvm.c                           |  11 +-
 arch/arm64/kvm/reset.c                          |   2 +
 arch/arm64/kvm/sys_regs.c                       | 144 ++++++----
 arch/arm64/kvm/sys_regs.h                       |   1 +
 arch/arm64/kvm/vgic/vgic-irs-v5.c               |   4 +
 arch/arm64/tools/sysreg                         |  14 +
 arch/s390/kvm/arm64/arm.c                       |   2 +
 arch/s390/kvm/arm64/guest.c                     |   6 +
 include/kvm/arm_arch_timer.h                    |   2 -
 tools/arch/arm64/include/asm/sysreg.h           |  12 +-
 tools/testing/selftests/kvm/arm64/set_id_regs.c | 152 +++++++---
 41 files changed, 1030 insertions(+), 362 deletions(-)
