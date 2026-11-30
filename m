Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796054250;
	b=lPJ+ZvnYmBtUUp7m71V+tA2xlzd1e22e/jOj3uZESNxfcwSHq3ZspA1Lgh9XYhTDHymt
	 hmTjhIIiPG1/Em1y3hyEx49S+d8FEgmLmIwAWriOiHh9IKt687RjhN21UZ6ddlmSBF+RD
	 hsJRquWCIl8Gp8EBYyzQDF7ILxIqPVJM5eeQg3CLzl/DhSl+ZxzKNbUJpnX0q+UrYpQYH
	 RPd6//Duyhl6Wj8qAma4TTDTvZG08uW2eV07yDLZuAWan2qD0pUo3mLs1dsMPDVjNEWDJ
	 xcgfVTVc8o2+moIIh+zPJGlSEjIQMZm/vt3EyZxYu5D8T3V8qnUbWjsfpzLWyW7jg9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054250;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=bgTsfx+251B8qtMKAEeLaL3PLyI39QNolphuv9XOChA=;
	b=ek4/SQSbYe3WCnsF1kfE4nBiiw5Or4Vhqyezwc8geo4h3G+tw/KavOPnHHe67fUw4+Y4
	 85OR/Kmz127h+xb3KMRZC9iiX1QHIAjAGQcXQFfN3sklFcsKYq0V/gtLyEbxpdPsQDyGV
	 k40kLL4LQA3UcNMHYDKR12NtJG3JPyn4J+kfwpG+FdwyTLRmaCm72XvNoqOmvWkhzEH/p
	 uTV5ZZkSGRo0y8w50cs2JXp8HCVXbhSm7e6G+4CNsFqUwJFTZPwwzoqEj9AhrfqveBDlx
	 /V+3Onaholh1h9I5iY2UUokSc6/2/XOVK7v4mKX58iR0rHUaPqdiiyNBOxgbOkgE6WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hL3adObN;
	arc=none smtp.remote-ip=209.85.128.70
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com [209.85.128.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C7A7606A31C
	for <kvmarm@lists.linux.dev>; Mon, 30 Nov 2026 15:57:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C7A7606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hL3adObN
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bb9379a835so58690995e9.3
        for <kvmarm@lists.linux.dev>; Mon, 30 Nov 2026 07:57:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796054249; x=1796659049; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bgTsfx+251B8qtMKAEeLaL3PLyI39QNolphuv9XOChA=;
        b=hL3adObNjVUwDHBcmzjLliS9BcDb8JsI6ITy58yyTw6wXfPc5r7x7ndmdds82VDclY
         94WYjS5bJ6Em9dEOvmRTog8kUaqn/X/xyyHK34BjhUA8nqVYQdyxnokoD6gIA1DNAVcD
         6+YdPEgjPKHtc4RcN4xjR6XW+pTRdtsVPCt3P6cLJn6o34sWS1TSb7mJN5JAl45n6zJ4
         P7oyYMP0s8W7mg4pszjP8LxXCDmZMPh8WW81IjIkiphJGpaNVGJG/Ep7bw8L/ma69jzF
         o5iQtJ0yI5EGq9YJLEAVnjdSfTHY5wJhy32syWuEtvTfrMo+sI6/AP2EEM9hhXwCpnNb
         UiPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796054249; x=1796659049;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bgTsfx+251B8qtMKAEeLaL3PLyI39QNolphuv9XOChA=;
        b=loDJhLtQLLi1x5X9iru9huMutl1o/5WYQhiUp9BVr4C9QlR5HrDpKvNqr4FlmMQZr1
         mcofdnz8ZIYxbCELk87CcL+sx8wP3AO+LlTxZBNWAwwMhGuFLhXPnVA4mwCwoVLnixnu
         q+85+UMPsdoYbc5XsyzI/VpAWTwP3d9eAeifs4BfdM6DK4TPIcDqcLNlkSPmXblw8eaZ
         nG8RFyBoAQgHeBleyoKLrHcbP+hFx1aU80929MdaIyng6bOXq2v97Jut7pZx9k/SVaoC
         rfPzKBOmP34/2z6i2GfOpkFDS53Hzdbe0ADnHlELsoriNcR9FmTtgu5zQRbaNM+nKq/V
         vEQA==
X-Forwarded-Encrypted: i=1; AL+hErEjtWohkkJoP+w8kdZcs6IJyovZ/wApUYiWf4dHpNJcnZNraJd6HeW6J/jIAVFVuK8zPcDlghI=@lists.linux.dev
X-Gm-Message-State: APuU4Z9TJ+WoRe7k+fBa5aYZ2wFK4CN5/nCJ8ROnz9QEqdTMqV6b/tqy
	C0lVeHjf2D8r+CAg2eVd4dO/3qN9bXoJwoE8YxpbGEa8GZMw3/P2GU93hhK/3jamkF2s2EDBnv4
	HgQU/Nfxn3u0pWg07dnzlLw==
X-Received: from wmbh27.prod.google.com ([2002:a05:600c:a11b:b0:4bb:6a03:8800])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:848d:b0:4bb:6687:5386 with SMTP id 5b1f17b1804b1-4bb8880c7f1mr718471365e9.19.1796054248573;
 Mon, 30 Nov 2026 07:57:28 -0800 (PST)
Date: Mon, 30 Nov 2026 15:56:46 +0000
In-Reply-To: <20261130155710.2371874-1-vdonnefort@google.com>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261130155710.2371874-1-vdonnefort@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130155710.2371874-3-vdonnefort@google.com>
Subject: [PATCH v5 02/25] KVM: arm64: Propagate host stage-2 annotated entries
 on block split
From: Vincent Donnefort <vdonnefort@google.com>
To: maz@kernel.org, oupton@kernel.org, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org
Cc: joey.gouly@arm.com, seiden@linux.ibm.com, suzuki.poulose@arm.com, 
	yuzenghui@huawei.com, catalin.marinas@arm.com, will@kernel.org, 
	kernel-team@android.com, fuad.tabba@linux.dev, qperret@google.com, 
	weilin.chang@arm.com, Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"

Propagate ownership refcounts for invalid stage-2 entries mapped on
block split. This intends to allow splitting host stage-2 blocks while
keeping existing page ownership and metadata annotations.

Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 arch/arm64/kvm/hyp/pgtable.c | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/arch/arm64/kvm/hyp/pgtable.c b/arch/arm64/kvm/hyp/pgtable.c
index 8fbcc5df9b63..fd4cc4c192e1 100644
--- a/arch/arm64/kvm/hyp/pgtable.c
+++ b/arch/arm64/kvm/hyp/pgtable.c
@@ -1035,14 +1035,15 @@ static int stage2_map_walk_table_pre(const struct kvm_pgtable_visit_ctx *ctx,
 static void stage2_map_prefault_idmap(const struct kvm_pgtable_visit_ctx *ctx, kvm_pte_t *ptep)
 {
 	kvm_pte_t block_pte = ctx->old;
-	bool counted;
+	bool counted, valid;
 	u64 pa;
 	int i;
 
-	if (!kvm_pte_valid(block_pte))
-		return;
-
 	counted = stage2_pte_is_counted(block_pte);
+	valid = kvm_pte_valid(block_pte);
+
+	if (!valid && !counted)
+		return;
 
 	/*
 	 * Shared walks not supported: cannot rollback refcounts on break
@@ -1053,7 +1054,9 @@ static void stage2_map_prefault_idmap(const struct kvm_pgtable_visit_ctx *ctx, k
 
 	pa = ALIGN_DOWN(ctx->addr, kvm_granule_size(ctx->level));
 	for (i = 0; i < PTRS_PER_PTE; ++i, ++ptep, pa += kvm_granule_size(ctx->level + 1)) {
-		kvm_pte_t pte = kvm_init_valid_leaf_pte(pa, block_pte, ctx->level + 1);
+		kvm_pte_t pte = valid ?
+			kvm_init_valid_leaf_pte(pa, block_pte, ctx->level + 1) :
+			block_pte;
 
 		/*
 		 * Skip ptes in the range being modified by the caller if we're
-- 
2.56.1.839.g22a8290db9-goog

