Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.224
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996775;
	b=qVIGcMMX/wdfSQqAEfkHWziDxzdE2bZn5+sG43AoU6e46Paxo1kfOZLpW8n+heXm3n6P
	 2WldryF2SXjGBfwLwzsAAHfy4beLRoaRrBJ+Z6AgVsoXXYiVquwSliGXj90FiZjtDTyQK
	 e/RPpKMHxEEbOQBFuGE3LMC34WYfpiMPlWeXjmC97Q8IBbUgqRsXyqJsMfCTg+QzjUyyv
	 TRKzM8xdpOdnLOtLkO5fb3zDPH70mESVuAf7PfTpGOn+O20axtUMC/WiA/cGNd0YN6KgB
	 R14vd+fe8s0hgNHsZC9oxIUM/b0hBVOY8LMbJ1+LdpQaR+6zLcoABt/ZAmfeQcvA22w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996775;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=1V5Mf4KshcE+A+Lm9e5Yzh8gIEkWypEMDBeMmZj/i9M=;
	b=0ChbQA09MEQP4nKyGxtLc7M0bN3k8i1wMUJSMrXno+fc5xKpsO9xBwHfPIRzwvBLFAM9
	 qAfGT0NhWPXNL9kKnRPZIeGM0jjuZtDhnil9d0tvYl6/moQClmoljO6JbmgE2PH41XXfv
	 sZI8h4RV7eZf5sza9ydm6x6O0aLiT94oF3FER6iIZa5+C5Cf9LGV3jOPWhzehsarJc+WU
	 HTUFE8CzRAIl6XxXIpO3xPJY/Y4bc/1eOYwrv75AAPaoc437al5rZDsEcGSrO4qngocTN
	 KB+31WyO02Q6RkUNSzDR4JXiU9TJw04ZoIlJhFyvykaBn1RgaltuyPwzi8iaH8prdhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=CpG5rjb1;
	arc=none smtp.remote-ip=113.46.200.224
Received: from canpmsgout09.his.huawei.com (canpmsgout09.his.huawei.com [113.46.200.224])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33EFE60A381F
	for <kvmarm@lists.linux.dev>; Wed, 23 Dec 2026 03:32:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33EFE60A381F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=CpG5rjb1
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=1V5Mf4KshcE+A+Lm9e5Yzh8gIEkWypEMDBeMmZj/i9M=;
	b=CpG5rjb1r1wM1hZ2uDbSgvFFby1TbcGgOHUlJZxZR4l7cZJ0ZFrIC1dWsvenZ7C+yvo3e+Kxu
	SLA9mVop4sXLo3yzfPsanApIaVVv+wBdtHpxK6P2koQsL0AWvC+TCaWHGBdvsTlY5FCdCwQVWr8
	WurTpxW0818Rbj18mgoq4rg=
Received: from mail.maildlp.com (unknown [172.19.163.163])
	by canpmsgout09.his.huawei.com (SkyGuard) with ESMTPS id 4jvHb10c6Fz1cyTN;
	Wed, 23 Dec 2026 11:31:09 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id F163C40563;
	Wed, 23 Dec 2026 11:32:51 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:32:49 +0800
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
Subject: [RFC PATCH 77/86] KVM: arm64: pvm: Index shadow leaves and page-table dependencies
Date: Wed, 23 Dec 2026 11:29:25 +0800
Message-ID: <20261223032939.2588-78-jiangkunkun@huawei.com>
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

Replacing the page that holds a guest PTE can invalidate a shadow
translation even if its output frame stays the same. Index each 4
KiB leaf by both the GFN it maps and the guest page-table GFNs read
during the walk. A per-root index by VA lets the unmap path find
the same record.

Allocate records before taking mmu_lock. Serialize publication per
root and check that all dependencies fit before updating the PTE.
Remaps and permission changes can add dependencies. Reclaim the leaf
if they would exceed its limit.

Remove records on unmap and teardown. Unlink borrowed kernel entries
before freeing their tables. If an index becomes inconsistent, clear
the mappings and verify that the roots are empty. Host invalidations
still unmap all roots.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/include/asm/kvm_host.h |  31 ++
 arch/arm64/include/asm/kvm_pvm.h  |   3 +
 arch/arm64/kvm/Makefile           |   2 +-
 arch/arm64/kvm/arm.c              |   4 +-
 arch/arm64/kvm/hyp/pgtable.c      |  15 +
 arch/arm64/kvm/mmu.c              |  29 ++
 arch/arm64/kvm/pvm/mmu.c          |  72 ++++
 arch/arm64/kvm/pvm/mmu.h          |   5 +
 arch/arm64/kvm/pvm/rmap.c         | 551 ++++++++++++++++++++++++++++++
 arch/arm64/kvm/pvm/rmap.h         |  49 +++
 arch/arm64/kvm/pvm/walk.c         |   2 +
 11 files changed, 761 insertions(+), 2 deletions(-)
 create mode 100644 arch/arm64/kvm/pvm/rmap.c
 create mode 100644 arch/arm64/kvm/pvm/rmap.h

diff --git a/arch/arm64/include/asm/kvm_host.h b/arch/arm64/include/asm/kvm_host.h
index e528651d1516..e164ef2f9875 100644
--- a/arch/arm64/include/asm/kvm_host.h
+++ b/arch/arm64/include/asm/kvm_host.h
@@ -20,6 +20,7 @@
 #include <linux/maple_tree.h>
 #include <linux/percpu.h>
 #include <linux/psci.h>
+#include <linux/rbtree_types.h>
 #include <asm/arch_gicv3.h>
 #include <asm/barrier.h>
 #include <asm/cpufeature.h>
@@ -413,6 +414,33 @@ enum kvm_arm_vm_flavor {
 	VM_FLAVOR_MAX
 };
 
+enum kvm_pvm_rmap_state {
+	PVM_RMAP_COMPLETE,
+	PVM_RMAP_UNTRUSTED,
+	PVM_RMAP_RECOVERING,
+};
+
+/* mmu_lock -> map_lock -> VM rmap lock. */
+struct kvm_pvm_mmu_rmap {
+	/* Serialize a root's leaf publication and its ctx/trans pointers. */
+	spinlock_t map_lock;
+	struct rb_root vas;
+	struct kvm_pvm_rmap_ctx *ctx;
+	const struct kvm_s1_trans *trans;
+};
+
+/* Shared by the identity root and both shadow MMU pools of one PVM VM. */
+struct kvm_pvm_rmap {
+	/* Protect both VM indices and their counts under mmu_lock. */
+	spinlock_t lock;
+	struct rb_root gfns;
+	struct rb_root deps;
+	unsigned long entries;
+	unsigned long edges;
+	unsigned int blocked;
+	enum kvm_pvm_rmap_state state;
+};
+
 struct kvm_arch {
 	struct kvm_s2_mmu mmu;
 	const struct kvm_vm_s2_ops *vm_s2_ops;
@@ -516,6 +544,8 @@ struct kvm_arch {
 
 	/* PVM state */
 	u64 pvm_timer_offset;
+	struct kvm_pvm_rmap rmap;
+	struct kvm_pvm_mmu_rmap identity_rmap;
 	u16 identity_shadow_asid;
 	struct kvm_pvm_mmu **suser_mmus;
 	size_t suser_mmus_size;
@@ -1053,6 +1083,7 @@ struct kvm_vcpu_arch {
 	pid_t pid;
 
 	/* PVM state */
+	struct kvm_pvm_rmap_cache *rmap_cache;
 	struct kvm_pvm_mmu *suser_mmu;
 	struct rv_timer_cpu *rv_timer_cpu;
 	struct kvm_pvm_mmu *skern_mmu;
diff --git a/arch/arm64/include/asm/kvm_pvm.h b/arch/arm64/include/asm/kvm_pvm.h
index 04ffa6bf1b39..9268cc4c5a5c 100644
--- a/arch/arm64/include/asm/kvm_pvm.h
+++ b/arch/arm64/include/asm/kvm_pvm.h
@@ -34,4 +34,7 @@ void kvm_arm_destroy_pvm(void);
 bool kvm_pvm_vgic_vcpu_pending_irq(struct kvm_vcpu *vcpu);
 void kvm_pvm_vgic_flush_hwstate(struct kvm_vcpu *vcpu);
 
+struct kvm_s2_mmu;
+void kvm_pvm_unlink_kernel_pgd(struct kvm_s2_mmu *mmu, u64 addr);
+
 #endif /* __ARM64_KVM_PVM_H__ */
diff --git a/arch/arm64/kvm/Makefile b/arch/arm64/kvm/Makefile
index bfed2e2ded77..e85d226e8ae3 100644
--- a/arch/arm64/kvm/Makefile
+++ b/arch/arm64/kvm/Makefile
@@ -28,7 +28,7 @@ kvm-y += arm.o mmu.o mmio.o psci.o hypercalls.o pvtime.o \
 	 vgic-sys-reg-v5.o
 
 kvm-y += pvm/pvm.o pvm/exception.o pvm/vgic.o pvm/rv_timer.o \
-	 pvm/mmu.o pvm/walk.o pvm/tlbi.o pvm/at.o pvm/cache.o
+	 pvm/mmu.o pvm/walk.o pvm/tlbi.o pvm/at.o pvm/cache.o pvm/rmap.o
 
 kvm-$(CONFIG_HW_PERF_EVENTS)  += pmu-emul.o pmu.o
 kvm-$(CONFIG_ARM64_PTR_AUTH)  += pauth.o
diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
index 69faf07478d7..8b3264c66b47 100644
--- a/arch/arm64/kvm/arm.c
+++ b/arch/arm64/kvm/arm.c
@@ -657,8 +657,10 @@ void kvm_arch_vcpu_postcreate(struct kvm_vcpu *vcpu)
 
 void kvm_arch_vcpu_destroy(struct kvm_vcpu *vcpu)
 {
-	if (is_pvm_mode())
+	if (is_pvm_mode()) {
 		kvm_pvm_vcpu_put_mmu(vcpu);
+		kvm_pvm_rmap_free_cache(vcpu->arch.rmap_cache);
+	}
 
 	if (!is_protected_kvm_enabled())
 		kvm_mmu_free_memory_cache(&vcpu->arch.mmu_page_cache);
diff --git a/arch/arm64/kvm/hyp/pgtable.c b/arch/arm64/kvm/hyp/pgtable.c
index 1dce1b8d2253..64c90c51d060 100644
--- a/arch/arm64/kvm/hyp/pgtable.c
+++ b/arch/arm64/kvm/hyp/pgtable.c
@@ -15,6 +15,7 @@
 #include <asm/memory.h>
 #include <asm/stage2_pgtable.h>
 
+#include "../pvm/rmap.h"
 #include "../pvm/tlbi.h"
 
 struct kvm_pgtable_walk_data {
@@ -975,6 +976,9 @@ static void stage2_unmap_put_pte(const struct kvm_pgtable_visit_ctx *ctx,
 	 * for the same until the entire unmap walk is completed.
 	 */
 	if (kvm_pte_valid(ctx->old)) {
+		if (is_pvm_mode() && !ctx->level &&
+		    kvm_pte_table(ctx->old, ctx->level))
+			kvm_pvm_unlink_kernel_pgd(mmu, ctx->addr);
 		kvm_clear_pte(ctx->ptep);
 
 		if (kvm_pte_table(ctx->old, ctx->level)) {
@@ -1104,6 +1108,15 @@ static int stage2_map_walker_try_leaf(const struct kvm_pgtable_visit_ctx *ctx,
 	    stage2_pte_executable(new))
 		mm_ops->icache_inval_pou(kvm_pte_follow(new, mm_ops), granule);
 
+	if (is_pvm_mode()) {
+		int ret = kvm_pvm_rmap_map(data->mmu, ctx->addr,
+					 kvm_pte_valid(new) ? granule : 0);
+
+		if (ret) {
+			stage2_make_pte(ctx, 0);
+			return ret;
+		}
+	}
 	stage2_make_pte(ctx, new);
 
 	return 0;
@@ -1285,6 +1298,8 @@ static int stage2_unmap_walker(const struct kvm_pgtable_visit_ctx *ctx,
 	 */
 	stage2_unmap_put_pte(ctx, mmu, mm_ops);
 
+	if (is_pvm_mode() && !childp)
+		kvm_pvm_rmap_unmap(mmu, ctx->addr, kvm_granule_size(ctx->level));
 	if (is_pvm_mode()) {
 		if (!childp)
 			pvm_clean_dcache(ctx->old, mm_ops,
diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
index 64c89f51e387..5453d3691ebc 100644
--- a/arch/arm64/kvm/mmu.c
+++ b/arch/arm64/kvm/mmu.c
@@ -1259,6 +1259,8 @@ void kvm_free_stage2_pgd(struct kvm_s2_mmu *mmu)
 	write_lock(&kvm->mmu_lock);
 	pgt = mmu->pgt;
 	if (pgt) {
+		if (is_pvm_mode())
+			kvm_pvm_rmap_purge(mmu);
 		mmu->pgd_phys = 0;
 		mmu->pgt = NULL;
 		free_percpu(mmu->last_vcpu_ran);
@@ -2421,6 +2423,8 @@ static int pvm_vm_mem_abort(const struct kvm_s2_fault_desc *s2fd)
 	struct kvm *kvm = vcpu->kvm;
 	struct kvm_s2_fault_vma_info s2vi = {};
 	struct kvm_pgtable *pgt = s2fd->mmu->pgt;
+	struct kvm_pvm_rmap_ctx ctx = {};
+	struct kvm_s2_mmu *reclaim = NULL;
 	void *memcache = get_mmu_memcache(vcpu);
 	enum kvm_pgtable_prot prot;
 	u64 addr = s2fd->fault_ipa & PAGE_MASK;
@@ -2431,6 +2435,9 @@ static int pvm_vm_mem_abort(const struct kvm_s2_fault_desc *s2fd)
 
 	/* A permission fault may also need an entry after conservative recovery. */
 	ret = topup_mmu_memcache(s2fd->mmu, memcache);
+	if (ret)
+		return ret;
+	ret = kvm_pvm_rmap_topup(&vcpu->arch.rmap_cache, 1);
 	if (ret)
 		return ret;
 
@@ -2448,6 +2455,9 @@ static int pvm_vm_mem_abort(const struct kvm_s2_fault_desc *s2fd)
 		return ret;
 	}
 	gfn = get_canonical_gfn(s2fd, &s2vi);
+	ctx.addr = addr;
+	ctx.gfn = gfn;
+	ctx.cache = vcpu->arch.rmap_cache;
 
 	read_lock(&kvm->mmu_lock);
 	ret = -EAGAIN;
@@ -2464,6 +2474,13 @@ static int pvm_vm_mem_abort(const struct kvm_s2_fault_desc *s2fd)
 			goto out_unlock;
 	}
 
+	ret = kvm_pvm_rmap_begin(s2fd->mmu, &ctx, s2fd->s1);
+	if (ret) {
+		if (ret == -E2BIG)
+			reclaim = s2fd->mmu;
+		goto out_unlock;
+	}
+
 	if (perm_fault) {
 		ret = kvm_pgtable_stage2_relax_perms(pgt, addr, prot,
 						   KVM_PGTABLE_WALK_SHARED);
@@ -2473,6 +2490,9 @@ static int pvm_vm_mem_abort(const struct kvm_s2_fault_desc *s2fd)
 					   __pfn_to_phys(s2vi.pfn), prot,
 					   memcache, KVM_PGTABLE_WALK_SHARED);
 	}
+	if (!ret || ret == -EAGAIN)
+		kvm_pvm_rmap_check(s2fd->mmu, addr, gfn);
+	kvm_pvm_rmap_end(s2fd->mmu);
 
 	if (s2fd->s1 && kvm_pvm_is_kernel_va(addr) && !ret)
 		kvm_pvm_set_kern_pgd(vcpu->arch.skern_mmu,
@@ -2486,6 +2506,15 @@ static int pvm_vm_mem_abort(const struct kvm_s2_fault_desc *s2fd)
 	if (!ret && (prot & KVM_PGTABLE_PROT_W))
 		mark_page_dirty_in_slot(kvm, s2fd->memslot, gfn);
 
+	if (reclaim || READ_ONCE(kvm->arch.rmap.state) != PVM_RMAP_COMPLETE) {
+		write_lock(&kvm->mmu_lock);
+		if (kvm->arch.rmap.state != PVM_RMAP_COMPLETE)
+			kvm_pvm_rmap_recover(kvm, true);
+		else if (ret == -E2BIG)
+			kvm_pvm_rmap_reclaim_leaf(reclaim, addr);
+		write_unlock(&kvm->mmu_lock);
+		return 0;
+	}
 	return ret == -EAGAIN ? 0 : ret;
 }
 
diff --git a/arch/arm64/kvm/pvm/mmu.c b/arch/arm64/kvm/pvm/mmu.c
index 07ba6627ff8b..33a75e3b69a3 100644
--- a/arch/arm64/kvm/pvm/mmu.c
+++ b/arch/arm64/kvm/pvm/mmu.c
@@ -179,6 +179,7 @@ int kvm_pvm_init_mmu(struct kvm *kvm)
 	pgd_t *pgd;
 	int ret;
 
+	kvm_pvm_rmap_init(kvm);
 	/* The guest window must not replace a live host mapping. */
 	if (pgd_val(READ_ONCE(init_mm.pgd[PTRS_PER_PGD - 1])))
 		return -EOPNOTSUPP;
@@ -232,6 +233,19 @@ void kvm_pvm_set_kern_pgd(struct kvm_pvm_mmu *mmu, u64 pte)
 	set_pgd(&mmu->kern_pgd[PTRS_PER_PGD - 1], __pgd(pte));
 }
 
+void kvm_pvm_unlink_kernel_pgd(struct kvm_s2_mmu *mmu, u64 addr)
+{
+	struct kvm *kvm = kvm_s2_mmu_to_kvm(mmu);
+	struct kvm_pvm_mmu *shadow;
+
+	lockdep_assert_held_write(&kvm->mmu_lock);
+	if (mmu == &kvm->arch.mmu || addr < PVM_SHADOW_S1_KERNEL_BASE)
+		return;
+	shadow = container_of(mmu, struct kvm_pvm_mmu, mmu);
+	if (shadow->kern_pgd)
+		kvm_pvm_set_kern_pgd(shadow, 0);
+}
+
 static void pvm_free_mmu(struct kvm_pvm_mmu *mmu)
 {
 	if (!mmu)
@@ -264,6 +278,7 @@ static struct kvm_pvm_mmu *pvm_alloc_mmu(struct kvm *kvm, bool kernel)
 			return ERR_PTR(-ENOSPC);
 		}
 	}
+	kvm_pvm_rmap_mmu_init(&mmu->mmu);
 	if (kernel) {
 		mmu->kern_pgd_page = alloc_page(GFP_KERNEL_ACCOUNT | __GFP_ZERO);
 		if (!mmu->kern_pgd_page) {
@@ -367,6 +382,7 @@ void kvm_pvm_destroy_mmu(struct kvm *kvm)
 
 	write_lock(&kvm->mmu_lock);
 	kvm_pvm_unmap_all(kvm, false);
+	kvm_pvm_rmap_purge(&kvm->arch.mmu);
 	write_unlock(&kvm->mmu_lock);
 	for (i = 0; i < arch->suser_mmus_size; i++)
 		pvm_free_mmu(arch->suser_mmus[i]);
@@ -381,6 +397,7 @@ void kvm_pvm_destroy_mmu(struct kvm *kvm)
 	arch->skern_mmus_size = 0;
 	arch->suser_mmus_next = 0;
 	arch->skern_mmus_next = 0;
+	kvm_pvm_rmap_destroy(kvm);
 
 	pvm_asid_free(arch->identity_shadow_asid);
 	arch->identity_shadow_asid = 0;
@@ -783,3 +800,58 @@ void kvm_pvm_unmap_shadows(struct kvm *kvm, bool may_block)
 {
 	pvm_unmap(kvm, false, may_block);
 }
+
+static int pvm_check_empty_leaf(const struct kvm_pgtable_visit_ctx *ctx,
+				enum kvm_pgtable_walk_flags visit)
+{
+	return kvm_pte_valid(ctx->old) ? -EEXIST : 0;
+}
+
+static bool pvm_empty_mmu(struct kvm_s2_mmu *mmu, u64 start, u64 size)
+{
+	struct kvm_pgtable_walker walker = {
+		.cb = pvm_check_empty_leaf,
+		.flags = KVM_PGTABLE_WALK_LEAF,
+	};
+
+	return !mmu->pgt || !kvm_pgtable_walk(mmu->pgt, start, size, &walker);
+}
+
+bool kvm_pvm_rmap_recover(struct kvm *kvm, bool may_block)
+{
+	struct kvm_arch *arch = &kvm->arch;
+	bool empty;
+	size_t i;
+
+	lockdep_assert_held_write(&kvm->mmu_lock);
+	arch->rmap.blocked++;
+	arch->rmap.state = PVM_RMAP_RECOVERING;
+	kvm_pvm_unmap_all(kvm, may_block);
+	empty = pvm_empty_mmu(&kvm->arch.mmu, 0,
+			      min_t(u64, kvm_phys_size(&kvm->arch.mmu), PVM_SHADOW_S1_KERNEL_BASE));
+	for (i = 0; i < arch->suser_mmus_size; i++) {
+		struct kvm_s2_mmu *user = &arch->suser_mmus[i]->mmu;
+
+		if (user->pgt)
+			empty &= pvm_empty_mmu(user, 0, BIT_ULL(user->pgt->ia_bits));
+	}
+	for (i = 0; i < arch->skern_mmus_size; i++) {
+		struct kvm_s2_mmu *kernel = &arch->skern_mmus[i]->mmu;
+
+		empty &= pvm_empty_mmu(kernel, PVM_SHADOW_S1_KERNEL_BASE,
+				       BIT_ULL(PVM_GKERNEL_VA_BITS));
+	}
+	if (empty) {
+		kvm_pvm_rmap_purge(&kvm->arch.mmu);
+		for (i = 0; i < arch->suser_mmus_size; i++)
+			kvm_pvm_rmap_purge(&arch->suser_mmus[i]->mmu);
+		for (i = 0; i < arch->skern_mmus_size; i++)
+			kvm_pvm_rmap_purge(&arch->skern_mmus[i]->mmu);
+		arch->rmap.state = PVM_RMAP_COMPLETE;
+	} else {
+		kvm_vm_bugged(kvm);
+		arch->rmap.state = PVM_RMAP_UNTRUSTED;
+	}
+	arch->rmap.blocked--;
+	return empty;
+}
diff --git a/arch/arm64/kvm/pvm/mmu.h b/arch/arm64/kvm/pvm/mmu.h
index 1d7d4cafa3e5..0741849a1d00 100644
--- a/arch/arm64/kvm/pvm/mmu.h
+++ b/arch/arm64/kvm/pvm/mmu.h
@@ -12,6 +12,8 @@
 
 #include <asm/pgtable-hwdef.h>
 
+#include "rmap.h"
+
 /*
  * The host runs PVM guests through a fixed MAIR, so a guest leaf can only
  * be projected when its ATTRINDX selects an encoding that fixed MAIR
@@ -53,6 +55,8 @@ static inline enum pvm_s1_attr pvm_s1_attr_type(u64 mair, u64 desc)
 struct kvm_s1_trans {
 	phys_addr_t output;
 	u64 desc;
+	gfn_t pt_gfns[4];
+	u8 nr_pt_gfns;
 	u64 esr;
 	u8 ap_table;
 	u8 level;
@@ -98,6 +102,7 @@ struct kvm_pvm_mmu {
 	pgd_t *kern_pgd;
 	phys_addr_t kern_pgd_phys;
 	struct page *kern_pgd_page;
+	struct kvm_pvm_mmu_rmap rmap;
 };
 
 int kvm_pvm_init_mmu(struct kvm *kvm);
diff --git a/arch/arm64/kvm/pvm/rmap.c b/arch/arm64/kvm/pvm/rmap.c
new file mode 100644
index 000000000000..3c4288dd96a9
--- /dev/null
+++ b/arch/arm64/kvm/pvm/rmap.c
@@ -0,0 +1,551 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (C) 2026 Huawei Technologies Co., Ltd.
+ * Author: Kunkun Jiang <jiangkunkun@huawei.com>
+ */
+
+/* Reverse indices of published 4K PVM shadow leaves and their walk dependencies. */
+
+#include <linux/kvm_host.h>
+#include <linux/overflow.h>
+#include <linux/slab.h>
+#include <asm/kvm_mmu.h>
+#include <asm/kvm_pgtable.h>
+
+#include "mmu.h"
+#include "rmap.h"
+
+#define PVM_RMAP_MAX_PT_GFNS	8U
+
+/* Common 39-bit walks fit in one 256-byte leaf allocation. */
+#define PVM_RMAP_INLINE_DEPS	3U
+
+struct pvm_rmap_entry;
+
+struct pvm_rmap_dep {
+	struct list_head leaf_link;
+	struct hlist_node bucket_link;
+	struct pvm_rmap_entry *entry;
+	struct pvm_rmap_bucket *bucket;
+};
+
+struct pvm_rmap_entry {
+	union {
+		struct rb_node gfn_node;
+		struct list_head free;
+	};
+	struct rb_node va_node;
+	struct kvm_s2_mmu *mmu;
+	u64 addr;
+	gfn_t gfn;
+	struct list_head deps;
+	unsigned int nr_deps;
+	struct pvm_rmap_dep inline_deps[PVM_RMAP_INLINE_DEPS];
+};
+
+struct pvm_rmap_bucket {
+	union {
+		struct rb_node node;
+		struct list_head free;
+	};
+	gfn_t gfn;
+	struct hlist_head deps;
+};
+
+/* Objects are allocated before taking mmu_lock, and consumed without allocation. */
+struct kvm_pvm_rmap_cache {
+	struct list_head entries;
+	struct list_head deps;
+	struct list_head buckets;
+	unsigned int nr_entries;
+	unsigned int nr_deps;
+	unsigned int nr_buckets;
+};
+
+int kvm_pvm_rmap_topup(struct kvm_pvm_rmap_cache **cachep, unsigned int nr)
+{
+	struct kvm_pvm_rmap_cache *cache = *cachep;
+	struct pvm_rmap_entry *entry;
+	struct pvm_rmap_bucket *bucket;
+	struct pvm_rmap_dep *dep;
+	unsigned int nr_deps;
+
+	if (WARN_ON_ONCE(!nr || check_mul_overflow(nr, PVM_RMAP_MAX_PT_GFNS,
+						   &nr_deps)))
+		return -EINVAL;
+	if (!cache) {
+		cache = kzalloc_obj(*cache, GFP_KERNEL_ACCOUNT);
+		if (!cache)
+			return -ENOMEM;
+		INIT_LIST_HEAD(&cache->entries);
+		INIT_LIST_HEAD(&cache->deps);
+		INIT_LIST_HEAD(&cache->buckets);
+		*cachep = cache;
+	}
+	while (cache->nr_entries < nr) {
+		entry = kmalloc_obj(*entry, GFP_KERNEL_ACCOUNT);
+		if (!entry)
+			return -ENOMEM;
+		list_add(&entry->free, &cache->entries);
+		cache->nr_entries++;
+	}
+	while (cache->nr_deps < nr_deps) {
+		dep = kmalloc_obj(*dep, GFP_KERNEL_ACCOUNT);
+		if (!dep)
+			return -ENOMEM;
+		list_add(&dep->leaf_link, &cache->deps);
+		cache->nr_deps++;
+	}
+	while (cache->nr_buckets < nr_deps) {
+		bucket = kmalloc_obj(*bucket, GFP_KERNEL_ACCOUNT);
+		if (!bucket)
+			return -ENOMEM;
+		list_add(&bucket->free, &cache->buckets);
+		cache->nr_buckets++;
+	}
+	return 0;
+}
+
+void kvm_pvm_rmap_free_cache(struct kvm_pvm_rmap_cache *cache)
+{
+	struct pvm_rmap_entry *entry, *enext;
+	struct pvm_rmap_bucket *bucket, *bnext;
+	struct pvm_rmap_dep *dep, *dnext;
+
+	if (!cache)
+		return;
+	list_for_each_entry_safe(entry, enext, &cache->entries, free) {
+		list_del(&entry->free);
+		kfree(entry);
+	}
+	list_for_each_entry_safe(dep, dnext, &cache->deps, leaf_link) {
+		list_del(&dep->leaf_link);
+		kfree(dep);
+	}
+	list_for_each_entry_safe(bucket, bnext, &cache->buckets, free) {
+		list_del(&bucket->free);
+		kfree(bucket);
+	}
+	kfree(cache);
+}
+
+/* The identity root is embedded in kvm_arch, not in a kvm_pvm_mmu. */
+struct kvm_pvm_mmu_rmap *kvm_pvm_mmu_rmap(struct kvm_s2_mmu *mmu)
+{
+	struct kvm *kvm = kvm_s2_mmu_to_kvm(mmu);
+
+	if (mmu == &kvm->arch.mmu)
+		return &kvm->arch.identity_rmap;
+	return &container_of(mmu, struct kvm_pvm_mmu, mmu)->rmap;
+}
+
+static struct kvm_pvm_rmap *pvm_rmap_from_mmu(struct kvm_s2_mmu *mmu)
+{
+	return &kvm_s2_mmu_to_kvm(mmu)->arch.rmap;
+}
+
+void kvm_pvm_rmap_mmu_init(struct kvm_s2_mmu *mmu)
+{
+	struct kvm_pvm_mmu_rmap *mrmap = kvm_pvm_mmu_rmap(mmu);
+
+	spin_lock_init(&mrmap->map_lock);
+	mrmap->vas = RB_ROOT;
+	mrmap->ctx = NULL;
+	mrmap->trans = NULL;
+}
+
+void kvm_pvm_rmap_init(struct kvm *kvm)
+{
+	struct kvm_pvm_rmap *rmap = &kvm->arch.rmap;
+
+	*rmap = (struct kvm_pvm_rmap) {
+		.gfns = RB_ROOT,
+		.deps = RB_ROOT,
+		.state = PVM_RMAP_COMPLETE,
+	};
+	spin_lock_init(&rmap->lock);
+	kvm_pvm_rmap_mmu_init(&kvm->arch.mmu);
+}
+
+void kvm_pvm_rmap_destroy(struct kvm *kvm)
+{
+	struct kvm_pvm_rmap *rmap = &kvm->arch.rmap;
+
+	WARN_ON_ONCE(rmap->entries || rmap->edges ||
+		     !RB_EMPTY_ROOT(&rmap->gfns) || !RB_EMPTY_ROOT(&rmap->deps));
+}
+
+static struct pvm_rmap_entry *pvm_rmap_find_va(struct kvm_s2_mmu *mmu, u64 addr)
+{
+	struct kvm_pvm_mmu_rmap *mrmap = kvm_pvm_mmu_rmap(mmu);
+	struct rb_node *node = mrmap->vas.rb_node;
+
+	while (node) {
+		struct pvm_rmap_entry *entry;
+
+		entry = rb_entry(node, struct pvm_rmap_entry, va_node);
+		if (addr < entry->addr)
+			node = node->rb_left;
+		else if (addr > entry->addr)
+			node = node->rb_right;
+		else
+			return entry;
+	}
+	return NULL;
+}
+
+static struct pvm_rmap_bucket *pvm_rmap_find_bucket(struct kvm_pvm_rmap *rmap,
+						    gfn_t start, gfn_t end)
+{
+	struct rb_node *node = rmap->deps.rb_node;
+	struct pvm_rmap_bucket *first = NULL;
+
+	while (node) {
+		struct pvm_rmap_bucket *bucket;
+
+		bucket = rb_entry(node, struct pvm_rmap_bucket, node);
+		if (bucket->gfn >= start) {
+			first = bucket;
+			node = node->rb_left;
+		} else {
+			node = node->rb_right;
+		}
+	}
+	return first && first->gfn < end ? first : NULL;
+}
+
+static void pvm_rmap_link_bucket(struct kvm_pvm_rmap *rmap,
+				 struct pvm_rmap_bucket *bucket)
+{
+	struct rb_node **link = &rmap->deps.rb_node, *parent = NULL;
+
+	while (*link) {
+		struct pvm_rmap_bucket *cur;
+
+		parent = *link;
+		cur = rb_entry(parent, struct pvm_rmap_bucket, node);
+		if (bucket->gfn < cur->gfn)
+			link = &parent->rb_left;
+		else
+			link = &parent->rb_right;
+	}
+	rb_link_node(&bucket->node, parent, link);
+	rb_insert_color(&bucket->node, &rmap->deps);
+}
+
+static bool pvm_rmap_has_dep(struct pvm_rmap_entry *entry, gfn_t gfn)
+{
+	struct pvm_rmap_dep *dep;
+
+	list_for_each_entry(dep, &entry->deps, leaf_link)
+		if (dep->bucket->gfn == gfn)
+			return true;
+	return false;
+}
+
+static void pvm_rmap_add_deps(struct pvm_rmap_entry *entry)
+{
+	struct kvm_s2_mmu *mmu = entry->mmu;
+	struct kvm_pvm_mmu_rmap *mrmap = kvm_pvm_mmu_rmap(mmu);
+	const struct kvm_s1_trans *trans = mrmap->trans;
+	struct kvm_pvm_rmap_ctx *ctx = mrmap->ctx;
+	struct kvm_pvm_rmap_cache *cache = ctx->cache;
+	struct kvm_pvm_rmap *rmap = pvm_rmap_from_mmu(mmu);
+	unsigned int i;
+
+	if (!trans)
+		return;
+	for (i = 0; i < trans->nr_pt_gfns; i++) {
+		struct pvm_rmap_bucket *bucket;
+		struct pvm_rmap_dep *dep;
+		gfn_t gfn = trans->pt_gfns[i];
+
+		if (pvm_rmap_has_dep(entry, gfn))
+			continue;
+		bucket = pvm_rmap_find_bucket(rmap, gfn, gfn + 1);
+		if (!bucket) {
+			bucket = list_first_entry(&cache->buckets,
+						  struct pvm_rmap_bucket, free);
+			list_del(&bucket->free);
+			cache->nr_buckets--;
+			bucket->gfn = gfn;
+			INIT_HLIST_HEAD(&bucket->deps);
+			pvm_rmap_link_bucket(rmap, bucket);
+		}
+		if (entry->nr_deps < PVM_RMAP_INLINE_DEPS) {
+			dep = &entry->inline_deps[entry->nr_deps];
+		} else {
+			dep = list_first_entry(&cache->deps, struct pvm_rmap_dep, leaf_link);
+			list_del(&dep->leaf_link);
+			cache->nr_deps--;
+		}
+		dep->entry = entry;
+		dep->bucket = bucket;
+		list_add(&dep->leaf_link, &entry->deps);
+		hlist_add_head(&dep->bucket_link, &bucket->deps);
+		entry->nr_deps++;
+		rmap->edges++;
+		ctx->reserved_deps--;
+	}
+}
+
+static void pvm_rmap_link_gfn(struct kvm_pvm_rmap *rmap, struct pvm_rmap_entry *entry)
+{
+	struct rb_node **link = &rmap->gfns.rb_node, *parent = NULL;
+
+	while (*link) {
+		struct pvm_rmap_entry *cur;
+
+		parent = *link;
+		cur = rb_entry(parent, struct pvm_rmap_entry, gfn_node);
+		if (entry->gfn < cur->gfn)
+			link = &parent->rb_left;
+		else
+			link = &parent->rb_right;
+	}
+	rb_link_node(&entry->gfn_node, parent, link);
+	rb_insert_color(&entry->gfn_node, &rmap->gfns);
+}
+
+static void pvm_rmap_link_va(struct kvm_s2_mmu *mmu, struct pvm_rmap_entry *entry)
+{
+	struct kvm_pvm_mmu_rmap *mrmap = kvm_pvm_mmu_rmap(mmu);
+	struct rb_node **link = &mrmap->vas.rb_node, *parent = NULL;
+
+	while (*link) {
+		struct pvm_rmap_entry *cur;
+
+		parent = *link;
+		cur = rb_entry(parent, struct pvm_rmap_entry, va_node);
+		if (entry->addr < cur->addr)
+			link = &parent->rb_left;
+		else
+			link = &parent->rb_right;
+	}
+	rb_link_node(&entry->va_node, parent, link);
+	rb_insert_color(&entry->va_node, &mrmap->vas);
+}
+
+static bool pvm_rmap_dep_is_inline(struct pvm_rmap_entry *entry,
+				   struct pvm_rmap_dep *dep)
+{
+	unsigned long addr = (unsigned long)dep;
+
+	return addr >= (unsigned long)entry->inline_deps &&
+	       addr < (unsigned long)(entry->inline_deps + PVM_RMAP_INLINE_DEPS);
+}
+
+static void pvm_rmap_remove(struct pvm_rmap_entry *entry)
+{
+	struct kvm_pvm_rmap *rmap = pvm_rmap_from_mmu(entry->mmu);
+	struct pvm_rmap_dep *dep, *next;
+
+	list_for_each_entry_safe(dep, next, &entry->deps, leaf_link) {
+		struct pvm_rmap_bucket *bucket = dep->bucket;
+
+		list_del(&dep->leaf_link);
+		hlist_del(&dep->bucket_link);
+		if (hlist_empty(&bucket->deps)) {
+			rb_erase(&bucket->node, &rmap->deps);
+			kfree(bucket);
+		}
+		rmap->edges--;
+		if (!pvm_rmap_dep_is_inline(entry, dep))
+			kfree(dep);
+	}
+	rb_erase(&entry->gfn_node, &rmap->gfns);
+	rb_erase(&entry->va_node, &kvm_pvm_mmu_rmap(entry->mmu)->vas);
+	rmap->entries--;
+	kfree(entry);
+}
+
+void kvm_pvm_rmap_purge(struct kvm_s2_mmu *mmu)
+{
+	struct kvm_pvm_mmu_rmap *mrmap = kvm_pvm_mmu_rmap(mmu);
+	struct kvm_pvm_rmap *rmap = pvm_rmap_from_mmu(mmu);
+	struct rb_node *node;
+
+	lockdep_assert_held_write(&kvm_s2_mmu_to_kvm(mmu)->mmu_lock);
+	spin_lock(&rmap->lock);
+	while ((node = rb_first(&mrmap->vas)))
+		pvm_rmap_remove(rb_entry(node, struct pvm_rmap_entry, va_node));
+	spin_unlock(&rmap->lock);
+}
+
+int kvm_pvm_rmap_begin(struct kvm_s2_mmu *mmu, struct kvm_pvm_rmap_ctx *ctx,
+		       const struct kvm_s1_trans *trans)
+{
+	struct kvm *kvm = kvm_s2_mmu_to_kvm(mmu);
+	struct kvm_pvm_rmap *rmap = &kvm->arch.rmap;
+	struct kvm_pvm_mmu_rmap *mrmap = kvm_pvm_mmu_rmap(mmu);
+	struct kvm_pvm_rmap_cache *cache = ctx->cache;
+	struct pvm_rmap_entry *entry;
+	unsigned int j, entries = 0, deps = 0;
+	int ret = -EAGAIN;
+
+	lockdep_assert_held(&kvm->mmu_lock);
+	spin_lock(&mrmap->map_lock);
+	spin_lock(&rmap->lock);
+	if (kvm->mmu_invalidate_in_progress || kvm->arch.invalidating ||
+	    rmap->blocked || rmap->state != PVM_RMAP_COMPLETE)
+		goto out;
+	ret = -EINVAL;
+	if ((ctx->addr & (PAGE_SIZE - 1)) ||
+	    (trans && (!trans->nr_pt_gfns ||
+		       trans->nr_pt_gfns > ARRAY_SIZE(trans->pt_gfns) ||
+		       trans->nr_pt_gfns > PVM_RMAP_MAX_PT_GFNS)))
+		goto out;
+
+	entry = pvm_rmap_find_va(mmu, ctx->addr);
+	if (!entry)
+		entries++;
+	if (trans) {
+		for (j = 0; j < trans->nr_pt_gfns; j++) {
+			unsigned int k;
+
+			for (k = 0; k < j; k++)
+				if (trans->pt_gfns[k] == trans->pt_gfns[j])
+					break;
+			if (k != j)
+				continue;
+			if (!entry || !pvm_rmap_has_dep(entry, trans->pt_gfns[j]))
+				deps++;
+		}
+	}
+	ret = -E2BIG;
+	if (entry && entry->nr_deps + deps > PVM_RMAP_MAX_PT_GFNS)
+		goto out;
+	ret = -ENOMEM;
+	if ((entries || deps) &&
+	    (!cache || cache->nr_entries < entries || cache->nr_deps < deps ||
+	     cache->nr_buckets < deps))
+		goto out;
+	ctx->reserved_entries = entries;
+	ctx->reserved_deps = deps;
+	mrmap->ctx = ctx;
+	mrmap->trans = trans;
+	/* Permission-only and -EAGAIN paths also contribute walk dependencies. */
+	if (entry)
+		pvm_rmap_add_deps(entry);
+	spin_unlock(&rmap->lock);
+	return 0;
+out:
+	spin_unlock(&rmap->lock);
+	spin_unlock(&mrmap->map_lock);
+	return ret;
+}
+
+void kvm_pvm_rmap_end(struct kvm_s2_mmu *mmu)
+{
+	struct kvm_pvm_mmu_rmap *mrmap = kvm_pvm_mmu_rmap(mmu);
+
+	lockdep_assert_held(&mrmap->map_lock);
+	mrmap->ctx = NULL;
+	mrmap->trans = NULL;
+	spin_unlock(&mrmap->map_lock);
+}
+
+void kvm_pvm_rmap_check(struct kvm_s2_mmu *mmu, u64 addr, gfn_t gfn)
+{
+	struct kvm_pvm_mmu_rmap *mrmap = kvm_pvm_mmu_rmap(mmu);
+	struct kvm_pvm_rmap *rmap = pvm_rmap_from_mmu(mmu);
+	struct pvm_rmap_entry *entry;
+
+	lockdep_assert_held(&mrmap->map_lock);
+	spin_lock(&rmap->lock);
+	entry = pvm_rmap_find_va(mmu, addr & PAGE_MASK);
+	if (!entry || entry->gfn != gfn)
+		rmap->state = PVM_RMAP_UNTRUSTED;
+	spin_unlock(&rmap->lock);
+}
+
+int kvm_pvm_rmap_map(struct kvm_s2_mmu *mmu, u64 addr, u64 size)
+{
+	struct kvm_pvm_mmu_rmap *mrmap = kvm_pvm_mmu_rmap(mmu);
+	struct kvm_pvm_rmap *rmap = pvm_rmap_from_mmu(mmu);
+	struct kvm_pvm_rmap_ctx *ctx = mrmap->ctx;
+	struct pvm_rmap_entry *entry;
+	struct kvm_pvm_rmap_cache *cache;
+	gfn_t gfn;
+	int ret = -EINVAL;
+
+	addr &= PAGE_MASK;
+	spin_lock(&rmap->lock);
+	if (size != PAGE_SIZE || !ctx || rmap->state != PVM_RMAP_COMPLETE)
+		goto untrusted;
+	lockdep_assert_held(&mrmap->map_lock);
+	cache = ctx->cache;
+	if (addr != ctx->addr)
+		goto untrusted;
+	gfn = ctx->gfn;
+	entry = pvm_rmap_find_va(mmu, addr);
+	if (entry) {
+		if (entry->gfn != gfn) {
+			rb_erase(&entry->gfn_node, &rmap->gfns);
+			entry->gfn = gfn;
+			pvm_rmap_link_gfn(rmap, entry);
+		}
+		ret = 0;
+		goto out;
+	}
+	if (WARN_ON_ONCE(!ctx->reserved_entries || !cache || !cache->nr_entries))
+		goto untrusted;
+	entry = list_first_entry(&cache->entries, struct pvm_rmap_entry, free);
+	list_del(&entry->free);
+	cache->nr_entries--;
+	entry->mmu = mmu;
+	entry->addr = addr;
+	entry->gfn = gfn;
+	INIT_LIST_HEAD(&entry->deps);
+	entry->nr_deps = 0;
+	pvm_rmap_add_deps(entry);
+	pvm_rmap_link_va(mmu, entry);
+	pvm_rmap_link_gfn(rmap, entry);
+	rmap->entries++;
+	ctx->reserved_entries--;
+	ret = 0;
+	goto out;
+untrusted:
+	rmap->state = PVM_RMAP_UNTRUSTED;
+out:
+	spin_unlock(&rmap->lock);
+	return ret;
+}
+
+void kvm_pvm_rmap_unmap(struct kvm_s2_mmu *mmu, u64 addr, u64 size)
+{
+	struct kvm_pvm_rmap *rmap = pvm_rmap_from_mmu(mmu);
+	struct pvm_rmap_entry *entry;
+
+	lockdep_assert_held_write(&kvm_s2_mmu_to_kvm(mmu)->mmu_lock);
+	spin_lock(&rmap->lock);
+	entry = pvm_rmap_find_va(mmu, addr & PAGE_MASK);
+	if ((size != PAGE_SIZE || !entry) &&
+	    rmap->state == PVM_RMAP_COMPLETE)
+		rmap->state = PVM_RMAP_UNTRUSTED;
+	if (entry)
+		pvm_rmap_remove(entry);
+	spin_unlock(&rmap->lock);
+}
+
+void kvm_pvm_rmap_reclaim_leaf(struct kvm_s2_mmu *mmu, u64 addr)
+{
+	struct kvm *kvm = kvm_s2_mmu_to_kvm(mmu);
+	struct kvm_arch *arch = &kvm->arch;
+	int ret;
+
+	lockdep_assert_held_write(&kvm->mmu_lock);
+	addr &= PAGE_MASK;
+	/* Another writer may already have removed the leaf. */
+	if (!pvm_rmap_find_va(mmu, addr))
+		return;
+	arch->rmap.blocked++;
+	arch->invalidate_seq++;
+	ret = kvm_pgtable_stage2_unmap(mmu->pgt, addr, PAGE_SIZE);
+	if (ret || pvm_rmap_find_va(mmu, addr) ||
+	    arch->rmap.state != PVM_RMAP_COMPLETE) {
+		arch->rmap.state = PVM_RMAP_UNTRUSTED;
+		kvm_pvm_rmap_recover(kvm, true);
+	}
+	arch->rmap.blocked--;
+}
diff --git a/arch/arm64/kvm/pvm/rmap.h b/arch/arm64/kvm/pvm/rmap.h
new file mode 100644
index 000000000000..656697d55f41
--- /dev/null
+++ b/arch/arm64/kvm/pvm/rmap.h
@@ -0,0 +1,49 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (C) 2026 Huawei Technologies Co., Ltd.
+ * Author: Kunkun Jiang <jiangkunkun@huawei.com>
+ */
+
+#ifndef __ARM64_KVM_PVM_RMAP_H__
+#define __ARM64_KVM_PVM_RMAP_H__
+
+#include <linux/kvm_types.h>
+#include <linux/rbtree.h>
+#include <linux/spinlock.h>
+
+struct kvm;
+struct kvm_s2_mmu;
+struct kvm_s1_trans;
+struct kvm_pvm_rmap_cache;
+struct kvm_pvm_rmap_ctx;
+
+/* Valid only during a serialized map transaction under mmu_lock. */
+struct kvm_pvm_rmap_ctx {
+	u64 addr;
+	gfn_t gfn;
+	struct kvm_pvm_rmap_cache *cache;
+	unsigned int reserved_entries;
+	unsigned int reserved_deps;
+};
+
+/* PVM MMUs only; mmu->arch must already identify the owning VM. */
+struct kvm_pvm_mmu_rmap *kvm_pvm_mmu_rmap(struct kvm_s2_mmu *mmu);
+void kvm_pvm_rmap_mmu_init(struct kvm_s2_mmu *mmu);
+/* Initialize the empty VM indices and its identity root exactly once. */
+void kvm_pvm_rmap_init(struct kvm *kvm);
+void kvm_pvm_rmap_destroy(struct kvm *kvm);
+void kvm_pvm_rmap_purge(struct kvm_s2_mmu *mmu);
+int kvm_pvm_rmap_topup(struct kvm_pvm_rmap_cache **cache, unsigned int nr);
+void kvm_pvm_rmap_free_cache(struct kvm_pvm_rmap_cache *cache);
+/* The shadow address must be page-aligned. */
+int kvm_pvm_rmap_begin(struct kvm_s2_mmu *mmu,
+		       struct kvm_pvm_rmap_ctx *ctx,
+		       const struct kvm_s1_trans *trans);
+void kvm_pvm_rmap_end(struct kvm_s2_mmu *mmu);
+void kvm_pvm_rmap_check(struct kvm_s2_mmu *mmu, u64 addr, gfn_t gfn);
+int kvm_pvm_rmap_map(struct kvm_s2_mmu *mmu, u64 addr, u64 size);
+void kvm_pvm_rmap_unmap(struct kvm_s2_mmu *mmu, u64 addr, u64 size);
+bool kvm_pvm_rmap_recover(struct kvm *kvm, bool may_block);
+void kvm_pvm_rmap_reclaim_leaf(struct kvm_s2_mmu *mmu, u64 addr);
+
+#endif /* __ARM64_KVM_PVM_RMAP_H__ */
diff --git a/arch/arm64/kvm/pvm/walk.c b/arch/arm64/kvm/pvm/walk.c
index e4115dd9ecef..0b2838ad4536 100644
--- a/arch/arm64/kvm/pvm/walk.c
+++ b/arch/arm64/kvm/pvm/walk.c
@@ -328,6 +328,8 @@ static int pvm_s1_walk(struct kvm_vcpu *vcpu, u64 va,
 			result->esr = ESR_ELx_FSC_SEA_TTW(level);
 			return 1;
 		}
+		/* Record the backing guest page of each successfully read descriptor. */
+		result->pt_gfns[result->nr_pt_gfns++] = ipa >> PAGE_SHIFT;
 
 		if (!(desc & PTE_VALID)) {
 			result->esr = pvm_s1_fsc(level, ESR_ELx_FSC_FAULT);
