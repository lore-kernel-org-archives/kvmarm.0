Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654715;
	b=t1XXwDvrF3RWnbg8qnsZzG6bNIzKjSuLoOB/KjX0nWsjlbfOejmIyT2LXxvFitUdxgQc
	 X+NrbF7xPVFzl5GHbw7Ck5OSDmwSxUzbKYE33Puofbau5yk34W0naZuTyxNQFx9M7FT2k
	 FYijtlDnNx+FkLldgojN1vJv5u1MwHtzgPPyr8KO223mfNNbZkemDy5ncwDwl5hNscJ0M
	 99WdZmh+O57H8hVlQlTPqENsJyFTurulV1T/9Q7L9F/Jxlx9ttl/DEx8840xd4/tmxSct
	 6gszRZ+2wBALHfavYdQ7CawsWTLvFXJw/X8gl0/qsEgljIV6edxh0jn/Lqn0+TYmPVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654715;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=kWQz3o8xExQBWuy53MIsrHJnhse8n2X4FY471/faCJA=;
	b=ENSRI1bNeXBiaQWzAS0fLFOjOq8y31RExbJmYeCfdG7q5XckFZjY4wgy9R+N2tEVr20g
	 Wd9ozqk3R0xA+Z5KEsQEuLb6kvlR6FzNJjJ9mlSsd4bBmTA74k/rNtBCfgd35V4EQ6jsA
	 PLICXOCh/PW0We/bEkWOOPyZSUwnfrTpMpZkGgJRR98cVrt2OuNPnD2e+8Z6NMCgguHbN
	 DhOQU2/U3xwrDOrJNSraFjihNhSLhq7yWVFdbNETwOgfWfi4DzCTq/hkyHqnWdIkATJKQ
	 G5XX+c4d1fFD6VSJxet/1QH8fSs6YZmn/J7/kQLlpogKoNzAJuvbeKzmsr81FzUCn3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=jlQzdElO;
	arc=none smtp.remote-ip=95.215.58.22
Received: from mta1.migadu.com (out-22.mta1.migadu.com [95.215.58.22])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67126606A32F
	for <kvmarm@lists.linux.dev>; Mon,  7 Dec 2026 14:45:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67126606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=jlQzdElO
X-Envelope-To: kvmarm@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=NuG2oqtVTtUyhsYRCSqCPeMPj9RBcpJofq/3/VQ+mDY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796654711; v=1; x=1797259511;
 b=jlQzdElO9AtOlpDCBpAfOHXHtyEpiUmgmAgul80xjY9UmDji6+MRcZq4svHJgwksWQYWfijw
 JkNCJEJDR4TPnr2oCvg80jCL/HRz+/2SZw4ZJe34pIQGJ6AnOMsbEQIo7XX0ujwYMyXUg6ze2Xx
 2X9t23NqPlwMUmY/69ByBMK4=
X-Envelope-To: kvmarm@lists.linux.dev
Received: by mta12.migadu.com with ESMTPS id 784bf229a6b0cbde;
	Mon, 07 Dec 2026 14:45:08 +0000
X-Mizu-Trace-ID: 784bf229a6b0cbde
X-Migadu-Flow: FLOW_OUT
From: Usama Arif <usama.arif@linux.dev>
To: ljs@kernel.org,
	leo.bras@arm.com,
	maz@kernel.org,
	oupton@kernel.org,
	fuad.tabba@linux.dev,
	joey.gouly@arm.com,
	seiden@linux.ibm.com,
	suzuki.poulose@arm.com,
	yuzenghui@huawei.com,
	catalin.marinas@arm.com,
	will@kernel.org,
	mark.rutland@arm.com,
	kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	riel@surriel.com,
	shakeel.butt@linux.dev,
	kernel-team@meta.com,
	rkeilty@meta.com,
	atish.patra@linux.dev,
	dgreid@meta.com
Cc: Usama Arif <usama.arif@linux.dev>
Subject: [PATCH v3] KVM: arm64: Size the stage-2 memcache from kvm_mmu_cache_min_pages()
Date: Mon,  7 Dec 2026 06:45:04 -0800
Message-ID: <20261207144504.1408220-1-usama.arif@linux.dev>
X-Mailer: git-send-email 2.53.1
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

When fewer than kvm_mmu_cache_min_pages() pages are left, a stage-2
fault that may need new tables refills the vCPU's memcache to
KVM_ARCH_NR_OBJS_PER_MEMORY_CACHE, 40 on arm64, although one map
allocates at most kvm_mmu_cache_min_pages(), 3 or fewer. Only vCPU
destruction frees the memcache, so the rest stays allocated: up to
2.5 MiB per vCPU with 64 KiB pages. On a 64 KiB host running 101 VMs
with 4 vCPUs and 1 GiB each, the memcaches held 986 MiB, against 25 MiB
of stage-2 tables in use.

Size the memcaches at kvm_mmu_cache_min_pages() of the deepest stage-2
the host supports, the one for kvm_ipa_limit, so that a refill covers
one map on any of a VM's stage-2s. A memcache's capacity can't change
once it has been used, and with NV the vCPU's memcache also feeds the
shadow stage-2s, which are sized from kvm_ipa_limit.
kvm_phys_addr_ioremap()'s temporary memcache uses the same capacity.
The pKVM hypervisor memcache and the eager split cache are unchanged.

With a 48-bit IPA limit, that is 3 pages with 4 KiB pages and 2 with
16 KiB and 64 KiB pages, so the memcaches on the host above hold at
most 51 MiB instead of 986 MiB, saving at least 935 MiB. Stage-2 faults
took as long as with 40 on 4 KiB, 16 KiB and 64 KiB kernels, and so did
block splits under dirty logging with 4 KiB pages. With 16 KiB and
64 KiB pages, splits were up to about 0.1 ms per VM faster with 40,
which allocates their tables in advance and in bigger batches.

Suggested-by: Marc Zyngier <maz@kernel.org>
Suggested-by: Leonardo Bras <leo.bras@arm.com>
Signed-off-by: Usama Arif <usama.arif@linux.dev>
---
v2 -> v3: ttps://lore.kernel.org/all/20261130143039.867874-1-usama.arif@linux.dev/
- One capacity per host from kvm_ipa_limit, computed at top-up, instead
  of one per VM in struct kvm_arch (Leo).
- Cover one map instead of two. 2x and 4x were no faster than 1x [2].

[2] https://lore.kernel.org/all/25bc8bdf-53b4-40ad-ad56-db71aedd0d23@linux.dev/
---
 arch/arm64/kvm/mmu.c | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
index 042dc53267cb36..4491a4ce67b1ba 100644
--- a/arch/arm64/kvm/mmu.c
+++ b/arch/arm64/kvm/mmu.c
@@ -994,6 +994,18 @@ static int kvm_init_ipa_range(struct kvm_s2_mmu *mmu, unsigned long type)
 	return 0;
 }
 
+/*
+ * Cover the deepest stage-2 the host supports, which is the size of the shadow
+ * stage-2s that share a vCPU's memcache with the VM's stage-2. Like
+ * kvm_get_vtcr(), use at least 2 levels.
+ */
+static int kvm_mmu_cache_capacity(void)
+{
+	int levels = max_t(int, stage2_pgtable_levels(get_kvm_ipa_limit()), 2);
+
+	return levels - 1;
+}
+
 /*
  * Assume that @pgt is valid and unlinked from the KVM MMU to free the
  * page-table without taking the kvm_mmu_lock and without performing any
@@ -1317,8 +1329,8 @@ int kvm_phys_addr_ioremap(struct kvm *kvm, phys_addr_t guest_ipa,
 	guest_ipa &= PAGE_MASK;
 
 	for (addr = guest_ipa; addr < guest_ipa + size; addr += PAGE_SIZE) {
-		ret = kvm_mmu_topup_memory_cache(&cache,
-						 kvm_mmu_cache_min_pages(mmu));
+		ret = __kvm_mmu_topup_memory_cache(&cache, kvm_mmu_cache_capacity(),
+						   kvm_mmu_cache_min_pages(mmu));
 		if (ret)
 			break;
 
@@ -1672,7 +1684,8 @@ static int topup_mmu_memcache(struct kvm_s2_mmu *mmu, void *memcache)
 	int min_pages = kvm_mmu_cache_min_pages(mmu);
 
 	if (!is_protected_kvm_enabled())
-		return kvm_mmu_topup_memory_cache(memcache, min_pages);
+		return __kvm_mmu_topup_memory_cache(memcache, kvm_mmu_cache_capacity(),
+						    min_pages);
 
 	return topup_hyp_memcache(memcache, min_pages);
 }
-- 
2.53.1-Meta

