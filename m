Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796526690;
	b=C1KwESnss+Lpt4aV73CwEHwvsKkyXXX5NfP6ApIKLGhYxejwEkBUvejxCFiYteYoZrdw
	 8fPGZ4/pguxuavW9MdQA+Y7GykiD6+55i/R4lBVvbwj7n4nTpcXdq/QviaXz2UvYIEdvN
	 UDOcjwmuGtJ8xlmgsSJQ7KJ1bpBlCxM/HA7WggDLZPGbH0aMfwW/N9d+KV9PHJ2tAd0p4
	 Cgh2Oq3tIewkkh1I7lSUi4iDCfY4Bm9HFRqw4HI9HQ1COMHrfm14QvRgIsNnkSmSPPeie
	 ERPC3MuBF59P/kVYNUmEd73O6/+2lsy1/pDZOkjIRtD0HTfwpbqZANJtxZGM0e1iI8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796526690;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Dnm0n0m8vzlPw3m2E1bmrtiafWWDMzkTs/ARElgU9V8=;
	b=ntPKcrSjZ1h7ibHR/zWGGZAK6Zi8V3PJuxYgzgLETW9iJPS8DmPDm1q0psaHFBXB+KHr
	 aQTbmo6wNsOr05XwKgE1upsYrwcrjacP6boHh/8jDlAzqCoz8aSebpke4saYZPU1t1XRI
	 zPP26pZekEruYsvViVsCTiIdAo3iD6N5B7VdZ0gUeZEaJXd/V2x9ng3+Cx5sJItQnERPE
	 ImGuegqCZ7bRTvd3KUBvpcx+hxjCuDzxIq/EsBlyujgexpydLuYaFFuIWin6Dg7ui2h18
	 A1fc8KXHwEgHw4WEdZzy666/aCQoW+HhmTq5ycJCLRUuq2IKgJDETgp4VZGewQqfhHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=UpPhTxqS;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B6DFC606A321
	for <kvmarm@lists.linux.dev>; Sun,  6 Dec 2026 03:11:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6DFC606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=UpPhTxqS
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 106A41477;
	Sat,  5 Dec 2026 19:11:19 -0800 (PST)
Received: from entos-yitian-01.Arm.com (unknown [10.168.196.233])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id D64033F86F;
	Sat,  5 Dec 2026 19:11:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796526681; bh=9AaG+vnqHxhmIqJ2cmYCsYFahTKZwoaNC8lZ6Tigv8A=;
	h=From:To:Cc:Subject:Date:From;
	b=UpPhTxqS5UtBSXLt3deNiYXADFSbh9GvuGWYazUDCBEdYBFU5uxiV8D39FfguXEI5
	 +BUYBUTENsdGGLoptknnVP6yuTjbfEbKrJAdrZnW2zE8oMGRAlWUfCwPGX4Aj9uuS8
	 otWzoveHUwqAm1DVptv+Ab+u+EmUgScnUB1bu3tI=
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
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH v3 0/2] KVM: arm64: Don't load hardware vCPU state before first run
Date: Sun,  6 Dec 2026 03:11:03 +0000
Message-Id: <20261206031105.497206-1-justin.he@arm.com>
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
the first KVM_RUN, while arm64 only finalises VM and vCPU state on the
first KVM_RUN. On NV, this lets userspace queue KVM_REQ_MAP_L1_VNCR_EL2
without a vncr_tlb and dereference NULL in kvm_map_l1_vncr() on the
first KVM_RUN. With 5651590be08a ("KVM: arm64: Load the vcpu in
KVM_SET_VCPU_EVENTS"), an all-zero KVM_SET_VCPU_EVENTS before the first
KVM_RUN is enough, even with pre-faulting disabled.

Patch 1 skips the arch vcpu_load()/vcpu_put() callbacks and
kvm_pmu_nested_transition() until the vCPU has run once, and switches
VHE enter_vmid_context() to __hyp_running_vcpu. Patch 2 extends
nv_pre_fault_memory_test.

KVM_SET_VCPU_EVENTS before the first run still evaluates injection
against unfinalised state; that is left for a separate change.

Tested on a Neoverse-N2 host (4 KiB pages, lockdep enabled) and on
4 KiB / 64 KiB guest kernels for selftest page-size alignment:
- With pre-faulting disabled, an all-zero KVM_SET_VCPU_EVENTS before
  the first KVM_RUN reproduces the NULL vncr_tlb dereference.
- With this series applied, neither KVM_PRE_FAULT_MEMORY nor
  KVM_SET_VCPU_EVENTS triggers the oops (10 runs each), and
  nv_pre_fault_memory_test passes on both 4 KiB and 64 KiB kernels.

Based on kvmarm/fixes (kvmarm-fixes-7.4-3).

Changes since v2:
- Patch 1: skip kvm_pmu_nested_transition() before the first run to
  avoid leaking VHE PMU EL0 counter filtering (sashiko-bot).
- Patch 2: use getpagesize() instead of vm->page_size for pre-fault
  alignment on 16 KiB / 64 KiB host kernels (sashiko-bot).

v2: https://lore.kernel.org/r/20261204090914.459990-1-justin.he@arm.com

Changes since v1:
- Rebased on kvmarm/fixes.
- Patch 1: cover KVM_SET_VCPU_EVENTS as well.
- Patch 1: keep the VHE enter_vmid_context() change and explain the
  MMU notifier/reclaim case (Marc, Lorenzo).
- Patch 1: drop the vgic_maintenance_handler() change (Marc, Lorenzo).
- Patch 1: tighten commit message and move test notes to cover letter.
- Drop v1 patch 2 (Marc).
- Patch 2: list the test cases in the commit message, fix two comments
  and a message (Yao Yuan).

v1: https://lore.kernel.org/r/20261123150917.2679600-1-justin.he@arm.com

Jia He (2):
  KVM: arm64: Don't load hardware vCPU state before first run
  KVM: selftests: arm64: Test KVM_PRE_FAULT_MEMORY before first KVM_RUN

 arch/arm64/kvm/arm.c                          |  17 +-
 arch/arm64/kvm/hyp/vhe/tlb.c                  |   3 +-
 arch/arm64/kvm/pmu-emul.c                     |   2 +-
 .../kvm/arm64/nv_pre_fault_memory_test.c      | 339 ++++++++++++++++--
 4 files changed, 320 insertions(+), 41 deletions(-)

-- 
2.34.1

