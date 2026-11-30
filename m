Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796054251;
	b=xvK1eQJj8k5rIHCrdWKxhTT4Wj0dZm+qsHtUZjGrbbINwWp4DapM3LLKrngtilJfDvkG
	 9HToNVkIatRe/1qws4DJhVEFBFlN1eXqnkcllXLsudPj1RQgLXnWLI5Lis0laJ53DieKr
	 z3rk8fqF32LMCu6BgwC7gT5GSHR1X6vkDvOzjv/MfECSmVqlpFAXFxosmJWTW71US8tWv
	 JvwI6ZuGRRVn+hlEFVso8iLpoSoH8oRpk5s57/twWLIy0a6MXsy2XZuoPfD+WXmBqf0c8
	 n/Vx5odXtoHrP4RgH6o0O9moyaV2P9YiPLI11PLFMGG+WcujsBveGE0noRW5z84vXVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054251;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=G3skSFKCBBmXEmf8wC64Cc2Os/pARIOS/75aT5vVw38=;
	b=I5pRqLu4VgTN/v7yRa3u1P8usye2PiRNLZuWI5JT5j78i3JeXVMXnluNNJJNunpMjNGy
	 ++Qy9xZ1WUsg4wdXLi6JAth7URV1QXbIvmz80QlDmnEH8bIQVLpg8HYU6dZ/Vcz+Vduii
	 dMA/5ltonrfUBnY9sSuiWnNxz2jUKuZCQP+SHfNvo3/Md2ijbPGUHDWeYFITiyJQ+i6bh
	 Pp4+EPUBopvj2vBQ43EG6wamv+b0D9GXeJm9EkXqLSV6B0jTBqTPDqrFNGH5uluvivZ2X
	 IkL4YyadHI3jorTmNZ+sabbmPu+xbOX3d6q151i55rgLmeO0bc86LXf8RnqtXEXqllw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bcVry5W3;
	arc=none smtp.remote-ip=209.85.218.70
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com [209.85.218.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44FAF606A329
	for <kvmarm@lists.linux.dev>; Mon, 30 Nov 2026 15:57:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44FAF606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bcVry5W3
Received: by mail-ej1-f70.google.com with SMTP id a640c23a62f3a-c50b0de2139so727303766b.3
        for <kvmarm@lists.linux.dev>; Mon, 30 Nov 2026 07:57:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796054250; x=1796659050; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G3skSFKCBBmXEmf8wC64Cc2Os/pARIOS/75aT5vVw38=;
        b=bcVry5W39KcDb5YFnz0y+DICfUqaKJbODHyo6P4JZlkK4rP2k6T5IkHN2MeoErmm5+
         rpnIQtsVdH/EkJMAgZmxulv28SDCBlIEKmhtisngDfquHbDy7pAs1T8NlHmonwK7qpNN
         vqsgJQO/SnQkd31Bdfqr8GHIL3kX2hZS2LJ/rbfcWwkt0bkp45NiFsh3mEo6L92qyo5M
         kjblhseGBtIRDudA/tu0cHyuIu1KoOthgEsMBd13Ov2SXkujKF3N5KJUyBwHZj89mJyI
         nFpsVV09I1qT3fFgfQ3sSH+BWRDOZIiFVGw/LH841agZ6L4Ohiyjn2uoI8gk6rDFsjOG
         k+0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796054250; x=1796659050;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G3skSFKCBBmXEmf8wC64Cc2Os/pARIOS/75aT5vVw38=;
        b=f8xBeRkrgKtZLAr3iikg5anwiEUTE/1CHvPz7yJM4Ci8Au3z1VD0oCUC6xgAiiLNrP
         AdsJh/IVGhRgG+KwyhbxuiAVj+ZMcAfwYdFGYviptlOXbXHNqgZ7HDofX8IhinAfKWWK
         b9VQo6UfLc7084waKtH+36/7ZRwdEIxTPaibkLvtYiBTogs+n+lGwXj85j0Vhm+ju5HZ
         fUet8KVUNvknLCYgv/KINqiNdDlHNj5hzK098mwLvrvIkWDSbWlHDafPA5Dw362dULDZ
         J8qtEbQ/fzCuczy1q+EqdZl1rwqX7kU27DCgiHf2dr235ck8q/KAPR3atqucU3ThVyui
         eRAA==
X-Forwarded-Encrypted: i=1; AL+hErHRKruY0ghXtK2f9nD9YjSME6a1d/dS2npqFsBxMR3agD/RsEcxsIxn9H0VeVSDMuaD9V41Ov4=@lists.linux.dev
X-Gm-Message-State: APuU4Z/L57xSzOMnWbdiWv5TASIo3tslJzdfIhxdpAVXTdUiLJ4WseKr
	bgVs0vEsvn64UwO+W9vOC9L10C8AfRRVtojzyykopZVpgk6UOUQEcH3Hw20otkL1Z5THykELNnL
	YZAnoJaoZ3MZJM+FWC7t2WA==
X-Received: from ejbga22.prod.google.com ([2002:a17:906:b856:b0:c51:36d8:c95c])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:907:a4ca:b0:c51:8e40:2ca with SMTP id a640c23a62f3a-c518e400426mr1824125566b.27.1796054249475;
 Mon, 30 Nov 2026 07:57:29 -0800 (PST)
Date: Mon, 30 Nov 2026 15:56:47 +0000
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
Message-ID: <20261130155710.2371874-4-vdonnefort@google.com>
Subject: [PATCH v5 03/25] KVM: arm64: Allow block-level stage-2 annotation
From: Vincent Donnefort <vdonnefort@google.com>
To: maz@kernel.org, oupton@kernel.org, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org
Cc: joey.gouly@arm.com, seiden@linux.ibm.com, suzuki.poulose@arm.com, 
	yuzenghui@huawei.com, catalin.marinas@arm.com, will@kernel.org, 
	kernel-team@android.com, fuad.tabba@linux.dev, qperret@google.com, 
	weilin.chang@arm.com, Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"

On host to guest donation, pKVM annotates the host stage-2 invalid
entries with the GFN. Now that the host stage-2 preserves annotations on
block split, we can allow these annotations at block-level. This enables
safe support for guest stage-2 huge mappings.

Allowing block-level annotations also reduces stage-2 fragmentation when
unmapping a huge region, and reduces host stage-2 memory usage by
avoiding the allocation of intermediate page tables.

Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 arch/arm64/kvm/hyp/pgtable.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/kvm/hyp/pgtable.c b/arch/arm64/kvm/hyp/pgtable.c
index fd4cc4c192e1..0c82365ba54e 100644
--- a/arch/arm64/kvm/hyp/pgtable.c
+++ b/arch/arm64/kvm/hyp/pgtable.c
@@ -949,9 +949,6 @@ static bool stage2_leaf_mapping_allowed(const struct kvm_pgtable_visit_ctx *ctx,
 	if (data->force_pte && ctx->level < KVM_PGTABLE_LAST_LEVEL)
 		return false;
 
-	if (data->annotation)
-		return true;
-
 	return kvm_block_mapping_supported(ctx, phys);
 }
 
@@ -1180,8 +1177,9 @@ int kvm_pgtable_stage2_annotate(struct kvm_pgtable *pgt, u64 addr, u64 size,
 	struct stage2_map_data map_data = {
 		.mmu		= pgt->mmu,
 		.memcache	= mc,
-		.force_pte	= true,
 		.annotation	= true,
+		/* Pretend ID-mapped for kvm_block_mapping_supported() */
+		.phys		= ALIGN_DOWN(addr, PAGE_SIZE),
 		.pte_annot	= pte_annot |
 				  FIELD_PREP(KVM_INVALID_PTE_TYPE_MASK, type),
 	};
-- 
2.56.1.839.g22a8290db9-goog

