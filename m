Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796298766;
	b=rh3wymlxFoDAElSP3VHgVpKe7q4GdB3Z1QUPctFWYAIqdPfGxMClO1ibEUmvSecyVWX+
	 F5TXCJP5ZRkex4u6teDRP+p53ogCsHW/9RPAFeVmuq/2Mgoerzg+LQXENB1h59jOjuh9b
	 CAfeCPIMK107btFynb5vo1jB1O0Qgv4oPKXaA7cc/Qnf/JbFr7uzsMHSYGHC8R7K3Ewoa
	 mfGGObdBdkcF8K2F2fs3Y2eKwmGSLH4HGanstmhhm5JF/TJAXCNBRagLQ9p+S/IcnZjx5
	 v+pxcIrBSm9Oob+0Tf4BxvcNoOrj8OCTYkHKmx/U1U1vRvbWg0mwC+tzb4tyd4QeXoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796298766;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=I6De5WK+CE7hhEvFPcPsEMRRRoJZs0txbvXypy7LBOQ=;
	b=V4wMec667Ljcxh+AQDGLyExXRohNgtwFtY028E+/ksXjhGcM4/wwICO8K1wiLWsYAkS3
	 ucnNHAAIN8xIqw2WbYJl6piFJmNLCDfGaCBU9xinN4AZiHLi9b3Wddz2hBMx/kIC7Z8eG
	 4XxszgsexrjM2ntxF4C+o3zNkpPvq5iO9sLo5oTa9yBVaAD4xAuoZU/ot9Sq923hBOk4Y
	 uXE38SlH0TbCopD3+kF8DBEvSWw7y4iSnQZOl+WdJhvXycP5odqEcjTS2LWr2VYjNAr14
	 ja8TkUp+xVYMW0+shJmPtWvB6iMvQkxqysuMhnw5WWteUIV05hUbl4Od0S4tDIkibbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="c4xgrv/n";
	arc=none smtp.remote-ip=209.85.128.72
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com [209.85.128.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DA3F606A322
	for <kvmarm@lists.linux.dev>; Thu,  3 Dec 2026 11:52:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DA3F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=c4xgrv/n
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bb9379a835so80074025e9.3
        for <kvmarm@lists.linux.dev>; Thu, 03 Dec 2026 03:52:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796298764; x=1796903564; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I6De5WK+CE7hhEvFPcPsEMRRRoJZs0txbvXypy7LBOQ=;
        b=c4xgrv/niP99A/zO0Ogur8ZQ1lV2ZC/BcPGaY2zW4CBE3qZa7pssHdBxKE9MacpTle
         JaLHqypB25DV8xp2viCe6+2U2r9WjndpmNwJKdjlY8+t+vKmR0s18Ax/YbeFEU4FqcTe
         7X/qca+n0h9S4DkCOKxKI+AK9eXaVl+9gzHsdkdeDkCP0KASdMF343dNUZQ02zpgNGIz
         Rtr8aolpoBrDZthZOZYG2BFQhM8k5SU4bvHK/kio/OqCYVfcNubX98MNFx1DaL4aJrxx
         DcrQzm6fSHKngKfJY6biFvTYgLErOS6wXQWRWAg7Sil2TZv28ccD3rdlof2VsDlWYI1k
         cbmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796298764; x=1796903564;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I6De5WK+CE7hhEvFPcPsEMRRRoJZs0txbvXypy7LBOQ=;
        b=mflarLJSZJ3DzaDT01I3kCSNvEydAfz9J7AytfiwnDOMfrMmYh2cLaNnZsyPWF2TUw
         nL9oZUocETyp/+8Q2H952+3bEURrm9rC2YyNotWCFOZiiS4nv7HhyPXg9g7LflMPHxWs
         21oElxJAwH2CBLtyh3zILsMsr12CCpqeLf9/khLJAmnuri7DuvtGLTaDdG0ynBxOeGi7
         wkMBqH6sSwGu/0z6OG/GUqKjBYBB1jmRjXRl53ZIJMm+gNYVdQhCDp2STjvDWgEcca14
         IR4mPkqSL6XwU1e6coYAbkFREP0i+Ej41hpKGEdKQ1sRbY3/5QnHxqAj2jyTYAH5cSp2
         SqoA==
X-Forwarded-Encrypted: i=1; AL+hErF8QwH9ZEGQbFDOHGyRQmpvtkKs1Q2PGJxEKU9ya/dpGocPpBBtm+LzSL1faVGXgcu2syySEZ0=@lists.linux.dev
X-Gm-Message-State: APuU4Z+RuFOlnvhI7Vq088Y70LVgKwjPaz9TMD8FyDBFkSjvLq7mdjNu
	BrO1OPsDz6garTMTFRej+IRjVXaUdVWTUTjJZ0xOQOVhC97IwRp7ThaeFpIhHR2Kis7x0IdQ9bS
	Zaa7f0JEGysJ5IzpgVFJ+cg==
X-Received: from wrsw10.prod.google.com ([2002:a5d:4b4a:0:b0:4a7:4422:f19c])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:3b03:b0:4bb:db77:2a58 with SMTP id 5b1f17b1804b1-4bbdb77304fmr72080955e9.29.1796298764312;
 Thu, 03 Dec 2026 03:52:44 -0800 (PST)
Date: Thu,  3 Dec 2026 11:51:48 +0000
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
Message-ID: <20261203115209.1690207-4-vdonnefort@google.com>
Subject: [PATCH v6 03/24] KVM: arm64: Allow block-level stage-2 annotation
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
index a50bcfe72c8e..5583bae812c1 100644
--- a/arch/arm64/kvm/hyp/pgtable.c
+++ b/arch/arm64/kvm/hyp/pgtable.c
@@ -968,9 +968,6 @@ static bool stage2_leaf_mapping_allowed(const struct kvm_pgtable_visit_ctx *ctx,
 	if (data->force_pte && ctx->level < KVM_PGTABLE_LAST_LEVEL)
 		return false;
 
-	if (data->annotation)
-		return true;
-
 	return kvm_block_mapping_supported(ctx, phys);
 }
 
@@ -1158,8 +1155,9 @@ int kvm_pgtable_stage2_annotate(struct kvm_pgtable *pgt, u64 addr, u64 size,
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
2.56.1.911.g883d8bcb20-goog

