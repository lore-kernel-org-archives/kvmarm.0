Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892184;
	b=Cr/iXSdEmBdOas5jk+DZ5p4WliLEaOSqF62GyTMf5SQsl85LEBmnKd/VeBLRCrpqS+du
	 XaT0Oe5+CPJpTPVRFV/weudb7dpn8uUUIIel2MrOFEA01CFb4cEzvjG5JozdMwBR3dj8i
	 4fhJbHnTBE0FNyMpzQ6UL9mtBPWvhKhWazcbwH4+5yClQk5X2hgjNkrIw7SubMA6PVwn+
	 Nm+Sxd5quS2JaKcdTBBjDr4mtJHt4zTJiF4LXiq0kBqBhpTiJxpuu6TIBrLSzG44hxU/E
	 H+FklvzvAG7MAWr4tYRJ4H5RWK1aY8UaOQXLjQ9LfTbHFvVYU1G+L3dJmUMSfpS88ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892184;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:To:Cc:
	 X-Mailer;
	bh=/byawfY533mxcYLKIzwU2BH0+e5OIUEIB/91+GOs86A=;
	b=F9UvBqKwDStwwUW4SyfQaEtJS+D5I0UH1lfDmgi19WUyG6K/xPn6EaV9xYNq4AqGtLgU
	 w6GxnkAEtDjMe2k/3sdAXcbYaMb9Ds/zWSXolDD7LPKgItGPX3gV8f4FBP+frxVV3TShm
	 GFe/grY5JgBL27udx1QTtiHdQTmj1VspDGJGRldtJhpfjJcu9OP1+RuzDLXHCM0BOpv3Z
	 TercC/jGEh8tSHzVk5hDFvruiYQn0m8nmlwQtRG2aNAChPZMzYsTw+zFdkwtxkwJFn9YW
	 tq9i7kCzFs7AP7svyQMnsZOu2GDp5DQ8Pf1hJoTteVo0miVMcW3SvZCpS2yxHpu7uxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xJsYFoEM;
	arc=none smtp.remote-ip=91.218.175.152
Received: from mta0.migadu.com (out-152.mta0.migadu.com [91.218.175.152])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2299F606A31A
	for <kvmarm@lists.linux.dev>; Thu, 10 Dec 2026 08:43:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2299F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xJsYFoEM
X-Envelope-To: kvmarm@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=3nmCa7RrZvNhNYKgwjfNkW346XNGccag4pkjHYjk1yw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796892182; v=1; x=1797496982;
 b=xJsYFoEM+cSO/xOI23qVvSk9zVi6ymcsfYlcaW/fRtUh3R4A2ttQ0mgdZCMulaza5uBn+oSA
 VSTRr3Lz74+p5nyXopHRif6qzjbKykn07XweVTKz16avRzzD+l63pQ1BShw2n+clwNX0WT/rGl2
 2sIxPtSdK69fWIi1ir0jRSyc=
X-Envelope-To: kvmarm@lists.linux.dev
Received: by mta12.migadu.com with ESMTPS id d031b0cff546c7fa;
	Thu, 10 Dec 2026 08:43:01 +0000
X-Mizu-Trace-ID: d031b0cff546c7fa
X-Migadu-Flow: FLOW_OUT
From: Atish Patra <atish.patra@linux.dev>
Date: Thu, 10 Dec 2026 00:42:59 -0800
Subject: [PATCH] KVM: arm64: Skip deferred TLB invalidation for empty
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
Message-Id: <20261210-kvm-arm64-s2-empty-unmap-tlbi-v1-1-5bc8ec92fd4e@meta.com>
X-B4-Tracking: v=1; b=H4sIABJmGmsC/x3MwQ6CMAwA0F8hPdukFFnQXzEc5izQ6OayAcEQ/
 t2F47u8HbIklQz3aockq2b9hoL6UoGbbBgF9VUMTGxqphu+V482eXPFzCg+zj9cgrcR589T0XR
 Mg3NE3LRQjphk0O38H/1x/AGHowIubwAAAA==
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, 
 Raghavendra Rao Ananta <rananta@google.com>, 
 Shaoqin Huang <shahuang@redhat.com>, Atish Patra <atish.patra@linux.dev>
Cc: linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 Atish Patra <atishp@meta.com>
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

Fixes: 7657ea920c54 ("KVM: arm64: Use TLBI range-based instructions for unmap")
Signed-off-by: Atish Patra <atishp@meta.com>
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

