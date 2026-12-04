Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796375378;
	b=NEzD18Tlfo/3nRMeJJ3X1llwnDGRc33BuLaGkPHxQF1hlEdkAXvi2Ou9DGRAnJuR4Bef
	 JH+pEbjtcFvZ7YWMA3QEtgiEjtu7OmF6FxspSpL23mOSWoRhmSR8s8JII/SPg7/7eVTsk
	 VcoosVkEK/0ao/FMNHtwRxyLLzPrcjlwddLQoPPNuymKiGw0SuS9IgMg6XdepkqHvlTbd
	 s3uz/vZMc52yZifUf0OB/50nlmLm9vXGqj+AQzuJdN5t6f9bpgHfBIOPhX5JaZ+QHrrs4
	 EvGE9BOR6ChhL3Itw3dVVrr+dbrZzg4z//Vb5ubArj0Dygg/KWQeXc5tIIm6tv+B3Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796375378;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PzRNsYkHa+GwZMVBTW2xtdZ2bHmaT5CITGBxTGYMIYw=;
	b=l3yGiCI36AU0alJJmC8Hx8fgnVpR+WxC7UjdEu/bdlD9wn2wdOsa+PQO9aMK71zWx585
	 4s3+sVzFmRc1LZlNyxjJ4NJmbfKk2NxHLkJv33K83RJ0/KyFjXfmiX/5ROzsSmYnZtM85
	 8FXUz8vGOr4fej0rmawvvqoHL2CpHXVEc49KUtd0KDBzCuz7VATEJiyPdt/wMZ3ZOyMIv
	 IvmqjFb4XjL3ZC0jbrSHp8EPuPGMq1J6sd2VEDwEfnUqGUyjCca+380Op3ix5D3igGFN8
	 UA3w1PTsWU8a/2m+DcDhjkm3moEaHSDQRBoSP9QEFIO3WaBhB/VTvmVyAbwroOkNQ7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=WSylYXRd;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 49282606A682
	for <kvmarm@lists.linux.dev>; Fri,  4 Dec 2026 09:09:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49282606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=WSylYXRd
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id D7D4D14BF;
	Fri,  4 Dec 2026 01:09:34 -0800 (PST)
Received: from entos-yitian-01.Arm.com (unknown [10.168.196.233])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id F3F633F632;
	Fri,  4 Dec 2026 01:09:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796375377; bh=s1BePNwP/ylBlXkl9b7KjqYbPUwh7Y8BNhze2ThuFEk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=WSylYXRdEIzwRIjOYIZnKonLA3KFlRa0Lhh/2IFYJprTCTrwsFAffsJkd7SFrFZDL
	 w9zpt9YRkfHv8m0x1aENYbNrjxrAJ/lJyPwDdzVtItDbOPzWPcuEinMWMXXqbgGnsU
	 eNQTk9k/bE86y+08L2y07PueyioEl6vis/EacIJk=
From: Jia He <justin.he@arm.com>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>
Cc: Jia He <justin.he@arm.com>,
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
Subject: [PATCH v2 1/2] KVM: arm64: Don't load hardware vCPU state before first run
Date: Fri,  4 Dec 2026 09:09:13 +0000
Message-Id: <20261204090914.459990-2-justin.he@arm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204090914.459990-1-justin.he@arm.com>
References: <20261204090914.459990-1-justin.he@arm.com>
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
the first KVM_RUN, whereas arm64 only initialises sysreg_masks, trap
configuration, vncr_tlb and nested vGIC state on the first KVM_RUN in
kvm_arch_vcpu_run_pid_change().

Running the full vcpu_load() path early reads unsanitised guest sysregs
and touches uninitialised nested state. For instance, if userspace
clears ID_AA64MMFR4_EL1.NV_frac to 0 (so vncr_tlb is never allocated),
sets HCR_EL2.NV=1 at EL1 and calls either ioctl, kvm_vcpu_load_hw_mmu()
queues KVM_REQ_MAP_L1_VNCR_EL2. The first KVM_RUN then dereferences a
NULL vncr_tlb in kvm_map_l1_vncr() with preemption disabled and
kvm->mmu_lock held for read:

  [   73.636014] Unable to handle kernel NULL pointer dereference at virtual address 0000000000000078
  [   73.801972] pc : kvm_map_l1_vncr+0x48/0x2d0
  [   73.884820] Call trace:
  [   73.887253]  kvm_map_l1_vncr+0x48/0x2d0 (P)
  [   73.891422]  check_nested_vcpu_requests+0xb8/0x168
  [   73.896200]  check_vcpu_requests+0x2a0/0x428
  [   73.900458]  kvm_arch_vcpu_ioctl_run+0x2d8/0x6d8
  [   73.905062]  kvm_vcpu_ioctl+0x388/0xaf0

Neither ioctl needs hardware vCPU state loaded before the first run.
kvm_arch_vcpu_pre_fault_memory() only populates &kvm->arch.mmu and only
needs generic vcpu_load() to set kvm_running_vcpu for dirty-ring
tracking. KVM_SET_VCPU_EVENTS has nothing to put before the first run,
and the first KVM_RUN loads the updated state.

Skip the arch vcpu_load()/vcpu_put() callbacks until vcpu_has_run_once()
is true. In KVM_RUN, vcpu->pid is set under vcpu->mutex after
kvm_arch_vcpu_run_pid_change() succeeds and before vcpu_load().

With kvm_running_vcpu now set without VHE state on the CPU, an MMU
notifier triggered during pre-faulting (e.g. by concurrent or direct
reclaim) for another stage-2 MMU would cause VHE enter_vmid_context()/
exit_vmid_context() to save and load vcpu->arch.hw_mmu even though it
was never loaded. Use host_ctxt->__hyp_running_vcpu instead, matching
nVHE.

Fixes: 34cfa9b3af17 ("KVM: arm64: Implement KVM_PRE_FAULT_MEMORY")
Fixes: 5651590be08a ("KVM: arm64: Load the vcpu in KVM_SET_VCPU_EVENTS")
Signed-off-by: Jia He <justin.he@arm.com>
---
 arch/arm64/kvm/arm.c         | 17 +++++++++++++++--
 arch/arm64/kvm/hyp/vhe/tlb.c |  3 ++-
 2 files changed, 17 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
index 21cd872ea394..a18e2ee26583 100644
--- a/arch/arm64/kvm/arm.c
+++ b/arch/arm64/kvm/arm.c
@@ -811,6 +811,16 @@ static void pkvm_vcpu_load(struct kvm_vcpu *vcpu)
 void kvm_arch_vcpu_load(struct kvm_vcpu *vcpu, int cpu)
 {
 	vcpu->cpu = cpu;
+
+	/*
+	 * KVM_PRE_FAULT_MEMORY and KVM_SET_VCPU_EVENTS call vcpu_load()
+	 * before the first KVM_RUN has finalised the VM and vCPU state in
+	 * kvm_arch_vcpu_run_pid_change(). Neither needs the hardware vCPU
+	 * state on the CPU.
+	 */
+	if (unlikely(!vcpu_has_run_once(vcpu)))
+		return;
+
 	vcpu->arch.vcpu_ops->vcpu_load(vcpu);
 
 	if (!cpumask_test_cpu(cpu, vcpu->kvm->arch.supported_cpus))
@@ -862,8 +872,11 @@ static void pkvm_vcpu_put(struct kvm_vcpu *vcpu)
 
 void kvm_arch_vcpu_put(struct kvm_vcpu *vcpu)
 {
-	vcpu->arch.vcpu_ops->vcpu_put(vcpu);
-	vcpu_clear_on_unsupported_cpu(vcpu);
+	if (likely(vcpu_has_run_once(vcpu))) {
+		vcpu->arch.vcpu_ops->vcpu_put(vcpu);
+		vcpu_clear_on_unsupported_cpu(vcpu);
+	}
+
 	vcpu->cpu = -1;
 }
 
diff --git a/arch/arm64/kvm/hyp/vhe/tlb.c b/arch/arm64/kvm/hyp/vhe/tlb.c
index 33ac9a8c954e..98df0bb0a05c 100644
--- a/arch/arm64/kvm/hyp/vhe/tlb.c
+++ b/arch/arm64/kvm/hyp/vhe/tlb.c
@@ -20,11 +20,12 @@ struct tlb_inv_context {
 static void enter_vmid_context(struct kvm_s2_mmu *mmu,
 			       struct tlb_inv_context *cxt)
 {
-	struct kvm_vcpu *vcpu = kvm_get_running_vcpu();
+	struct kvm_vcpu *vcpu;
 	u64 val;
 
 	local_irq_save(cxt->flags);
 
+	vcpu = host_data_ptr(host_ctxt)->__hyp_running_vcpu;
 	if (vcpu && mmu != vcpu->arch.hw_mmu)
 		cxt->mmu = vcpu->arch.hw_mmu;
 	else
-- 
2.34.1

