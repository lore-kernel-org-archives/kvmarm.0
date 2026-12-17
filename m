Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797521147;
	b=T4dptfWxyIMMaxfV/MH69x9Lp9WPOYc4g8MBvfqNXnX3K2trsby599m8GK/pe9QM48Bl
	 SQN/1KoChj2Yb+YDAfrm5HyaLMRPQ0G13zwUFG4C8SiWASqhuBs6lWAoleEVjfx14mPpe
	 171xauf4Jh2xsslvP1wYWCVK4iqPBMxufJ4CqLAODVCEhkl0YdEHT+enpLVnXIUnPNM4K
	 +jSCyhZLeDMHC9K7cQDQkvE3FeXKVW+TsGvPJy+6B6I+GJyRhr5aL/m2S0MVq+Dz2ddC0
	 lUG6Are9zGjpDvCHecwVZ9rHo9N7SUCDnjAc1MCrpBS8urnbqP1Ugu7gNNFJL9IRUtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521147;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=We0jP07AEOSdkPasPQ9nRE+fOcAY2iE9RtjL+BthiM8=;
	b=BGaYuG/ojF58EFO2Wvg4LgSnLZ/OIxLeWKwfe5d/t+swBm1TUns7mhyo7vtm6l+oMuL8
	 CmHd57/PUF+jtrLnhxWdgrwhM5bm4UCybznu4XqC/MglN/kInMtQlVJIKLmIdrJzGp8SG
	 1xsnAOEyn4QyA5bdO6VoYrvCVtfG6DLllQrhm1TyC2evj4BbyB63turiB94pKd1lRwh5Y
	 aVFuiScNhz2IILRGbrTEgEtFhWupZMVjIB0+ikZnvdLFT0YdyEODwPTw8ruGhXMzSllwG
	 Mqbml2JqKFqBzW6ANTcQPloCsPU+QHPQPM19vlTO/FJ84F67jBuNMzXKGl/KoKl4/3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=OjnHHb6X;
	arc=none smtp.remote-ip=91.218.175.41
Received: from mta0.migadu.com (out-41.mta0.migadu.com [91.218.175.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E247606A32F
	for <kvmarm@lists.linux.dev>; Thu, 17 Dec 2026 15:25:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E247606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=OjnHHb6X
X-Envelope-To: kvmarm@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=dlMVfToAjmEiYu+K+pjqvzd2wam0xlwrfuV6rI0Uo8I=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797521145; v=1; x=1798125945;
 b=OjnHHb6XbwmkLwlxmIDm2fOfFcqnpiwQqaeRwU+Kj25g3wLtk56NXX9i+B7mEzO0y2LlfMb4
 xCprk4sMFtL8AVKxctczitQEn+4r6nwmhQ2Yhfrt8RGYnsSAyfvW9akV3qVlg9297s43aqUWAq5
 UlgCbtH6Tnfxg/aSpDdXMKAI=
X-Envelope-To: kvmarm@lists.linux.dev
Received: by mta10.migadu.com with ESMTPS id 33a96383a37f72e2;
	Thu, 17 Dec 2026 15:25:28 +0000
X-Mizu-Trace-ID: 33a96383a37f72e2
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
Subject: [PATCH v4] KVM: arm64: Size the stage-2 memcaches from the IPA limit
Date: Thu, 17 Dec 2026 07:25:21 -0800
Message-ID: <20261217152521.806062-1-usama.arif@linux.dev>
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

Size the memcaches for one map on the deepest stage-2 the host
supports, the one for kvm_ipa_limit, so that a refill covers a map on
any of a VM's stage-2s. A memcache's capacity can't change once it has
been used, and with NV the vCPU's memcache also feeds the shadow
stage-2s, which are sized from kvm_ipa_limit.
kvm_phys_addr_ioremap()'s temporary memcache uses the same capacity.
The pKVM hypervisor memcache and the eager split cache are unchanged.

kvm_get_vtcr() uses at least 2 levels, and the capacity has to assume
the same, or it would be 0 with 64 KiB pages and a 32-bit IPA limit.
Move that minimum into stage2_pgtable_levels(), which only
kvm_get_vtcr() used.

With a 48-bit IPA limit, the capacity is 3 pages with 4 KiB pages and
2 with 16 KiB and 64 KiB pages, so the memcaches on the host above hold
at most 51 MiB instead of 986 MiB, saving at least 935 MiB. Stage-2
faults took as long as with 40 on 4 KiB, 16 KiB and 64 KiB kernels, and
so did block splits under dirty logging with 4 KiB pages. With 16 KiB
and 64 KiB pages, splits were up to about 0.1 ms per VM faster with 40,
which allocates their tables in advance and in bigger batches.

Suggested-by: Marc Zyngier <maz@kernel.org>
Suggested-by: Leonardo Bras <leo.bras@arm.com>
Signed-off-by: Usama Arif <usama.arif@linux.dev>
---
This depends on Lorenzo's "KVM: arm64: Unconditionally top up the mmu
memcache on user fault" [1]. Without it, a permission fault that has to
install a new mapping can find the memcache empty, as it already can
with 40, and a smaller capacity makes that easier to hit.

v3 -> v4: https://lore.kernel.org/all/20261207144504.1408220-1-usama.arif@linux.dev/
- Retitle, as the patch doesn't use kvm_mmu_cache_min_pages() (Lorenzo).
- Move kvm_get_vtcr()'s minimum of 2 levels, and its comment, into
  stage2_pgtable_levels() (Lorenzo).
- State the dependency on [1] (Lorenzo).

v2 -> v3: https://lore.kernel.org/all/20261130143039.867874-1-usama.arif@linux.dev/
- One capacity per host from kvm_ipa_limit, computed at top-up, instead
  of one per VM in struct kvm_arch (Leo).
- Cover one map instead of two. 2x and 4x were no faster than 1x [2].

[1] https://lore.kernel.org/all/20261203-fix-nv-cache-topup-v2-1-afc8fc1f87a2@kernel.org/
[2] https://lore.kernel.org/all/25bc8bdf-53b4-40ad-ad56-db71aedd0d23@linux.dev/
---
 arch/arm64/include/asm/stage2_pgtable.h |  6 +++++-
 arch/arm64/kvm/hyp/pgtable.c            |  6 ------
 arch/arm64/kvm/mmu.c                    | 17 ++++++++++++++---
 3 files changed, 19 insertions(+), 10 deletions(-)

diff --git a/arch/arm64/include/asm/stage2_pgtable.h b/arch/arm64/include/asm/stage2_pgtable.h
index cf57da90b5d152..40544920170250 100644
--- a/arch/arm64/include/asm/stage2_pgtable.h
+++ b/arch/arm64/include/asm/stage2_pgtable.h
@@ -8,6 +8,7 @@
 #ifndef __ARM64_S2_PGTABLE_H_
 #define __ARM64_S2_PGTABLE_H_
 
+#include <linux/minmax.h>
 #include <linux/pgtable.h>
 
 /*
@@ -19,8 +20,11 @@
  * IPA_SHIFT at stage2 expected by the hardware can be calculated using
  * the same logic used for the (non-collapsible) stage1 page tables but for
  * (IPA_SHIFT - 4).
+ *
+ * Use a minimum 2 level page table to prevent splitting host PMD huge pages
+ * at stage2.
  */
-#define stage2_pgtable_levels(ipa)	ARM64_HW_PGTABLE_LEVELS((ipa) - 4)
+#define stage2_pgtable_levels(ipa)	max(ARM64_HW_PGTABLE_LEVELS((ipa) - 4), 2)
 #define kvm_stage2_levels(mmu)		VTCR_EL2_LVLS((mmu)->vtcr)
 
 /*
diff --git a/arch/arm64/kvm/hyp/pgtable.c b/arch/arm64/kvm/hyp/pgtable.c
index 45bb3247312c42..9fe6c0a3b09d28 100644
--- a/arch/arm64/kvm/hyp/pgtable.c
+++ b/arch/arm64/kvm/hyp/pgtable.c
@@ -621,13 +621,7 @@ u64 kvm_get_vtcr(u64 mmfr0, u64 mmfr1, u32 phys_shift)
 
 	vtcr |= FIELD_PREP(VTCR_EL2_PS, kvm_get_parange(mmfr0));
 	vtcr |= FIELD_PREP(VTCR_EL2_T0SZ, (UL(64) - phys_shift));
-	/*
-	 * Use a minimum 2 level page table to prevent splitting
-	 * host PMD huge pages at stage2.
-	 */
 	lvls = stage2_pgtable_levels(phys_shift);
-	if (lvls < 2)
-		lvls = 2;
 
 	/*
 	 * When LPA2 is enabled, the HW supports an extra level of translation
diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
index d95465b86fa626..0d5dedd5390b6d 100644
--- a/arch/arm64/kvm/mmu.c
+++ b/arch/arm64/kvm/mmu.c
@@ -994,6 +994,16 @@ static int kvm_init_ipa_range(struct kvm_s2_mmu *mmu, unsigned long type)
 	return 0;
 }
 
+/*
+ * A memcache's capacity can't change once used, and a vCPU's memcache also
+ * feeds the shadow stage-2s, so cover a map on the deepest stage-2 the host
+ * supports: the one for kvm_ipa_limit.
+ */
+static int kvm_mmu_cache_capacity(void)
+{
+	return stage2_pgtable_levels(get_kvm_ipa_limit()) - 1;
+}
+
 /*
  * Assume that @pgt is valid and unlinked from the KVM MMU to free the
  * page-table without taking the kvm_mmu_lock and without performing any
@@ -1317,8 +1327,8 @@ int kvm_phys_addr_ioremap(struct kvm *kvm, phys_addr_t guest_ipa,
 	guest_ipa &= PAGE_MASK;
 
 	for (addr = guest_ipa; addr < guest_ipa + size; addr += PAGE_SIZE) {
-		ret = kvm_mmu_topup_memory_cache(&cache,
-						 kvm_mmu_cache_min_pages(mmu));
+		ret = __kvm_mmu_topup_memory_cache(&cache, kvm_mmu_cache_capacity(),
+						   kvm_mmu_cache_min_pages(mmu));
 		if (ret)
 			break;
 
@@ -1671,7 +1681,8 @@ static int topup_mmu_memcache(struct kvm_s2_mmu *mmu, void *memcache)
 	int min_pages = kvm_mmu_cache_min_pages(mmu);
 
 	if (!is_protected_kvm_enabled())
-		return kvm_mmu_topup_memory_cache(memcache, min_pages);
+		return __kvm_mmu_topup_memory_cache(memcache, kvm_mmu_cache_capacity(),
+						    min_pages);
 
 	return topup_hyp_memcache(memcache, min_pages);
 }
-- 
2.53.1-Meta

