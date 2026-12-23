Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.217
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996716;
	b=M0n/2qkiYc9BVerPAfT/EpJ3Szn08HMJAeB6hhwBVRpp8HEX2NpId+EiAIkJqGWpMbs6
	 SeNwoQk+ApoqqM0agCAV9AKoFaJGB0xMXVndsvb32MlaV2Yy6ZcUlMrWaw0YgvZ6Mb0IO
	 62CA/Z4HHdz+EhuV5rXqIa/AHqbAUoHE0PJRdK8e9tIQjQj9CcsfaMJ0Onw8WF7SrR8FP
	 t2BcnMcw7AFrPyNy6vQcJCdr67XWgnWX51KuvJXzvW+FIRZWbOiQJctxIYgfAu38QPPMj
	 PZ+pERuoMM4HLYwBu87qGeAAFYxtuaNrR0FuaGwrBr7Olt/80zstnCgoQuohjr38v1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996716;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=sjj1urFqoDFYOFrkl9Fa5Pkd61UgPzXuNOidmCFWJHU=;
	b=oyjwKmD7UzVuhg/KCWcxfn4oyMmgt4q8gkt6XFrojOrTziPdS9fzUFQnDi6hbCavpA4X
	 brVmAm9bnncfx7BxmfJCDl7cZHyDk+XK4j5CrKnJPLDw3Kc8/EOQNVO7DmjeV9IJysGCy
	 Dt2Afrv0Wg65SxoR+pjlLSZldoi6LfZU6sdyrPonlm20NSPeRlSf3igilkv8xl9UcM3xJ
	 xnAY6hggdn/jOLY+Y3PGNbcKOf+D7Dq1kK3qTUUk+0a2WM7P0w3pIz2wAjWbo9dU7bUyO
	 SuKemgCqZSpULUUcCh4dAEszzmeR3gkudga4/aURaibVWEB4BLdrn3P9qfNBcJoUv0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=J+dEbdHh;
	arc=none smtp.remote-ip=113.46.200.217
Received: from canpmsgout02.his.huawei.com (canpmsgout02.his.huawei.com [113.46.200.217])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB684606A33B
	for <kvmarm@lists.linux.dev>; Wed, 23 Dec 2026 03:31:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB684606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=J+dEbdHh
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=sjj1urFqoDFYOFrkl9Fa5Pkd61UgPzXuNOidmCFWJHU=;
	b=J+dEbdHhZ6DmRqTCIde+LGQNBqxCTCSGVmKsBQOlH0W1IE0m1EucKXMK7Sw808bzbfR8+vFrF
	jVF5TFAdLOThauUMLbqHSfw2zpxCJ74T36f4Jt4yQ81Vt0ZmwX/L0PLLrErcbQd42g274OGsfZV
	bAxFvnr6woSn6lCWRDghuxc=
Received: from mail.maildlp.com (unknown [172.19.163.104])
	by canpmsgout02.his.huawei.com (SkyGuard) with ESMTPS id 4jvHYd0Gv5zcZyR;
	Wed, 23 Dec 2026 11:29:57 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id 705364058E;
	Wed, 23 Dec 2026 11:31:53 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:31:51 +0800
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
Subject: [RFC PATCH 50/86] KVM: arm64: pvm: Manage shadow roots for guest kernel mappings
Date: Wed, 23 Dec 2026 11:28:58 +0800
Message-ID: <20261223032939.2588-51-jiangkunkun@huawei.com>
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

The host takes exceptions while the guest's shadow TTBR1 is still
active. Copy the host PGD into each kernel run root, leaving the last
entry for the guest kernel. Refuse to create a VM if that entry
already holds a host mapping.

The copies share the host's PUD tables. Populate them before copying
the PGD and retain them across memory hot-remove so existing roots see
new vmalloc and hotplug mappings.

Set APTable[0] and UXNTable on the copied descriptors to deny EL0 data
access and execution throughout the host subtrees (Arm ARM, R_YTXKB
and R_WSFPB). This requires hierarchical permissions for TTBR1, with
TCR_EL1.HPD1 clear.

Guests can switch ASIDs without changing their kernel mappings. A root
per ASID would duplicate these mappings and force the bounded pool to
reclaim them on process switches.

Share a kernel root across ASIDs with the same TTBR1 base and
translation controls as long as it holds only global translations.
Non-global translations belong to a single ASID (Arm ARM, R_WTVTJ
and R_QGKGF). Prefer a matching private root when one exists so the
guest need not fault on those translations again.

Allocate and reclaim kernel contexts alongside user contexts. Size the
kernel pool for two pins per vCPU so each vCPU can pin its new root
before releasing the old one.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 Documentation/arch/arm64/memory.rst |   2 +
 arch/arm64/include/asm/kvm_host.h   |  11 +
 arch/arm64/kvm/arm.c                |   8 +
 arch/arm64/kvm/pvm/mmu.c            | 549 +++++++++++++++++++++-------
 arch/arm64/kvm/pvm/mmu.h            |  24 ++
 arch/arm64/mm/mmu.c                 |   4 +-
 6 files changed, 474 insertions(+), 124 deletions(-)

diff --git a/Documentation/arch/arm64/memory.rst b/Documentation/arch/arm64/memory.rst
index 38d13e295479..4ce8954fa780 100644
--- a/Documentation/arch/arm64/memory.rst
+++ b/Documentation/arch/arm64/memory.rst
@@ -111,3 +111,5 @@ placement remain unchanged.
 
 This reservation applies to the configured kernel even if PVM is not selected
 at boot. Kernels built without CONFIG_KVM_PVM retain the ordinary layout.
+The PVM MMU still verifies that the reserved PGD entry is empty before
+creating a VM; a live host mapping must never be replaced by a guest root.
diff --git a/arch/arm64/include/asm/kvm_host.h b/arch/arm64/include/asm/kvm_host.h
index df314fdbbeab..2cae37ca6f11 100644
--- a/arch/arm64/include/asm/kvm_host.h
+++ b/arch/arm64/include/asm/kvm_host.h
@@ -518,8 +518,18 @@ struct kvm_arch {
 	struct kvm_pvm_mmu **suser_mmus;
 	size_t suser_mmus_size;
 	size_t suser_mmus_next;
+	/*
+	 * Kernel contexts form a VM-wide pool. vCPUs with matching translation
+	 * regimes share a context; different regimes use independent roots.
+	 * Each vCPU pins the context matching its current guest controls.
+	 */
+	struct kvm_pvm_mmu **skern_mmus;
+	size_t skern_mmus_size;
+	size_t skern_mmus_next;
 	unsigned long invalidate_seq;
 	unsigned int invalidating;
+	phys_addr_t kern_pgd_phys;
+	struct page *kern_pgd_page;
 };
 
 struct kvm_vcpu_fault_info {
@@ -1042,6 +1052,7 @@ struct kvm_vcpu_arch {
 	/* PVM state */
 	struct kvm_pvm_mmu *suser_mmu;
 	struct rv_timer_cpu *rv_timer_cpu;
+	struct kvm_pvm_mmu *skern_mmu;
 	/* Opcode handed from hyp to host for the current UNKNOWN exit. */
 	u32 trapped_insn;
 	bool trapped_insn_valid;
diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
index b80c5e18ddb8..0667e82ff110 100644
--- a/arch/arm64/kvm/arm.c
+++ b/arch/arm64/kvm/arm.c
@@ -277,6 +277,12 @@ int kvm_arch_init_vm(struct kvm *kvm, unsigned long type)
 	if (ret)
 		goto err_free_cpumask;
 
+	if (is_pvm_mode()) {
+		ret = kvm_pvm_init_mmu(kvm);
+		if (ret)
+			goto err_uninit_mmu;
+	}
+
 	ret = kvm_init_nested(kvm);
 	if (ret)
 		goto err_uninit_mmu;
@@ -305,6 +311,8 @@ int kvm_arch_init_vm(struct kvm *kvm, unsigned long type)
 	return 0;
 
 err_uninit_mmu:
+	if (is_pvm_mode())
+		kvm_pvm_destroy_mmu(kvm);
 	kvm_uninit_stage2_mmu(kvm);
 	kvm_destroy_nested(kvm);
 err_free_cpumask:
diff --git a/arch/arm64/kvm/pvm/mmu.c b/arch/arm64/kvm/pvm/mmu.c
index 85fd9614e0e6..252baae3eb2e 100644
--- a/arch/arm64/kvm/pvm/mmu.c
+++ b/arch/arm64/kvm/pvm/mmu.c
@@ -6,88 +6,259 @@
 
 #include <linux/kvm_host.h>
 #include <linux/mm.h>
+#include <linux/memory_hotplug.h>
 
 #include <asm/kvm_mmu.h>
 #include <asm/kvm_emulate.h>
 #include <asm/kvm_pvm.h>
+#include <asm/pgalloc.h>
+#include <asm/pgtable.h>
 
 #include "mmu.h"
 
+/*
+ * Context replacement acquires the new kernel pin before releasing the
+ * old one. Two contexts per vCPU cover both pins during a switch, including
+ * temporary reservations held while reclaim drops mmu_lock.
+ */
+#define PVM_SKERN_MMUS_PER_VCPU 2
+
 #define PVM_SUSER_MMUS_PER_VCPU 8
 
 /*
- * KVM_ARM_VCPU_INIT runs after KVM_CREATE_VCPU has accounted the vCPU in
- * online_vcpus. Size the shared pool for all vCPUs created so far, whether
- * userspace initializes them one at a time or after creating the full set.
+ * Shadow TTBR1 roots share the host's PUD tables. Populate the host
+ * slots before copying the root so later vmalloc and hotplug mappings
+ * update the same tables. Hotplug cannot replace these top-level
+ * tables in PVM mode.
  */
-int kvm_pvm_init_vcpu_mmu(struct kvm_vcpu *vcpu)
+static int pvm_populate_host_pgd(void)
 {
-	struct kvm *kvm = vcpu->kvm;
-	struct kvm_arch *arch = &kvm->arch;
-	struct kvm_pvm_mmu **old = arch->suser_mmus;
+	unsigned long addr = PAGE_OFFSET;
+	unsigned int i;
+	int ret = 0;
+
+	get_online_mems();
+	for (i = 0; i < PTRS_PER_PGD - 1; i++, addr += PGDIR_SIZE) {
+		p4d_t *p4dp = p4d_offset(pgd_offset_k(addr), addr);
+
+		if (!pud_alloc(&init_mm, p4dp, addr)) {
+			ret = -ENOMEM;
+			break;
+		}
+	}
+	put_online_mems();
+
+	return ret;
+}
+
+/* Keep host mappings usable by EL1 but inaccessible to the EL0 guest. */
+static int pvm_copy_host_pgd(pgd_t *pgd)
+{
+	unsigned int i;
+
+	memcpy(pgd, init_mm.pgd, PAGE_SIZE);
+	for (i = 0; i < PTRS_PER_PGD - 1; i++) {
+		pgdval_t entry = pgd_val(pgd[i]);
+
+		if (!(entry & PTE_VALID))
+			continue;
+		/* With a 4K host granule and 48-bit VA, level 0 is a table. */
+		if ((entry & P4D_TYPE_MASK) != P4D_TYPE_TABLE)
+			return -EOPNOTSUPP;
+		/* APTable[0] denies EL0 data; UXNTable denies EL0 execution. */
+		pgd[i] = __pgd(entry | BIT_ULL(61) | P4D_TABLE_UXN);
+	}
+	pgd[PTRS_PER_PGD - 1] = __pgd(0);
+	return 0;
+}
+
+int kvm_pvm_init_mmu(struct kvm *kvm)
+{
+	struct page *page;
+	pgd_t *pgd;
+	int ret;
+
+	/* The guest window must not replace a live host mapping. */
+	if (pgd_val(READ_ONCE(init_mm.pgd[PTRS_PER_PGD - 1])))
+		return -EOPNOTSUPP;
+
+	ret = pvm_populate_host_pgd();
+	if (ret)
+		return ret;
+
+	page = alloc_page(GFP_KERNEL_ACCOUNT | __GFP_ZERO);
+	if (!page)
+		return -ENOMEM;
+	pgd = page_address(page);
+	ret = pvm_copy_host_pgd(pgd);
+	if (ret) {
+		__free_page(page);
+		return ret;
+	}
+	kvm->arch.kern_pgd_phys = page_to_phys(page);
+	kvm->arch.kern_pgd_page = page;
+	return 0;
+}
+
+u64 kvm_pvm_shadow_s1_addr(u64 va)
+{
+	return va & PVM_SHADOW_S1_ADDR_MASK;
+}
+
+bool kvm_pvm_is_kernel_va(u64 va)
+{
+	return (va & BIT_ULL(55)) ||
+	       kvm_pvm_shadow_s1_addr(va) >= PVM_SHADOW_S1_KERNEL_BASE;
+}
+
+void kvm_pvm_set_kern_pgd(struct kvm_pvm_mmu *mmu, u64 pte)
+{
+	set_pgd(&mmu->kern_pgd[PTRS_PER_PGD - 1], __pgd(pte));
+}
+
+static void pvm_free_mmu(struct kvm_pvm_mmu *mmu)
+{
+	if (!mmu)
+		return;
+	WARN_ON_ONCE(mmu->active);
+	if (mmu->kern_pgd_page)
+		__free_page(mmu->kern_pgd_page);
+	kvm_free_stage2_pgd(&mmu->mmu);
+	kfree(mmu);
+}
+
+static struct kvm_pvm_mmu *pvm_alloc_mmu(struct kvm *kvm, bool kernel)
+{
+	struct kvm_pvm_mmu *mmu;
+	int ret;
+
+	mmu = kzalloc_obj(*mmu, GFP_KERNEL_ACCOUNT);
+	if (!mmu)
+		return ERR_PTR(-ENOMEM);
+	ret = kvm_init_shadow_mmu(kvm, &mmu->mmu);
+	if (ret) {
+		kfree(mmu);
+		return ERR_PTR(ret);
+	}
+	if (kernel) {
+		mmu->kern_pgd_page = alloc_page(GFP_KERNEL_ACCOUNT | __GFP_ZERO);
+		if (!mmu->kern_pgd_page) {
+			pvm_free_mmu(mmu);
+			return ERR_PTR(-ENOMEM);
+		}
+		mmu->kern_pgd = page_address(mmu->kern_pgd_page);
+		mmu->kern_pgd_phys = page_to_phys(mmu->kern_pgd_page);
+		ret = pvm_copy_host_pgd(mmu->kern_pgd);
+		if (ret) {
+			pvm_free_mmu(mmu);
+			return ERR_PTR(ret);
+		}
+	}
+	return mmu;
+}
+
+/* Grow one pool, keeping the existing contexts at their current indices. */
+static int pvm_grow_pool(struct kvm *kvm, struct kvm_pvm_mmu ***pool,
+			 size_t *size, size_t new_size, bool kernel)
+{
+	struct kvm_pvm_mmu **old = *pool;
 	struct kvm_pvm_mmu **new;
-	size_t old_size = arch->suser_mmus_size;
-	size_t new_size, i;
+	size_t old_size = *size;
+	size_t i;
 	int ret;
 
 	lockdep_assert_held(&kvm->arch.config_lock);
 
-	new_size = atomic_read(&kvm->online_vcpus) *
-		   PVM_SUSER_MMUS_PER_VCPU;
-	if (new_size <= old_size)
-		return 0;
-
 	new = kvcalloc(new_size, sizeof(*new), GFP_KERNEL_ACCOUNT);
 	if (!new)
 		return -ENOMEM;
 
 	if (old_size)
 		memcpy(new, old, size_mul(old_size, sizeof(*old)));
-	for (i = old_size; i < new_size; i++) {
-		new[i] = kzalloc_obj(*new[i], GFP_KERNEL_ACCOUNT);
-		if (!new[i]) {
-			ret = -ENOMEM;
-			goto err_free_new_mmus;
-		}
 
-		ret = kvm_init_shadow_mmu(kvm, &new[i]->mmu);
-		if (ret) {
-			kfree(new[i]);
-			goto err_free_new_mmus;
+	for (i = old_size; i < new_size; i++) {
+		new[i] = pvm_alloc_mmu(kvm, kernel);
+		if (IS_ERR(new[i])) {
+			ret = PTR_ERR(new[i]);
+			goto err_free_new;
 		}
 	}
 
 	write_lock(&kvm->mmu_lock);
-	arch->suser_mmus = new;
-	arch->suser_mmus_size = new_size;
+	*pool = new;
+	*size = new_size;
 	write_unlock(&kvm->mmu_lock);
 	kvfree(old);
 	return 0;
 
-err_free_new_mmus:
-	while (i-- > old_size) {
-		kvm_free_stage2_pgd(&new[i]->mmu);
-		kfree(new[i]);
-	}
+err_free_new:
+	while (i-- > old_size)
+		pvm_free_mmu(new[i]);
 	kvfree(new);
 	return ret;
 }
 
+/*
+ * KVM_ARM_VCPU_INIT runs after KVM_CREATE_VCPU has accounted the vCPU in
+ * online_vcpus. Size the shared pool for all vCPUs created so far, whether
+ * userspace initializes them one at a time or after creating the full set.
+ */
+int kvm_pvm_init_vcpu_mmu(struct kvm_vcpu *vcpu)
+{
+	struct kvm *kvm = vcpu->kvm;
+	struct kvm_arch *arch = &kvm->arch;
+	size_t vcpus = atomic_read(&kvm->online_vcpus);
+	size_t user_size = vcpus * PVM_SUSER_MMUS_PER_VCPU;
+	size_t kern_size;
+	int ret;
+
+	lockdep_assert_held(&kvm->arch.config_lock);
+
+	if (user_size > arch->suser_mmus_size) {
+		ret = pvm_grow_pool(kvm, &arch->suser_mmus,
+				    &arch->suser_mmus_size, user_size, false);
+		if (ret)
+			return ret;
+	}
+
+	/*
+	 * The VM-wide pool must cover each vCPU holding both its old kernel
+	 * context and a new context during replacement.
+	 */
+	kern_size = vcpus * PVM_SKERN_MMUS_PER_VCPU;
+	if (kern_size > arch->skern_mmus_size) {
+		ret = pvm_grow_pool(kvm, &arch->skern_mmus, &arch->skern_mmus_size,
+				    kern_size, true);
+		if (ret)
+			return ret;
+	}
+
+	return 0;
+}
+
 void kvm_pvm_destroy_mmu(struct kvm *kvm)
 {
 	struct kvm_arch *arch = &kvm->arch;
 	size_t i;
 
-	for (i = 0; i < arch->suser_mmus_size; i++) {
-		WARN_ON_ONCE(arch->suser_mmus[i]->active);
-		kvm_free_stage2_pgd(&arch->suser_mmus[i]->mmu);
-		kfree(arch->suser_mmus[i]);
-	}
+	for (i = 0; i < arch->suser_mmus_size; i++)
+		pvm_free_mmu(arch->suser_mmus[i]);
+	for (i = 0; i < arch->skern_mmus_size; i++)
+		pvm_free_mmu(arch->skern_mmus[i]);
 
 	kvfree(arch->suser_mmus);
+	kvfree(arch->skern_mmus);
 	arch->suser_mmus = NULL;
+	arch->skern_mmus = NULL;
 	arch->suser_mmus_size = 0;
+	arch->skern_mmus_size = 0;
 	arch->suser_mmus_next = 0;
+	arch->skern_mmus_next = 0;
+	if (arch->kern_pgd_page) {
+		__free_page(arch->kern_pgd_page);
+		arch->kern_pgd_phys = 0;
+		arch->kern_pgd_page = NULL;
+	}
 }
 
 bool kvm_pvm_vcpu_mmu_enabled(struct kvm_vcpu *vcpu)
@@ -111,6 +282,161 @@ static void pvm_put_mmu(struct kvm_pvm_mmu *mmu)
 	mmu->active--;
 }
 
+static void pvm_unmap_mmu(struct kvm_pvm_mmu *mmu, bool may_block)
+{
+	/* A copied host root borrows only this context's guest subtree. */
+	if (mmu->kern_pgd) {
+		kvm_pvm_set_kern_pgd(mmu, 0);
+		kvm_call_hyp(__kvm_tlb_flush_vmid, &mmu->mmu);
+		kvm_stage2_unmap_range(&mmu->mmu, PVM_SHADOW_S1_KERNEL_BASE,
+				   BIT_ULL(PVM_GKERNEL_VA_BITS), may_block);
+	} else {
+		kvm_stage2_unmap_range(&mmu->mmu, 0,
+				   BIT_ULL(mmu->mmu.pgt->ia_bits), may_block);
+	}
+}
+
+static bool pvm_key_matches(struct kvm_pvm_mmu *mmu, bool kernel, u64 tcr,
+			    u64 sctlr, u64 mair, u64 ttbr0, u64 ttbr1, u16 asid)
+{
+	if (mmu->tcr != tcr || mmu->sctlr != sctlr || mmu->mair != mair)
+		return false;
+
+	if (kernel)
+		return mmu->ttbr1 == ttbr1 &&
+		       (mmu->global_only || mmu->asid == asid);
+
+	return mmu->ttbr0 == ttbr0 && mmu->asid == asid;
+}
+
+enum pvm_mmu_request {
+	PVM_USER,
+	PVM_KERNEL,
+	PVM_KERNEL_PRIVATE,
+};
+
+/*
+ * Serve the requested translation regime, recycling a context when the pool
+ * is full.
+ *
+ * The pools are bounded rather than growing with every translation regime.
+ * Only an unpinned context may be reclaimed: active counts both vCPU pins
+ * and temporary pins held while unmapping can drop mmu_lock.
+ */
+static struct kvm_pvm_mmu *pvm_get_mmu(struct kvm_vcpu *vcpu,
+				       enum pvm_mmu_request request,
+				       bool may_block)
+{
+	bool kernel = request != PVM_USER;
+	struct kvm_arch *arch = &vcpu->kvm->arch;
+	struct kvm_pvm_mmu **pool = kernel ? arch->skern_mmus : arch->suser_mmus;
+	size_t pool_size = kernel ? arch->skern_mmus_size : arch->suser_mmus_size;
+	size_t *next = kernel ? &arch->skern_mmus_next : &arch->suser_mmus_next;
+	struct kvm_pvm_mmu *own = kernel ? vcpu->arch.skern_mmu : vcpu->arch.suser_mmu;
+	struct kvm_pvm_mmu *mmu = NULL, *shared = NULL;
+	u64 ttbr0 = ctxt_sys_reg(&vcpu->arch.ctxt, TTBR0_EL1) & TTBRx_EL1_BADDR;
+	u64 ttbr1 = ctxt_sys_reg(&vcpu->arch.ctxt, TTBR1_EL1) & TTBRx_EL1_BADDR;
+	u64 tcr = ctxt_sys_reg(&vcpu->arch.ctxt, TCR_EL1);
+	u64 sctlr = ctxt_sys_reg(&vcpu->arch.ctxt, SCTLR_EL1);
+	u64 mair = ctxt_sys_reg(&vcpu->arch.ctxt, MAIR_EL1);
+	u16 asid = pvm_guest_asid(vcpu, tcr);
+	unsigned int va_bits = kernel ? PVM_SHADOW_S1_VA_BITS :
+		min_t(unsigned int, 64 - FIELD_GET(TCR_T0SZ_MASK, tcr),
+		      PVM_SHADOW_S1_USER_MAX_VA_BITS);
+	unsigned long seq = arch->invalidate_seq;
+	size_t i;
+
+	lockdep_assert_held_write(&vcpu->kvm->mmu_lock);
+	if (!pool_size) {
+		/* Unreachable once this vCPU has initialised the pools. */
+		kvm_err("PVM: empty %s context pool\n", kernel ? "kernel" : "user");
+		return ERR_PTR(-EINVAL);
+	}
+
+	/* Prefer an existing private root to faulting on its nG leaves again. */
+	for (i = 0; i < pool_size; i++) {
+		struct kvm_pvm_mmu *candidate = pool[i];
+
+		if (candidate->used &&
+		    pvm_key_matches(candidate, kernel, tcr, sctlr, mair,
+				    ttbr0, ttbr1, asid)) {
+			if (candidate->global_only) {
+				if (request == PVM_KERNEL)
+					shared = candidate;
+				continue;
+			}
+			candidate->active++;
+			return candidate;
+		}
+	}
+	if (shared) {
+		shared->active++;
+		return shared;
+	}
+
+	/*
+	 * This vCPU pins its own context, so reclaim cannot select it.
+	 * VM-wide invalidation clears used before unmapping, but selection
+	 * is blocked by invalidating until the unmap has finished. The
+	 * withdrawn context can then be republished if its key still matches.
+	 */
+	if (own && !own->used &&
+	    (request != PVM_KERNEL_PRIVATE || !own->global_only) &&
+	    pvm_key_matches(own, kernel, tcr, sctlr, mair, ttbr0, ttbr1, asid)) {
+		own->used = true;
+		own->active++;
+		return own;
+	}
+
+	/* A context nobody pins. */
+	for (i = 0; i < pool_size; i++) {
+		size_t index = (*next + i) % pool_size;
+
+		if (!pool[index]->active) {
+			mmu = pool[index];
+			*next = (index + 1) % pool_size;
+			break;
+		}
+	}
+
+	/*
+	 * The pool covers every regime its vCPUs can pin at once, so an
+	 * exhausted pool is a sizing bug rather than a transient state: report
+	 * it and let the caller retry instead of guessing a victim.
+	 */
+	if (!mmu) {
+		kvm_err("PVM: no free %s context\n", kernel ? "kernel" : "user");
+		return ERR_PTR(-EAGAIN);
+	}
+
+	/*
+	 * The selected context had no pins. If it is also unpublished, it
+	 * is new or fully unmapped: an in-progress unmap holds a pin.
+	 * Pin before reclaim, which can release mmu_lock.
+	 */
+	mmu->active++;
+	if (mmu->used) {
+		mmu->used = false;
+		pvm_unmap_mmu(mmu, may_block);
+	}
+	if (arch->invalidating || arch->invalidate_seq != seq) {
+		pvm_put_mmu(mmu);
+		return ERR_PTR(-EAGAIN);
+	}
+	mmu->ttbr0 = ttbr0;
+	mmu->ttbr1 = ttbr1;
+	mmu->tcr = tcr;
+	mmu->sctlr = sctlr;
+	mmu->mair = mair;
+	mmu->asid = asid;
+	mmu->global_only = request == PVM_KERNEL;
+	mmu->mmu.pgt->ia_bits = va_bits;
+	mmu->mmu.pgt->start_level = (KVM_PGTABLE_LAST_LEVEL + 1) -
+				   PVM_PGTABLE_LEVELS(va_bits);
+	mmu->used = true;
+	return mmu;
+}
+
 static bool pvm_user_va_bits_valid(u64 tcr)
 {
 	unsigned int va_bits = 64 - FIELD_GET(TCR_T0SZ_MASK, tcr);
@@ -118,31 +444,36 @@ static bool pvm_user_va_bits_valid(u64 tcr)
 	return va_bits >= PVM_SHADOW_S1_MIN_VA_BITS && va_bits <= PVM_GUEST_S1_MAX_VA_BITS;
 }
 
-static bool pvm_user_key_matches(struct kvm_pvm_mmu *mmu, u64 ttbr0,
-				 u64 tcr, u64 sctlr, u64 mair, u16 asid)
+static bool pvm_context_matches(struct kvm_pvm_mmu *mmu,
+				struct kvm_vcpu *vcpu, bool kernel)
 {
-	return (mmu->ttbr0 & TTBRx_EL1_BADDR) ==
-	       (ttbr0 & TTBRx_EL1_BADDR) && mmu->tcr == tcr &&
-	       mmu->sctlr == sctlr && mmu->mair == mair && mmu->asid == asid;
+	u64 tcr = ctxt_sys_reg(&vcpu->arch.ctxt, TCR_EL1);
+	u64 sctlr = ctxt_sys_reg(&vcpu->arch.ctxt, SCTLR_EL1);
+	u64 mair = ctxt_sys_reg(&vcpu->arch.ctxt, MAIR_EL1);
+	u64 ttbr0 = ctxt_sys_reg(&vcpu->arch.ctxt, TTBR0_EL1);
+	u64 ttbr1 = ctxt_sys_reg(&vcpu->arch.ctxt, TTBR1_EL1);
+
+	return mmu && mmu->used &&
+	       pvm_key_matches(mmu, kernel, tcr, sctlr, mair,
+			       ttbr0 & TTBRx_EL1_BADDR,
+			       ttbr1 & TTBRx_EL1_BADDR,
+			       pvm_guest_asid(vcpu, tcr));
 }
 
 static bool pvm_cached_contexts_match(struct kvm_vcpu *vcpu)
 {
-	u64 tcr = ctxt_sys_reg(&vcpu->arch.ctxt, TCR_EL1);
 	bool matches;
 
 	read_lock(&vcpu->kvm->mmu_lock);
 	if (vcpu->kvm->arch.invalidating)
 		matches = false;
-	else if (!kvm_pvm_vcpu_mmu_enabled(vcpu) || !pvm_user_va_bits_valid(tcr))
-		matches = !vcpu->arch.suser_mmu;
+	else if (!kvm_pvm_vcpu_mmu_enabled(vcpu))
+		matches = !vcpu->arch.suser_mmu && !vcpu->arch.skern_mmu;
 	else
-		matches = vcpu->arch.suser_mmu && vcpu->arch.suser_mmu->used &&
-			  pvm_user_key_matches(vcpu->arch.suser_mmu,
-					       ctxt_sys_reg(&vcpu->arch.ctxt, TTBR0_EL1), tcr,
-					       ctxt_sys_reg(&vcpu->arch.ctxt, SCTLR_EL1),
-					       ctxt_sys_reg(&vcpu->arch.ctxt, MAIR_EL1),
-					       pvm_guest_asid(vcpu, tcr));
+		matches = (pvm_user_va_bits_valid(ctxt_sys_reg(&vcpu->arch.ctxt, TCR_EL1)) ?
+			   pvm_context_matches(vcpu->arch.suser_mmu, vcpu, false) :
+			   !vcpu->arch.suser_mmu) &&
+			  pvm_context_matches(vcpu->arch.skern_mmu, vcpu, true);
 	read_unlock(&vcpu->kvm->mmu_lock);
 	return matches;
 }
@@ -150,96 +481,53 @@ static bool pvm_cached_contexts_match(struct kvm_vcpu *vcpu)
 int kvm_pvm_vcpu_select_mmu(struct kvm_vcpu *vcpu, bool may_block)
 {
 	struct kvm *kvm = vcpu->kvm;
-	struct kvm_arch *arch = &kvm->arch;
-	struct kvm_pvm_mmu *mmu = NULL, *old;
-	u64 ttbr0, tcr, sctlr, mair;
-	u16 asid;
-	unsigned int va_bits;
+	struct kvm_pvm_mmu *user = NULL, *kernel = NULL;
+	u64 tcr;
 	unsigned long seq;
-	size_t i;
 	int ret = 0;
 
 	/* Pins survive scheduling; only a matching, published regime is reusable. */
 	if (pvm_cached_contexts_match(vcpu))
 		return 0;
 
-	ttbr0 = ctxt_sys_reg(&vcpu->arch.ctxt, TTBR0_EL1);
 	tcr = ctxt_sys_reg(&vcpu->arch.ctxt, TCR_EL1);
-	sctlr = ctxt_sys_reg(&vcpu->arch.ctxt, SCTLR_EL1);
-	mair = ctxt_sys_reg(&vcpu->arch.ctxt, MAIR_EL1);
-	asid = pvm_guest_asid(vcpu, tcr);
-	va_bits = min_t(unsigned int, 64 - FIELD_GET(TCR_T0SZ_MASK, tcr),
-			PVM_SHADOW_S1_USER_MAX_VA_BITS);
 
 	write_lock(&kvm->mmu_lock);
-	seq = arch->invalidate_seq;
-	if (arch->invalidating) {
+	seq = kvm->arch.invalidate_seq;
+	if (kvm->arch.invalidating) {
 		ret = -EAGAIN;
 		goto out;
 	}
-	old = vcpu->arch.suser_mmu;
-	if (!kvm_pvm_vcpu_mmu_enabled(vcpu) || !pvm_user_va_bits_valid(tcr)) {
-		vcpu->arch.suser_mmu = NULL;
-		if (old)
-			pvm_put_mmu(old);
-		goto out;
-	}
-
-	for (i = 0; i < arch->suser_mmus_size; i++) {
-		struct kvm_pvm_mmu *candidate = arch->suser_mmus[i];
-
-		if (candidate->used &&
-		    pvm_user_key_matches(candidate, ttbr0, tcr, sctlr, mair, asid)) {
-			mmu = candidate;
-			break;
+	if (kvm_pvm_vcpu_mmu_enabled(vcpu)) {
+		kernel = pvm_get_mmu(vcpu, PVM_KERNEL, may_block);
+		if (IS_ERR(kernel)) {
+			ret = PTR_ERR(kernel);
+			goto out;
 		}
-	}
-
-	if (mmu == old && mmu)
-		goto out;
-	if (mmu) {
-		mmu->active++;
-	} else {
-		for (i = 0; i < arch->suser_mmus_size; i++) {
-			size_t index = (arch->suser_mmus_next + i) %
-				       arch->suser_mmus_size;
-
-			if (!arch->suser_mmus[index]->active) {
-				mmu = arch->suser_mmus[index];
-				arch->suser_mmus_next =
-					(index + 1) % arch->suser_mmus_size;
-				break;
+		/* Leave TTBR0 empty until the guest selects a supported width. */
+		if (pvm_user_va_bits_valid(tcr)) {
+			user = pvm_get_mmu(vcpu, PVM_USER, may_block);
+			if (IS_ERR(user)) {
+				ret = PTR_ERR(user);
+				pvm_put_mmu(kernel);
+				goto out;
 			}
 		}
-		if (!mmu) {
-			ret = -EBUSY;
-			goto out;
-		}
-
-		/* Reserve the context before unmapping can drop mmu_lock. */
-		mmu->used = false;
-		mmu->active++;
-		kvm_stage2_unmap_range(&mmu->mmu, 0,
-				   BIT_ULL(mmu->mmu.pgt->ia_bits), may_block);
-		if (arch->invalidating || arch->invalidate_seq != seq) {
-			pvm_put_mmu(mmu);
+		if (kvm->arch.invalidating ||
+		    kvm->arch.invalidate_seq != seq) {
+			if (user)
+				pvm_put_mmu(user);
+			pvm_put_mmu(kernel);
 			ret = -EAGAIN;
 			goto out;
 		}
-		mmu->ttbr0 = ttbr0;
-		mmu->tcr = tcr;
-		mmu->sctlr = sctlr;
-		mmu->mair = mair;
-		mmu->asid = asid;
-		mmu->mmu.pgt->ia_bits = va_bits;
-		mmu->mmu.pgt->start_level = (KVM_PGTABLE_LAST_LEVEL + 1) -
-					   PVM_PGTABLE_LEVELS(va_bits);
-		mmu->used = true;
 	}
-
-	vcpu->arch.suser_mmu = mmu;
-	if (old)
-		pvm_put_mmu(old);
+	if (vcpu->arch.suser_mmu)
+		pvm_put_mmu(vcpu->arch.suser_mmu);
+	if (vcpu->arch.skern_mmu)
+		pvm_put_mmu(vcpu->arch.skern_mmu);
+	vcpu->arch.suser_mmu = user;
+	vcpu->arch.skern_mmu = kernel;
 out:
 	write_unlock(&kvm->mmu_lock);
 	return ret;
@@ -252,6 +540,10 @@ void kvm_pvm_vcpu_put_mmu(struct kvm_vcpu *vcpu)
 		pvm_put_mmu(vcpu->arch.suser_mmu);
 		vcpu->arch.suser_mmu = NULL;
 	}
+	if (vcpu->arch.skern_mmu) {
+		pvm_put_mmu(vcpu->arch.skern_mmu);
+		vcpu->arch.skern_mmu = NULL;
+	}
 	write_unlock(&vcpu->kvm->mmu_lock);
 }
 
@@ -277,11 +569,22 @@ void kvm_pvm_unmap_all(struct kvm *kvm, bool may_block)
 			continue;
 		mmu->used = false;
 		mmu->active++;
-		kvm_stage2_unmap_range(&mmu->mmu, 0,
-				   BIT_ULL(mmu->mmu.pgt->ia_bits), may_block);
+		pvm_unmap_mmu(mmu, may_block);
+		pvm_put_mmu(mmu);
+	}
+	for (i = 0; i < arch->skern_mmus_size; i++) {
+		struct kvm_pvm_mmu *mmu = arch->skern_mmus[i];
+
+		if (!mmu->used && !mmu->active)
+			continue;
+		mmu->used = false;
+		mmu->active++;
+		pvm_unmap_mmu(mmu, may_block);
 		pvm_put_mmu(mmu);
 	}
-	kvm_stage2_unmap_range(&kvm->arch.mmu, 0, kvm_phys_size(&kvm->arch.mmu), may_block);
+	kvm_stage2_unmap_range(&kvm->arch.mmu, 0,
+			   min_t(u64, kvm_phys_size(&kvm->arch.mmu),
+				 PVM_SHADOW_S1_KERNEL_BASE), may_block);
 	arch->invalidate_seq++;
 	arch->invalidating--;
 }
diff --git a/arch/arm64/kvm/pvm/mmu.h b/arch/arm64/kvm/pvm/mmu.h
index 8f4ea9326683..519c852203c6 100644
--- a/arch/arm64/kvm/pvm/mmu.h
+++ b/arch/arm64/kvm/pvm/mmu.h
@@ -12,20 +12,44 @@
 /* A shadow translation context and its PVM-specific state. */
 struct kvm_pvm_mmu {
 	struct kvm_s2_mmu mmu;
+	/*
+	 * A keyed context is published for selection when used is set.
+	 * Clearing it starts withdrawal; unmapping may still be in progress
+	 * and holds an active pin until it completes.
+	 * Protected by kvm->mmu_lock, along with active and the context key.
+	 */
 	bool used;
+	/* A kernel root shared by guest ASIDs may only hold global leaves. */
+	bool global_only;
 	unsigned int active;
 	u64 ttbr0;
+	u64 ttbr1;
 	u64 tcr;
 	u64 sctlr;
 	u64 mair;
 	u16 asid;
+	/*
+	 * mmu.pgt owns the guest shadow tables and frees their descendants.
+	 * For a kernel context, kern_pgd is a separate run root containing
+	 * restricted host mappings. Its final slot borrows the guest subtree
+	 * from mmu.pgt->pgd; it does not own that subtree or the host tables.
+	 * Withdraw the borrowed slot and complete TLB invalidation before
+	 * freeing the guest subtree. Free kern_pgd_page only as a root page.
+	 */
+	pgd_t *kern_pgd;
+	phys_addr_t kern_pgd_phys;
+	struct page *kern_pgd_page;
 };
 
+int kvm_pvm_init_mmu(struct kvm *kvm);
 int kvm_pvm_init_vcpu_mmu(struct kvm_vcpu *vcpu);
 void kvm_pvm_destroy_mmu(struct kvm *kvm);
 void kvm_pvm_unmap_all(struct kvm *kvm, bool may_block);
 int kvm_pvm_vcpu_select_mmu(struct kvm_vcpu *vcpu, bool may_block);
 void kvm_pvm_vcpu_put_mmu(struct kvm_vcpu *vcpu);
 bool kvm_pvm_vcpu_mmu_enabled(struct kvm_vcpu *vcpu);
+u64 kvm_pvm_shadow_s1_addr(u64 va);
+bool kvm_pvm_is_kernel_va(u64 va);
+void kvm_pvm_set_kern_pgd(struct kvm_pvm_mmu *mmu, u64 pte);
 
 #endif /* __ARM64_KVM_PVM_MMU_H__ */
diff --git a/arch/arm64/mm/mmu.c b/arch/arm64/mm/mmu.c
index 19459a4a870a..fb4a5d5bf02e 100644
--- a/arch/arm64/mm/mmu.c
+++ b/arch/arm64/mm/mmu.c
@@ -44,6 +44,7 @@
 #include <asm/ptdump.h>
 #include <asm/tlbflush.h>
 #include <asm/pgalloc.h>
+#include <asm/virt.h>
 #include <asm/kfence.h>
 
 #define NO_BLOCK_MAPPINGS	BIT(0)
@@ -1755,7 +1756,8 @@ static void free_empty_pud_table(p4d_t *p4dp, unsigned long addr,
 		free_empty_pmd_table(pudp, addr, next, floor, ceiling);
 	} while (addr = next, addr < end);
 
-	if (!pgtable_l4_enabled())
+	/* PVM shadow TTBR1 roots borrow the host's top-level PUD tables. */
+	if (!pgtable_l4_enabled() || is_pvm_mode())
 		return;
 
 	if (!pgtable_range_aligned(start, end, floor, ceiling, P4D_MASK))
