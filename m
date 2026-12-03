Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796298765;
	b=GLp/yksB+OE0/ZFTvOy/DtuL13nnWNGrVlmnHrYSh2C/uvw7dI3ZJ9nGcmkvHP/aCYpR
	 BOkwSkSTbqqB4VUy38B0ywheKkUqcnzgIk/EeJW7FJ/vd1aHw7jR8I0vBKepixnGh1Ckx
	 CcNfcyOgpqMSEn35GBPqTcPyrjmJN+Ty9GXtwEn9SVx98ac8m9yVNG3BqQRH3WBAl9T4u
	 pyZvejt6j7maW3oiQKZ8QZf+nfBI4pkNDMHqxGgwM2js2m9ZcnJnhAEmwFvaoOE0heLAf
	 8PSll+49Y1RLK6W5OcpCnYxDAs4j7Pfu+MpQA7koGIyfvFgmRAWQcpaO1HGHuTa/wHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796298765;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=f3KPZeiYg8L5pEdHAoOme9hkAM+z11h8fITp5OqcmFY=;
	b=RWcUJZ9S630F2awULf47Ho0wHMSssXEiC7+PAyv+aH2kPuh0cijCmkiHD+dTBFFl1n4M
	 fxfZ7y/i5n1mRJU+35RUZ2aBqDsbuWdDL6LyQdBQw6xPyDE39kCML0lBDaOoNfWq3igcq
	 E+P595GqZCoxPTL1BDGZPcksMhb4bWrTlL4Udt2jU4WxIXpX7r6BvumRM2L0uMI1/9I9X
	 9RznIVSGB7m4NHnCCOmxXQwOnT8u1hYXdUiMC4Nc3F78Pd/rCUln6nBT62satFVsXzMhW
	 Nfs3zQ8Eyz8Xu69plw5hH6M+YOlpokh5ESC/u8yxPeCvXxXqexStp216vU3efovaElA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="gx/TRH79";
	arc=none smtp.remote-ip=209.85.218.72
Received: from mail-ej1-f72.google.com (mail-ej1-f72.google.com [209.85.218.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 041A5606A322
	for <kvmarm@lists.linux.dev>; Thu,  3 Dec 2026 11:52:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 041A5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gx/TRH79
Received: by mail-ej1-f72.google.com with SMTP id a640c23a62f3a-c524ffc2be6so53757866b.1
        for <kvmarm@lists.linux.dev>; Thu, 03 Dec 2026 03:52:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796298763; x=1796903563; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f3KPZeiYg8L5pEdHAoOme9hkAM+z11h8fITp5OqcmFY=;
        b=gx/TRH79rlCxJjtaa1aZBTq0MGnXRCze9g22uC0SY6y88ksxHn2lhQZ9MZwm+rRoV4
         witiElB6Y7+gQFltxwA8Cv/G/1wPQa6K01TKbE/z0Rswfs3/lUnYIedBLybVNAJQMIfO
         r10HFU+73RGRtM6EBL5tqLibJD9oh/plQlOkQgTGVSjYSIhS9mBX8hqN/c5/q8PIeFqk
         pwX/GDZzTJYpElcgkkdnVuTtXjIW6nFqYNyAL78VfhW40N/P4tx7OI3Ex3+Cvdn9uh9E
         Vrr0JBsUIZUmBoiFpK7TnZaI6Z/uJ9tTfNuSev++7g7nR2pRWk3t0zSPoRvoRlW1qIrU
         p3qQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796298763; x=1796903563;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f3KPZeiYg8L5pEdHAoOme9hkAM+z11h8fITp5OqcmFY=;
        b=wXNoYM3eXKm7fJsdUzo761St09F6J30/A2UvgxYWdyq5BN4HIcfSLaQNNoMNuRjkbN
         ByqWht/BYvta8i7tA/+iuB/Y65+VOSFDTCIbEgX/WZISTOHO98vZ1O9oI8IEwf761lBI
         hCk9GjQ0fcGSMMvpQLAiIlEoaG8degc5kSeA9q0Ml0Kh+mOWUHjBhqGu3RUOIE8223/e
         JjzXc5g1UzYmusWOuFLSyQXy1HfH2+kY5ysnhspe3DbZtAJn+jhOk2LODzTnbhCKuTiI
         RFgPLq74BBkrxGH9thHgugbcrr0S5vMkbNu5aHli6skl0C7IZVjgf5+mypOXP+++Nf7v
         LMzA==
X-Forwarded-Encrypted: i=1; AL+hErFhRp4qKuAKS+wslkQJDBjAYX0LgoXAZit8wpgEZuY7JjMLdfXIDk4LtgKR0KCYf3YIWG2I+58=@lists.linux.dev
X-Gm-Message-State: APuU4Z+N0XueT+ZRUfEKkkANQlLACbb76AlgNgGS8poGS7xPKA2/CxLn
	YyphYxVGh0qooqzD3Hx5Fy1j2lxV+DIsiBsCLdulVsz60dLeKsYraw41Kntaq45k43DLc2wTIDF
	UWjykqaudlClsgi/TqeyLJw==
X-Received: from ejbmc25.prod.google.com ([2002:a17:906:eb59:b0:c4d:2462:39ce])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:907:3dab:b0:c4d:212a:192a with SMTP id a640c23a62f3a-c51a2a75817mr2403731366b.48.1796298763309;
 Thu, 03 Dec 2026 03:52:43 -0800 (PST)
Date: Thu,  3 Dec 2026 11:51:47 +0000
In-Reply-To: <20261203115209.1690207-1-vdonnefort@google.com>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261203115209.1690207-1-vdonnefort@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261203115209.1690207-3-vdonnefort@google.com>
Subject: [PATCH v6 02/24] KVM: arm64: Preserve idmap stage-2 entries on block split
From: Vincent Donnefort <vdonnefort@google.com>
To: maz@kernel.org, oupton@kernel.org, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org
Cc: joey.gouly@arm.com, seiden@linux.ibm.com, suzuki.poulose@arm.com, 
	yuzenghui@huawei.com, catalin.marinas@arm.com, will@kernel.org, 
	kernel-team@android.com, fuad.tabba@linux.dev, qperret@google.com, 
	weilin.chang@arm.com, Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"

pKVM relies on host stage-2 annoations to track page ownership and
metadata, which can't be rebuilt lazily on fault. In preparation for
allowing block-level stage-2 annotations, prefault the child table with
the existing block's mappings or annotations.

Issue a trailing dsb in kvm_pgtable_stage2_annotate() since it may now
install valid mappings.

Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 arch/arm64/kvm/hyp/pgtable.c | 70 +++++++++++++++++++++++-------------
 1 file changed, 46 insertions(+), 24 deletions(-)

diff --git a/arch/arm64/kvm/hyp/pgtable.c b/arch/arm64/kvm/hyp/pgtable.c
index 954ce008d130..a50bcfe72c8e 100644
--- a/arch/arm64/kvm/hyp/pgtable.c
+++ b/arch/arm64/kvm/hyp/pgtable.c
@@ -1051,10 +1051,15 @@ static int stage2_map_walk_table_pre(const struct kvm_pgtable_visit_ctx *ctx,
 	return 0;
 }
 
+static kvm_pte_t *stage2_create_unlinked(struct kvm_pgtable *pgt,
+					 kvm_pte_t pte, s8 level,
+					 void *mc, bool force_pte);
+
 static int stage2_map_walk_leaf(const struct kvm_pgtable_visit_ctx *ctx,
 				struct stage2_map_data *data)
 {
 	struct kvm_pgtable_mm_ops *mm_ops = ctx->mm_ops;
+	struct kvm_pgtable *pgt = data->mmu->pgt;
 	kvm_pte_t *childp;
 	int ret;
 
@@ -1068,18 +1073,24 @@ static int stage2_map_walk_leaf(const struct kvm_pgtable_visit_ctx *ctx,
 	if (!data->memcache)
 		return -ENOMEM;
 
-	childp = mm_ops->zalloc_page(data->memcache);
-	if (!childp)
-		return -ENOMEM;
-
 	/*
 	 * If we've run into an existing block mapping then replace it with
 	 * a table. Accesses beyond 'end' that fall within the new table
-	 * will be mapped lazily.
+	 * will be mapped lazily. For an idmap stage-2, preserve existing
+	 * block mappings and annotations in the new table instead.
 	 */
+	if ((pgt->flags & KVM_PGTABLE_S2_IDMAP) && ctx->old)
+		childp = stage2_create_unlinked(pgt, ctx->old, ctx->level,
+						data->memcache, false);
+	else
+		childp = mm_ops->zalloc_page(data->memcache) ?: ERR_PTR(-ENOMEM);
+
+	if (IS_ERR(childp))
+		return PTR_ERR(childp);
+
 	ret = stage2_table_install(ctx, data->mmu, childp);
 	if (ret)
-		mm_ops->put_page(childp);
+		kvm_pgtable_stage2_free_unlinked(mm_ops, childp, ctx->level);
 
 	return ret;
 }
@@ -1166,6 +1177,7 @@ int kvm_pgtable_stage2_annotate(struct kvm_pgtable *pgt, u64 addr, u64 size,
 		return -EINVAL;
 
 	ret = kvm_pgtable_walk(pgt, addr, size, &walker);
+	dsb(ishst);
 	return ret;
 }
 
@@ -1432,13 +1444,16 @@ int kvm_pgtable_stage2_flush(struct kvm_pgtable *pgt, u64 addr, u64 size)
 	return kvm_pgtable_walk(pgt, addr, size, &walker);
 }
 
-kvm_pte_t *kvm_pgtable_stage2_create_unlinked(struct kvm_pgtable *pgt,
-					      u64 phys, s8 level,
-					      enum kvm_pgtable_prot prot,
-					      void *mc, bool force_pte)
+static kvm_pte_t *stage2_create_unlinked(struct kvm_pgtable *pgt,
+					 kvm_pte_t pte, s8 level,
+					 void *mc, bool force_pte)
 {
+	bool valid = kvm_pte_valid(pte);
 	struct stage2_map_data map_data = {
-		.phys		= phys,
+		.phys		= valid ? kvm_pte_to_phys(pte) : 0,
+		.attr		= valid ? pte : 0,
+		.pte_annot	= valid ? 0 : pte,
+		.annotation	= !valid,
 		.mmu		= pgt->mmu,
 		.memcache	= mc,
 		.force_pte	= force_pte,
@@ -1464,13 +1479,6 @@ kvm_pte_t *kvm_pgtable_stage2_create_unlinked(struct kvm_pgtable *pgt,
 	kvm_pte_t *pgtable;
 	int ret;
 
-	if (!IS_ALIGNED(phys, kvm_granule_size(level)))
-		return ERR_PTR(-EINVAL);
-
-	ret = stage2_set_prot_attr(pgt, prot, &map_data.attr);
-	if (ret)
-		return ERR_PTR(ret);
-
 	pgtable = mm_ops->zalloc_page(mc);
 	if (!pgtable)
 		return ERR_PTR(-ENOMEM);
@@ -1485,6 +1493,25 @@ kvm_pte_t *kvm_pgtable_stage2_create_unlinked(struct kvm_pgtable *pgt,
 	return pgtable;
 }
 
+kvm_pte_t *kvm_pgtable_stage2_create_unlinked(struct kvm_pgtable *pgt,
+					      u64 phys, s8 level,
+					      enum kvm_pgtable_prot prot,
+					      void *mc, bool force_pte)
+{
+	kvm_pte_t attr;
+	int ret;
+
+	if (!IS_ALIGNED(phys, kvm_granule_size(level)))
+		return ERR_PTR(-EINVAL);
+
+	ret = stage2_set_prot_attr(pgt, prot, &attr);
+	if (ret)
+		return ERR_PTR(ret);
+
+	return stage2_create_unlinked(pgt, kvm_init_valid_leaf_pte(phys, attr, level),
+				      level, mc, force_pte);
+}
+
 /*
  * Get the number of page-tables needed to replace a block with a
  * fully populated tree up to the PTE entries. Note that @level is
@@ -1512,12 +1539,10 @@ static int stage2_split_walker(const struct kvm_pgtable_visit_ctx *ctx,
 	struct kvm_pgtable_mm_ops *mm_ops = ctx->mm_ops;
 	struct kvm_mmu_memory_cache *mc = ctx->arg;
 	kvm_pte_t pte = ctx->old, *childp;
-	enum kvm_pgtable_prot prot;
 	struct kvm_s2_mmu *mmu;
 	s8 level = ctx->level;
 	bool force_pte;
 	int nr_pages;
-	u64 phys;
 	int ret;
 
 	/* No huge-pages exist at the last level */
@@ -1552,11 +1577,8 @@ static int stage2_split_walker(const struct kvm_pgtable_visit_ctx *ctx,
 		return -ENOMEM;
 
 	mmu = container_of(mc, struct kvm_s2_mmu, split_page_cache);
-	phys = kvm_pte_to_phys(pte);
-	prot = kvm_pgtable_stage2_pte_prot(pte);
 
-	childp = kvm_pgtable_stage2_create_unlinked(mmu->pgt, phys,
-						    level, prot, mc, force_pte);
+	childp = stage2_create_unlinked(mmu->pgt, pte, level, mc, force_pte);
 	if (IS_ERR(childp))
 		return PTR_ERR(childp);
 
-- 
2.56.1.911.g883d8bcb20-goog

