Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796298764;
	b=t2MduTROmqVF96FXR3bb0j0ISC28CPbOaBgdIbBoZ7GuRLyx9gdX3zW430Lhx9NPb9bT
	 +O46sEIG/Az43ef9/m9I6trBogUg7d/rUSvtFX7qpQkGonsoxUn3wI9r8joMdsis+vCVx
	 Ip4HkBzFSykLbAjolIrtwPr5jNQ33Zf0gFa1hkIZsRgBetvUtLrByba2HjfBumksB7u+T
	 QbgIqefTU2VBbR0ebK1YW+/pYUSu3NOvshNPVENCfOiLKcInftzD/0bsjmkbsRbpfdL0i
	 zDRWWdH+nkNpfBYxbrY28+tIkV3nmw0r6Me2VKuRCcBVZmyDi24OhfuCyQWuKxlKJsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796298764;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=uDYhI4BU+Un91/HTD3ZjorHQ9b9iGBW7p6zC/ehwUUE=;
	b=4o5xffzu4J7hkruqpK1TaoGrR6qfHO1UVW8cOKu3tyxX1nk0fEPcux0yLN1TjE08xdcg
	 Kw+L+RbxKYpAOzM5t5l4iSxAHxTIJ3oucllESJ/cCJfRyVsHSzua0wOIileuc0+dY1//V
	 QVWTT/+6XSSokRkxC/KH0Q/dWJkMv8GuWMB8F09cbNq3XS0S/OLFaKgS4tqzxrNhOlFm3
	 Vrm4ZAgdnYp45yzK2avlj6ngSKJZsdXVsbZrJajWbYTYUGDcbnGIGwcS+fzH7aul3b7lf
	 QVrXz8BhwhKpwPIIdaXjx7+3yRF2QG7qeT96NrAJ6fESpH8CbXWz1jnCAyzai7rIrbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BjI8c+eZ;
	arc=none smtp.remote-ip=209.85.128.70
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com [209.85.128.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36277606A322
	for <kvmarm@lists.linux.dev>; Thu,  3 Dec 2026 11:52:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36277606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BjI8c+eZ
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4a0284121c6so58742565e9.3
        for <kvmarm@lists.linux.dev>; Thu, 03 Dec 2026 03:52:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796298762; x=1796903562; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uDYhI4BU+Un91/HTD3ZjorHQ9b9iGBW7p6zC/ehwUUE=;
        b=BjI8c+eZwd9FgTNd4H2i9VWLgOtdzhIRk72v8FC4gFu2f2PZlfaL5/LHn8/3kl2VZ4
         2O0yY0ZcVVme3vzbTq/2VY306f+xJRMua8lJLzbN22IVqIJVDUeA+XscPeYdt4E7iJJh
         XxwhQ5dnCF486XGD3KopxWi2oem5cFUi5vsiyvPtkrry+r7vksaOT9OjeZ3a8bgUAUcY
         XK1Ttb7ZaCRKSUVEDNzy1hhnbsb/EDyj+721z8Dyfb+VIDcLaiumDtX5XGhQdo3FIQWC
         wo8hUU6oTH6I0aQuxUH4YyXeJaQ5iUJ3KGE2FfRWa/AW8LkqdtDoKpiSmVPDcq+RGlXM
         fbXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796298762; x=1796903562;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uDYhI4BU+Un91/HTD3ZjorHQ9b9iGBW7p6zC/ehwUUE=;
        b=fRkgqAkcYaI+jLCHRrV3O4cb/kWwHjfwdTx2DO7J7AGCzUKNC6vembqkIjBo4ypm0v
         ke1knkZAlRchn2ctA4xuesABf9DcpNzIBMSDml6lotT1squHneAOcmaUsHqY3Kgdh9My
         8q0ezJY+NYG05Yzy7Bq1f2o+KVleEa6b3RF4eK3oGeX04UCOq8nJJqrpTNVVgrdqdhF/
         KxjXUZQ5HLfBrHMD53/rMfle9Xd+11EoMuaYhbQaSPTTWfD6wYeMMGw5KwYFCMYYdx3v
         zt1NLGshoTbKnmshtaeBvcxVry03EEZEob5hyx1r2cmfcVQRzAlDVfLJd7s7fJQurqKP
         /elA==
X-Forwarded-Encrypted: i=1; AL+hErGYZvPy5qjW7hA1yjXSPX3v+NbV28imS+RdEkYuZti0AIwNhHR/DDH0tx7qG8C9//1Nd+gC5Kc=@lists.linux.dev
X-Gm-Message-State: APuU4Z/hWKwvS4L1joBkWXj+VeOomXaqyYmiHp6JTo8obLlqi2qre4eK
	gHcoxingan7J06Hm5eyvdTc9DVQZaUAccgjE8hDCMuqagdE46nAog9DlG1DeRzV4s7CuXiQI/09
	sqh9KPAFUDOYf1lpbyQ5dYQ==
X-Received: from wmo20.prod.google.com ([2002:a05:600c:2314:b0:4a1:f4c2:f6c7])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:3493:b0:4bb:e1f0:1fd6 with SMTP id 5b1f17b1804b1-4bbe1f02166mr29156205e9.4.1796298762305;
 Thu, 03 Dec 2026 03:52:42 -0800 (PST)
Date: Thu,  3 Dec 2026 11:51:46 +0000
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
Message-ID: <20261203115209.1690207-2-vdonnefort@google.com>
Subject: [PATCH v6 01/24] KVM: arm64: Introduce kvm_pgtable_stage2_table_install()
From: Vincent Donnefort <vdonnefort@google.com>
To: maz@kernel.org, oupton@kernel.org, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org
Cc: joey.gouly@arm.com, seiden@linux.ibm.com, suzuki.poulose@arm.com, 
	yuzenghui@huawei.com, catalin.marinas@arm.com, will@kernel.org, 
	kernel-team@android.com, fuad.tabba@linux.dev, qperret@google.com, 
	weilin.chang@arm.com, Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"

The existing kvm_pgtable_stage2_split() is unfit for pKVM: it relies on
kvm_mmu_memory_cache which pKVM doesn't use and has no easy way to
handle pKVM-specific annotations.

Add the pgtable helper kvm_pgtable_stage2_table_install() so pKVM can
handle block splitting in mem_protect.c. That helper can take a table
either populated with kvm_pgtable_stage2_create_unlinked() or one filled
with annotations.

Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 arch/arm64/include/asm/kvm_pgtable.h |  13 ++++
 arch/arm64/kvm/hyp/pgtable.c         | 100 +++++++++++++++++++++------
 2 files changed, 93 insertions(+), 20 deletions(-)

diff --git a/arch/arm64/include/asm/kvm_pgtable.h b/arch/arm64/include/asm/kvm_pgtable.h
index 1c9c57cd6ae4..5d5d2165dbec 100644
--- a/arch/arm64/include/asm/kvm_pgtable.h
+++ b/arch/arm64/include/asm/kvm_pgtable.h
@@ -835,6 +835,19 @@ int kvm_pgtable_stage2_flush(struct kvm_pgtable *pgt, u64 addr, u64 size);
 int kvm_pgtable_stage2_split(struct kvm_pgtable *pgt, u64 addr, u64 size,
 			     struct kvm_mmu_memory_cache *mc);
 
+/**
+ * kvm_pgtable_stage2_table_install() - Replace a stage-2 leaf entry with a table.
+ * @pgt:	Page-table structure initialised by kvm_pgtable_stage2_init*().
+ * @table:	Unlinked stage-2 paging structure to install, such as one
+ *		created by kvm_pgtable_stage2_create_unlinked().
+ * @addr:	Address identifying the leaf entry to replace.
+ * @level:	Level of the leaf entry to replace.
+ *
+ * Return: 0 on success, negative error code on failure.
+ */
+int kvm_pgtable_stage2_table_install(struct kvm_pgtable *pgt, kvm_pte_t *table,
+				     u64 addr, s8 level);
+
 /**
  * kvm_pgtable_walk() - Walk a page-table.
  * @pgt:	Page-table structure initialised by kvm_pgtable_*_init().
diff --git a/arch/arm64/kvm/hyp/pgtable.c b/arch/arm64/kvm/hyp/pgtable.c
index 9c83837b184d..954ce008d130 100644
--- a/arch/arm64/kvm/hyp/pgtable.c
+++ b/arch/arm64/kvm/hyp/pgtable.c
@@ -880,6 +880,25 @@ static void stage2_make_pte(const struct kvm_pgtable_visit_ctx *ctx, kvm_pte_t n
 	smp_store_release(ctx->ptep, new);
 }
 
+static int stage2_table_install(const struct kvm_pgtable_visit_ctx *ctx,
+				struct kvm_s2_mmu *mmu,
+				kvm_pte_t *table)
+{
+	kvm_pte_t new;
+
+	if (!stage2_try_break_pte(ctx, mmu))
+		return -EAGAIN;
+
+	/*
+	 * Note, the contents of the page table are guaranteed to be made
+	 * visible before the new PTE is assigned because stage2_make_pte()
+	 * writes the PTE using smp_store_release().
+	 */
+	new = kvm_init_table_pte(table, ctx->mm_ops);
+	stage2_make_pte(ctx, new);
+	return 0;
+}
+
 static bool stage2_unmap_defer_tlb_flush(struct kvm_pgtable *pgt)
 {
 	/*
@@ -1036,7 +1055,7 @@ static int stage2_map_walk_leaf(const struct kvm_pgtable_visit_ctx *ctx,
 				struct stage2_map_data *data)
 {
 	struct kvm_pgtable_mm_ops *mm_ops = ctx->mm_ops;
-	kvm_pte_t *childp, new;
+	kvm_pte_t *childp;
 	int ret;
 
 	ret = stage2_map_walker_try_leaf(ctx, data);
@@ -1053,20 +1072,16 @@ static int stage2_map_walk_leaf(const struct kvm_pgtable_visit_ctx *ctx,
 	if (!childp)
 		return -ENOMEM;
 
-	if (!stage2_try_break_pte(ctx, data->mmu)) {
-		mm_ops->put_page(childp);
-		return -EAGAIN;
-	}
-
 	/*
 	 * If we've run into an existing block mapping then replace it with
 	 * a table. Accesses beyond 'end' that fall within the new table
 	 * will be mapped lazily.
 	 */
-	new = kvm_init_table_pte(childp, mm_ops);
-	stage2_make_pte(ctx, new);
+	ret = stage2_table_install(ctx, data->mmu, childp);
+	if (ret)
+		mm_ops->put_page(childp);
 
-	return 0;
+	return ret;
 }
 
 /*
@@ -1496,13 +1511,14 @@ static int stage2_split_walker(const struct kvm_pgtable_visit_ctx *ctx,
 {
 	struct kvm_pgtable_mm_ops *mm_ops = ctx->mm_ops;
 	struct kvm_mmu_memory_cache *mc = ctx->arg;
-	struct kvm_s2_mmu *mmu;
-	kvm_pte_t pte = ctx->old, new, *childp;
+	kvm_pte_t pte = ctx->old, *childp;
 	enum kvm_pgtable_prot prot;
+	struct kvm_s2_mmu *mmu;
 	s8 level = ctx->level;
 	bool force_pte;
 	int nr_pages;
 	u64 phys;
+	int ret;
 
 	/* No huge-pages exist at the last level */
 	if (level == KVM_PGTABLE_LAST_LEVEL)
@@ -1544,18 +1560,12 @@ static int stage2_split_walker(const struct kvm_pgtable_visit_ctx *ctx,
 	if (IS_ERR(childp))
 		return PTR_ERR(childp);
 
-	if (!stage2_try_break_pte(ctx, mmu)) {
+	ret = stage2_table_install(ctx, mmu, childp);
+	if (ret) {
 		kvm_pgtable_stage2_free_unlinked(mm_ops, childp, level);
-		return -EAGAIN;
+		return ret;
 	}
 
-	/*
-	 * Note, the contents of the page table are guaranteed to be made
-	 * visible before the new PTE is assigned because stage2_make_pte()
-	 * writes the PTE using smp_store_release().
-	 */
-	new = kvm_init_table_pte(childp, mm_ops);
-	stage2_make_pte(ctx, new);
 	return 0;
 }
 
@@ -1574,6 +1584,56 @@ int kvm_pgtable_stage2_split(struct kvm_pgtable *pgt, u64 addr, u64 size,
 	return ret;
 }
 
+struct stage2_table_install_data {
+	struct kvm_s2_mmu	*mmu;
+	kvm_pte_t		*table;
+	s8			level;
+};
+
+static int stage2_table_install_walker(const struct kvm_pgtable_visit_ctx *ctx,
+				       enum kvm_pgtable_walk_flags visit)
+{
+	struct stage2_table_install_data *data = ctx->arg;
+
+	if (ctx->level != data->level)
+		return -EINVAL;
+
+	/*
+	 * On success, return a positive value to prevent descending into the
+	 * new table.
+	 */
+	return stage2_table_install(ctx, data->mmu, data->table) ?: 1;
+}
+
+int kvm_pgtable_stage2_table_install(struct kvm_pgtable *pgt, kvm_pte_t *table,
+				     u64 addr, s8 level)
+{
+	struct stage2_table_install_data data = {
+		.mmu	= pgt->mmu,
+		.table	= table,
+		.level	= level,
+	};
+	struct kvm_pgtable_walker walker = {
+		.cb	= stage2_table_install_walker,
+		.flags	= KVM_PGTABLE_WALK_LEAF,
+		.arg	= &data,
+	};
+	int ret;
+
+	if (level < pgt->start_level || level >= KVM_PGTABLE_LAST_LEVEL)
+		return -EINVAL;
+
+	if (!IS_ALIGNED(addr, kvm_granule_size(level)))
+		return -EINVAL;
+
+	ret = kvm_pgtable_walk(pgt, addr, kvm_granule_size(level), &walker);
+	if (ret < 0)
+		return ret;
+
+	dsb(ishst);
+	return 0;
+}
+
 int __kvm_pgtable_stage2_init(struct kvm_pgtable *pgt, struct kvm_s2_mmu *mmu,
 			      struct kvm_pgtable_mm_ops *mm_ops,
 			      enum kvm_pgtable_stage2_flags flags,
-- 
2.56.1.911.g883d8bcb20-goog

