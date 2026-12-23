Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.218
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996717;
	b=OMmXNpb5qnwkEtw9EHhrVjChccz9UxVZtzrcUj28J1Li+LDdUsd05gOWq2aH4Umk6NHG
	 FmJoPF2mdP3StBth6Jn8klhtnqDCbxjYLS9KposGqFwz6kQZT7A2JGVB7HoSfMdAZT646
	 +c8mPYLp/MzDKyd3/qsxSiZYrXvCDoyDCNrTRgqpmaMIzihv/jsb/8bMWfauw/jj2m07w
	 pRMF9L3qPMvR9LPKd8/x1o+gvV8ZpidSzk4m0KFb5d2btY0hx5QDe+0JYT2JgGJK/nt9Z
	 fgVkGmINjI9KuVVzhMTpm09nj+VkylITfvUOHJ/44AxbeH0gbFifegql/y9SyBz7fKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996717;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=PNjftQKJ0xg/hVIsW37d2i4iWfOJ6qXwVU8M/iqviYQ=;
	b=Bm72+hNOzyzQciRRMvHqsXMps9UYl6gNdtTxaebibYMsaXZWlfbhNLrQPyY81iri/aUK
	 SnJ2DzEldxbGHvrzEnkkuNkLBva1mIrISgirwWB1MwV+swjp/lOQX0KAjAJZwnzJx3Gei
	 b/kBHI/xkUJE6HcQ5xfWr0T5tW5TX18DLxS7thdlu7o5216jENPn8ZiRhuYU2DbHIhAiM
	 1K5f4YiEMbDpXYRIjGtalCrY2k/yK550UX7KJ2UrmT4JTH8QJT5cKwXeCIfzZTqGZ2MIU
	 5+HKXJSZczhWFkMR2QctwGAKqtk8A8Q1MzxJwZXSVGVGmDDf2sJUzUiyXBKf1sIcu+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=HeMSRHf6;
	arc=none smtp.remote-ip=113.46.200.218
Received: from canpmsgout03.his.huawei.com (canpmsgout03.his.huawei.com [113.46.200.218])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEBA5606A334
	for <kvmarm@lists.linux.dev>; Wed, 23 Dec 2026 03:31:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEBA5606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=HeMSRHf6
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=PNjftQKJ0xg/hVIsW37d2i4iWfOJ6qXwVU8M/iqviYQ=;
	b=HeMSRHf6zkEVzZ7RDmBPGc3G1Rsuc7VyRAPBrcfg+0i2D+ZBlPg7WaYoIk8YYT0VeL2b8NoPy
	EkjImPs2dWLq5GwXuMOvF4H67qjFr4ksKQWPPZc7F4akBZ30RqgEy++d8OxY3lahCCpZ7wfvn9G
	CZKj31S3jEFCrDoek7ZMwLg=
Received: from mail.maildlp.com (unknown [172.19.163.104])
	by canpmsgout03.his.huawei.com (SkyGuard) with ESMTPS id 4jvHYd2DrLzpStn;
	Wed, 23 Dec 2026 11:29:57 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id 1C02C4057F;
	Wed, 23 Dec 2026 11:31:49 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:31:46 +0800
From: Kunkun Jiang <jiangkunkun@huawei.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, Fuad
 Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, Steffen Eiden
	<seiden@linux.ibm.com>, Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu
	<yuzenghui@huawei.com>, Paolo Bonzini <pbonzini@redhat.com>, Sean
 Christopherson <seanjc@google.com>, Will Deacon <will@kernel.org>
CC: <kvmarm@lists.linux.dev>, <linux-arm-kernel@lists.infradead.org>,
	<kvm@vger.kernel.org>, <xiexiaodong16@huawei.com>, <chenlijun42@huawei.com>,
	<liangjiechao@huawei.com>, <huyuyi1@huawei.com>, <lutong14@huawei.com>,
	<yangqinxiong@huawei.com>, <wanghaibin.wang@huawei.com>,
	<wangyanan55@huawei.com>, Kunkun Jiang <jiangkunkun@huawei.com>
Subject: [RFC PATCH 48/86] KVM: arm64: pvm: Pin and reclaim user translation contexts
Date: Wed, 23 Dec 2026 11:28:56 +0800
Message-ID: <20261223032939.2588-49-jiangkunkun@huawei.com>
X-Mailer: git-send-email 2.50.1.windows.1
In-Reply-To: <20261223032939.2588-1-jiangkunkun@huawei.com>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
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
Content-Type: text/plain
X-ClientProxiedBy: kwepems100001.china.huawei.com (7.221.188.238) To
 whupemk300006.china.huawei.com (7.152.184.9)

A guest can change the ASID, address size, permissions or memory
attributes without changing the TTBR0 base. Match user shadows on that
base, TCR, SCTLR, MAIR and the effective ASID. TCR_EL1.A1 selects the
ASID source and TCR_EL1.AS selects its width (Arm ARM, R_SCBSR and
DDI0487M.c D24.2.193).

Accept a guest TTBR0 input size of up to 48 bits for the early Linux
identity map, but cap the user shadow at 47 bits.

Pin the root across scheduling and reclaim only unpinned roots.
Unmapping can drop the MMU lock, so reserve the root first and recheck
the invalidation sequence before publishing it.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/include/asm/kvm_host.h |   4 +
 arch/arm64/include/asm/kvm_pvm.h  |   3 +
 arch/arm64/kvm/arm.c              |  12 ++
 arch/arm64/kvm/pvm/mmu.c          | 194 +++++++++++++++++++++++++++++-
 arch/arm64/kvm/pvm/mmu.h          |  10 ++
 5 files changed, 219 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/include/asm/kvm_host.h b/arch/arm64/include/asm/kvm_host.h
index edc2f83ba2b8..df314fdbbeab 100644
--- a/arch/arm64/include/asm/kvm_host.h
+++ b/arch/arm64/include/asm/kvm_host.h
@@ -517,6 +517,9 @@ struct kvm_arch {
 	u64 pvm_timer_offset;
 	struct kvm_pvm_mmu **suser_mmus;
 	size_t suser_mmus_size;
+	size_t suser_mmus_next;
+	unsigned long invalidate_seq;
+	unsigned int invalidating;
 };
 
 struct kvm_vcpu_fault_info {
@@ -1037,6 +1040,7 @@ struct kvm_vcpu_arch {
 	pid_t pid;
 
 	/* PVM state */
+	struct kvm_pvm_mmu *suser_mmu;
 	struct rv_timer_cpu *rv_timer_cpu;
 	/* Opcode handed from hyp to host for the current UNKNOWN exit. */
 	u32 trapped_insn;
diff --git a/arch/arm64/include/asm/kvm_pvm.h b/arch/arm64/include/asm/kvm_pvm.h
index bf1d21fef2fc..ab1c45603bed 100644
--- a/arch/arm64/include/asm/kvm_pvm.h
+++ b/arch/arm64/include/asm/kvm_pvm.h
@@ -17,6 +17,9 @@ bool kvm_pvm_vgic_cpuif_access(struct kvm_vcpu *vcpu, u32 sysreg,
 			       bool is_write, u64 *val);
 
 #define PVM_SHADOW_S1_VA_BITS 48
+#define PVM_GUEST_S1_MAX_VA_BITS 48
+#define PVM_SHADOW_S1_USER_MAX_VA_BITS 47
+#define PVM_SHADOW_S1_MIN_VA_BITS 25
 #define PVM_GKERNEL_VA_BITS 39
 #define PVM_SHADOW_S1_T0SZ (64 - PVM_GKERNEL_VA_BITS)
 #define PVM_PGTABLE_LEVELS(va) ARM64_HW_PGTABLE_LEVELS(va)
diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
index 0dcc367fb6fb..b80c5e18ddb8 100644
--- a/arch/arm64/kvm/arm.c
+++ b/arch/arm64/kvm/arm.c
@@ -629,6 +629,9 @@ void kvm_arch_vcpu_postcreate(struct kvm_vcpu *vcpu)
 
 void kvm_arch_vcpu_destroy(struct kvm_vcpu *vcpu)
 {
+	if (is_pvm_mode())
+		kvm_pvm_vcpu_put_mmu(vcpu);
+
 	if (!is_protected_kvm_enabled())
 		kvm_mmu_free_memory_cache(&vcpu->arch.mmu_page_cache);
 	else
@@ -1472,6 +1475,15 @@ int kvm_arch_vcpu_ioctl_run(struct kvm_vcpu *vcpu)
 		if (ret > 0)
 			ret = check_vcpu_requests(vcpu);
 
+		if (ret > 0 && is_pvm_mode()) {
+			int err = kvm_pvm_vcpu_select_mmu(vcpu, true);
+
+			if (err) {
+				ret = err == -EAGAIN ? 1 : err;
+				continue;
+			}
+		}
+
 		/*
 		 * Preparing the interrupts to be injected also
 		 * involves poking the GIC, which must be done in a
diff --git a/arch/arm64/kvm/pvm/mmu.c b/arch/arm64/kvm/pvm/mmu.c
index 800b3cfe75b0..85fd9614e0e6 100644
--- a/arch/arm64/kvm/pvm/mmu.c
+++ b/arch/arm64/kvm/pvm/mmu.c
@@ -8,6 +8,8 @@
 #include <linux/mm.h>
 
 #include <asm/kvm_mmu.h>
+#include <asm/kvm_emulate.h>
+#include <asm/kvm_pvm.h>
 
 #include "mmu.h"
 
@@ -77,6 +79,7 @@ void kvm_pvm_destroy_mmu(struct kvm *kvm)
 	size_t i;
 
 	for (i = 0; i < arch->suser_mmus_size; i++) {
+		WARN_ON_ONCE(arch->suser_mmus[i]->active);
 		kvm_free_stage2_pgd(&arch->suser_mmus[i]->mmu);
 		kfree(arch->suser_mmus[i]);
 	}
@@ -84,18 +87,201 @@ void kvm_pvm_destroy_mmu(struct kvm *kvm)
 	kvfree(arch->suser_mmus);
 	arch->suser_mmus = NULL;
 	arch->suser_mmus_size = 0;
+	arch->suser_mmus_next = 0;
+}
+
+bool kvm_pvm_vcpu_mmu_enabled(struct kvm_vcpu *vcpu)
+{
+	return ctxt_sys_reg(&vcpu->arch.ctxt, SCTLR_EL1) & SCTLR_ELx_M;
+}
+
+static u16 pvm_guest_asid(struct kvm_vcpu *vcpu, u64 tcr)
+{
+	u64 ttbr = ctxt_sys_reg(&vcpu->arch.ctxt,
+			       (tcr & TCR_A1) ? TTBR1_EL1 : TTBR0_EL1);
+	u16 asid = FIELD_GET(TTBRx_EL1_ASID_MASK, ttbr);
+
+	return (tcr & TCR_ASID16) ? asid : asid & 0xff;
+}
+
+static void pvm_put_mmu(struct kvm_pvm_mmu *mmu)
+{
+	if (WARN_ON_ONCE(!mmu->active))
+		return;
+	mmu->active--;
+}
+
+static bool pvm_user_va_bits_valid(u64 tcr)
+{
+	unsigned int va_bits = 64 - FIELD_GET(TCR_T0SZ_MASK, tcr);
+
+	return va_bits >= PVM_SHADOW_S1_MIN_VA_BITS && va_bits <= PVM_GUEST_S1_MAX_VA_BITS;
+}
+
+static bool pvm_user_key_matches(struct kvm_pvm_mmu *mmu, u64 ttbr0,
+				 u64 tcr, u64 sctlr, u64 mair, u16 asid)
+{
+	return (mmu->ttbr0 & TTBRx_EL1_BADDR) ==
+	       (ttbr0 & TTBRx_EL1_BADDR) && mmu->tcr == tcr &&
+	       mmu->sctlr == sctlr && mmu->mair == mair && mmu->asid == asid;
+}
+
+static bool pvm_cached_contexts_match(struct kvm_vcpu *vcpu)
+{
+	u64 tcr = ctxt_sys_reg(&vcpu->arch.ctxt, TCR_EL1);
+	bool matches;
+
+	read_lock(&vcpu->kvm->mmu_lock);
+	if (vcpu->kvm->arch.invalidating)
+		matches = false;
+	else if (!kvm_pvm_vcpu_mmu_enabled(vcpu) || !pvm_user_va_bits_valid(tcr))
+		matches = !vcpu->arch.suser_mmu;
+	else
+		matches = vcpu->arch.suser_mmu && vcpu->arch.suser_mmu->used &&
+			  pvm_user_key_matches(vcpu->arch.suser_mmu,
+					       ctxt_sys_reg(&vcpu->arch.ctxt, TTBR0_EL1), tcr,
+					       ctxt_sys_reg(&vcpu->arch.ctxt, SCTLR_EL1),
+					       ctxt_sys_reg(&vcpu->arch.ctxt, MAIR_EL1),
+					       pvm_guest_asid(vcpu, tcr));
+	read_unlock(&vcpu->kvm->mmu_lock);
+	return matches;
+}
+
+int kvm_pvm_vcpu_select_mmu(struct kvm_vcpu *vcpu, bool may_block)
+{
+	struct kvm *kvm = vcpu->kvm;
+	struct kvm_arch *arch = &kvm->arch;
+	struct kvm_pvm_mmu *mmu = NULL, *old;
+	u64 ttbr0, tcr, sctlr, mair;
+	u16 asid;
+	unsigned int va_bits;
+	unsigned long seq;
+	size_t i;
+	int ret = 0;
+
+	/* Pins survive scheduling; only a matching, published regime is reusable. */
+	if (pvm_cached_contexts_match(vcpu))
+		return 0;
+
+	ttbr0 = ctxt_sys_reg(&vcpu->arch.ctxt, TTBR0_EL1);
+	tcr = ctxt_sys_reg(&vcpu->arch.ctxt, TCR_EL1);
+	sctlr = ctxt_sys_reg(&vcpu->arch.ctxt, SCTLR_EL1);
+	mair = ctxt_sys_reg(&vcpu->arch.ctxt, MAIR_EL1);
+	asid = pvm_guest_asid(vcpu, tcr);
+	va_bits = min_t(unsigned int, 64 - FIELD_GET(TCR_T0SZ_MASK, tcr),
+			PVM_SHADOW_S1_USER_MAX_VA_BITS);
+
+	write_lock(&kvm->mmu_lock);
+	seq = arch->invalidate_seq;
+	if (arch->invalidating) {
+		ret = -EAGAIN;
+		goto out;
+	}
+	old = vcpu->arch.suser_mmu;
+	if (!kvm_pvm_vcpu_mmu_enabled(vcpu) || !pvm_user_va_bits_valid(tcr)) {
+		vcpu->arch.suser_mmu = NULL;
+		if (old)
+			pvm_put_mmu(old);
+		goto out;
+	}
+
+	for (i = 0; i < arch->suser_mmus_size; i++) {
+		struct kvm_pvm_mmu *candidate = arch->suser_mmus[i];
+
+		if (candidate->used &&
+		    pvm_user_key_matches(candidate, ttbr0, tcr, sctlr, mair, asid)) {
+			mmu = candidate;
+			break;
+		}
+	}
+
+	if (mmu == old && mmu)
+		goto out;
+	if (mmu) {
+		mmu->active++;
+	} else {
+		for (i = 0; i < arch->suser_mmus_size; i++) {
+			size_t index = (arch->suser_mmus_next + i) %
+				       arch->suser_mmus_size;
+
+			if (!arch->suser_mmus[index]->active) {
+				mmu = arch->suser_mmus[index];
+				arch->suser_mmus_next =
+					(index + 1) % arch->suser_mmus_size;
+				break;
+			}
+		}
+		if (!mmu) {
+			ret = -EBUSY;
+			goto out;
+		}
+
+		/* Reserve the context before unmapping can drop mmu_lock. */
+		mmu->used = false;
+		mmu->active++;
+		kvm_stage2_unmap_range(&mmu->mmu, 0,
+				   BIT_ULL(mmu->mmu.pgt->ia_bits), may_block);
+		if (arch->invalidating || arch->invalidate_seq != seq) {
+			pvm_put_mmu(mmu);
+			ret = -EAGAIN;
+			goto out;
+		}
+		mmu->ttbr0 = ttbr0;
+		mmu->tcr = tcr;
+		mmu->sctlr = sctlr;
+		mmu->mair = mair;
+		mmu->asid = asid;
+		mmu->mmu.pgt->ia_bits = va_bits;
+		mmu->mmu.pgt->start_level = (KVM_PGTABLE_LAST_LEVEL + 1) -
+					   PVM_PGTABLE_LEVELS(va_bits);
+		mmu->used = true;
+	}
+
+	vcpu->arch.suser_mmu = mmu;
+	if (old)
+		pvm_put_mmu(old);
+out:
+	write_unlock(&kvm->mmu_lock);
+	return ret;
+}
+
+void kvm_pvm_vcpu_put_mmu(struct kvm_vcpu *vcpu)
+{
+	write_lock(&vcpu->kvm->mmu_lock);
+	if (vcpu->arch.suser_mmu) {
+		pvm_put_mmu(vcpu->arch.suser_mmu);
+		vcpu->arch.suser_mmu = NULL;
+	}
+	write_unlock(&vcpu->kvm->mmu_lock);
 }
 
 void kvm_pvm_unmap_all(struct kvm *kvm, bool may_block)
 {
+	struct kvm_arch *arch = &kvm->arch;
 	size_t i;
 
 	lockdep_assert_held_write(&kvm->mmu_lock);
 	if (!kvm->arch.mmu.pgt)
 		return;
-	for (i = 0; i < kvm->arch.suser_mmus_size; i++)
-		kvm_stage2_unmap_range(&kvm->arch.suser_mmus[i]->mmu, 0,
-				   BIT_ULL(kvm->arch.suser_mmus[i]->mmu.pgt->ia_bits),
-				   may_block);
+	arch->invalidating++;
+	arch->invalidate_seq++;
+	/*
+	 * Unpublished, unpinned contexts have no guest mappings. A context
+	 * being unmapped keeps an active pin even while mmu_lock is dropped,
+	 * so another invalidation must not skip it until withdrawal completes.
+	 */
+	for (i = 0; i < arch->suser_mmus_size; i++) {
+		struct kvm_pvm_mmu *mmu = arch->suser_mmus[i];
+
+		if (!mmu->used && !mmu->active)
+			continue;
+		mmu->used = false;
+		mmu->active++;
+		kvm_stage2_unmap_range(&mmu->mmu, 0,
+				   BIT_ULL(mmu->mmu.pgt->ia_bits), may_block);
+		pvm_put_mmu(mmu);
+	}
 	kvm_stage2_unmap_range(&kvm->arch.mmu, 0, kvm_phys_size(&kvm->arch.mmu), may_block);
+	arch->invalidate_seq++;
+	arch->invalidating--;
 }
diff --git a/arch/arm64/kvm/pvm/mmu.h b/arch/arm64/kvm/pvm/mmu.h
index 3a1a67ab6100..8f4ea9326683 100644
--- a/arch/arm64/kvm/pvm/mmu.h
+++ b/arch/arm64/kvm/pvm/mmu.h
@@ -12,10 +12,20 @@
 /* A shadow translation context and its PVM-specific state. */
 struct kvm_pvm_mmu {
 	struct kvm_s2_mmu mmu;
+	bool used;
+	unsigned int active;
+	u64 ttbr0;
+	u64 tcr;
+	u64 sctlr;
+	u64 mair;
+	u16 asid;
 };
 
 int kvm_pvm_init_vcpu_mmu(struct kvm_vcpu *vcpu);
 void kvm_pvm_destroy_mmu(struct kvm *kvm);
 void kvm_pvm_unmap_all(struct kvm *kvm, bool may_block);
+int kvm_pvm_vcpu_select_mmu(struct kvm_vcpu *vcpu, bool may_block);
+void kvm_pvm_vcpu_put_mmu(struct kvm_vcpu *vcpu);
+bool kvm_pvm_vcpu_mmu_enabled(struct kvm_vcpu *vcpu);
 
 #endif /* __ARM64_KVM_PVM_MMU_H__ */
