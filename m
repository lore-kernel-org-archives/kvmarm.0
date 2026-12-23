Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996786;
	b=ev+o5CzXVjuQtRClRjTo8toJrCVooLbEQ2uGZVC8U4MPo9ZYKU0FGWdVvKYC+6mLgX6g
	 010qWSBSK4xSfOn09aKNTeY+eGaTDrIDull7Db7ZEtEuyH9Ntp1D3jps6eclYSy/qiAX4
	 JcFbNPls6L4Faa77Lf6tOytFXmR/DHd68n8Ju5M0s3uxaBEKSE6tIGPIXZtGaJOXEII6W
	 KN6fH2xi1Uk75Ky0Kgc0Wr8KTxiLvTp/iCRb4ojPRm23x2GUPsqhg3nhV9bP4NJ/b1okd
	 06nBjH0gR/JdaD0YKNr3jL5YUH+bUzL415Z6MhE34DQnrwliyl3zkgtA//wQy3/lBoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996786;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=S0X2HNrQRNkA/Nb5LuKwXq2LpiLBIxw/ApZql1YcHbA=;
	b=m2+OU2Wv4ifB/ljMjC5veNgZDYbddFSAVUZ3YefCgHOC8UiYmIQuYWLbKVJ2anYcBM5z
	 V5myON71kNTic+9k36A8trDRcQ/qGvFSy9avjls+hjiiv0RMOfl91psRdIpynk5M37xBH
	 H6EMj0SfYq+tWSKnQh8DxjYOx7rUezHJMa0d8HJrJs3lMjU8Jd4X0gPHqneA7IpMEF23x
	 /Ah+EOvCJSJO46lG5vQzGcjWsTEam6zKHd4/doF0IeVfb73K3Jx6+S8sKzONUsgS7pqtP
	 WLZu1uQOgSh2RvuFdnqai96ihjr5UmEY/1n3PcSoil/77Dik7cVGgI9qIB/K6FqrtcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=cSqaVsnm;
	arc=none smtp.remote-ip=113.46.200.216
Received: from canpmsgout01.his.huawei.com (canpmsgout01.his.huawei.com [113.46.200.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E5C7606ADE9
	for <kvmarm@lists.linux.dev>; Wed, 23 Dec 2026 03:33:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E5C7606ADE9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=cSqaVsnm
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=S0X2HNrQRNkA/Nb5LuKwXq2LpiLBIxw/ApZql1YcHbA=;
	b=cSqaVsnmjV+WsQ942P0yL85M7zTH4lqBBhxvvNwXAtGZ4Cj68BnyUyf7+0E89jJ+95sBCZAm1
	jk2hDPaXRmaDwVykSHglzuElHCOnksEsaFP4e9t0ipe96hACYld6AqVaDhhf6ZBxoQyppM0QzhQ
	sWBsqDZOxW5MdX7Rh5TyaE0=
Received: from mail.maildlp.com (unknown [172.19.162.144])
	by canpmsgout01.his.huawei.com (SkyGuard) with ESMTPS id 4jvHbT1q5vz1T4H4;
	Wed, 23 Dec 2026 11:31:33 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id B95C340538;
	Wed, 23 Dec 2026 11:33:02 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:33:00 +0800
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
Subject: [RFC PATCH 82/86] KVM: arm64: pvm: Skip ASID walks of proven global-only kernel shadows
Date: Wed, 23 Dec 2026 11:29:30 +0800
Message-ID: <20261223032939.2588-83-jiangkunkun@huawei.com>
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

An ASID invalidation has nothing to remove from a kernel shadow that
contains only global guest mappings. Skip the walk while the root's
may_have_non_global flag is clear.

Set the flag before publishing a potentially non-global mapping and
keep it set across unmap and context reuse. A failed update can then
cause an unnecessary walk, but cannot cause a required walk to be
skipped.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/kvm/hyp/pgtable.c | 10 +++++++++-
 arch/arm64/kvm/mmu.c         |  3 +++
 arch/arm64/kvm/pvm/mmu.c     | 12 ++++++++++--
 arch/arm64/kvm/pvm/mmu.h     |  2 ++
 arch/arm64/kvm/pvm/tlbi.c    |  8 ++++++++
 arch/arm64/kvm/pvm/tlbi.h    |  1 +
 6 files changed, 33 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/kvm/hyp/pgtable.c b/arch/arm64/kvm/hyp/pgtable.c
index c5b05d39175e..ca529e583f13 100644
--- a/arch/arm64/kvm/hyp/pgtable.c
+++ b/arch/arm64/kvm/hyp/pgtable.c
@@ -1089,7 +1089,9 @@ static int stage2_map_walker_try_leaf(const struct kvm_pgtable_visit_ctx *ctx,
 		if (kvm_pte_valid(ctx->old) && ((ctx->old ^ new) & meta) &&
 		    !((ctx->old ^ new) & ~(meta | perms))) {
 			/* Drop proof without changing permissions or translation. */
-			stage2_try_set_pte(ctx, (ctx->old & ~meta) | (new & meta));
+			new = (ctx->old & ~meta) | (new & meta);
+			kvm_pvm_note_shadow_leaf(data->mmu, new);
+			stage2_try_set_pte(ctx, new);
 			return -EAGAIN;
 		}
 	}
@@ -1476,6 +1478,7 @@ int kvm_pvm_unmap_shadow_selected(struct kvm_pgtable *pgt, u64 addr,
 }
 
 struct stage2_attr_data {
+	struct kvm_s2_mmu		*mmu;
 	kvm_pte_t			attr_set;
 	kvm_pte_t			attr_clr;
 	kvm_pte_t			pte;
@@ -1497,6 +1500,10 @@ static int stage2_attr_walker(const struct kvm_pgtable_visit_ctx *ctx,
 	pte &= ~data->attr_clr;
 	pte |= data->attr_set;
 
+	if (is_pvm_mode() &&
+	    (data->attr_clr & KVM_PGTABLE_PROT_PVM_GLOBAL_MASK))
+		kvm_pvm_note_shadow_leaf(data->mmu, pte);
+
 	/*
 	 * We may race with the CPU trying to set the access flag here,
 	 * but worst-case the access flag update gets lost and will be
@@ -1527,6 +1534,7 @@ static int stage2_update_leaf_attrs(struct kvm_pgtable *pgt, u64 addr,
 	int ret;
 	kvm_pte_t attr_mask = KVM_PTE_LEAF_ATTR_LO | KVM_PTE_LEAF_ATTR_HI;
 	struct stage2_attr_data data = {
+		.mmu		= pgt->mmu,
 		.attr_set	= attr_set & attr_mask,
 		.attr_clr	= attr_clr & attr_mask,
 	};
diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
index fbfc3e10cddd..e0d4b257184f 100644
--- a/arch/arm64/kvm/mmu.c
+++ b/arch/arm64/kvm/mmu.c
@@ -2479,6 +2479,9 @@ static int pvm_vm_mem_abort(const struct kvm_s2_fault_desc *s2fd)
 		if (s2fd->s1->level != 3 || (s2fd->s1->desc & PTE_CONT))
 			WRITE_ONCE(container_of(s2fd->mmu, struct kvm_pvm_mmu, mmu)->tlbi_broad,
 				   true);
+		if (kvm_pvm_is_kernel_va(addr) && !(prot & KVM_PGTABLE_PROT_PVM_GLOBAL))
+			WRITE_ONCE(container_of(s2fd->mmu, struct kvm_pvm_mmu,
+						mmu)->may_have_non_global, true);
 	}
 
 	ret = kvm_pvm_rmap_begin(s2fd->mmu, &ctx, s2fd->s1);
diff --git a/arch/arm64/kvm/pvm/mmu.c b/arch/arm64/kvm/pvm/mmu.c
index 887e1c1ad74f..487bd2685861 100644
--- a/arch/arm64/kvm/pvm/mmu.c
+++ b/arch/arm64/kvm/pvm/mmu.c
@@ -879,9 +879,17 @@ void kvm_pvm_unmap_shadow_asid(struct kvm *kvm, u16 asid)
 			pvm_unmap_selected(user, 0, BIT_ULL(user->mmu.pgt->ia_bits),
 					   KVM_PGTABLE_PROT_PVM_GLOBAL);
 	}
-	/* Scan all kernel roots conservatively and preserve proven globals. */
+	/*
+	 * Scan all kernel roots conservatively. Skip roots whose mappings
+	 * are all proven global.
+	 */
 	for (i = 0; i < arch->skern_mmus_size; i++) {
-		pvm_unmap_selected(arch->skern_mmus[i], PVM_SHADOW_S1_KERNEL_BASE,
+		struct kvm_pvm_mmu *kernel = arch->skern_mmus[i];
+
+		if (!kernel->may_have_non_global)
+			continue;
+
+		pvm_unmap_selected(kernel, PVM_SHADOW_S1_KERNEL_BASE,
 				   BIT_ULL(PVM_GKERNEL_VA_BITS),
 				   KVM_PGTABLE_PROT_PVM_GLOBAL);
 	}
diff --git a/arch/arm64/kvm/pvm/mmu.h b/arch/arm64/kvm/pvm/mmu.h
index 097f088e0bb6..2a6df69a2713 100644
--- a/arch/arm64/kvm/pvm/mmu.h
+++ b/arch/arm64/kvm/pvm/mmu.h
@@ -88,6 +88,8 @@ struct kvm_pvm_mmu {
 	 * object lifetime; neither unmapping nor context reuse clears the flag.
 	 */
 	bool tlbi_broad;
+	/* Sticky until destruction: a leaf may be non-global or lack GLOBAL proof. */
+	bool may_have_non_global;
 	unsigned int active;
 	u64 ttbr0;
 	u64 ttbr1;
diff --git a/arch/arm64/kvm/pvm/tlbi.c b/arch/arm64/kvm/pvm/tlbi.c
index addd5b1d955f..e778f29172c7 100644
--- a/arch/arm64/kvm/pvm/tlbi.c
+++ b/arch/arm64/kvm/pvm/tlbi.c
@@ -68,6 +68,14 @@ static bool pvm_mmu_is_kernel(struct kvm_s2_mmu *mmu)
 	       container_of(mmu, struct kvm_pvm_mmu, mmu)->kern_pgd;
 }
 
+/* Record missing GLOBAL proof before publishing a kernel leaf update. */
+void kvm_pvm_note_shadow_leaf(struct kvm_s2_mmu *mmu, u64 pte)
+{
+	if (pvm_mmu_is_kernel(mmu) && !(pte & KVM_PGTABLE_PROT_PVM_GLOBAL))
+		WRITE_ONCE(container_of(mmu, struct kvm_pvm_mmu, mmu)->may_have_non_global,
+			   true);
+}
+
 static unsigned int pvm_batch_key(const struct kvm_pvm_unmap_page *page)
 {
 	struct kvm_s2_mmu *mmu = page->pgt->mmu;
diff --git a/arch/arm64/kvm/pvm/tlbi.h b/arch/arm64/kvm/pvm/tlbi.h
index 2986961a974b..3be6cd2c68e0 100644
--- a/arch/arm64/kvm/pvm/tlbi.h
+++ b/arch/arm64/kvm/pvm/tlbi.h
@@ -14,6 +14,7 @@ struct kvm_vcpu;
 struct kvm_s2_mmu;
 struct kvm_pvm_unmap_page;
 
+void kvm_pvm_note_shadow_leaf(struct kvm_s2_mmu *mmu, u64 pte);
 void kvm_pvm_flush_tlb_asid(u16 asid);
 void kvm_pvm_flush_shadow_tlb_batch(struct kvm_pvm_unmap_page *pages,
 				    unsigned int nr);
