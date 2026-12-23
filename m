Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.223
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996781;
	b=zGOQ7BVbijkG/T03Jnid0CeqocnPlczNjRFBplkBFZb6ydEbTgOXMkOxOR9Gg+as4FMk
	 zaUKUJp6gTtLTV7QWg/1ujeZPo2jZfUZXXKdtlpAR+nXI/2U8UBRfUObMIykdDCXci1XV
	 TKa/gn7k0n8KTb4RSR/W+zGJN22ux5k4Dnman/nZXE3RbpRRe5yXBGVKM5XNiBSuHd1z+
	 wQxjffnPyDcY/a5MhNhsQe6MRh+ev5wUbf1vHiJBMYak425Q5dUT3mRoYjtfh5tvyu91W
	 XlXwtxEXh3U5EHGWwlhYq83FoJtPk7PUO+rgx4O6fMvgaP5K33FiEz0YBeFkgjr/PLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996781;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=StvFgkKIK4OFTAYCSiHNAPeadVw/7N1edPls1zbL+kU=;
	b=JpI43uSiCDSS9N+tlgEXTsea5w8CtnEIEBnS/YnwmIcLO4hsKpTQXwOI+psyJ0lZaAZ5
	 4ssoKUrn3RmsXv50Z4+gA67lg/LzedcOv7LuWQOxItVWF9lAD6Lb43F4YMg+LzauygVn6
	 zk5nj1AzkcbRjJMlFT7aN7tTcCpfoLHs0cDuXCYYTPV+xVnfuSF0dagyFR4gYPppw4NvE
	 R8GFtg6E6oBR5rekm4fpFBy2dZ+I4GZU5rJ331STNRVlaz/Z1jOwRKMUg5NRVEDwLULBd
	 Lac4c8xYLQ2gHLioF0/Fo2gHX/9fHuu2sn4U2JwV7ny45eUE7yN/Uid/Bmb/27eQlVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=1Z+1NgwQ;
	arc=none smtp.remote-ip=113.46.200.223
Received: from canpmsgout08.his.huawei.com (canpmsgout08.his.huawei.com [113.46.200.223])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA1EB606A6A9
	for <kvmarm@lists.linux.dev>; Wed, 23 Dec 2026 03:32:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA1EB606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=1Z+1NgwQ
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=StvFgkKIK4OFTAYCSiHNAPeadVw/7N1edPls1zbL+kU=;
	b=1Z+1NgwQ0svj5jjV3J0XMvyV5FD4lF58w7uDaIMu9tsjcDflBrgIW0dxn6kNOSi8hMwsPtWir
	993C5C14OYTjrsQ57v0FY/MRvBXjanQc9wYKLeVCmss0bwyPfvGO6lbxKQiq4hCY1nTsN2rbgVm
	iKHh6Kn80gY3QF+Q0PslD8U=
Received: from mail.maildlp.com (unknown [172.19.162.92])
	by canpmsgout08.his.huawei.com (SkyGuard) with ESMTPS id 4jvHb46Cj2zmV6v;
	Wed, 23 Dec 2026 11:31:12 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id 500F34058F;
	Wed, 23 Dec 2026 11:32:56 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:32:54 +0800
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
Subject: [RFC PATCH 79/86] KVM: arm64: pvm: Batch TLB maintenance for reverse-map invalidation
Date: Wed, 23 Dec 2026 11:29:27 +0800
Message-ID: <20261223032939.2588-80-jiangkunkun@huawei.com>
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

Invalidating one guest page-table page can remove many shadow leaves.
Each unmap currently waits for its own TLBI to complete, even for
adjacent addresses.

Clear up to 64 distinct leaves at a time. Sort private mappings by
ASID and put shared kernel mappings in a single group for all ASIDs.
Merge adjacent addresses within each group.

Wait once per batch for the broadcasts to complete across the Inner
Shareable domain (DDI0487M.c D8.17.8) before cleaning memory,
dropping page-table references and reclaiming empty tables. For a
shared kernel subtree at level 1 or 2, use RVAAE1IS where supported
(DDI0487M.c C5.5.30).

Use ordinary unmapping for a single target or if scratch
allocation fails.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/kvm/hyp/pgtable.c | 86 +++++++++++++++++++++++++++++--
 arch/arm64/kvm/pvm/rmap.c    | 98 ++++++++++++++++++++++++++++++++++--
 arch/arm64/kvm/pvm/rmap.h    | 17 +++++++
 arch/arm64/kvm/pvm/tlbi.c    | 75 +++++++++++++++++++++++++--
 arch/arm64/kvm/pvm/tlbi.h    |  3 ++
 5 files changed, 269 insertions(+), 10 deletions(-)

diff --git a/arch/arm64/kvm/hyp/pgtable.c b/arch/arm64/kvm/hyp/pgtable.c
index 64c90c51d060..29609fc5589a 100644
--- a/arch/arm64/kvm/hyp/pgtable.c
+++ b/arch/arm64/kvm/hyp/pgtable.c
@@ -1265,8 +1265,8 @@ int kvm_pgtable_stage2_annotate(struct kvm_pgtable *pgt, u64 addr, u64 size,
 	return ret;
 }
 
-static int stage2_unmap_walker(const struct kvm_pgtable_visit_ctx *ctx,
-			       enum kvm_pgtable_walk_flags visit)
+static int stage2_unmap_one(const struct kvm_pgtable_visit_ctx *ctx,
+			    enum kvm_pgtable_walk_flags visit, bool invalidated)
 {
 	struct kvm_pgtable *pgt = ctx->arg;
 	struct kvm_s2_mmu *mmu = pgt->mmu;
@@ -1296,7 +1296,10 @@ static int stage2_unmap_walker(const struct kvm_pgtable_visit_ctx *ctx,
 	 * block entry and rely on the remaining portions being faulted
 	 * back lazily.
 	 */
-	stage2_unmap_put_pte(ctx, mmu, mm_ops);
+	if (invalidated)
+		mm_ops->put_page(ctx->ptep);
+	else
+		stage2_unmap_put_pte(ctx, mmu, mm_ops);
 
 	if (is_pvm_mode() && !childp)
 		kvm_pvm_rmap_unmap(mmu, ctx->addr, kvm_granule_size(ctx->level));
@@ -1315,6 +1318,12 @@ static int stage2_unmap_walker(const struct kvm_pgtable_visit_ctx *ctx,
 	return 0;
 }
 
+static int stage2_unmap_walker(const struct kvm_pgtable_visit_ctx *ctx,
+			       enum kvm_pgtable_walk_flags visit)
+{
+	return stage2_unmap_one(ctx, visit, false);
+}
+
 int kvm_pgtable_stage2_unmap(struct kvm_pgtable *pgt, u64 addr, u64 size)
 {
 	int ret;
@@ -1332,6 +1341,77 @@ int kvm_pgtable_stage2_unmap(struct kvm_pgtable *pgt, u64 addr, u64 size)
 	return ret;
 }
 
+struct pvm_unmap_pages_data {
+	struct kvm_pgtable *pgt;
+	struct kvm_pgtable_visit_ctx *scratch;
+	unsigned int nr;
+};
+
+static int pvm_unmap_pages_leaf(const struct kvm_pgtable_visit_ctx *ctx,
+				enum kvm_pgtable_walk_flags visit)
+{
+	struct pvm_unmap_pages_data *data = ctx->arg;
+	struct kvm_pgtable_visit_ctx *saved;
+
+	if (!kvm_pte_valid(ctx->old))
+		return 0;
+	if (ctx->level != KVM_PGTABLE_LAST_LEVEL)
+		return -EINVAL;
+	saved = &data->scratch[data->nr++];
+	*saved = *ctx;
+	saved->arg = data->pgt;
+	/* Retain page-table references until invalidation completes. */
+	kvm_clear_pte(ctx->ptep);
+	return 0;
+}
+
+int kvm_pvm_unmap_shadow_pages(struct kvm_pvm_unmap_page *pages,
+			       unsigned int nr,
+			       struct kvm_pgtable_visit_ctx *scratch)
+{
+	struct pvm_unmap_pages_data data = { .scratch = scratch };
+	struct kvm_pgtable_walker walker = {
+		.cb = pvm_unmap_pages_leaf,
+		.arg = &data,
+		.flags = KVM_PGTABLE_WALK_LEAF,
+	};
+	struct kvm_arch *arch;
+	unsigned int i;
+	int ret = 0;
+
+	if (!is_pvm_mode() || PAGE_SHIFT != 12 || !pages || !scratch ||
+	    !nr || nr > KVM_PVM_UNMAP_BATCH_SIZE || !pages[0].pgt)
+		return -EINVAL;
+	arch = pages[0].pgt->mmu->arch;
+	for (i = 0; i < nr; i++) {
+		if (!pages[i].pgt || !IS_ALIGNED(pages[i].addr, PAGE_SIZE) ||
+		    pages[i].pgt->mmu->arch != arch)
+			return -EINVAL;
+	}
+	if (nr == 1)
+		return kvm_pgtable_stage2_unmap(pages[0].pgt, pages[0].addr, PAGE_SIZE);
+	for (i = 0; i < nr; i++) {
+		data.pgt = pages[i].pgt;
+		ret = kvm_pgtable_walk(data.pgt, pages[i].addr, PAGE_SIZE, &walker);
+		if (ret)
+			break;
+	}
+	if (data.nr) {
+		kvm_pvm_flush_shadow_tlb_batch(pages, nr);
+		for (i = 0; i < data.nr; i++)
+			stage2_unmap_one(&scratch[i], KVM_PGTABLE_WALK_LEAF, true);
+	}
+	/* Reclaim empty tables only after all queued leaf references are dropped. */
+	for (i = 0; i < nr; i++) {
+		int err = kvm_pgtable_stage2_unmap(pages[i].pgt, pages[i].addr,
+						 PAGE_SIZE);
+
+		if (!ret)
+			ret = err;
+	}
+	return ret;
+}
+
 struct stage2_attr_data {
 	kvm_pte_t			attr_set;
 	kvm_pte_t			attr_clr;
diff --git a/arch/arm64/kvm/pvm/rmap.c b/arch/arm64/kvm/pvm/rmap.c
index ec433065690b..3e2bb4dba129 100644
--- a/arch/arm64/kvm/pvm/rmap.c
+++ b/arch/arm64/kvm/pvm/rmap.c
@@ -570,17 +570,79 @@ void kvm_pvm_rmap_reclaim_leaf(struct kvm_s2_mmu *mmu, u64 addr)
 	arch->rmap.blocked--;
 }
 
+struct pvm_rmap_unmap_batch {
+	struct kvm_pvm_unmap_page pages[KVM_PVM_UNMAP_BATCH_SIZE];
+	struct kvm_pgtable_visit_ctx *scratch;
+};
+
+static unsigned int pvm_rmap_collect(struct kvm_pvm_rmap *rmap,
+				     gfn_t start, gfn_t end,
+				     struct pvm_rmap_unmap_batch *batch)
+{
+	struct pvm_rmap_entry *entry = pvm_rmap_find_gfn(rmap, start, end);
+	struct pvm_rmap_bucket *bucket;
+	struct rb_node *node;
+	unsigned int nr = 0;
+
+	for (node = entry ? &entry->gfn_node : NULL; node; node = rb_next(node)) {
+		entry = rb_entry(node, struct pvm_rmap_entry, gfn_node);
+		if (entry->gfn >= end)
+			break;
+		batch->pages[nr++] = (struct kvm_pvm_unmap_page) {
+			.pgt = entry->mmu->pgt, .addr = entry->addr,
+		};
+		if (nr == KVM_PVM_UNMAP_BATCH_SIZE)
+			return nr;
+	}
+	bucket = pvm_rmap_find_bucket(rmap, start, end);
+	for (node = bucket ? &bucket->node : NULL; node; node = rb_next(node)) {
+		struct pvm_rmap_dep *dep;
+
+		bucket = rb_entry(node, struct pvm_rmap_bucket, node);
+		if (bucket->gfn >= end)
+			break;
+		hlist_for_each_entry(dep, &bucket->deps, bucket_link) {
+			unsigned int i;
+
+			entry = dep->entry;
+			for (i = 0; i < nr; i++)
+				if (batch->pages[i].pgt == entry->mmu->pgt &&
+				    batch->pages[i].addr == entry->addr)
+					break;
+			if (i != nr)
+				continue;
+			batch->pages[nr++] = (struct kvm_pvm_unmap_page) {
+				.pgt = entry->mmu->pgt, .addr = entry->addr,
+			};
+			if (nr == KVM_PVM_UNMAP_BATCH_SIZE)
+				return nr;
+		}
+	}
+	return nr;
+}
+
 bool kvm_pvm_rmap_invalidate(struct kvm *kvm, gfn_t start, gfn_t end,
 			     bool may_block)
 {
 	struct kvm_pvm_rmap *rmap = &kvm->arch.rmap;
+	struct pvm_rmap_unmap_batch *batch = NULL;
+	bool success = false;
 
 	lockdep_assert_held_write(&kvm->mmu_lock);
 	if (start >= end)
 		return true;
 	kvm->arch.invalidate_seq++;
 	if (rmap->state != PVM_RMAP_COMPLETE)
-		return false;
+		goto out;
+	batch = kmalloc_obj(*batch, GFP_NOWAIT);
+	if (batch) {
+		batch->scratch = kmalloc_array(KVM_PVM_UNMAP_BATCH_SIZE,
+					       sizeof(*batch->scratch), GFP_NOWAIT);
+		if (!batch->scratch) {
+			kfree(batch);
+			batch = NULL;
+		}
+	}
 	for (;;) {
 		struct pvm_rmap_entry *entry;
 		struct pvm_rmap_bucket *bucket;
@@ -588,6 +650,29 @@ bool kvm_pvm_rmap_invalidate(struct kvm *kvm, gfn_t start, gfn_t end,
 		u64 addr;
 		int ret;
 
+		if (batch) {
+			unsigned int i, nr;
+
+			nr = pvm_rmap_collect(rmap, start, end, batch);
+			if (!nr)
+				break;
+			ret = kvm_pvm_unmap_shadow_pages(batch->pages, nr,
+							 batch->scratch);
+			for (i = 0; !ret && i < nr; i++)
+				if (pvm_rmap_find_va(batch->pages[i].pgt->mmu,
+						     batch->pages[i].addr))
+					ret = -EINVAL;
+			if (ret || rmap->state != PVM_RMAP_COMPLETE) {
+				rmap->state = PVM_RMAP_UNTRUSTED;
+				goto out;
+			}
+			if (may_block)
+				cond_resched_rwlock_write(&kvm->mmu_lock);
+			if (rmap->state != PVM_RMAP_COMPLETE)
+				goto out;
+			continue;
+		}
+
 		entry = pvm_rmap_find_gfn(rmap, start, end);
 		if (!entry) {
 			bucket = pvm_rmap_find_bucket(rmap, start, end);
@@ -606,12 +691,17 @@ bool kvm_pvm_rmap_invalidate(struct kvm *kvm, gfn_t start, gfn_t end,
 		    rmap->state != PVM_RMAP_COMPLETE)
 			rmap->state = PVM_RMAP_UNTRUSTED;
 		if (rmap->state != PVM_RMAP_COMPLETE)
-			return false;
+			goto out;
 		if (may_block)
 			cond_resched_rwlock_write(&kvm->mmu_lock);
 		/* Re-query after every removal and after any MMU teardown. */
 		if (rmap->state != PVM_RMAP_COMPLETE)
-			return false;
+			goto out;
 	}
-	return true;
+	success = true;
+out:
+	if (batch)
+		kfree(batch->scratch);
+	kfree(batch);
+	return success;
 }
diff --git a/arch/arm64/kvm/pvm/rmap.h b/arch/arm64/kvm/pvm/rmap.h
index 267e95ec6477..0d4b34068f11 100644
--- a/arch/arm64/kvm/pvm/rmap.h
+++ b/arch/arm64/kvm/pvm/rmap.h
@@ -12,11 +12,28 @@
 #include <linux/spinlock.h>
 
 struct kvm;
+struct kvm_pgtable;
+struct kvm_pgtable_visit_ctx;
 struct kvm_s2_mmu;
 struct kvm_s1_trans;
 struct kvm_pvm_rmap_cache;
 struct kvm_pvm_rmap_ctx;
 
+#define KVM_PVM_UNMAP_BATCH_SIZE	64
+
+struct kvm_pvm_unmap_page {
+	struct kvm_pgtable *pgt;
+	u64 addr;
+};
+
+/*
+ * Caller holds the owning VM's mmu_lock for writing throughout.
+ * The pages array is sorted in place; its original order is not preserved.
+ */
+int kvm_pvm_unmap_shadow_pages(struct kvm_pvm_unmap_page *pages,
+			       unsigned int nr,
+			       struct kvm_pgtable_visit_ctx *scratch);
+
 /* Valid only during a serialized map transaction under mmu_lock. */
 struct kvm_pvm_rmap_ctx {
 	u64 addr;
diff --git a/arch/arm64/kvm/pvm/tlbi.c b/arch/arm64/kvm/pvm/tlbi.c
index ad2dbf1435fd..b4be2ca575cc 100644
--- a/arch/arm64/kvm/pvm/tlbi.c
+++ b/arch/arm64/kvm/pvm/tlbi.c
@@ -4,6 +4,7 @@
  * Author: Kunkun Jiang <jiangkunkun@huawei.com>
  */
 
+#include <linux/sort.h>
 #include <linux/kvm_host.h>
 
 #include <asm/insn.h>
@@ -32,6 +33,16 @@ static void pvm_rvae1is(u64 arg)
 	__tlbi(rvae1is, arg);
 }
 
+static void pvm_vaae1is(u64 arg)
+{
+	__tlbi(vaae1is, arg);
+}
+
+static void pvm_rvaae1is(u64 arg)
+{
+	__tlbi(rvaae1is, arg);
+}
+
 void kvm_pvm_flush_tlb_asid(u16 asid)
 {
 	dsb(ishst);
@@ -56,6 +67,56 @@ static bool pvm_mmu_is_kernel(struct kvm_s2_mmu *mmu)
 	       container_of(mmu, struct kvm_pvm_mmu, mmu)->kern_pgd;
 }
 
+static unsigned int pvm_batch_key(const struct kvm_pvm_unmap_page *page)
+{
+	struct kvm_s2_mmu *mmu = page->pgt->mmu;
+
+	/* Shared kernel translations must be invalidated across all ASIDs. */
+	return pvm_mmu_is_kernel(mmu) ? BIT(16) : pvm_mmu_asid(mmu);
+}
+
+static int pvm_batch_compare(const void *a, const void *b)
+{
+	const struct kvm_pvm_unmap_page *left = a, *right = b;
+	unsigned int lk = pvm_batch_key(left), rk = pvm_batch_key(right);
+
+	if (lk != rk)
+		return lk < rk ? -1 : 1;
+	return left->addr < right->addr ? -1 : left->addr > right->addr;
+}
+
+void kvm_pvm_flush_shadow_tlb_batch(struct kvm_pvm_unmap_page *pages,
+				    unsigned int nr)
+{
+	unsigned int i = 0;
+
+	/* Reordering the targets does not change the saved leaf-cleanup records. */
+	sort(pages, nr, sizeof(*pages), pvm_batch_compare, NULL);
+	dsb(ishst);
+	while (i < nr) {
+		unsigned int key = pvm_batch_key(&pages[i]);
+		u64 start = pages[i].addr, end = start + PAGE_SIZE, nr_pages;
+
+		i++;
+		while (i < nr && pvm_batch_key(&pages[i]) == key &&
+		       pages[i].addr <= end) {
+			end = max(end, pages[i].addr + PAGE_SIZE);
+			i++;
+		}
+		nr_pages = (end - start) >> PAGE_SHIFT;
+		if (key == BIT(16)) {
+			start = sign_extend64(start, PVM_SHADOW_S1_VA_BITS - 1);
+			__flush_tlb_range_op(pvm_vaae1is, pvm_rvaae1is, start, nr_pages,
+					     PAGE_SIZE, 0, TLBI_TTL_UNKNOWN, false);
+		} else {
+			__flush_tlb_range_op(pvm_vae1is, pvm_rvae1is, start, nr_pages,
+					     PAGE_SIZE, key, TLBI_TTL_UNKNOWN, false);
+		}
+	}
+	__tlbi_sync_s1ish_kernel();
+	isb();
+}
+
 void kvm_pvm_flush_shadow_tlb(struct kvm_s2_mmu *mmu)
 {
 	if (pvm_mmu_is_kernel(mmu)) {
@@ -84,15 +145,23 @@ void kvm_pvm_flush_shadow_tlb(struct kvm_s2_mmu *mmu)
 void kvm_pvm_flush_shadow_tlb_ipa(struct kvm_s2_mmu *mmu, u64 addr, int level)
 {
 	if (level != KVM_PGTABLE_LAST_LEVEL) {
-		if (!pvm_mmu_is_kernel(mmu) && (level == 1 || level == 2) &&
+		if ((level == 1 || level == 2) &&
 		    system_supports_tlb_range()) {
 			u64 size = kvm_granule_size(level);
 			u64 start = ALIGN_DOWN(addr, size);
 
 			dsb(ishst);
 			/* Invalidate intermediate walks as well as the retired leaves. */
-			__flush_tlb_range_op(pvm_vae1is, pvm_rvae1is, start, size >> PAGE_SHIFT,
-					     PAGE_SIZE, pvm_mmu_asid(mmu), TLBI_TTL_UNKNOWN, false);
+			if (pvm_mmu_is_kernel(mmu)) {
+				start = sign_extend64(start, PVM_SHADOW_S1_VA_BITS - 1);
+				__flush_tlb_range_op(pvm_vaae1is, pvm_rvaae1is,
+						     start, size >> PAGE_SHIFT, PAGE_SIZE,
+						     0, TLBI_TTL_UNKNOWN, false);
+			} else {
+				__flush_tlb_range_op(pvm_vae1is, pvm_rvae1is,
+						     start, size >> PAGE_SHIFT, PAGE_SIZE,
+						     pvm_mmu_asid(mmu), TLBI_TTL_UNKNOWN, false);
+			}
 			__tlbi_sync_s1ish_kernel();
 			return;
 		}
diff --git a/arch/arm64/kvm/pvm/tlbi.h b/arch/arm64/kvm/pvm/tlbi.h
index 258b4ea31018..6512671ca644 100644
--- a/arch/arm64/kvm/pvm/tlbi.h
+++ b/arch/arm64/kvm/pvm/tlbi.h
@@ -12,8 +12,11 @@
 struct kvm_vcpu;
 
 struct kvm_s2_mmu;
+struct kvm_pvm_unmap_page;
 
 void kvm_pvm_flush_tlb_asid(u16 asid);
+void kvm_pvm_flush_shadow_tlb_batch(struct kvm_pvm_unmap_page *pages,
+				    unsigned int nr);
 void kvm_pvm_flush_shadow_tlb(struct kvm_s2_mmu *mmu);
 void kvm_pvm_flush_shadow_tlb_ipa(struct kvm_s2_mmu *mmu, u64 addr, int level);
 void kvm_pvm_flush_shadow_tlb_ipa_nsh(struct kvm_s2_mmu *mmu, u64 addr, int level);
