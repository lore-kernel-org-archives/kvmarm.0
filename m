Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996781;
	b=TCzPziPG4/sxfWnNMgV9f7k/fsGcWYqCRKIdAHx2dSeQeDfDnvDVIOQxEmYvw9A541Ua
	 S0uSz6QHOar9KhVGeL0OzKeaJD6YyhxCIzFyTX5ByMtgdIeznW04azCaR0MhyzYPNhG8T
	 KAe0g4xtOJnmvif8tR39OT/N5iBmHHDnHc6qOOC+PzMOyih9NDQMPnLVzU4KtrYuJrrX6
	 TUYc5ZJZetDpZNmi6dCdT8jx1GdyGQ/yjCH5SEd6BrVY3JRnNlz55z8frycxZF01KdlL/
	 7ANY5MbzpbxYWzufp9hubpG9AmCDNgnzOvnLb6qGfFrcvP4TmynhAUNayZfSuGYwEUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996781;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=QiumwsP9XzvD5ynPhbPIGcwsRjjJ5PlL95WKqaYpFeU=;
	b=Qd4jSLtRAIA1OvyWMdtTzXg21EW8b/Aal5tq6Fd1OwHfk+wyg1xMJqH06WwkGc+ObgWv
	 bUUZRox/ULA3QTBoMgo+5iNat9QUcBcrTKOeC3V5S2S8Av52+S+D3FfQRTbq7rGIMAdij
	 dlwXcmHdqfZH/ZiUZHS/Vhx5gVqd4b1lp9BppXVV+GdPWZ/v6dyS7/hmPeV5MwcnWyQod
	 Ik+qWMcxkrU3UpWtPwCmytT78g6qRtd6yFEIq/P89U4Bt2FerqtvbTVg/YDy41wJQIFFu
	 SUyE1toM2PwdWcq0QvhpGGVzDSzVH/8/PO+D9+t7Amy4TD6Fe/E+MaRq58hHQjDznpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=nHtSSY6r;
	arc=none smtp.remote-ip=113.46.200.225
Received: from canpmsgout10.his.huawei.com (canpmsgout10.his.huawei.com [113.46.200.225])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 734CC606ADCB
	for <kvmarm@lists.linux.dev>; Wed, 23 Dec 2026 03:33:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 734CC606ADCB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=nHtSSY6r
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=QiumwsP9XzvD5ynPhbPIGcwsRjjJ5PlL95WKqaYpFeU=;
	b=nHtSSY6rH+0bzxMIX8d3fzJVMkS/ieKHtqVjhyZyxPb0QxHjJI+MGP1JejtvebgILJyhYKV/t
	kD7JBBI9oi1zV3VdFwsMNo3+odYY0Ya4UJn/5gCNQkcJtPNzJ1bTqje5HWZ9ElkwK2Om+5BT5Ch
	C7cSyeNHq5z/qAPp2xow87Y=
Received: from mail.maildlp.com (unknown [172.19.163.214])
	by canpmsgout10.his.huawei.com (SkyGuard) with ESMTPS id 4jvHbG0BPcz1K99M;
	Wed, 23 Dec 2026 11:31:22 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id 820D540580;
	Wed, 23 Dec 2026 11:32:58 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:32:56 +0800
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
Subject: [RFC PATCH 80/86] KVM: arm64: pvm: Scope single-address guest TLB invalidations
Date: Wed, 23 Dec 2026 11:29:28 +0800
Message-ID: <20261223032939.2588-81-jiangkunkun@huawei.com>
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

A guest TLBI by VA and ASID also invalidates global translations for
that VA, regardless of ASID (DDI0487M.c C5.5.59 and C5.5.60). PVM
marks all shadow leaves non-global. The hardware nG bit therefore
cannot distinguish global guest mappings from non-global ones.

Record the guest's global and non-global attributes in software bits.
Only set the non-global bit for a guest L3 page with the Contiguous
bit clear. Intersect the bits on remap and permission relaxation so
conflicting or unknown attributes remain unknown.

For a VA and ASID, remove the address from matching user roots and
keep only known non-global mappings in other user roots. Invalidate
shared kernel addresses across ASIDs. Use the ordinary unmap cleanup
for each selected leaf.

A guest block or contiguous mapping can span several shadow leaves.
Once a root has seen either, widen subsequent VA invalidation walks
to cover the entire root, even after unmapping or context reuse.
Keep full shadow invalidation for ASID-wide operations.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/include/asm/kvm_pgtable.h | 27 ++++++++-
 arch/arm64/kvm/hyp/pgtable.c         | 67 +++++++++++++++++++++-
 arch/arm64/kvm/mmu.c                 |  7 +++
 arch/arm64/kvm/pvm/mmu.c             | 86 ++++++++++++++++++++++++++++
 arch/arm64/kvm/pvm/mmu.h             |  7 +++
 arch/arm64/kvm/pvm/tlbi.c            | 73 ++++++++++++++++++++---
 arch/arm64/kvm/pvm/tlbi.h            |  4 +-
 7 files changed, 257 insertions(+), 14 deletions(-)

diff --git a/arch/arm64/include/asm/kvm_pgtable.h b/arch/arm64/include/asm/kvm_pgtable.h
index 3e0068a13735..d2476b320391 100644
--- a/arch/arm64/include/asm/kvm_pgtable.h
+++ b/arch/arm64/include/asm/kvm_pgtable.h
@@ -281,8 +281,12 @@ enum kvm_pgtable_prot {
 	KVM_PGTABLE_PROT_SW3			= BIT(58),
 };
 
-/* Access flag for PVM stage-1 shadow leaves. */
+/* Access flag and guest provenance for PVM stage-1 shadow leaves. */
 #define KVM_PGTABLE_PROT_AF	BIT(8)
+#define KVM_PGTABLE_PROT_PVM_GLOBAL KVM_PGTABLE_PROT_SW2
+#define KVM_PGTABLE_PROT_PVM_NONGLOBAL KVM_PGTABLE_PROT_SW3
+#define KVM_PGTABLE_PROT_PVM_GLOBAL_MASK (KVM_PGTABLE_PROT_PVM_GLOBAL | \
+				   KVM_PGTABLE_PROT_PVM_NONGLOBAL)
 
 #define KVM_PGTABLE_PROT_RW	(KVM_PGTABLE_PROT_R | KVM_PGTABLE_PROT_W)
 #define KVM_PGTABLE_PROT_RWX	(KVM_PGTABLE_PROT_RW | KVM_PGTABLE_PROT_X)
@@ -715,6 +719,24 @@ int kvm_pgtable_stage2_annotate(struct kvm_pgtable *pgt, u64 addr, u64 size,
  */
 int kvm_pgtable_stage2_unmap(struct kvm_pgtable *pgt, u64 addr, u64 size);
 
+/**
+ * kvm_pvm_unmap_shadow_selected() - Unmap PVM leaves lacking a kept proof.
+ * @pgt:	Page-table structure initialised by kvm_pgtable_stage2_init*().
+ * @addr:	Folded shadow virtual address at which to start unmapping.
+ * @size:	Size of the range, with the same rounding as stage2_unmap().
+ * @keep_mask:	PVM_GLOBAL and/or PVM_NONGLOBAL proof bits to preserve.
+ *
+ * Only valid 4KiB shadow leaves carrying a bit in @keep_mask are preserved.
+ * Unknown leaves are removed; a zero mask removes all leaves. Cleared entries
+ * use the ordinary unmap path, including TLB maintenance and page references.
+ * The caller must serialize against page-table updates, as for stage2_unmap().
+ *
+ * Return: 0 on success, negative error code on failure. Non-PVM mode, a host
+ * granule other than 4KiB, or unsupported @keep_mask bits return -EINVAL.
+ */
+int kvm_pvm_unmap_shadow_selected(struct kvm_pgtable *pgt, u64 addr,
+				  u64 size, kvm_pte_t keep_mask);
+
 /**
  * kvm_pgtable_stage2_wrprotect() - Write-protect guest stage-2 address range
  *                                  without TLB invalidation.
@@ -783,7 +805,8 @@ bool kvm_pgtable_stage2_test_clear_young(struct kvm_pgtable *pgt, u64 addr,
  * relax the permissions in that entry according to the read, write and
  * execute permissions specified by @prot. No permissions are removed, and
  * TLB invalidation is performed after updating the entry. Software bits cannot
- * be changed.
+ * be changed, except that PVM_GLOBAL/PVM_NONGLOBAL proofs may be downgraded in
+ * PVM mode. An existing unknown source is never upgraded to a proven mapping.
  *
  * Return: 0 on success, negative error code on failure.
  */
diff --git a/arch/arm64/kvm/hyp/pgtable.c b/arch/arm64/kvm/hyp/pgtable.c
index 29609fc5589a..c5b05d39175e 100644
--- a/arch/arm64/kvm/hyp/pgtable.c
+++ b/arch/arm64/kvm/hyp/pgtable.c
@@ -1075,6 +1075,25 @@ static int stage2_map_walker_try_leaf(const struct kvm_pgtable_visit_ctx *ctx,
 	 * the vCPU will exit one more time from guest if still needed
 	 * and then go through the path of relaxing permissions.
 	 */
+	if (is_pvm_mode() && kvm_pte_valid(new)) {
+		kvm_pte_t meta = KVM_PGTABLE_PROT_PVM_GLOBAL_MASK;
+		kvm_pte_t perms = KVM_PTE_LEAF_ATTR_LO_S1_AP |
+				  KVM_PTE_LEAF_ATTR_HI_S1_UXN |
+				  KVM_PTE_LEAF_ATTR_HI_S1_PXN;
+
+		/* Proofs apply only to the 4KiB leaves used by PVM shadows. */
+		if (PAGE_SHIFT != 12 || ctx->level != KVM_PGTABLE_LAST_LEVEL)
+			new &= ~meta;
+		if (kvm_pte_valid(ctx->old))
+			new &= ~(meta & ~ctx->old);
+		if (kvm_pte_valid(ctx->old) && ((ctx->old ^ new) & meta) &&
+		    !((ctx->old ^ new) & ~(meta | perms))) {
+			/* Drop proof without changing permissions or translation. */
+			stage2_try_set_pte(ctx, (ctx->old & ~meta) | (new & meta));
+			return -EAGAIN;
+		}
+	}
+
 	if (!stage2_pte_needs_update(ctx->old, new))
 		return -EAGAIN;
 
@@ -1412,6 +1431,50 @@ int kvm_pvm_unmap_shadow_pages(struct kvm_pvm_unmap_page *pages,
 	return ret;
 }
 
+struct stage2_unmap_selected_data {
+	struct kvm_pgtable *pgt;
+	kvm_pte_t keep_mask;
+};
+
+static int stage2_unmap_selected_walker(const struct kvm_pgtable_visit_ctx *ctx,
+					enum kvm_pgtable_walk_flags visit)
+{
+	struct stage2_unmap_selected_data *data = ctx->arg;
+	struct kvm_pgtable_visit_ctx unmap_ctx = *ctx;
+
+	if (kvm_pte_valid(ctx->old) &&
+	    ctx->level == KVM_PGTABLE_LAST_LEVEL &&
+	    (ctx->old & data->keep_mask))
+		return 0;
+
+	/* Preserve the ordinary walker and its rmap/borrowed-parent hooks. */
+	unmap_ctx.arg = data->pgt;
+	return stage2_unmap_walker(&unmap_ctx, visit);
+}
+
+int kvm_pvm_unmap_shadow_selected(struct kvm_pgtable *pgt, u64 addr,
+				  u64 size, kvm_pte_t keep_mask)
+{
+	struct stage2_unmap_selected_data data = {
+		.pgt = pgt,
+		.keep_mask = keep_mask,
+	};
+	struct kvm_pgtable_walker walker = {
+		.cb = stage2_unmap_selected_walker,
+		.arg = &data,
+		.flags = KVM_PGTABLE_WALK_LEAF | KVM_PGTABLE_WALK_TABLE_POST,
+	};
+	int ret;
+
+	if (!is_pvm_mode() || PAGE_SHIFT != 12 ||
+	    (keep_mask & ~KVM_PGTABLE_PROT_PVM_GLOBAL_MASK))
+		return -EINVAL;
+
+	ret = kvm_pgtable_walk(pgt, addr, size, &walker);
+
+	return ret;
+}
+
 struct stage2_attr_data {
 	kvm_pte_t			attr_set;
 	kvm_pte_t			attr_clr;
@@ -1566,7 +1629,8 @@ int kvm_pgtable_stage2_relax_perms(struct kvm_pgtable *pgt, u64 addr,
 	s8 level;
 	int ret;
 
-	if (prot & KVM_PTE_LEAF_ATTR_HI_SW)
+	if (prot & KVM_PTE_LEAF_ATTR_HI_SW &
+	    ~(is_pvm_mode() ? KVM_PGTABLE_PROT_PVM_GLOBAL_MASK : 0))
 		return -EINVAL;
 
 	if (is_pvm_mode()) {
@@ -1582,6 +1646,7 @@ int kvm_pgtable_stage2_relax_perms(struct kvm_pgtable *pgt, u64 addr,
 			clr |= KVM_PTE_LEAF_ATTR_LO_S1_AP2;
 		clr |= ~attr & (KVM_PTE_LEAF_ATTR_HI_S1_UXN |
 				KVM_PTE_LEAF_ATTR_HI_S1_PXN);
+		clr |= KVM_PGTABLE_PROT_PVM_GLOBAL_MASK & ~prot;
 	} else {
 		if (prot & KVM_PGTABLE_PROT_R)
 			set |= KVM_PTE_LEAF_ATTR_LO_S2_S2AP_R;
diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
index 7d3e8d9da6dd..fbfc3e10cddd 100644
--- a/arch/arm64/kvm/mmu.c
+++ b/arch/arm64/kvm/mmu.c
@@ -2411,6 +2411,10 @@ static int adjust_shadow_s1_prots(struct kvm_vcpu *vcpu,
 	}
 	if (result->af)
 		adjusted |= KVM_PGTABLE_PROT_AF;
+	if (pvm_s1_global(result))
+		adjusted |= KVM_PGTABLE_PROT_PVM_GLOBAL;
+	else if (result->level == 3 && !(result->desc & PTE_CONT))
+		adjusted |= KVM_PGTABLE_PROT_PVM_NONGLOBAL;
 
 	*prot = adjusted;
 	return 0;
@@ -2472,6 +2476,9 @@ static int pvm_vm_mem_abort(const struct kvm_s2_fault_desc *s2fd)
 		ret = adjust_shadow_s1_prots(vcpu, s2fd->s1, &prot);
 		if (ret)
 			goto out_unlock;
+		if (s2fd->s1->level != 3 || (s2fd->s1->desc & PTE_CONT))
+			WRITE_ONCE(container_of(s2fd->mmu, struct kvm_pvm_mmu, mmu)->tlbi_broad,
+				   true);
 	}
 
 	ret = kvm_pvm_rmap_begin(s2fd->mmu, &ctx, s2fd->s1);
diff --git a/arch/arm64/kvm/pvm/mmu.c b/arch/arm64/kvm/pvm/mmu.c
index 33a75e3b69a3..febc8d859822 100644
--- a/arch/arm64/kvm/pvm/mmu.c
+++ b/arch/arm64/kvm/pvm/mmu.c
@@ -801,6 +801,92 @@ void kvm_pvm_unmap_shadows(struct kvm *kvm, bool may_block)
 	pvm_unmap(kvm, false, may_block);
 }
 
+void kvm_pvm_unmap_shadow_range(struct kvm *kvm, u64 addr, u64 size)
+{
+	struct kvm_arch *arch = &kvm->arch;
+	bool kernel = addr >= PVM_SHADOW_S1_KERNEL_BASE;
+	size_t i, nr = kernel ? arch->skern_mmus_size : arch->suser_mmus_size;
+
+	lockdep_assert_held_write(&kvm->mmu_lock);
+	/* Do not split an invalid interval or let it reach the host PGD slots. */
+	if (!size || addr > PVM_SHADOW_S1_ADDR_MASK ||
+	    size - 1 > PVM_SHADOW_S1_ADDR_MASK - addr ||
+	    (!kernel && addr + size > PVM_SHADOW_S1_KERNEL_BASE)) {
+		kvm_pvm_unmap_shadows(kvm, true);
+		return;
+	}
+	arch->invalidating++;
+	arch->invalidate_seq++;
+	for (i = 0; i < nr; i++) {
+		struct kvm_pvm_mmu *mmu = kernel ? arch->skern_mmus[i] :
+						 arch->suser_mmus[i];
+		u64 limit;
+
+		if (!mmu->mmu.pgt)
+			continue;
+		/* A 4 KiB TLBI can invalidate a larger original guest leaf. */
+		if (mmu->tlbi_broad) {
+			pvm_unmap_mmu(mmu, false);
+		} else {
+			limit = BIT_ULL(mmu->mmu.pgt->ia_bits);
+			if (addr < limit)
+				kvm_stage2_unmap_range(&mmu->mmu, addr,
+						   min(size, limit - addr), false);
+		}
+	}
+	arch->invalidate_seq++;
+	arch->invalidating--;
+}
+
+static bool pvm_asid_matches(struct kvm_pvm_mmu *mmu, u16 asid)
+{
+	return mmu->asid == ((mmu->tcr & TCR_ASID16) ? asid : asid & 0xff);
+}
+
+static void pvm_unmap_selected(struct kvm_pvm_mmu *mmu, u64 addr, u64 size,
+			       enum kvm_pgtable_prot keep)
+{
+	u64 limit;
+	int ret;
+
+	if (!mmu->mmu.pgt)
+		return;
+	limit = BIT_ULL(mmu->mmu.pgt->ia_bits);
+	if (mmu->tlbi_broad) {
+		addr = mmu->kern_pgd ? PVM_SHADOW_S1_KERNEL_BASE : 0;
+		size = mmu->kern_pgd ? BIT_ULL(PVM_GKERNEL_VA_BITS) : limit;
+	}
+	if (addr >= limit)
+		return;
+	size = min(size, limit - addr);
+	ret = kvm_pvm_unmap_shadow_selected(mmu->mmu.pgt, addr, size, keep);
+	if (ret)
+		pvm_unmap_mmu(mmu, false);
+}
+
+void kvm_pvm_unmap_shadow_va(struct kvm *kvm, u64 addr, u16 asid)
+{
+	struct kvm_arch *arch = &kvm->arch;
+	size_t i;
+
+	lockdep_assert_held_write(&kvm->mmu_lock);
+	if (addr >= PVM_SHADOW_S1_KERNEL_BASE) {
+		kvm_pvm_unmap_shadow_range(kvm, addr, PAGE_SIZE);
+		return;
+	}
+	arch->invalidating++;
+	arch->invalidate_seq++;
+	for (i = 0; i < arch->suser_mmus_size; i++) {
+		struct kvm_pvm_mmu *user = arch->suser_mmus[i];
+		enum kvm_pgtable_prot keep = pvm_asid_matches(user, asid) ? 0 :
+						 KVM_PGTABLE_PROT_PVM_NONGLOBAL;
+
+		pvm_unmap_selected(user, addr, PAGE_SIZE, keep);
+	}
+	arch->invalidate_seq++;
+	arch->invalidating--;
+}
+
 static int pvm_check_empty_leaf(const struct kvm_pgtable_visit_ctx *ctx,
 				enum kvm_pgtable_walk_flags visit)
 {
diff --git a/arch/arm64/kvm/pvm/mmu.h b/arch/arm64/kvm/pvm/mmu.h
index 0741849a1d00..3cd9ba7a119e 100644
--- a/arch/arm64/kvm/pvm/mmu.h
+++ b/arch/arm64/kvm/pvm/mmu.h
@@ -83,6 +83,11 @@ struct kvm_pvm_mmu {
 	bool used;
 	/* A kernel root shared by guest ASIDs may only hold global leaves. */
 	bool global_only;
+	/*
+	 * Complex guest mappings require broader invalidation. Sticky for this
+	 * object lifetime; neither unmapping nor context reuse clears the flag.
+	 */
+	bool tlbi_broad;
 	unsigned int active;
 	u64 ttbr0;
 	u64 ttbr1;
@@ -112,6 +117,8 @@ int kvm_pvm_init_vcpu_mmu(struct kvm_vcpu *vcpu);
 void kvm_pvm_destroy_mmu(struct kvm *kvm);
 void kvm_pvm_unmap_all(struct kvm *kvm, bool may_block);
 void kvm_pvm_unmap_shadows(struct kvm *kvm, bool may_block);
+void kvm_pvm_unmap_shadow_range(struct kvm *kvm, u64 addr, u64 size);
+void kvm_pvm_unmap_shadow_va(struct kvm *kvm, u64 addr, u16 asid);
 int kvm_pvm_vcpu_select_mmu(struct kvm_vcpu *vcpu, bool may_block);
 int kvm_pvm_select_private_kernel(struct kvm_vcpu *vcpu, unsigned long shadow_seq,
 				  unsigned long walk_seq);
diff --git a/arch/arm64/kvm/pvm/tlbi.c b/arch/arm64/kvm/pvm/tlbi.c
index b4be2ca575cc..a53f1403e760 100644
--- a/arch/arm64/kvm/pvm/tlbi.c
+++ b/arch/arm64/kvm/pvm/tlbi.c
@@ -11,6 +11,7 @@
 #include <asm/kvm_emulate.h>
 #include <asm/kvm_mmu.h>
 #include <asm/kvm_pvm.h>
+#include <asm/sysreg.h>
 #include <asm/tlbflush.h>
 #include <asm/virt.h>
 
@@ -198,21 +199,75 @@ void kvm_pvm_flush_shadow_tlb_ipa_nsh(struct kvm_s2_mmu *mmu, u64 addr, int leve
 	isb();
 }
 
+enum pvm_tlbi_op {
+	PVM_TLBI_UNSUPPORTED,
+	PVM_TLBI_ALL,
+	PVM_TLBI_ASID,
+	PVM_TLBI_VA_ASID,
+	PVM_TLBI_VA_ALL_ASIDS,
+};
+
+/*
+ * Decode exact architectural encodings, including shareability and last-level
+ * variants. The backend conservatively broadcasts invalidation across vCPUs
+ * and revokes all matching levels for each accepted variant.
+ */
+static enum pvm_tlbi_op pvm_decode_tlbi(u32 insn)
+{
+	if (!aarch64_insn_is_tlbi(insn))
+		return PVM_TLBI_UNSUPPORTED;
+
+	switch (insn & GENMASK(20, 5)) {
+	case OP_TLBI_VMALLE1:
+	case OP_TLBI_VMALLE1IS:
+		return PVM_TLBI_ALL;
+	case OP_TLBI_ASIDE1:
+	case OP_TLBI_ASIDE1IS:
+		return PVM_TLBI_ASID;
+	case OP_TLBI_VAE1:
+	case OP_TLBI_VAE1IS:
+	case OP_TLBI_VALE1:
+	case OP_TLBI_VALE1IS:
+		return PVM_TLBI_VA_ASID;
+	case OP_TLBI_VAAE1:
+	case OP_TLBI_VAAE1IS:
+	case OP_TLBI_VAALE1:
+	case OP_TLBI_VAALE1IS:
+		return PVM_TLBI_VA_ALL_ASIDS;
+	default:
+		return PVM_TLBI_UNSUPPORTED;
+	}
+}
+
 int kvm_pvm_emulate_tlbi(struct kvm_vcpu *vcpu, u32 insn)
 {
-	u32 crm = sys_reg_CRm(insn);
-	u32 op2 = sys_reg_Op2(insn);
+	enum pvm_tlbi_op op;
+	u64 val, addr;
 
-	/* Base EL1 operations; range and OS extensions are not advertised. */
-	if (!is_pvm_mode() || !vcpu_mode_priv(vcpu) ||
-	    !aarch64_insn_is_tlbi(insn) || sys_reg_Op1(insn) != 0 ||
-	    sys_reg_CRn(insn) != 8 || (crm != 3 && crm != 7) ||
-	    !(op2 <= 3 || op2 == 5 || op2 == 7))
+	if (!is_pvm_mode() || !vcpu_mode_priv(vcpu))
 		return 0;
 
-	/* Discard software translations too, or hardware can refill stale data. */
+	op = pvm_decode_tlbi(insn);
+	if (op == PVM_TLBI_UNSUPPORTED)
+		return 0;
+
+	val = vcpu_get_reg(vcpu, insn & 0x1f);
+	addr = kvm_pvm_shadow_s1_addr(val << 12);
+	/* Revoke software mappings too, or hardware can refill stale translations. */
 	write_lock(&vcpu->kvm->mmu_lock);
-	kvm_pvm_unmap_shadows(vcpu->kvm, true);
+	switch (op) {
+	case PVM_TLBI_VA_ASID:
+		kvm_pvm_unmap_shadow_va(vcpu->kvm, addr, val >> 48);
+		break;
+	case PVM_TLBI_VA_ALL_ASIDS:
+		kvm_pvm_unmap_shadow_range(vcpu->kvm, addr, PAGE_SIZE);
+		break;
+	case PVM_TLBI_ASID:
+	case PVM_TLBI_ALL:
+	default:
+		kvm_pvm_unmap_shadows(vcpu->kvm, true);
+		break;
+	}
 	write_unlock(&vcpu->kvm->mmu_lock);
 	kvm_incr_pc(vcpu);
 	return 1;
diff --git a/arch/arm64/kvm/pvm/tlbi.h b/arch/arm64/kvm/pvm/tlbi.h
index 6512671ca644..2986961a974b 100644
--- a/arch/arm64/kvm/pvm/tlbi.h
+++ b/arch/arm64/kvm/pvm/tlbi.h
@@ -22,9 +22,9 @@ void kvm_pvm_flush_shadow_tlb_ipa(struct kvm_s2_mmu *mmu, u64 addr, int level);
 void kvm_pvm_flush_shadow_tlb_ipa_nsh(struct kvm_s2_mmu *mmu, u64 addr, int level);
 
 /*
- * Validate base EL1 operations and perform conservative full invalidation.
+ * Decode base EL1 operations and perform shadow invalidation.
  * Range and Outer Shareable extensions are not accepted.
- * Return one after full invalidation and PC advancement, or zero if rejected.
+ * Return one after shadow invalidation and PC advancement, or zero if rejected.
  * Call from a sleepable host context without mmu_lock held. This function
  * acquires mmu_lock, and the full unmap may drop the lock and reschedule.
  */
