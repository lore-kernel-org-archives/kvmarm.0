Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796939144;
	b=j86uQTKZ6w/MueVPclvBqdXs35zMelfliobzYFEyKDPiz/7W3Oq0/ko7BtkMgnV35lmL
	 6M/DCYxeRy2rLADvwNVL+izV1OZ0fDfP1pBcPczEDBF8tfFPbk5N4A0XRiHN8QPu4enxf
	 ffHoxG8qCA9b3XHB8nb7EkB+ckcTzCIpC/7bf/snYqaxPsubsx638/wKxysomRPaEPUgw
	 qlFq7JSgsQl6wbGBD9fsQpG3B35l3uFdEQJ1R6t4otEjr9uK15BIW9ih/c86MQfJmGBDA
	 pzAT8hziGUhif9Wjiz6mjcKNUINzj5HPr2ecZ2QiA2VKMN4pbqgDhoSXEG7Zb4Jr2YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796939144;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:To:Cc:
	 X-Mailer;
	bh=SswdvTodPwRyIxhQj1u3BZK7M4RFKH7sIhC9dQL2yF0=;
	b=W0UcMiZj3bEo5alcIZ7Q7sFroHDZF6rsGaxxAXtq0UikP4rposg9P9hrr/ONw4hp95im
	 0EU/I9+QeK+nFZzBtKcLNf74LbzlMIgE3Gif+II5GBwhH7fszc1otEHJDYbqD5hQTBtdS
	 HgbHvX5Yg/rLtGIUH0Pb704Wq4OwbqcIXw6c6R4vLEYtwzA+qKg0G0EagAnFlW7lZH2sR
	 jm2Y8GjUaS4coVYB00ahgKkF5MeOZy6apZoMxMO/XQKW+uOdgqdYynCDGgEbml12QR7eA
	 /cOGkhxbclRZBS6I9W2U+RVa8+JwLlyJj1vcvqO9AO8V3BIXXdUdfJE04PGAmrMhkZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=bNUeTCxL;
	arc=none smtp.remote-ip=95.215.58.180
Received: from mta1.migadu.com (out-180.mta1.migadu.com [95.215.58.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76209606A335
	for <kvmarm@lists.linux.dev>; Thu, 10 Dec 2026 21:45:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76209606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=bNUeTCxL
X-Envelope-To: kvmarm@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=KAROT+RjNSNi6BaZluoAfHdszz8ODeiHYf+q5ttjN70=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796939141; v=1; x=1797543941;
 b=bNUeTCxLEHn2ct2BLLGlXsiqji4p7JXKlY3n0umu2wN+eiAlSUEYLfSaLbk/EmDQ59exZyjN
 bQ1r6th6tjDRO9TMI0mYzuAR8+hd6gKh1YNT+fgurToZGePllWr4qE0mt3zUYr3UtArkMukMkln
 0JpMMLdO0qFWqIwR7CMsaLLc=
X-Envelope-To: kvmarm@lists.linux.dev
Received: by mta10.migadu.com with ESMTPS id 813392ceb43dd5b7;
	Thu, 10 Dec 2026 21:45:38 +0000
X-Mizu-Trace-ID: 813392ceb43dd5b7
X-Migadu-Flow: FLOW_OUT
From: Atish Patra <atish.patra@linux.dev>
Date: Thu, 10 Dec 2026 13:45:29 -0800
Subject: [PATCH v2] KVM: arm64: Skip deferred TLB invalidation for empty
 unmaps
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-kvm-arm64-s2-empty-unmap-tlbi-v2-1-ff10d6b582f3@meta.com>
X-B4-Tracking: v=1; b=H4sIAHgdG2sC/4XNQQ6CMBCF4auQrh3TjkDAFfcwLEoZZKIF0tZGQ
 ri7lbh3+b/F9zbhyTF5cc024Siy53lKgadMmFFPdwLuUwuUWCqUNTyiBe1smYNHILuEFV6T1Qu
 EZ8dQVigHY6TESyGSsTga+H34tzb1yD7Mbj3uovquP1nJP3JUoKDoTEWmxqHPqbEU9NnMVrT7v
 n8AzUroVMkAAAA=
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, 
 Raghavendra Rao Ananta <rananta@google.com>, 
 Atish Patra <atish.patra@linux.dev>
Cc: linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 Atish Patra <atishp@meta.com>, stable@vger.kernel.org
X-Mailer: b4 0.13.0

From: Atish Patra <atishp@meta.com>

Since commit 7657ea920c54 ("KVM: arm64: Use TLBI range-based instructions
for unmap"), kvm_pgtable_stage2_unmap() on CPUs with FEAT_TLBIRANGE and
stage-2 FWB defers the invalidation to one range TLBI after the walk.
But it gets issued even if the walk did not find a valid PTE.
Before that commit and CPUs without the above features doesn't issue
a TLBI if PTE is not cleared.

This is costly in the usecase where guest memory was never touched and
has no stage-2 mapping. As unmapping still pays a broadcast TLBI and DSB.
For example, a VMM that discards ballooned pages hits this for every page
the guest has not used.

Only issue the range TLBI if the walk found a valid PTE.

Here are some test results On NVIDIA Grace with this patch on
top of 7.4-rc5+(kvmarm/next). The VMs are configured with a 6GB initial
inflated virtio-balloon and init_on_alloc was set to zero.

                 kvmarm/next   patched
  wall time       494/517 ms    345 ms
  VMM CPU time   1.26/1.28 s    0.76 s
  range TLBIs          98304        68

Proof of regression from 7657ea920c54:
A separate run with smaller VM compared the same tree with the range TLBI
deferral forced off. This restore the behavior of per-leafinvalidation only
before that commit. I added a new synthetic test inside the VM where unmap
invoked with MADV_DONTEED before stage2 mapping can be set.

                                   kvmarm/next   no deferral   patched
  MADV_DONTNEED, never-mapped page  1.57/1.76 us    0.40 us     0.41 us
  6 GiB balloon inflate              410/453 ms     307 ms      273 ms
  VMM CPU time for the inflate      1.03/1.05 s     0.60 s      0.59 s
  range TLBIs for the inflate          98304            0           0

Fixes: 7657ea920c54 ("KVM: arm64: Use TLBI range-based instructions for unmap")
Cc: stable@vger.kernel.org
Reviewed-by: Catalin Marinas <catalin.marinas@arm.com>
Signed-off-by: Atish Patra <atishp@meta.com>
---
Changes in v2:
- Add Cc: stable and data showing the regression from 7657ea920c54.
- Collect Reviewed-by from Catalin.
- Link to v1: https://lore.kernel.org/r/20261210-kvm-arm64-s2-empty-unmap-tlbi-v1-1-5bc8ec92fd4e@meta.com
---
 arch/arm64/kvm/hyp/pgtable.c | 22 +++++++++++++++++-----
 1 file changed, 17 insertions(+), 5 deletions(-)

diff --git a/arch/arm64/kvm/hyp/pgtable.c b/arch/arm64/kvm/hyp/pgtable.c
index 3ae165789ba85..45bb3247312c4 100644
--- a/arch/arm64/kvm/hyp/pgtable.c
+++ b/arch/arm64/kvm/hyp/pgtable.c
@@ -914,11 +914,17 @@ static bool stage2_unmap_defer_tlb_flush(struct kvm_pgtable *pgt)
 	return system_supports_tlb_range() && cpus_have_final_cap(ARM64_HAS_STAGE2_FWB);
 }
 
+struct stage2_unmap_data {
+	struct kvm_pgtable	*pgt;
+	bool			flush_required;
+};
+
 static void stage2_unmap_put_pte(const struct kvm_pgtable_visit_ctx *ctx,
 				struct kvm_s2_mmu *mmu,
 				struct kvm_pgtable_mm_ops *mm_ops)
 {
-	struct kvm_pgtable *pgt = ctx->arg;
+	struct stage2_unmap_data *data = ctx->arg;
+	struct kvm_pgtable *pgt = data->pgt;
 
 	/*
 	 * Clear the existing PTE, and perform break-before-make if it was
@@ -931,7 +937,9 @@ static void stage2_unmap_put_pte(const struct kvm_pgtable_visit_ctx *ctx,
 		if (kvm_pte_table(ctx->old, ctx->level)) {
 			kvm_call_hyp(__kvm_tlb_flush_vmid_ipa, mmu, ctx->addr,
 				     TLBI_TTL_UNKNOWN);
-		} else if (!stage2_unmap_defer_tlb_flush(pgt)) {
+		} else if (stage2_unmap_defer_tlb_flush(pgt)) {
+			data->flush_required = true;
+		} else {
 			kvm_call_hyp(__kvm_tlb_flush_vmid_ipa, mmu, ctx->addr,
 				     ctx->level);
 		}
@@ -1178,7 +1186,8 @@ int kvm_pgtable_stage2_annotate(struct kvm_pgtable *pgt, u64 addr, u64 size,
 static int stage2_unmap_walker(const struct kvm_pgtable_visit_ctx *ctx,
 			       enum kvm_pgtable_walk_flags visit)
 {
-	struct kvm_pgtable *pgt = ctx->arg;
+	struct stage2_unmap_data *data = ctx->arg;
+	struct kvm_pgtable *pgt = data->pgt;
 	struct kvm_s2_mmu *mmu = pgt->mmu;
 	struct kvm_pgtable_mm_ops *mm_ops = ctx->mm_ops;
 	kvm_pte_t *childp = NULL;
@@ -1221,14 +1230,17 @@ static int stage2_unmap_walker(const struct kvm_pgtable_visit_ctx *ctx,
 int kvm_pgtable_stage2_unmap(struct kvm_pgtable *pgt, u64 addr, u64 size)
 {
 	int ret;
+	struct stage2_unmap_data data = {
+		.pgt = pgt,
+	};
 	struct kvm_pgtable_walker walker = {
 		.cb	= stage2_unmap_walker,
-		.arg	= pgt,
+		.arg	= &data,
 		.flags	= KVM_PGTABLE_WALK_LEAF | KVM_PGTABLE_WALK_TABLE_POST,
 	};
 
 	ret = kvm_pgtable_walk(pgt, addr, size, &walker);
-	if (stage2_unmap_defer_tlb_flush(pgt))
+	if (data.flush_required)
 		/* Perform the deferred TLB invalidations */
 		kvm_tlb_flush_vmid_range(pgt->mmu, addr, size);
 

---
base-commit: 2d3be14a288207e28386fccef2d5eae2dde8e082
change-id: 20261209-kvm-arm64-s2-empty-unmap-tlbi-6820fcc00235

Best regards,
-- 
Atish Patra <atishp@meta.com>

