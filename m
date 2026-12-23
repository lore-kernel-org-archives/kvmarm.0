Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996723;
	b=hCx36JmEupOYf4N1xGBOTPjNo3bZS66EETPF2cHpnOuTPNlF7HPPTp+LQF8wwp/LjXDJ
	 TDRXJsBpQE9r5g8khCQ0+aU0Us4D7I1UIxaIZTw1CE4c3YcYq2bc3i7hcUKscgPkgbxU9
	 3rCxCXPWH/uam6IkwMIoPU57i5VyiHbSqSjbq07EP/ct8lf1olmcURF6qFM4QRZkAIPTs
	 Bx9E/3k9lpfzxKL3NSvkCYswhK2a/d0LxzwrQNt1w3OUaXdveAtC0qLFOaPVW/4htIs1e
	 mJAFqZiSKWPYQTV61GUOuZ/0XeIJmmmYZ/cVjnStsQeRV9hDSyUTdoD2kNIP9NG5/ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996723;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=G9km3RtL8+r0ZflB2KYPY7IKTRwLF5vEZbWMMCownKE=;
	b=Cv1KhLpk/qpTSVefkMazU7wj8sdX35lBe7kY7DRjkZAKbb7EeHPYFXF5tg/Ofa5TJgvL
	 3bNRn3aO1ZbnZaAW3ld7nLqTLdFi1szefqNWdVDVEH/0rYmTvuZMIMCI3pOGrNUT5Nz8j
	 W44Jp0pj6pHn4R0JEzQs9tdN2aHNWGgLOfNf4fncAeUgIFrYIhAmf7JDqOKB7FKPNC4gf
	 dAAD65OlBXLS3mekRmTLj71G11U6AMAPRx1q+uvbg5O4zFXqxI2obR/HemiwVCz+Wa/43
	 TNjvcIIWQcUg5757mVXuf/p9LGCgV029zl8h47AbQXqayv+th1JYAWRpz9MWikV0Zcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=eCcsJKIF;
	arc=none smtp.remote-ip=113.46.200.216
Received: from canpmsgout01.his.huawei.com (canpmsgout01.his.huawei.com [113.46.200.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A058C606A339
	for <kvmarm@lists.linux.dev>; Wed, 23 Dec 2026 03:32:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A058C606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=eCcsJKIF
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=G9km3RtL8+r0ZflB2KYPY7IKTRwLF5vEZbWMMCownKE=;
	b=eCcsJKIFQu6OPSWUFpzkSyL4bVFW5YbRgHlWZkj3102eJjNw1apVySt8bWdpgbZ++7ilAAWdx
	2Y6LPm/kdCFsebrfcNdVNsBc0pVWW3lVZ3UsVeREZWE6kdNdENwLBzs0uBYUuoUXKRqJpQNTPnq
	qDxj42R8UZ7t5Vs1mER+kSA=
Received: from mail.maildlp.com (unknown [172.19.162.223])
	by canpmsgout01.his.huawei.com (SkyGuard) with ESMTPS id 4jvHZD26J9z1T4Gw;
	Wed, 23 Dec 2026 11:30:28 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id C414340575;
	Wed, 23 Dec 2026 11:31:57 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:31:55 +0800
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
Subject: [RFC PATCH 52/86] KVM: arm64: pvm: Install shadow mappings on guest faults
Date: Wed, 23 Dec 2026 11:29:00 +0800
Message-ID: <20261223032939.2588-53-jiangkunkun@huawei.com>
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

On a shadow fault, FAR_EL1 contains the guest VA. An EL1 host cannot
read HPFAR_EL2. Walk the guest tables to obtain the IPA, or use the VA
directly with the guest MMU off. Reflect guest faults at the virtual
exception level. Return -EOPNOTSUPP for a valid TTBR0 translation
outside the 47-bit user shadow.

Only an in-range IPA can be MMIO. Before looking up the memslot,
report an address size fault above the implemented PA width or an
external abort outside the VM's IPA range.

A data access outside any memslot or a write to a read-only slot may
require MMIO emulation. A memslot can be temporarily invalid during a
move or deletion. If KVM_MEMSLOT_INVALID is set, retry at the same PC
to avoid treating the access as MMIO.

For RAM, resolve the IPA through KVM's PFN fault path. Size the
mapping cache for the shadow depth and synchronize the kernel run root
and TLB after mapping.

Install 4 KiB shadow leaves with the union of guest EL0 and EL1
permissions, limited by the host backing. This single permission
view cannot enforce all access restrictions between guest
userspace and its kernel.

Sample the shadow invalidation sequence before selecting the context
and the MMU notifier sequence before reading guest descriptors. Recheck
both under the MMU lock before injecting a walk fault, installing a
leaf or switching to a private kernel root. Retry if either changed.

An nG mapping in a shared kernel root would be visible to other guest
ASIDs. Switch only the faulting vCPU to a private root for its ASID.
Retry the instruction so that the new walk uses that root. Other vCPUs
can keep using the shared root.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/include/asm/kvm_emulate.h   |   3 +
 arch/arm64/kvm/hyp/include/hyp/fault.h |   6 +
 arch/arm64/kvm/mmu.c                   | 289 ++++++++++++++++++++++++-
 arch/arm64/kvm/pvm/mmu.c               |  39 ++++
 arch/arm64/kvm/pvm/mmu.h               |  15 ++
 arch/arm64/kvm/pvm/walk.c              |  28 +++
 6 files changed, 377 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/include/asm/kvm_emulate.h b/arch/arm64/include/asm/kvm_emulate.h
index 0db168a0fef9..91245ebcea21 100644
--- a/arch/arm64/include/asm/kvm_emulate.h
+++ b/arch/arm64/include/asm/kvm_emulate.h
@@ -675,6 +675,9 @@ static inline bool esr_abt_is_write_fault(unsigned long esr)
 
 static inline bool kvm_is_write_fault(struct kvm_vcpu *vcpu)
 {
+	if (is_pvm_mode() && esr_dabt_is_cm(kvm_vcpu_get_esr(vcpu)))
+		return false;
+
 	return esr_abt_is_write_fault(kvm_vcpu_get_esr(vcpu));
 }
 
diff --git a/arch/arm64/kvm/hyp/include/hyp/fault.h b/arch/arm64/kvm/hyp/include/hyp/fault.h
index fc573fc767b0..4461f2ee9f55 100644
--- a/arch/arm64/kvm/hyp/include/hyp/fault.h
+++ b/arch/arm64/kvm/hyp/include/hyp/fault.h
@@ -83,6 +83,12 @@ static inline bool __get_fault_info(u64 esr, struct kvm_vcpu_fault_info *fault)
 {
 	u64 hpfar;
 
+	if (is_pvm_mode()) {
+		fault->far_el2 = read_sysreg(far_el1);
+		fault->hpfar_el2 = 0;
+		return true;
+	}
+
 	fault->far_el2		= read_sysreg_el2(SYS_FAR);
 	fault->hpfar_el2	= 0;
 
diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
index 3048b2d0516e..ba20fc975465 100644
--- a/arch/arm64/kvm/mmu.c
+++ b/arch/arm64/kvm/mmu.c
@@ -1320,6 +1320,18 @@ int topup_hyp_memcache(struct kvm_hyp_memcache *mc, unsigned long min_pages)
 				    kvm_host_pa, mc);
 }
 
+static unsigned int mapping_cache_min_pages(struct kvm_s2_mmu *mmu)
+{
+	/*
+	 * PVM walks a stage-1 shadow. Its start level can differ from
+	 * the stage-2 level encoded in VTCR. The root already exists.
+	 */
+	if (is_pvm_mode())
+		return KVM_PGTABLE_LAST_LEVEL - mmu->pgt->start_level;
+
+	return kvm_mmu_cache_min_pages(mmu);
+}
+
 /**
  * kvm_phys_addr_ioremap - map a device range to guest IPA
  *
@@ -1484,6 +1496,9 @@ struct kvm_s2_fault_desc {
 	struct kvm_vcpu		*vcpu;
 	phys_addr_t		fault_ipa;
 	struct kvm_s2_trans	*nested;
+	const struct kvm_s1_trans *s1;
+	unsigned long		shadow_seq;
+	unsigned long		walk_seq;
 	struct kvm_memory_slot	*memslot;
 	unsigned long		hva;
 	unsigned long		esr;
@@ -1694,7 +1709,7 @@ static void *get_mmu_memcache(struct kvm_vcpu *vcpu)
 
 static int topup_mmu_memcache(struct kvm_s2_mmu *mmu, void *memcache)
 {
-	int min_pages = kvm_mmu_cache_min_pages(mmu);
+	int min_pages = mapping_cache_min_pages(mmu);
 
 	if (!is_protected_kvm_enabled())
 		return kvm_mmu_topup_memory_cache(memcache, min_pages);
@@ -1742,11 +1757,15 @@ static bool kvm_s2_fault_is_perm(const struct kvm_s2_fault_desc *s2fd)
 
 static bool kvm_s2_fault_is_exec(const struct kvm_s2_fault_desc *s2fd)
 {
-	return esr_abt_is_exec_fault(s2fd->esr);
+	return is_pvm_mode() ? esr_trap_is_iabt(s2fd->esr) :
+			       esr_abt_is_exec_fault(s2fd->esr);
 }
 
 static bool kvm_s2_fault_is_write(const struct kvm_s2_fault_desc *s2fd)
 {
+	if (is_pvm_mode() && esr_dabt_is_cm(s2fd->esr))
+		return false;
+
 	return esr_abt_is_write_fault(s2fd->esr);
 }
 
@@ -1955,7 +1974,7 @@ static short kvm_s2_resolve_vma_size(const struct kvm_s2_fault_desc *s2fd,
 {
 	short vma_shift;
 
-	if (memslot_is_logging(s2fd->memslot)) {
+	if (is_pvm_mode() || memslot_is_logging(s2fd->memslot)) {
 		s2vi->max_map_size = PAGE_SIZE;
 		vma_shift = PAGE_SHIFT;
 	} else {
@@ -2063,6 +2082,8 @@ static gfn_t get_canonical_gfn(const struct kvm_s2_fault_desc *s2fd,
 {
 	phys_addr_t ipa;
 
+	if (s2fd->s1)
+		return s2fd->s1->output >> PAGE_SHIFT;
 	if (!s2fd->nested)
 		return s2vi->gfn;
 
@@ -2283,6 +2304,130 @@ static int kvm_s2_fault_map(const struct kvm_s2_fault_desc *s2fd,
 	return ret;
 }
 
+static bool pvm_s1_global(const struct kvm_s1_trans *s1)
+{
+	return !(s1->desc & PTE_NG);
+}
+
+static int adjust_shadow_s1_prots(struct kvm_vcpu *vcpu,
+				  const struct kvm_s1_trans *result,
+				  enum kvm_pgtable_prot *prot)
+{
+	enum kvm_pgtable_prot adjusted = 0;
+	enum pvm_s1_attr type;
+	bool device;
+
+	/*
+	 * Project only attributes representable by the host's fixed
+	 * MAIR.  The walker denies the leaves that fail this test, so
+	 * reaching this point with one is a bug.
+	 */
+	type = pvm_s1_attr_type(ctxt_sys_reg(&vcpu->arch.ctxt, MAIR_EL1),
+				result->desc);
+	if (type == PVM_S1_ATTR_UNSUPPORTED)
+		return -EOPNOTSUPP;
+	device = type == PVM_S1_ATTR_DEVICE;
+
+	if (*prot & KVM_PGTABLE_PROT_R) {
+		if (result->pr || result->ur)
+			adjusted |= KVM_PGTABLE_PROT_R;
+	}
+	if (*prot & KVM_PGTABLE_PROT_W) {
+		if (result->pw || result->uw)
+			adjusted |= KVM_PGTABLE_PROT_W;
+	}
+	if (device || (*prot & KVM_PGTABLE_PROT_DEVICE))
+		adjusted |= KVM_PGTABLE_PROT_DEVICE;
+	else if (type == PVM_S1_ATTR_NORMAL_NC ||
+		 (*prot & KVM_PGTABLE_PROT_NORMAL_NC))
+		adjusted |= KVM_PGTABLE_PROT_NORMAL_NC;
+	if ((*prot & KVM_PGTABLE_PROT_X) &&
+	    !(adjusted & KVM_PGTABLE_PROT_DEVICE)) {
+		if (result->px || result->ux)
+			adjusted |= KVM_PGTABLE_PROT_X;
+	}
+	if (result->af)
+		adjusted |= KVM_PGTABLE_PROT_AF;
+
+	*prot = adjusted;
+	return 0;
+}
+
+/* Map one physical-EL0 stage-1 shadow leaf using the upstream PFN helpers. */
+static int pvm_vm_mem_abort(const struct kvm_s2_fault_desc *s2fd)
+{
+	struct kvm_vcpu *vcpu = s2fd->vcpu;
+	struct kvm *kvm = vcpu->kvm;
+	struct kvm_s2_fault_vma_info s2vi = {};
+	struct kvm_pgtable *pgt = s2fd->mmu->pgt;
+	void *memcache = get_mmu_memcache(vcpu);
+	enum kvm_pgtable_prot prot;
+	u64 addr = s2fd->fault_ipa & PAGE_MASK;
+	bool perm_fault = kvm_s2_fault_is_perm(s2fd);
+	bool tlb_flushed = false;
+	gfn_t gfn;
+	int ret;
+
+	/* A permission fault may also need an entry after conservative recovery. */
+	ret = topup_mmu_memcache(s2fd->mmu, memcache);
+	if (ret)
+		return ret;
+
+	ret = kvm_s2_fault_pin_pfn(s2fd, &s2vi);
+	if (ret == -EHWPOISON) {
+		kvm_send_hwpoison_signal(s2fd->hva, PAGE_SHIFT);
+		return 0;
+	}
+	if (ret != 1)
+		return ret;
+
+	ret = kvm_s2_fault_compute_prot(s2fd, &s2vi, &prot);
+	if (ret) {
+		kvm_release_page_unused(s2vi.page);
+		return ret;
+	}
+	gfn = get_canonical_gfn(s2fd, &s2vi);
+
+	read_lock(&kvm->mmu_lock);
+	ret = -EAGAIN;
+	if (mmu_invalidate_retry(kvm, s2vi.mmu_seq))
+		goto out_unlock;
+	if (s2fd->s1 && (mmu_invalidate_retry(kvm, s2fd->walk_seq) ||
+			kvm->arch.invalidating ||
+			kvm->arch.invalidate_seq != s2fd->shadow_seq))
+		goto out_unlock;
+
+	if (s2fd->s1) {
+		ret = adjust_shadow_s1_prots(vcpu, s2fd->s1, &prot);
+		if (ret)
+			goto out_unlock;
+	}
+
+	if (perm_fault) {
+		ret = kvm_pgtable_stage2_relax_perms(pgt, addr, prot,
+						   KVM_PGTABLE_WALK_SHARED);
+		tlb_flushed = !ret;
+	} else {
+		ret = kvm_pgtable_stage2_map(pgt, addr, PAGE_SIZE,
+					   __pfn_to_phys(s2vi.pfn), prot,
+					   memcache, KVM_PGTABLE_WALK_SHARED);
+	}
+
+	if (s2fd->s1 && kvm_pvm_is_kernel_va(addr) && !ret)
+		kvm_pvm_set_kern_pgd(vcpu->arch.skern_mmu,
+				     READ_ONCE(pgt->pgd[PTRS_PER_PGD - 1]));
+	if ((!ret || ret == -EAGAIN) &&
+	    (!tlb_flushed || (s2fd->s1 && kvm_pvm_is_kernel_va(addr))))
+		kvm_call_hyp(__kvm_tlb_flush_vmid, s2fd->mmu);
+out_unlock:
+	kvm_release_faultin_page(kvm, s2vi.page, !!ret, prot & KVM_PGTABLE_PROT_W);
+	read_unlock(&kvm->mmu_lock);
+	if (!ret && (prot & KVM_PGTABLE_PROT_W))
+		mark_page_dirty_in_slot(kvm, s2fd->memslot, gfn);
+
+	return ret == -EAGAIN ? 0 : ret;
+}
+
 static int user_mem_abort(const struct kvm_s2_fault_desc *s2fd,
 			  struct kvm_s2_fault_result *result)
 {
@@ -2445,6 +2590,131 @@ int kvm_handle_guest_sea(struct kvm_vcpu *vcpu)
  * space. The distinction is based on the IPA causing the fault and whether this
  * memory region has been registered as standard RAM by user space.
  */
+static int pvm_handle_guest_abort(struct kvm_vcpu *vcpu)
+{
+	struct kvm *kvm = vcpu->kvm;
+	struct kvm_s1_trans trans = {};
+	struct kvm_s2_fault_desc s2fd = {
+		.vcpu = vcpu,
+		.esr = kvm_vcpu_get_esr(vcpu),
+		.mmu = &kvm->arch.mmu,
+	};
+	u64 va = kvm_vcpu_get_hfar(vcpu), ipa = va;
+	u32 fsc_type = s2fd.esr & ESR_ELx_FSC_TYPE;
+	bool writable, write_fault = kvm_is_write_fault(vcpu);
+	bool enabled = kvm_pvm_vcpu_mmu_enabled(vcpu);
+	gfn_t gfn;
+	int idx, ret;
+
+	if (ESR_ELx_EC(s2fd.esr) == ESR_ELx_EC_DABT_LOW &&
+	    (s2fd.esr & ESR_ELx_FSC) == PVM_FSC_ALIGN)
+		return kvm_pvm_inject_s1_fault(vcpu, PVM_FSC_ALIGN);
+
+	if (fsc_type != ESR_ELx_FSC_FAULT && fsc_type != ESR_ELx_FSC_PERM &&
+	    fsc_type != ESR_ELx_FSC_ACCESS && fsc_type != 0)
+		return -EFAULT;
+	if (fsc_type == 0 && !enabled)
+		return kvm_pvm_inject_s1_fault(vcpu, s2fd.esr & ESR_ELx_FSC);
+
+	idx = srcu_read_lock(&kvm->srcu);
+	if (enabled) {
+		s2fd.shadow_seq = READ_ONCE(kvm->arch.invalidate_seq);
+		ret = kvm_pvm_vcpu_select_mmu(vcpu, true);
+		if (ret) {
+			if (ret == -EAGAIN)
+				ret = 1;
+			goto out;
+		}
+		s2fd.walk_seq = READ_ONCE(kvm->mmu_invalidate_seq);
+		/* Sample the sequence before reading any guest table entries. */
+		smp_rmb();
+		ret = kvm_pvm_walk_shadow_s1(vcpu, va, &trans);
+		read_lock(&kvm->mmu_lock);
+		if (ret == -EAGAIN || mmu_invalidate_retry(kvm, s2fd.walk_seq) ||
+		    kvm->arch.invalidating ||
+		    kvm->arch.invalidate_seq != s2fd.shadow_seq) {
+			ret = 1;
+		} else if (ret || kvm_pvm_s1_access_denied(vcpu, &trans)) {
+			ret = kvm_pvm_inject_s1_fault(vcpu, trans.esr & ESR_ELx_FSC);
+		} else if (!kvm_pvm_shadow_s1_supported(va)) {
+			/* A legal guest translation outside the supported shadow VA. */
+			ret = -EOPNOTSUPP;
+		}
+		read_unlock(&kvm->mmu_lock);
+		if (ret)
+			goto out;
+		ipa = trans.output;
+		s2fd.s1 = &trans;
+		s2fd.mmu = kvm_pvm_is_kernel_va(va) ?
+			&vcpu->arch.skern_mmu->mmu :
+			&vcpu->arch.suser_mmu->mmu;
+	}
+	s2fd.fault_ipa = enabled ? kvm_pvm_shadow_s1_addr(va) : va;
+	/*
+	 * The lack of a memslot only signifies MMIO within the VM's IPA
+	 * space. Outside it, report the fault using the original guest VA.
+	 */
+	if (ipa >= BIT_ULL(min_t(u32, get_kvm_ipa_limit(), PVM_GUEST_S1_MAX_VA_BITS))) {
+		ret = kvm_pvm_inject_s1_fault(vcpu, 0);
+		goto out;
+	}
+	if (ipa >= min_t(u64, kvm_phys_size(&kvm->arch.mmu), PVM_SHADOW_S1_KERNEL_BASE)) {
+		ret = kvm_inject_sea(vcpu, esr_trap_is_iabt(s2fd.esr), va);
+		goto out;
+	}
+
+	gfn = ipa >> PAGE_SHIFT;
+	s2fd.memslot = gfn_to_memslot(kvm, gfn);
+	if (s2fd.memslot && (s2fd.memslot->flags & KVM_MEMSLOT_INVALID)) {
+		ret = 1;
+		goto out;
+	}
+
+	s2fd.hva = gfn_to_hva_memslot_prot(s2fd.memslot, gfn, &writable);
+	if (kvm_is_error_hva(s2fd.hva) || (write_fault && !writable)) {
+		if (esr_trap_is_iabt(s2fd.esr))
+			ret = kvm_inject_sea_iabt(vcpu, va);
+		else if (kvm_is_error_hva(s2fd.hva) && esr_dabt_is_cm(s2fd.esr)) {
+			kvm_incr_pc(vcpu);
+			ret = 1;
+		} else {
+			ret = io_mem_abort(vcpu, ipa);
+		}
+		goto out;
+	}
+
+	/*
+	 * Never fill or relax an nG translation in a shared kernel root.
+	 * The vCPU pin keeps the root type stable until we replace it.
+	 */
+	if (s2fd.s1 && kvm_pvm_is_kernel_va(va) &&
+	    vcpu->arch.skern_mmu->global_only && !pvm_s1_global(s2fd.s1)) {
+		ret = kvm_pvm_select_private_kernel(vcpu, s2fd.shadow_seq,
+						    s2fd.walk_seq);
+		if (!ret || ret == -EAGAIN)
+			ret = 1;
+		goto out;
+	}
+
+	if (fsc_type == ESR_ELx_FSC_ACCESS) {
+		read_lock(&kvm->mmu_lock);
+		if (!enabled || (!mmu_invalidate_retry(kvm, s2fd.walk_seq) &&
+				 !kvm->arch.invalidating &&
+				 kvm->arch.invalidate_seq == s2fd.shadow_seq))
+			kvm_pgtable_stage2_mkyoung(s2fd.mmu->pgt, s2fd.fault_ipa,
+						 KVM_PGTABLE_WALK_SHARED);
+		read_unlock(&kvm->mmu_lock);
+		ret = 1;
+		goto out;
+	}
+	ret = kvm->arch.vm_s2_ops->vm_mem_abort(&s2fd);
+	if (!ret)
+		ret = 1;
+out:
+	srcu_read_unlock(&kvm->srcu, idx);
+	return ret;
+}
+
 int kvm_handle_guest_abort(struct kvm_vcpu *vcpu)
 {
 	struct kvm_s2_trans nested_trans, *nested = NULL;
@@ -2459,6 +2729,9 @@ int kvm_handle_guest_abort(struct kvm_vcpu *vcpu)
 	gfn_t gfn;
 	int ret, idx;
 
+	if (is_pvm_mode())
+		return pvm_handle_guest_abort(vcpu);
+
 	if (esr_abt_is_sea(esr))
 		return kvm_handle_guest_sea(vcpu);
 
@@ -3190,11 +3463,21 @@ static const struct kvm_vm_s2_ops kvm_default_vm_s2_ops = {
 	.vm_mem_abort			= kvm_vm_mem_abort,
 };
 
+static const struct kvm_vm_s2_ops pvm_vm_s2_ops = {
+	.vm_flush_remote_tlbs		= kvm_vm_flush_remote_tlbs,
+	.vm_flush_remote_tlbs_range	= kvm_vm_flush_remote_tlbs_range,
+	.vm_age_gfn			= kvm_vm_age_gfn,
+	.vm_test_age_gfn		= kvm_vm_test_age_gfn,
+	.vm_stage2_unmap_range		= kvm_vm_stage2_unmap_range,
+	.vm_mem_abort			= pvm_vm_mem_abort,
+};
+
 #define KVM_VM_S2_OPS(flavor, ops)		\
 		[(flavor)] = &(ops)
 
 static const struct kvm_vm_s2_ops *arm64_vm_s2_ops[] = {
 	KVM_VM_S2_OPS(VM_VHE, kvm_default_vm_s2_ops),
+	KVM_VM_S2_OPS(VM_PVM, pvm_vm_s2_ops),
 	KVM_VM_S2_OPS(VM_NVHE, kvm_default_vm_s2_ops),
 	KVM_VM_S2_OPS(VM_PKVM, pkvm_vm_s2_ops),
 	KVM_VM_S2_OPS(VM_PROTECTED_PKVM, protected_pkvm_vm_s2_ops),
diff --git a/arch/arm64/kvm/pvm/mmu.c b/arch/arm64/kvm/pvm/mmu.c
index 252baae3eb2e..4ca296f384c2 100644
--- a/arch/arm64/kvm/pvm/mmu.c
+++ b/arch/arm64/kvm/pvm/mmu.c
@@ -105,6 +105,13 @@ u64 kvm_pvm_shadow_s1_addr(u64 va)
 	return va & PVM_SHADOW_S1_ADDR_MASK;
 }
 
+/* Called only after the guest walk validated canonicality and TBI. */
+bool kvm_pvm_shadow_s1_supported(u64 va)
+{
+	return (va & BIT_ULL(55)) ||
+	       kvm_pvm_shadow_s1_addr(va) < BIT_ULL(PVM_SHADOW_S1_USER_MAX_VA_BITS);
+}
+
 bool kvm_pvm_is_kernel_va(u64 va)
 {
 	return (va & BIT_ULL(55)) ||
@@ -533,6 +540,38 @@ int kvm_pvm_vcpu_select_mmu(struct kvm_vcpu *vcpu, bool may_block)
 	return ret;
 }
 
+/*
+ * Other vCPUs may still be using the shared root under different ASIDs.
+ * Leave it intact and switch only the faulting vCPU. The caller retries
+ * the fault without carrying the old walk over to the new root.
+ */
+int kvm_pvm_select_private_kernel(struct kvm_vcpu *vcpu, unsigned long shadow_seq,
+				  unsigned long walk_seq)
+{
+	struct kvm *kvm = vcpu->kvm;
+	struct kvm_pvm_mmu *old = vcpu->arch.skern_mmu;
+	struct kvm_pvm_mmu *new;
+	int ret = -EAGAIN;
+
+	write_lock(&kvm->mmu_lock);
+	if (kvm->arch.invalidating || kvm->arch.invalidate_seq != shadow_seq ||
+	    mmu_invalidate_retry(kvm, walk_seq) || !old->used)
+		goto out;
+
+	new = pvm_get_mmu(vcpu, PVM_KERNEL_PRIVATE, true);
+	if (IS_ERR(new)) {
+		ret = PTR_ERR(new);
+		goto out;
+	}
+
+	vcpu->arch.skern_mmu = new;
+	pvm_put_mmu(old);
+	ret = 0;
+out:
+	write_unlock(&kvm->mmu_lock);
+	return ret;
+}
+
 void kvm_pvm_vcpu_put_mmu(struct kvm_vcpu *vcpu)
 {
 	write_lock(&vcpu->kvm->mmu_lock);
diff --git a/arch/arm64/kvm/pvm/mmu.h b/arch/arm64/kvm/pvm/mmu.h
index 4d42a1524cb6..e816e4073e63 100644
--- a/arch/arm64/kvm/pvm/mmu.h
+++ b/arch/arm64/kvm/pvm/mmu.h
@@ -48,6 +48,8 @@ static inline enum pvm_s1_attr pvm_s1_attr_type(u64 mair, u64 desc)
 	return PVM_S1_ATTR_UNSUPPORTED;
 }
 
+#define PVM_FSC_ALIGN	0x21
+
 struct kvm_s1_trans {
 	phys_addr_t output;
 	u64 desc;
@@ -102,11 +104,24 @@ int kvm_pvm_init_vcpu_mmu(struct kvm_vcpu *vcpu);
 void kvm_pvm_destroy_mmu(struct kvm *kvm);
 void kvm_pvm_unmap_all(struct kvm *kvm, bool may_block);
 int kvm_pvm_vcpu_select_mmu(struct kvm_vcpu *vcpu, bool may_block);
+int kvm_pvm_select_private_kernel(struct kvm_vcpu *vcpu, unsigned long shadow_seq,
+				  unsigned long walk_seq);
 void kvm_pvm_vcpu_put_mmu(struct kvm_vcpu *vcpu);
 bool kvm_pvm_vcpu_mmu_enabled(struct kvm_vcpu *vcpu);
 int kvm_pvm_read_guest_page(struct kvm *kvm, u64 ipa, void *data, size_t len);
 int kvm_pvm_walk_shadow_s1(struct kvm_vcpu *vcpu, u64 va,
 			   struct kvm_s1_trans *result);
+bool kvm_pvm_s1_access_denied(struct kvm_vcpu *vcpu,
+			      struct kvm_s1_trans *result);
+int kvm_pvm_inject_s1_fault(struct kvm_vcpu *vcpu, u32 fsc);
+/*
+ * Decode guest TTBR0 widths through 48 bits, including Linux's early idmap.
+ * The hardware TTBR0 shadow covers only the low 47 bits. CPU accesses to a
+ * valid translation above that limit return -EOPNOTSUPP, never a masked alias
+ * or a fabricated guest S1 fault. AT and emulated CMOs use the full guest walk
+ * without installing a shadow mapping and therefore retain guest semantics.
+ */
+bool kvm_pvm_shadow_s1_supported(u64 va);
 u64 kvm_pvm_shadow_s1_addr(u64 va);
 bool kvm_pvm_is_kernel_va(u64 va);
 void kvm_pvm_set_kern_pgd(struct kvm_pvm_mmu *mmu, u64 pte);
diff --git a/arch/arm64/kvm/pvm/walk.c b/arch/arm64/kvm/pvm/walk.c
index c9779394b3eb..2700cd8225d4 100644
--- a/arch/arm64/kvm/pvm/walk.c
+++ b/arch/arm64/kvm/pvm/walk.c
@@ -415,3 +415,31 @@ int kvm_pvm_walk_shadow_s1(struct kvm_vcpu *vcpu, u64 va,
 
 	return ret;
 }
+
+bool kvm_pvm_s1_access_denied(struct kvm_vcpu *vcpu,
+			      struct kvm_s1_trans *result)
+{
+	bool denied;
+
+	if (kvm_vcpu_trap_is_iabt(vcpu))
+		denied = !(result->px || result->ux);
+	else if (kvm_is_write_fault(vcpu))
+		denied = !(result->pw || result->uw);
+	else
+		denied = !(result->pr || result->ur);
+
+	if (denied)
+		result->esr = pvm_s1_fault_esr(vcpu,
+					       pvm_s1_fsc(result->level, ESR_ELx_FSC_PERM));
+	return denied;
+}
+
+int kvm_pvm_inject_s1_fault(struct kvm_vcpu *vcpu, u32 fsc)
+{
+	unsigned long far = kvm_vcpu_get_hfar(vcpu);
+	u64 esr = pvm_s1_fault_esr(vcpu, fsc);
+
+	kvm_inject_sea(vcpu, kvm_vcpu_trap_is_iabt(vcpu), far);
+	ctxt_sys_reg(&vcpu->arch.ctxt, ESR_EL1) = esr;
+	return 1;
+}
