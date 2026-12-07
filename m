Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653750;
	b=ld1afEZ1OmTrim1pCrL3Fl4idc7wa7sAj+/JmaWOVX9lcN2uBm/7S+CHAhafQEg71MJf
	 4LAwv5HI5jz2j4GWBzaBVudenB4HpUQ21Mr2qmm2+LR2ZwYAjngddSBf2GP71Qb9ejV+x
	 3+T8cCr9HOpucKt0TIppWOo6iO0EwO2/qYHp88OdXTBiH4g/lTDxL7AuYT7+qyDrlY6YV
	 fusUL9fAr6Ikn7PEk9hzwOfEC0MeVb8gz03ct/YOJU4TLSNfDbTsR0jNx+PTchrP4qu+6
	 n3quiMiaMMbyTqSwjt3z7WVD5c2O6ucqkq+GmiddFt8mIYmXJOG/9yAcRScMM82OO7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653750;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=o3nd8AGoGCU3YEg8XuSa7zzeQonzSkBa30P9tEaLmJ0=;
	b=V/dejf3UbzvBkgdmFzaMBVb6Pm+2bFPXypO01XoyWd7pO73zOzUXtQUxZtWgq08qjRzk
	 Xk0N5iSQ74f2/C0aDJdOK8CpAgqOZQKGl2h/0I+c1dPzMry8rQc1YsHaZPVBnYPYsyIzX
	 hJp3S7oBMTUR3yQhQJt54DOSGVPFn0F16BwSE5SMDkfseZBuyv0v6rrUDPcL0399iJUr/
	 qmjYHmu0eo8JkfzZWV0Qh6QYpg4cUjHtq4bvSn5ywuh2tIic6tr4oxBWuZ1MHHsBHA1ow
	 6V/LKzwIQ789oRBLx00S9jtOfxZxe/8Z88oSyZ08GCTiqgJSUSi6KiycdQ0wn17mNHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=k3oGS23J;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D4967606A322
	for <kvmarm@lists.linux.dev>; Mon,  7 Dec 2026 14:29:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4967606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=k3oGS23J
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id EF2751476;
	Mon,  7 Dec 2026 06:29:05 -0800 (PST)
Received: from entos-yitian-01.Arm.com (unknown [10.168.196.233])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id B4F183F7B4;
	Mon,  7 Dec 2026 06:29:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796653748; bh=YEQ/I4a01q0X3Ad+CqrbAOTf7CS2h2dlO+up+vHZ4vw=;
	h=From:To:Cc:Subject:Date:From;
	b=k3oGS23JS7b6ADEhutbPJoJtS4jqmDlzgW7h5k788xSzl9NeB6q9yMrT+vYKXrd/A
	 Wl3q0lE/Hqgd7gzNaVQiZQXVsNBH9e9SxQDWZu88/4donFldoPAVzgCMRm5a+22AvA
	 jvpCjrjPHVMcv99dVZcv7CiE9Fkwkap/F4LqVqnM=
From: Jia He <justin.he@arm.com>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>
Cc: nd@arm.com,
	Jia He <justin.he@arm.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Shuah Khan <shuah@kernel.org>,
	Sascha Bischoff <Sascha.Bischoff@arm.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Dan Carpenter <dan@pereq.eu>,
	Yao Yuan <yaoyuan@linux.alibaba.com>,
	Wei-Lin Chang <weilin.chang@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH v4 0/3] KVM: arm64: Initialise vCPU state before vcpu_load() in pre-fault and set-events
Date: Mon,  7 Dec 2026 14:28:48 +0000
Message-Id: <20261207142851.3709151-1-justin.he@arm.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

KVM_PRE_FAULT_MEMORY and KVM_SET_VCPU_EVENTS call vcpu_load() before
the first KVM_RUN, while arm64 only initialises sysreg_masks, traps,
vncr_tlb and nested vGIC state on the first KVM_RUN. On NV, this lets
userspace trigger a NULL vncr_tlb dereference in kvm_map_l1_vncr() and
evaluate KVM_SET_VCPU_EVENTS routing against unfinalised sysreg masks.

Following the v3 discussion with Marc and Wei-Lin, v4 replaces the
partial-loading approach with early one-time vCPU initialisation
(kvm_vcpu_first_run_init(), tracked by VCPU_HAS_RUN_ONCE instead of
vcpu->pid) before vcpu_load(). The kernel fix is split into patch 1
(KVM_SET_VCPU_EVENTS, Cc: stable for 5651590be08a) and patch 2
(KVM_PRE_FAULT_MEMORY, new in 7.4). Patch 3 updates
nv_pre_fault_memory_test.

A few points for review:
- KVM_SET_VCPU_EVENTS only runs early init (and vcpu_load()/vcpu_put())
  for NV vCPUs with a pending exception. Non-NV injection does not need
  loaded hardware state, and for protected VMs early init would call
  pkvm_create_hyp_vcpu() and make subsequent SET/GET_ONE_REG and
  KVM_ARM_VCPU_INIT return -EPERM. All-zero calls remain a no-op.
- Calling either ioctl before vGIC configuration is complete will fail
  in kvm_vgic_map_resources() and mark the VM dead (-EIO on subsequent
  ioctls), matching the first KVM_RUN. Please let me know if you prefer
  dropping Cc: stable on patch 1 because of this setup-order change for
  NV KVM_SET_VCPU_EVENTS.
- For KVM_PRE_FAULT_MEMORY, early init runs before faulting pages, so
  VM/vCPU configuration may already be finalised even if the ioctl
  later returns -ENOENT or -EINTR.

Tested on a Neoverse-N2 host (4 KiB pages, lockdep enabled) and on a
64 KiB kernel for selftest alignment:
- nv_pre_fault_memory_test passes 5/5 (EL1 and EL2) on 4 KiB and passes
  EL1 cases on 64 KiB; pre_fault_memory_test passes across all modes.
- Neither ioctl triggers the NULL vncr_tlb oops (10 runs each), and
  pre-first-run SEA with RAS hidden and raw HCR_EL2.TEA=1 routes to EL1.
- No new kernel warnings or lockdep splats.

Based on kvmarm/fixes (kvmarm-fixes-7.4-3), for commit 5651590be08a.

Changes since v3:
- Switch from partial loading to early kvm_vcpu_first_run_init(), split
  into patches 1 and 2, and update api.rst (Marc, Wei-Lin).
- Patch 3: adapt SVE test to expect -EPERM before finalisation, add
  pre-first-run KVM_SET_VCPU_EVENTS coverage, and drop the staged-ctxt
  test that assumed vcpu_load() was skipped.

Changes since v2:
- Guard kvm_pmu_nested_transition() and use getpagesize() in selftest
  (sashiko-bot).

Changes since v1:
- Rebased on kvmarm/fixes, covered KVM_SET_VCPU_EVENTS, dropped v1
  patch 2 and vgic_maintenance_handler() hunk (Marc, Lorenzo, Yao Yuan).

v3: https://lore.kernel.org/r/20261206031105.497206-1-justin.he@arm.com
v2: https://lore.kernel.org/r/20261204090914.459990-1-justin.he@arm.com
v1: https://lore.kernel.org/r/20261123150917.2679600-1-justin.he@arm.com

Jia He (3):
  KVM: arm64: Initialise vCPU state before vcpu_load() in
    KVM_SET_VCPU_EVENTS
  KVM: arm64: Initialise vCPU state before KVM_PRE_FAULT_MEMORY
  KVM: selftests: arm64: Test pre-first-run KVM_PRE_FAULT_MEMORY and
    KVM_SET_VCPU_EVENTS

 Documentation/virt/kvm/api.rst                |  13 +-
 arch/arm64/include/asm/kvm_host.h             |   6 +-
 arch/arm64/kvm/arm.c                          |  21 +-
 arch/arm64/kvm/guest.c                        |  43 +-
 arch/arm64/kvm/mmu.c                          |   4 +-
 .../kvm/arm64/nv_pre_fault_memory_test.c      | 416 ++++++++++++++++--
 6 files changed, 439 insertions(+), 64 deletions(-)


base-commit: 012e4bc01e339a65dc7c59181b5efb33b171d12c
-- 
2.34.1

