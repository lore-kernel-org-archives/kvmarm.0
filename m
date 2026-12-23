Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996768;
	b=inzxE8XmXEWlWfHpEQaBELFAeoN2KfIK6U2Jsz65k6KqaG/i4jnQOyH4wnql0RzM05U+
	 x1MhWIDuSRhBW3nwaRFpxfNkbH21IkS8O17IBD7+nuUt5p/1mMIvF8ZuT1+Idc3M0S3dY
	 oY9/ONlfhLhTVDc3UVJFskTRRlr2ZLO99ofhdZ2eRcQfkkmUrsikimr0UTF9OZ49V9HqH
	 SHVgs7IhbjO3ReWjEoV6/9Kj7lEUrBNiG6a6PdFrnbBmByXIiJu2Y7E249DaCzYwfchmw
	 2O1+EjLf5eRoP1Bq2BohUgT3o66en0atvr4os9Ah95zU3hSb72MFt2NpckbuSRJSe8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996768;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=EOwR5ITzmpDrzvuRwRu31Blwi2KlhRIiDfCa7enig3g=;
	b=vDfaGyEgvIOu9jD85L8EK786ZH80OlvCUSDaVtxIxxUNgDvJNsPLTdVDcU+1XwnSLrw7
	 rpskuuW2urh54imPmJ32p6rhrAQaixEKFTFh6wTwB9pUApnv5PnvpOUhlYMShOv56rCds
	 0hhEeUVvvF3/kipa2Poeef7Kg3wN2/SzSRsQB7zb/mMSwkKGCVAbdBScffrVSc0+ZIY2S
	 wXxph3GmR4F5XS+a8MBKGJrWDj42NUNBzOPabfLQCtXfNOHK78oUViVFkU2mfaoPo6yug
	 AdWNqqH3011HjKDCodr7A3eYHg4DCjsSkErsm9ZWWXchEw1hZfN+q/T7F8SK+5vEPiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=pncJfrP1;
	arc=none smtp.remote-ip=113.46.200.226
Received: from canpmsgout11.his.huawei.com (canpmsgout11.his.huawei.com [113.46.200.226])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4941360A2608
	for <kvmarm@lists.linux.dev>; Wed, 23 Dec 2026 03:32:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4941360A2608
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=pncJfrP1
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=EOwR5ITzmpDrzvuRwRu31Blwi2KlhRIiDfCa7enig3g=;
	b=pncJfrP1b76E4XBBJMZwMq9OBWyuRs4j/OmfP1h1vkTZYtaS6GGW/D7i3uIcJ3KFjJXfRuOKB
	NxZIgiy4MCyvo0GuW1SdVc/YV0LtNOB8XtcahJgdn6laGNRNppPfPg9NttTzJ6sHCVCYDbPv0lL
	MPm++I/9NgbC9iH+uLHM9WE=
Received: from mail.maildlp.com (unknown [172.19.163.127])
	by canpmsgout11.his.huawei.com (SkyGuard) with ESMTPS id 4jvHZz3VRvzKmVL;
	Wed, 23 Dec 2026 11:31:07 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id 662F240561;
	Wed, 23 Dec 2026 11:32:45 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:32:43 +0800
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
Subject: [RFC PATCH 74/86] KVM: arm64: pvm: Allocate private hardware ASIDs for shadow translations
Date: Wed, 23 Dec 2026 11:29:22 +0800
Message-ID: <20261223032939.2588-75-jiangkunkun@huawei.com>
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

The host and PVM share the EL1 translation regime. Give shadow
translations private hardware ASIDs so they can be invalidated
independently of host translations.

PVM requires 16-bit ASIDs. On an EL1 host with 16-bit ASIDs, reserve
the upper half of the space when PVM is requested, before allocating
the host ASID bitmaps. This fixes the host allocator's capacity, so
the reservation persists even if PVM initialization later fails.

Assign one ASID to the VM's identity mappings and one to each
user shadow context. Set TCR_EL1.A1 to take the ASID for both VA
ranges from TTBR1_EL1 and mark shadow leaves non-global (Arm ARM,
R_SCBSR and R_QGKGF).

The user context's hardware ASID also tags kernel translations.
Include the guest TTBR1 base in the key so a change of base cannot
match the old context even if TTBR0 and the guest ASID stay the same.

Complete the TLBI ASIDE1IS broadcast (DDI0487M.c C5.5.11) before
returning an ASID to the pool so its next owner cannot inherit
stale translations.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 Documentation/virt/kvm/arm/pvm.rst |  4 +-
 arch/arm64/include/asm/kvm_host.h  |  1 +
 arch/arm64/kvm/Kconfig             |  2 +-
 arch/arm64/kvm/hyp/pgtable.c       |  2 +
 arch/arm64/kvm/hyp/vhe/switch.c    |  4 +-
 arch/arm64/kvm/pvm/mmu.c           | 78 +++++++++++++++++++++++++++---
 arch/arm64/kvm/pvm/mmu.h           |  1 +
 arch/arm64/kvm/pvm/pvm.c           | 10 +++-
 arch/arm64/kvm/pvm/tlbi.c          | 15 ++++++
 arch/arm64/kvm/pvm/tlbi.h          |  2 +
 arch/arm64/mm/context.c            | 15 +++++-
 11 files changed, 120 insertions(+), 14 deletions(-)

diff --git a/Documentation/virt/kvm/arm/pvm.rst b/Documentation/virt/kvm/arm/pvm.rst
index 806c94281521..433e93144dfc 100644
--- a/Documentation/virt/kvm/arm/pvm.rst
+++ b/Documentation/virt/kvm/arm/pvm.rst
@@ -33,8 +33,8 @@ uses its ordinary hardware backend instead. The virtual address
 reservation described in Documentation/arch/arm64/memory.rst applies
 even when the boot parameter is absent.
 
-The host needs FEAT_E0PD and hierarchical permissions for TTBR1.
-PVM does not support hosts with FEAT_S1PIE or FEAT_S1POE.
+The host needs 16-bit ASIDs, FEAT_E0PD and hierarchical permissions
+for TTBR1. PVM does not support hosts with FEAT_S1PIE or FEAT_S1POE.
 Hardware stage-2 translation is not required.
 
 Use a little-endian AArch64 Linux guest with 4 KiB pages, a 39-bit
diff --git a/arch/arm64/include/asm/kvm_host.h b/arch/arm64/include/asm/kvm_host.h
index ed05be6f5428..e528651d1516 100644
--- a/arch/arm64/include/asm/kvm_host.h
+++ b/arch/arm64/include/asm/kvm_host.h
@@ -516,6 +516,7 @@ struct kvm_arch {
 
 	/* PVM state */
 	u64 pvm_timer_offset;
+	u16 identity_shadow_asid;
 	struct kvm_pvm_mmu **suser_mmus;
 	size_t suser_mmus_size;
 	size_t suser_mmus_next;
diff --git a/arch/arm64/kvm/Kconfig b/arch/arm64/kvm/Kconfig
index 499995029f20..57a01a527a02 100644
--- a/arch/arm64/kvm/Kconfig
+++ b/arch/arm64/kvm/Kconfig
@@ -52,7 +52,7 @@ config KVM_PVM
 	  This reserves the highest 512 GiB of kernel virtual address space
 	  for guest kernel mappings and moves vmemmap, PCI I/O and fixmap
 	  below that window. Enable the mode with kvm-arm.mode=pvm. Hosts
-	  also need FEAT_E0PD.
+	  also need 16-bit ASIDs and FEAT_E0PD.
 
 	  PVM does not provide complete privilege isolation between the
 	  userspace and kernel of one guest. Say N if unsure.
diff --git a/arch/arm64/kvm/hyp/pgtable.c b/arch/arm64/kvm/hyp/pgtable.c
index 45f4d8325cc3..e520fd8f237e 100644
--- a/arch/arm64/kvm/hyp/pgtable.c
+++ b/arch/arm64/kvm/hyp/pgtable.c
@@ -788,6 +788,8 @@ static int pvm_s1_set_prot_attr(enum kvm_pgtable_prot prot,
 	attr |= FIELD_PREP(KVM_PTE_LEAF_ATTR_LO_S1_AP, ap);
 	attr |= FIELD_PREP(KVM_PTE_LEAF_ATTR_LO_S1_SH,
 			   KVM_PTE_LEAF_ATTR_LO_S1_SH_IS);
+	/* Private hardware tags isolate guest translations from host and peers. */
+	attr |= KVM_PTE_LEAF_ATTR_LO_S1_NG;
 	/*
 	 * A leaf executable by either guest privilege stays executable
 	 * at EL0: the virtual EL1 consumes the UXN bit too.
diff --git a/arch/arm64/kvm/hyp/vhe/switch.c b/arch/arm64/kvm/hyp/vhe/switch.c
index bfbe82360ed4..3129c8ee4bd8 100644
--- a/arch/arm64/kvm/hyp/vhe/switch.c
+++ b/arch/arm64/kvm/hyp/vhe/switch.c
@@ -757,12 +757,14 @@ static __always_inline void __pvm_load_stage1(struct kvm_vcpu *vcpu,
 	u64 ttbr0 = phys_to_ttbr(mmu->pgd_phys);
 	u64 ttbr1 = phys_to_ttbr(kernel ? kernel->kern_pgd_phys : vcpu->kvm->arch.kern_pgd_phys);
 	u64 tcr = ctxt_sys_reg(host_ctxt, TCR_EL1);
+	u16 asid = shadow ? shadow->shadow_asid : vcpu->kvm->arch.identity_shadow_asid;
 
 	/* Host mappings require table permissions while the guest runs. */
 	tcr &= ~(TCR_T0SZ_MASK | PVM_TCR_GUEST_MASK | TCR_HPD1 |
 		 TCR_TBID0 | TCR_TBID1);
 	tcr |= FIELD_PREP(TCR_T0SZ_MASK, 64 - mmu->pgt->ia_bits);
 	tcr |= guest_tcr & (TCR_TBI0 | TCR_TBI1);
+	tcr |= TCR_A1 | TCR_ASID16;
 	if (!vcpu_mode_priv(vcpu)) {
 		tcr |= guest_tcr & TCR_E0PD0;
 		tcr |= TCR_E0PD1;
@@ -775,7 +777,7 @@ static __always_inline void __pvm_load_stage1(struct kvm_vcpu *vcpu,
 	/* Keep TTBR0 empty until the table layout is synchronized. */
 	cpu_set_reserved_ttbr0();
 	local_flush_tlb_all();
-	write_sysreg_el2(ttbr1, SYS_TTBR1);
+	write_sysreg_el2(ttbr1 | FIELD_PREP(TTBRx_EL1_ASID, asid), SYS_TTBR1);
 	isb();
 	write_sysreg_el2(tcr, SYS_TCR);
 	isb();
diff --git a/arch/arm64/kvm/pvm/mmu.c b/arch/arm64/kvm/pvm/mmu.c
index 18bebb2544ec..ccbcbae84766 100644
--- a/arch/arm64/kvm/pvm/mmu.c
+++ b/arch/arm64/kvm/pvm/mmu.c
@@ -6,6 +6,7 @@
 
 #include <linux/kvm_host.h>
 #include <linux/kobject.h>
+#include <linux/bitmap.h>
 #include <linux/mm.h>
 #include <linux/memory_hotplug.h>
 #include <linux/module.h>
@@ -18,6 +19,45 @@
 #include <asm/pgtable.h>
 
 #include "mmu.h"
+#include "tlbi.h"
+
+#define PVM_SHADOW_ASID_FIRST 0x8000U
+#define PVM_SHADOW_ASID_NR 0x8000U
+static DEFINE_SPINLOCK(pvm_asid_lock);
+static DECLARE_BITMAP(pvm_asid_map, PVM_SHADOW_ASID_NR);
+static unsigned int pvm_asid_next;
+
+static u16 pvm_asid_alloc(void)
+{
+	unsigned long index, flags;
+
+	spin_lock_irqsave(&pvm_asid_lock, flags);
+	index = find_next_zero_bit(pvm_asid_map, PVM_SHADOW_ASID_NR,
+				   pvm_asid_next);
+	if (index == PVM_SHADOW_ASID_NR)
+		index = find_first_zero_bit(pvm_asid_map, PVM_SHADOW_ASID_NR);
+	if (index < PVM_SHADOW_ASID_NR) {
+		__set_bit(index, pvm_asid_map);
+		pvm_asid_next = (index + 1) % PVM_SHADOW_ASID_NR;
+	}
+	spin_unlock_irqrestore(&pvm_asid_lock, flags);
+	return index < PVM_SHADOW_ASID_NR ? PVM_SHADOW_ASID_FIRST + index : 0;
+}
+
+static void pvm_asid_free(u16 asid)
+{
+	unsigned long flags;
+
+	if (!asid)
+		return;
+	if (WARN_ON_ONCE(asid < PVM_SHADOW_ASID_FIRST))
+		return;
+	/* Complete invalidation before another owner can obtain this tag. */
+	kvm_pvm_flush_tlb_asid(asid);
+	spin_lock_irqsave(&pvm_asid_lock, flags);
+	__clear_bit(asid - PVM_SHADOW_ASID_FIRST, pvm_asid_map);
+	spin_unlock_irqrestore(&pvm_asid_lock, flags);
+}
 
 /*
  * Context replacement acquires the new kernel pin before releasing the
@@ -134,6 +174,7 @@ static int pvm_copy_host_pgd(pgd_t *pgd)
 
 int kvm_pvm_init_mmu(struct kvm *kvm)
 {
+	struct kvm_arch *arch = &kvm->arch;
 	struct page *page;
 	pgd_t *pgd;
 	int ret;
@@ -155,9 +196,16 @@ int kvm_pvm_init_mmu(struct kvm *kvm)
 		__free_page(page);
 		return ret;
 	}
-	kvm->arch.kern_pgd_phys = page_to_phys(page);
-	kvm->arch.kern_pgd_page = page;
-	kvm->arch.mmus_per_vcpu = READ_ONCE(pvm_mmus_per_vcpu);
+	arch->kern_pgd_phys = page_to_phys(page);
+	arch->kern_pgd_page = page;
+	arch->mmus_per_vcpu = READ_ONCE(pvm_mmus_per_vcpu);
+	arch->identity_shadow_asid = pvm_asid_alloc();
+	if (!arch->identity_shadow_asid) {
+		__free_page(page);
+		arch->kern_pgd_page = NULL;
+		arch->kern_pgd_phys = 0;
+		return -ENOSPC;
+	}
 	return 0;
 }
 
@@ -189,6 +237,7 @@ static void pvm_free_mmu(struct kvm_pvm_mmu *mmu)
 	if (!mmu)
 		return;
 	WARN_ON_ONCE(mmu->active);
+	pvm_asid_free(mmu->shadow_asid);
 	if (mmu->kern_pgd_page)
 		__free_page(mmu->kern_pgd_page);
 	kvm_free_stage2_pgd(&mmu->mmu);
@@ -208,6 +257,13 @@ static struct kvm_pvm_mmu *pvm_alloc_mmu(struct kvm *kvm, bool kernel)
 		kfree(mmu);
 		return ERR_PTR(ret);
 	}
+	if (!kernel) {
+		mmu->shadow_asid = pvm_asid_alloc();
+		if (!mmu->shadow_asid) {
+			pvm_free_mmu(mmu);
+			return ERR_PTR(-ENOSPC);
+		}
+	}
 	if (kernel) {
 		mmu->kern_pgd_page = alloc_page(GFP_KERNEL_ACCOUNT | __GFP_ZERO);
 		if (!mmu->kern_pgd_page) {
@@ -309,6 +365,9 @@ void kvm_pvm_destroy_mmu(struct kvm *kvm)
 	struct kvm_arch *arch = &kvm->arch;
 	size_t i;
 
+	write_lock(&kvm->mmu_lock);
+	kvm_pvm_unmap_all(kvm, false);
+	write_unlock(&kvm->mmu_lock);
 	for (i = 0; i < arch->suser_mmus_size; i++)
 		pvm_free_mmu(arch->suser_mmus[i]);
 	for (i = 0; i < arch->skern_mmus_size; i++)
@@ -322,6 +381,9 @@ void kvm_pvm_destroy_mmu(struct kvm *kvm)
 	arch->skern_mmus_size = 0;
 	arch->suser_mmus_next = 0;
 	arch->skern_mmus_next = 0;
+
+	pvm_asid_free(arch->identity_shadow_asid);
+	arch->identity_shadow_asid = 0;
 	if (arch->kern_pgd_page) {
 		__free_page(arch->kern_pgd_page);
 		arch->kern_pgd_phys = 0;
@@ -367,14 +429,14 @@ static void pvm_unmap_mmu(struct kvm_pvm_mmu *mmu, bool may_block)
 static bool pvm_key_matches(struct kvm_pvm_mmu *mmu, bool kernel, u64 tcr,
 			    u64 sctlr, u64 mair, u64 ttbr0, u64 ttbr1, u16 asid)
 {
-	if (mmu->tcr != tcr || mmu->sctlr != sctlr || mmu->mair != mair)
+	if (mmu->tcr != tcr || mmu->sctlr != sctlr || mmu->mair != mair ||
+	    mmu->ttbr1 != ttbr1)
 		return false;
 
-	if (kernel)
-		return mmu->ttbr1 == ttbr1 &&
-		       (mmu->global_only || mmu->asid == asid);
+	if (kernel && mmu->global_only)
+		return true;
 
-	return mmu->ttbr0 == ttbr0 && mmu->asid == asid;
+	return mmu->asid == asid && (kernel || mmu->ttbr0 == ttbr0);
 }
 
 enum pvm_mmu_request {
diff --git a/arch/arm64/kvm/pvm/mmu.h b/arch/arm64/kvm/pvm/mmu.h
index 789d3ba8855a..1d7d4cafa3e5 100644
--- a/arch/arm64/kvm/pvm/mmu.h
+++ b/arch/arm64/kvm/pvm/mmu.h
@@ -86,6 +86,7 @@ struct kvm_pvm_mmu {
 	u64 sctlr;
 	u64 mair;
 	u16 asid;
+	u16 shadow_asid;
 	/*
 	 * mmu.pgt owns the guest shadow tables and frees their descendants.
 	 * For a kernel context, kern_pgd is a separate run root containing
diff --git a/arch/arm64/kvm/pvm/pvm.c b/arch/arm64/kvm/pvm/pvm.c
index cf89e25f4187..d7a38ce5dea0 100644
--- a/arch/arm64/kvm/pvm/pvm.c
+++ b/arch/arm64/kvm/pvm/pvm.c
@@ -22,7 +22,7 @@ DEFINE_STATIC_KEY_FALSE(kvm_pvm_is_available);
 
 void __init kvm_arm_init_pvm(void)
 {
-	u64 mmfr2, mmfr3;
+	u64 mmfr0, mmfr2, mmfr3;
 	int ret;
 
 	/*
@@ -35,6 +35,14 @@ void __init kvm_arm_init_pvm(void)
 		kvm_err("PVM: not supported when EL2 is available\n");
 		return;
 	}
+	mmfr0 = read_sanitised_ftr_reg(SYS_ID_AA64MMFR0_EL1);
+	if (cpuid_feature_extract_unsigned_field(mmfr0,
+						 ID_AA64MMFR0_EL1_ASIDBITS_SHIFT) !=
+	    ID_AA64MMFR0_EL1_ASIDBITS_16) {
+		kvm_err("PVM: 16-bit hardware ASIDs are required\n");
+		return;
+	}
+
 	if (PAGE_SHIFT != 12) {
 		kvm_info("PVM: only the 4K host page granule is supported\n");
 		return;
diff --git a/arch/arm64/kvm/pvm/tlbi.c b/arch/arm64/kvm/pvm/tlbi.c
index 05d6b1a9f290..64db0f0940c4 100644
--- a/arch/arm64/kvm/pvm/tlbi.c
+++ b/arch/arm64/kvm/pvm/tlbi.c
@@ -8,11 +8,26 @@
 
 #include <asm/insn.h>
 #include <asm/kvm_emulate.h>
+#include <asm/kvm_mmu.h>
+#include <asm/kvm_pvm.h>
+#include <asm/tlbflush.h>
 #include <asm/virt.h>
 
 #include "mmu.h"
 #include "tlbi.h"
 
+static u64 pvm_tlbi_operand(u64 addr, u16 asid)
+{
+	return ((addr >> 12) & GENMASK_ULL(43, 0)) | ((u64)asid << 48);
+}
+
+void kvm_pvm_flush_tlb_asid(u16 asid)
+{
+	dsb(ishst);
+	__tlbi(aside1is, pvm_tlbi_operand(0, asid));
+	__tlbi_sync_s1ish_kernel();
+}
+
 int kvm_pvm_emulate_tlbi(struct kvm_vcpu *vcpu, u32 insn)
 {
 	u32 crm = sys_reg_CRm(insn);
diff --git a/arch/arm64/kvm/pvm/tlbi.h b/arch/arm64/kvm/pvm/tlbi.h
index 614f5494b347..0c4bb3c04167 100644
--- a/arch/arm64/kvm/pvm/tlbi.h
+++ b/arch/arm64/kvm/pvm/tlbi.h
@@ -11,6 +11,8 @@
 
 struct kvm_vcpu;
 
+void kvm_pvm_flush_tlb_asid(u16 asid);
+
 /*
  * Validate base EL1 operations and perform conservative full invalidation.
  * Range and Outer Shareable extensions are not accepted.
diff --git a/arch/arm64/mm/context.c b/arch/arm64/mm/context.c
index 0f4a28b87469..ca0bd8d96fcc 100644
--- a/arch/arm64/mm/context.c
+++ b/arch/arm64/mm/context.c
@@ -13,11 +13,14 @@
 #include <linux/mm.h>
 
 #include <asm/cpufeature.h>
+#include <asm/kvm_host.h>
 #include <asm/mmu_context.h>
 #include <asm/smp.h>
 #include <asm/tlbflush.h>
+#include <asm/virt.h>
 
 static u32 asid_bits;
+static unsigned long num_user_asids __ro_after_init;
 static DEFINE_RAW_SPINLOCK(cpu_asid_lock);
 
 static atomic64_t asid_generation;
@@ -34,7 +37,7 @@ static unsigned long *pinned_asid_map;
 #define ASID_MASK		(~GENMASK(asid_bits - 1, 0))
 #define ASID_FIRST_VERSION	(1UL << 16)
 
-#define NUM_USER_ASIDS		(1UL << asid_bits)
+#define NUM_USER_ASIDS		num_user_asids
 #define ctxid2asid(asid)	((asid) & ~ASID_MASK)
 #define asid2ctxid(asid, genid)	((asid) | (genid))
 
@@ -401,6 +404,16 @@ arch_initcall(asids_update_limit);
 static int asids_init(void)
 {
 	asid_bits = get_cpu_asid_bits();
+	num_user_asids = 1UL << asid_bits;
+	/*
+	 * Fix the reservation before allocating the bitmaps. Without EL2,
+	 * retain it even if PVM initialization later fails; allocator capacity
+	 * must not change after initialization. Keep the hardware ASID width
+	 * unchanged for generation accounting.
+	 */
+	if (kvm_get_mode() == KVM_MODE_PVM && !is_hyp_mode_available() &&
+	    asid_bits == 16)
+		num_user_asids >>= 1;
 	atomic64_set(&asid_generation, ASID_FIRST_VERSION);
 	asid_map = bitmap_zalloc(NUM_USER_ASIDS, GFP_KERNEL);
 	if (!asid_map)
