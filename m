Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796054262;
	b=jfVVYr+wH6ELJJ9bO7MlFEbt0QPKEYKyCroOuJylVj8mCK6XVvLmJHtj2YYoUAsXhTeV
	 8jJX8SU7deed3S+VEDzpyuarLDSPzp7cb8yqs2T+nqJT+KctwfektjZtxe4zzX3bvAjyF
	 9NhYlwmkbweXHM9Ho2ivS9J/HYedvP8kOkHKd6pZ/LXltP0C8Nx57I71uo1yl8+zQ8zAf
	 eRkFcjt1SWppcXViFIMAUA7uUUL2eJsRt7UF/Clnn08kBEK8dkQB80cJ1qPBhW4pb4mZf
	 yWuYYpj3ECR7m/htMrTiDktefQlSm4uLclwMYloNoD24XwOD67j2tYOEEwle6OrmBbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054262;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=NZXHktSiU13CFX2zr2tTX819KepmV1s0VYKm93Ltb/0=;
	b=Pd92jHI/a/xx69N5Hv5/AFD3ibXc41ZbGgYjH78ZX+/cOdzHV+u74RkK9vNMonloChdC
	 Zi/ZHIyB0NCX/Qz7JQiHSLAeh/2WMtl+zQOA1ZZ5D/s9K/DGGkLcjkT8e5YpDfP/sGfjL
	 fK5IO9I5EeU3Is2E3ZUJ06EyOL85GZoOFvX2nGsciuS0q3jRIxOwyDFZI4GTBXFHh1+zQ
	 o7DNMVwalVd0ZSft2PKCWmRTtWOMv809LZfFX/UEvFFtMGZwkCu/uEQ6fYDqYNSiQfCZ1
	 Ps3CF/Z8luMEPOUlyLyiwi9cXi/Rwq0XPLg9JZ/z3604lHF1k4PVMx35W9Scajxv5uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WUUufPvU;
	arc=none smtp.remote-ip=209.85.128.70
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com [209.85.128.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90DC2606A31C
	for <kvmarm@lists.linux.dev>; Mon, 30 Nov 2026 15:57:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90DC2606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WUUufPvU
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bb6bac1e84so68900215e9.0
        for <kvmarm@lists.linux.dev>; Mon, 30 Nov 2026 07:57:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796054261; x=1796659061; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NZXHktSiU13CFX2zr2tTX819KepmV1s0VYKm93Ltb/0=;
        b=WUUufPvUfkuF3kmjw9vKtKmUhhDKw58TmQrWf1seYf5mMadCX1zkZSnNozH7V55q8G
         qEuTgjC0xV3PwzOxn5zb4UhbqVlbwr4Tl5LjinTHn4hfTd/X0vqINREUDbKLDJcK8apN
         IYggnUHjuAL9vFatJ9fgUDmxcWI97tAzG9LAdvSLapgT/B5zi0hFnASmACzy1A57lPdr
         WJXLk4HWDf38NoRtMnChWCqHA8vbiblOC12VRwAkbMKCAp5bpVbNB1R/+58awAXUmtAJ
         OcGyC8nhaGSai3zfwp1h49qzKEnSADIgkAVMPLVKbd9jak6XgJhr6FEuFv5+XrAtclcN
         ZZmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796054261; x=1796659061;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NZXHktSiU13CFX2zr2tTX819KepmV1s0VYKm93Ltb/0=;
        b=sSwFaYT2ZLvBcxHgw6XrLXWJE58uCJ76nidekzkPu5HTlPpUWj2RdVmF8VooWhGqTT
         H8q90LF/UNp1yyLWde6ZJ+OKw6K9Ks8yxBIKjYLJIrP+jQWUigyjQ2IvX67csFRmejZZ
         XKDTPVFsRoWLabBh/wXaTf49RIO2BcmXiu74RSEC6RfUskWBvaR6oozHpbDNqILbWRIq
         4dkyX1VXd81x8QWwlq93fUmEp0AqYYEjsHPX2O4gB8Lhsw/tVISUgxLgSaWk0d2aoOBP
         Ls23/XRlhkOTr4J9OMxrUOfi6S+Iv4DNfGfL1A9/ACFI61ixRAo5d8mSc5cVS+86Kw2u
         bTzQ==
X-Forwarded-Encrypted: i=1; AL+hErEPEhVozxfNMZtjFbAEGzoegCBLX+tNHA+futlInGQVuWZ9wBUo8Em47ytR0CtFVVGpFOIaLsg=@lists.linux.dev
X-Gm-Message-State: APuU4Z/vvlks4bVWZcwMljlK36zcM4fL40buzsqdwqe3xWPGa49HCewg
	SnjWAPBpK+ZLznykLvYKTdYh40ovZD7kYocz50C1FPWOegOxbh6SBM9v2qsib1GCcWU1drXnQnV
	pNM8n3jo1XEafQzoqsvxlqA==
X-Received: from wmro9.prod.google.com ([2002:a05:600c:3789:b0:4a1:ae53:2fe9])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:1d86:b0:4a1:fa27:df7c with SMTP id 5b1f17b1804b1-4bb88922972mr713526115e9.34.1796054260721;
 Mon, 30 Nov 2026 07:57:40 -0800 (PST)
Date: Mon, 30 Nov 2026 15:56:57 +0000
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
Message-ID: <20261130155710.2371874-14-vdonnefort@google.com>
Subject: [PATCH v5 13/25] KVM: arm64: Handle huge mappings in __pkvm_host_force_reclaim_page_guest()
From: Vincent Donnefort <vdonnefort@google.com>
To: maz@kernel.org, oupton@kernel.org, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org
Cc: joey.gouly@arm.com, seiden@linux.ibm.com, suzuki.poulose@arm.com, 
	yuzenghui@huawei.com, catalin.marinas@arm.com, will@kernel.org, 
	kernel-team@android.com, fuad.tabba@linux.dev, qperret@google.com, 
	weilin.chang@arm.com, Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"

In preparation for supporting stage-2 huge mappings for protected VMs,
allow __pkvm_host_force_reclaim_page_guest() to work with PMD_SIZE
mappings.  As this HVC is called from a non-preemptible context, it is
not possible to rely on the host pkvm_mappings tree to get the mapping
size. Instead, use the actual host stage-2 mapping size and compare it
with the guest stage-2.

Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 arch/arm64/kvm/hyp/nvhe/mem_protect.c | 33 +++++++++++++++++----------
 1 file changed, 21 insertions(+), 12 deletions(-)

diff --git a/arch/arm64/kvm/hyp/nvhe/mem_protect.c b/arch/arm64/kvm/hyp/nvhe/mem_protect.c
index d9b67b4ca581..da5aa3bbca72 100644
--- a/arch/arm64/kvm/hyp/nvhe/mem_protect.c
+++ b/arch/arm64/kvm/hyp/nvhe/mem_protect.c
@@ -1340,7 +1340,7 @@ static void hyp_poison_range(phys_addr_t phys, u64 size)
 	__apply_guest_page(__hyp_va(phys), size, __hyp_poison_page);
 }
 
-static int host_stage2_get_guest_info(phys_addr_t phys, struct pkvm_hyp_vm **vm,
+static int host_stage2_get_guest_info(phys_addr_t phys, u64 *size, struct pkvm_hyp_vm **vm,
 				      u64 *gfn)
 {
 	enum pkvm_page_state state;
@@ -1368,34 +1368,43 @@ static int host_stage2_get_guest_info(phys_addr_t phys, struct pkvm_hyp_vm **vm,
 	if (ret)
 		return ret;
 
-	if (WARN_ON(level != KVM_PGTABLE_LAST_LEVEL))
-		return -EINVAL;
+	/* We only support either PAGE_SIZE or PMD_SIZE */
+	if (level < KVM_PGTABLE_LAST_LEVEL - 1)
+		return -E2BIG;
 
-	return host_stage2_decode_gfn_meta(pte, vm, gfn);
+	ret = host_stage2_decode_gfn_meta(pte, vm, gfn);
+	if (ret)
+		return ret;
+
+	*size = kvm_granule_size(level);
+
+	return 0;
 }
 
 int __pkvm_host_force_reclaim_page_guest(phys_addr_t phys)
 {
+	u64 gfn, ipa, pa, size;
 	struct pkvm_hyp_vm *vm;
-	u64 gfn, ipa, pa;
 	kvm_pte_t pte;
 	int ret;
 
-	phys &= PAGE_MASK;
-
 	hyp_spin_lock(&vm_table_lock);
 	host_lock_component();
 
-	ret = host_stage2_get_guest_info(phys, &vm, &gfn);
+	ret = host_stage2_get_guest_info(phys, &size, &vm, &gfn);
 	if (ret)
 		goto unlock_host;
 
 	ipa = hyp_pfn_to_phys(gfn);
+
 	guest_lock_component(vm);
-	ret = get_valid_guest_pte(vm, ipa, PAGE_SIZE, &pte, &pa);
+	ret = get_valid_guest_pte(vm, ipa, size, &pte, &pa);
 	if (ret)
 		goto unlock_guest;
 
+	phys = ALIGN_DOWN(phys, size);
+	pa = ALIGN_DOWN(pa, size);
+
 	WARN_ON(pa != phys);
 	if (guest_get_page_state(pte, ipa) != PKVM_PAGE_OWNED) {
 		ret = -EPERM;
@@ -1403,14 +1412,14 @@ int __pkvm_host_force_reclaim_page_guest(phys_addr_t phys)
 	}
 
 	/* We really shouldn't be allocating, so don't pass a memcache */
-	ret = kvm_pgtable_stage2_annotate(&vm->pgt, ipa, PAGE_SIZE, NULL,
+	ret = kvm_pgtable_stage2_annotate(&vm->pgt, ipa, size, NULL,
 					  KVM_GUEST_INVALID_PTE_TYPE_POISONED,
 					  0);
 	if (ret)
 		goto unlock_guest;
 
-	hyp_poison_range(phys, PAGE_SIZE);
-	WARN_ON(host_stage2_set_owner_locked(phys, PAGE_SIZE, PKVM_ID_HOST));
+	hyp_poison_range(phys, size);
+	WARN_ON(host_stage2_set_owner_locked(phys, size, PKVM_ID_HOST));
 unlock_guest:
 	guest_unlock_component(vm);
 unlock_host:
-- 
2.56.1.839.g22a8290db9-goog

