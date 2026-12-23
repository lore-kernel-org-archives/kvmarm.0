Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.219
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996777;
	b=fQTrq1Z1V9azgCUb9KR8XsMqBCrhG5RvPpIn7sakuGRIjgy/YRtsitpcuCMHcjcIJfF+
	 iSFiBih3Uw+PM3ROF5Uvsi48dsIzFq7ODgpFM2JbQ3mVqmKthfmlZAWE+KQ/4qdacEP2H
	 OHfWNyjiCVZxicVs6lLBPXCfkLurtX7ZvWF9vFR5cxkuQKvPr96TfugHlzaqxxS4JDdQ4
	 64FWla8zpvKgZIvgLkiscwx1xBxxcPrsKy79A8FZIdBvEvb9xExIcxsUO/au8IgF6jD11
	 lV97kFND6av7c7vwkVOM3lpymUOySVWAnJmAaE+FncxeAxCRCRjipKigDS7xsWD5IEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996777;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=eGzR9oAu6VB+MHqwBTx4HWZtbmCOruLxUZ91vhaZj+s=;
	b=Z/KmZW7nfdL4atNEUWJGshMB3yYGHHa5otMammjPCmZABBqs3LZ65uliFm8R8f9/9G9P
	 qsrGzhmJ98pxdEWXHXFZRPQ+/3dVMb5f4gnollDwncp/LNQP0rbJrVS8lDuFSHXZDgk8V
	 QKviaJvHeHkExX9OG3nqtmGg6I5Hvr+rAZ5nvRXidlaBmuy65M7tmM9+223mOBfwnmLTd
	 8cJtVj3KISBHh76rj8l/NN0ODeY2jKEiURHDvQ1Mdt0zKEpw7XknuR1AT6CjEeBR4+fcQ
	 515wWFIl+Nw9ekY+us+qwOpcYGYKoOzu7LfMkK4d0MJUMK6UTm/L5LvxWueqRXfpfug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=owbluKyu;
	arc=none smtp.remote-ip=113.46.200.219
Received: from canpmsgout04.his.huawei.com (canpmsgout04.his.huawei.com [113.46.200.219])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 172DB60A3821
	for <kvmarm@lists.linux.dev>; Wed, 23 Dec 2026 03:32:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 172DB60A3821
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=owbluKyu
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=eGzR9oAu6VB+MHqwBTx4HWZtbmCOruLxUZ91vhaZj+s=;
	b=owbluKyuIRcCJw5LVsJ0wTf4SzBnimAwvSo4XxAdSCZKUO/6vv5vpwSEz6o6CD0GDwMXWg1/V
	CVxblkz+lpreMea/RUG/r3o4zukjbT6WHhP+q2D9XCsUvdLQTmFtrG3bXXIiqQuXs0Lmnxocu8z
	F3O9yqV60tAmhMhccR+QFwI=
Received: from mail.maildlp.com (unknown [172.19.162.197])
	by canpmsgout04.his.huawei.com (SkyGuard) with ESMTPS id 4jvHb95lTxz1prM0;
	Wed, 23 Dec 2026 11:31:17 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id 27C174057D;
	Wed, 23 Dec 2026 11:32:54 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:32:51 +0800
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
Subject: [RFC PATCH 78/86] KVM: arm64: pvm: Invalidate shadow mappings through reverse indices
Date: Wed, 23 Dec 2026 11:29:26 +0800
Message-ID: <20261223032939.2588-79-jiangkunkun@huawei.com>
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

A change to one host backing page currently discards every shadow
mapping. Use the reverse indices for MMU notifier invalidations and
memslot removal to find both direct mappings and translations that
depend on a guest page-table page in the affected interval.

Unmapping a leaf can free its record and all its dependencies, so
repeat the lookup after each removal. Block new mappings while
dropping mmu_lock to reschedule. Treat the reverse map as untrusted if
the unmap fails or the VA remains indexed. Recover from an incomplete
or untrusted index by discarding all shadow mappings and verifying
that the roots are empty.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/kvm/mmu.c      |  9 ++++--
 arch/arm64/kvm/pvm/rmap.c | 66 +++++++++++++++++++++++++++++++++++++++
 arch/arm64/kvm/pvm/rmap.h |  3 ++
 3 files changed, 76 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
index 5453d3691ebc..7d3e8d9da6dd 100644
--- a/arch/arm64/kvm/mmu.c
+++ b/arch/arm64/kvm/mmu.c
@@ -3000,7 +3000,8 @@ bool kvm_unmap_gfn_range(struct kvm *kvm, struct kvm_gfn_range *range)
 		return false;
 
 	if (is_pvm_mode()) {
-		kvm_pvm_unmap_all(kvm, may_block);
+		if (!kvm_pvm_rmap_invalidate(kvm, range->start, range->end, may_block))
+			kvm_pvm_rmap_recover(kvm, may_block);
 		return false;
 	}
 
@@ -3327,7 +3328,11 @@ void kvm_arch_flush_shadow_memslot(struct kvm *kvm,
 
 	write_lock(&kvm->mmu_lock);
 	if (is_pvm_mode()) {
-		kvm_pvm_unmap_all(kvm, true);
+		kvm->arch.rmap.blocked++;
+		if (!kvm_pvm_rmap_invalidate(kvm, slot->base_gfn,
+					     slot->base_gfn + slot->npages, true))
+			kvm_pvm_rmap_recover(kvm, true);
+		kvm->arch.rmap.blocked--;
 	} else {
 		kvm_stage2_unmap_range(&kvm->arch.mmu, gpa, size, true);
 		kvm_nested_unmap_cipa_range(kvm, gpa, size, true);
diff --git a/arch/arm64/kvm/pvm/rmap.c b/arch/arm64/kvm/pvm/rmap.c
index 3c4288dd96a9..ec433065690b 100644
--- a/arch/arm64/kvm/pvm/rmap.c
+++ b/arch/arm64/kvm/pvm/rmap.c
@@ -194,6 +194,26 @@ static struct pvm_rmap_entry *pvm_rmap_find_va(struct kvm_s2_mmu *mmu, u64 addr)
 	return NULL;
 }
 
+static struct pvm_rmap_entry *pvm_rmap_find_gfn(struct kvm_pvm_rmap *rmap,
+						gfn_t start, gfn_t end)
+{
+	struct rb_node *node = rmap->gfns.rb_node;
+	struct pvm_rmap_entry *first = NULL;
+
+	while (node) {
+		struct pvm_rmap_entry *entry;
+
+		entry = rb_entry(node, struct pvm_rmap_entry, gfn_node);
+		if (entry->gfn >= start) {
+			first = entry;
+			node = node->rb_left;
+		} else {
+			node = node->rb_right;
+		}
+	}
+	return first && first->gfn < end ? first : NULL;
+}
+
 static struct pvm_rmap_bucket *pvm_rmap_find_bucket(struct kvm_pvm_rmap *rmap,
 						    gfn_t start, gfn_t end)
 {
@@ -549,3 +569,49 @@ void kvm_pvm_rmap_reclaim_leaf(struct kvm_s2_mmu *mmu, u64 addr)
 	}
 	arch->rmap.blocked--;
 }
+
+bool kvm_pvm_rmap_invalidate(struct kvm *kvm, gfn_t start, gfn_t end,
+			     bool may_block)
+{
+	struct kvm_pvm_rmap *rmap = &kvm->arch.rmap;
+
+	lockdep_assert_held_write(&kvm->mmu_lock);
+	if (start >= end)
+		return true;
+	kvm->arch.invalidate_seq++;
+	if (rmap->state != PVM_RMAP_COMPLETE)
+		return false;
+	for (;;) {
+		struct pvm_rmap_entry *entry;
+		struct pvm_rmap_bucket *bucket;
+		struct kvm_s2_mmu *mmu;
+		u64 addr;
+		int ret;
+
+		entry = pvm_rmap_find_gfn(rmap, start, end);
+		if (!entry) {
+			bucket = pvm_rmap_find_bucket(rmap, start, end);
+			if (!bucket)
+				break;
+			entry = hlist_entry(bucket->deps.first, struct pvm_rmap_dep,
+					    bucket_link)->entry;
+		}
+		mmu = entry->mmu;
+		addr = entry->addr;
+		/* The walker must revoke borrowed kernel roots before freeing tables. */
+		ret = mmu->pgt ? kvm_pgtable_stage2_unmap(mmu->pgt, addr, PAGE_SIZE) :
+				 -EINVAL;
+		/* The helper can free entry and every associated dependency. */
+		if (ret || pvm_rmap_find_va(mmu, addr) ||
+		    rmap->state != PVM_RMAP_COMPLETE)
+			rmap->state = PVM_RMAP_UNTRUSTED;
+		if (rmap->state != PVM_RMAP_COMPLETE)
+			return false;
+		if (may_block)
+			cond_resched_rwlock_write(&kvm->mmu_lock);
+		/* Re-query after every removal and after any MMU teardown. */
+		if (rmap->state != PVM_RMAP_COMPLETE)
+			return false;
+	}
+	return true;
+}
diff --git a/arch/arm64/kvm/pvm/rmap.h b/arch/arm64/kvm/pvm/rmap.h
index 656697d55f41..267e95ec6477 100644
--- a/arch/arm64/kvm/pvm/rmap.h
+++ b/arch/arm64/kvm/pvm/rmap.h
@@ -43,6 +43,9 @@ void kvm_pvm_rmap_end(struct kvm_s2_mmu *mmu);
 void kvm_pvm_rmap_check(struct kvm_s2_mmu *mmu, u64 addr, gfn_t gfn);
 int kvm_pvm_rmap_map(struct kvm_s2_mmu *mmu, u64 addr, u64 size);
 void kvm_pvm_rmap_unmap(struct kvm_s2_mmu *mmu, u64 addr, u64 size);
+/* Write-locked caller must block publication across any rescheduling. */
+bool kvm_pvm_rmap_invalidate(struct kvm *kvm, gfn_t start, gfn_t end,
+			     bool may_block);
 bool kvm_pvm_rmap_recover(struct kvm *kvm, bool may_block);
 void kvm_pvm_rmap_reclaim_leaf(struct kvm_s2_mmu *mmu, u64 addr);
 
