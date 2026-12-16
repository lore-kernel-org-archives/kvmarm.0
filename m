Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437914;
	b=T1PYZ2ZSoF1d008YWB5rVJjUvetuDemadsdpTQ/RmI7fJWyHfkjOAH+efB1DELIENil/
	 O4RndqmuClyoLXxnLPWkbZKm2QCg1+hcDzfonJ2MfvaxafsXKhKuwNGCYUj43Tpu8XCAB
	 k02m3M+LhCgZsL12dDX9q2q2zhxDCW8IBrX7nsCq7W8MxR4kZTaQ9fLBXqeyXL78c+ue6
	 iuw0w+zE7WWt8Mr19JHx1yNMCpYXtQAOdht2DKnj1WkUFLoM4Ir265+zCKhnHzbgZmVR8
	 huzRIAdRPQYD2RaWQ2s1FlThHA1NnQdfFbo3bUJfM3upDNMiL7dlS0NGk5iPBt147Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437914;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FdHpZzhvgwRKH5ajIuCHohs4v9sFnboeZWaMMWbEOjM=;
	b=MSe/CIXZZ1Vp398iGRw54a+ma242M0VQjVEnxqRK7AKBZvSeKBuR6sFR42jMSbvwMfQs
	 85aHFyo3n4R6yGGCyhC27SnhYPNlLkFphDo1oDEPsAJmW/2Qje+5/86HYOEFb1xpZFnQc
	 OcB3q2zCHY118o1eD8PO9k7dlubc4+7dKjNVL9Ant/IBNT784fRYk7HZF/iPw5XO8GUkG
	 t9ULqQdF+zkCNtM1Ao5JlvDhpZyBGXj2vMmgEp1V0SQIbITYcEqAAyvZUrLF8E4lEbnYP
	 sCioGX+TWm3Kxva8lj/bGxvb5bJFuT23dW1rznLrZFs81DkB6Kx2Q4zn9MM8lbsm4dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=kWM4OCDr;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BD14E606A321;
	Wed, 16 Dec 2026 16:18:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD14E606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=kWM4OCDr
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 77DB3143D;
	Wed, 16 Dec 2026 08:18:30 -0800 (PST)
Received: from e122027.arm.com (unknown [10.57.33.226])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id B77E43F628;
	Wed, 16 Dec 2026 08:18:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797437913; bh=hjt4H3QDaLuWBnDr1+C1X78GoD6gESeyGH6ip4w8Ctg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=kWM4OCDrEaLacSkJ+TsdEkA5LyAiuyRG7obflUE7qwyG7YJwZKxO+CFPUkOCh9Q2Z
	 GMKyeuJ7XeCBghWWd/Re8+mifdIODC1rGChp/q7177tOtMOyAGplTY7Besos80B1jo
	 mJY9DTMWos7HzN9J4+VZyqSHvn46Txrd3okXaBkE=
From: Steven Price <steven.price@arm.com>
To: kvm@vger.kernel.org,
	kvmarm@lists.linux.dev
Cc: Steven Price <steven.price@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Marc Zyngier <maz@kernel.org>,
	Will Deacon <will@kernel.org>,
	James Morse <james.morse@arm.com>,
	Oliver Upton <oliver.upton@linux.dev>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Joey Gouly <joey.gouly@arm.com>,
	Alexandru Elisei <alexandru.elisei@arm.com>,
	Christoffer Dall <christoffer.dall@arm.com>,
	Fuad Tabba <tabba@google.com>,
	linux-coco@lists.linux.dev,
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>,
	Gavin Shan <gshan@redhat.com>,
	Shanker Donthineni <sdonthineni@nvidia.com>,
	Alper Gun <alpergun@google.com>,
	"Aneesh Kumar K . V" <aneesh.kumar@kernel.org>,
	Emi Kisanuki <fj0570is@fujitsu.com>,
	Vishal Annapurve <vannapurve@google.com>,
	WeiLin.Chang@arm.com,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Kohei Enju <enju.kohei@fujitsu.com>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Subject: [PATCH v8 06/12] KVM: arm64: CCA: Add Realm RTT mapping and invalidation helpers
Date: Wed, 16 Dec 2026 16:17:40 +0000
Message-ID: <20261216161749.161009-7-steven.price@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216161749.161009-1-steven.price@arm.com>
References: <20261216161749.161009-1-steven.price@arm.com>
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

Add the RMI RTT creation and unmap helpers needed by CCA Realm stage-2
memory operations. REC exit handling and guest requested RIPAS changes
follow in the vCPU series.

Signed-off-by: Steven Price <steven.price@arm.com>
Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

---
Changes since v7:
- Pin granules if undelegation during range cleanup fails, since
  the RMM may have made partial progress.

Changes since v6:
- Retry cache top-up after private invalidation makes progress, and
  continue invalidation after an undelegation error.

Changes since v5:
- Move RTT destruction into the following patch so creation and
  invalidation helpers precede teardown. Allow private unmap to top up
  its cache after dropping mmu_lock, then retry the RTT walk.

Changes since v4:
- Drop RTT folding during unmap.
- Avoid cache topups during shared unmap; use atomic RTT splits and
  fall back to unmapping the whole block if a split fails.

Changes since v3:
- Use the VTCR-derived Realm start level for RTT operations.

Changes since v2:
- Use a local MMU cache during notifier invalidation, handle
  failed RTT splits, and validate RMI levels and cache state.

Changes since v1:
- Rework RTT creation and folding around missing or existing RTTs.
  Use a shared RMI block-size helper and handle alignment, partial
  progress and errors in range operations.
---
 arch/arm64/include/asm/kvm_rmi.h |   8 +
 arch/arm64/kvm/rmi.c             | 331 +++++++++++++++++++++++++++++++
 drivers/firmware/arm_rmm/rmi.c   |  10 -
 include/linux/arm-rmi-cmds.h     |   8 +
 4 files changed, 347 insertions(+), 10 deletions(-)

diff --git a/arch/arm64/include/asm/kvm_rmi.h b/arch/arm64/include/asm/kvm_rmi.h
index 97a3074a0bdf..4e8d60d1cd7d 100644
--- a/arch/arm64/include/asm/kvm_rmi.h
+++ b/arch/arm64/include/asm/kvm_rmi.h
@@ -79,4 +79,12 @@ u32 kvm_rmm_ipa_limit(void);
 int kvm_init_realm(struct kvm *kvm);
 void kvm_destroy_realm(struct kvm *kvm);
 
+enum kvm_gfn_range_filter;
+
+void kvm_realm_unmap_range_filter(struct kvm *kvm,
+				  unsigned long ipa,
+				  unsigned long size,
+				  bool may_block,
+				  enum kvm_gfn_range_filter attr_filter);
+
 #endif /* __ASM_KVM_RMI_H */
diff --git a/arch/arm64/kvm/rmi.c b/arch/arm64/kvm/rmi.c
index a75f4c2512c0..f9daec04ab1e 100644
--- a/arch/arm64/kvm/rmi.c
+++ b/arch/arm64/kvm/rmi.c
@@ -16,6 +16,337 @@ u32 kvm_rmm_ipa_limit(void)
 	return u64_get_bits(rmi_feat_reg(0), RMI_FEATURE_REGISTER_0_S2SZ);
 }
 
+static int find_map_level(struct realm *realm,
+			  unsigned long start,
+			  unsigned long end)
+{
+	int start_level = realm->start_level;
+	int level = KVM_PGTABLE_LAST_LEVEL;
+
+	while (level > start_level) {
+		unsigned long map_size = kvm_granule_size(level - 1);
+
+		if (!IS_ALIGNED(start, map_size) ||
+		    (start + map_size) > end)
+			break;
+
+		level--;
+	}
+
+	return level;
+}
+
+static void undelegate_range_desc(unsigned long desc)
+{
+	unsigned long size = rmi_addr_block_size_to_bytes(RMI_ADDR_RANGE_BLOCK_SIZE(desc));
+	unsigned long count = RMI_ADDR_RANGE_COUNT(desc);
+	unsigned long addr = RMI_ADDR_RANGE_ADDR(desc);
+	unsigned long state = RMI_ADDR_RANGE_STATE(desc);
+	unsigned long phys, top;
+
+	if (state == RMI_OP_MEM_UNDELEGATED)
+		return;
+
+	if (size * count == 0)
+		return;
+
+	top = addr + size * count;
+	if (WARN_ON(rmi_undelegate_range(addr, top - addr))) {
+		/* Progress is unknown, so pin the whole range. */
+		for (phys = addr; phys < top; phys += PAGE_SIZE)
+			get_page(phys_to_page(phys));
+	}
+}
+
+static phys_addr_t alloc_delegated_granule(struct kvm_mmu_memory_cache *mc)
+{
+	phys_addr_t phys;
+	void *virt;
+
+	if (mc && kvm_mmu_memory_cache_nr_free_objects(mc)) {
+		virt = kvm_mmu_memory_cache_alloc(mc);
+	} else {
+		virt = (void *)__get_free_page(GFP_ATOMIC | __GFP_ZERO |
+					       __GFP_ACCOUNT);
+	}
+
+	if (!virt)
+		return PHYS_ADDR_MAX;
+
+	phys = virt_to_phys(virt);
+	if (rmi_delegate_page(phys)) {
+		free_page((unsigned long)virt);
+		return PHYS_ADDR_MAX;
+	}
+
+	return phys;
+}
+
+static phys_addr_t alloc_rtt(struct kvm_mmu_memory_cache *mc)
+{
+	phys_addr_t phys = alloc_delegated_granule(mc);
+
+	if (phys != PHYS_ADDR_MAX)
+		kvm_account_pgtable_pages(phys_to_virt(phys), 1);
+
+	return phys;
+}
+
+static void free_rtt(phys_addr_t phys)
+{
+	kvm_account_pgtable_pages(phys_to_virt(phys), -1);
+	if (rmi_free_delegated_page(phys))
+		kvm_account_pgtable_pages(phys_to_virt(phys), 1);
+}
+
+static long realm_rtt_create(struct realm *realm, unsigned long addr,
+			     int level, phys_addr_t phys)
+{
+	addr = ALIGN_DOWN(addr, kvm_granule_size(level - 1));
+	return rmi_rtt_create(realm->rd_phys, phys, addr, level);
+}
+
+static int realm_create_rtt_levels(struct realm *realm, unsigned long ipa,
+				   int level, int max_level,
+				   struct kvm_mmu_memory_cache *mc)
+{
+	long result;
+	phys_addr_t rtt = PHYS_ADDR_MAX;
+	int ret = 0;
+
+	while (level++ < max_level) {
+		if (rtt == PHYS_ADDR_MAX)
+			rtt = alloc_rtt(mc);
+		if (rtt == PHYS_ADDR_MAX)
+			return -ENOMEM;
+
+		result = realm_rtt_create(realm, ipa, level, rtt);
+		if (result < 0) {
+			ret = result;
+			break;
+		}
+
+		if (RMI_RESULT_STATUS(result) == RMI_ERROR_RTT &&
+		    RMI_RESULT_DATA_LEVEL(result) == level - 1) {
+			/* The RTT already exists, reuse the granule at the next level. */
+			continue;
+		}
+
+		if (result) {
+			WARN(1, "Failed to create RTT at level %d: %ld\n",
+			     level, result);
+			ret = -ENXIO;
+			break;
+		}
+		rtt = PHYS_ADDR_MAX;
+	}
+
+	if (rtt != PHYS_ADDR_MAX)
+		free_rtt(rtt);
+
+	return ret;
+}
+
+static int realm_unmap_cache_topup(struct kvm *kvm,
+				   struct kvm_mmu_memory_cache *mc,
+				   unsigned int needed, bool *lock_dropped)
+{
+	int ret;
+
+	if (kvm_mmu_memory_cache_nr_free_objects(mc) >= needed) {
+		*lock_dropped = false;
+		return 0;
+	}
+
+	lockdep_assert_held_write(&kvm->mmu_lock);
+	write_unlock(&kvm->mmu_lock);
+	ret = __kvm_mmu_topup_memory_cache(mc, KVM_PGTABLE_LAST_LEVEL, needed);
+	write_lock(&kvm->mmu_lock);
+
+	*lock_dropped = true;
+	return ret;
+}
+
+static void realm_unmap_shared_range(struct kvm *kvm, unsigned long start,
+				     unsigned long end, bool may_block,
+				     struct kvm_mmu_memory_cache *mc)
+{
+	struct realm *realm = &kvm->arch.realm;
+	unsigned long next_addr, addr;
+	unsigned long shared_bit = BIT(realm->ia_bits - 1);
+
+	if (start >= end)
+		return;
+
+	/*
+	 * Callers may pass either an IPA range or its shared alias. Add the
+	 * shared bit only for the former. Use addition so an exclusive end at
+	 * shared_bit advances to the end of the IPA space.
+	 */
+	if (start < shared_bit) {
+		start += shared_bit;
+		end += shared_bit;
+	}
+
+	for (addr = start; addr < end; addr = next_addr) {
+		long ret;
+
+		ret = rmi_rtt_unprot_unmap(realm->rd_phys, addr, end,
+					   RMI_ADDR_TYPE_NONE, 0,
+					   &next_addr, NULL, NULL);
+		if (WARN_ON(ret < 0))
+			return;
+
+		switch (RMI_RESULT_STATUS(ret)) {
+		case RMI_SUCCESS:
+			break;
+		case RMI_ERROR_RTT: {
+			int err_level = RMI_RESULT_DATA_LEVEL(ret);
+			int level = find_map_level(realm, addr, end);
+
+			if (WARN_ON(err_level < realm->start_level ||
+				    err_level > KVM_PGTABLE_LAST_LEVEL))
+				return;
+
+			if (err_level >= level) {
+				/* Nothing present, so skip */
+				next_addr = ALIGN(addr + 1,
+						  kvm_granule_size(err_level));
+				break;
+			}
+
+			ret = realm_create_rtt_levels(realm, addr, err_level,
+						      level, mc);
+			if (ret) {
+				WARN_ON(ret != -ENOMEM);
+				/* Splitting failed; unmap the entire existing block. */
+				next_addr = ALIGN_DOWN(addr, kvm_granule_size(err_level));
+				end = max(end, next_addr + kvm_granule_size(err_level));
+				break;
+			}
+
+			/* Retry with the RTT levels in place. */
+			next_addr = addr;
+			break;
+		}
+		default:
+			WARN_ON(1);
+			return;
+		}
+
+		if (may_block)
+			cond_resched_rwlock_write(&kvm->mmu_lock);
+	}
+}
+
+static void realm_unmap_private_range(struct kvm *kvm, unsigned long start,
+				      unsigned long end, bool may_block,
+				      struct kvm_mmu_memory_cache *mc)
+{
+	struct realm *realm = &kvm->arch.realm;
+	unsigned long next_addr, addr;
+	bool try_topup = may_block;
+	long ret;
+
+	for (addr = start; addr < end; addr = next_addr) {
+		unsigned long out_range;
+		unsigned long flags = RMI_ADDR_TYPE_SINGLE;
+		/* TODO: Optimise using RMI_ADDR_TYPE_LIST */
+
+		ret = rmi_rtt_data_unmap(realm->rd_phys, addr, end, flags, 0,
+					 &next_addr, &out_range, NULL);
+		if (WARN_ON(ret < 0))
+			return;
+
+		switch (RMI_RESULT_STATUS(ret)) {
+		case RMI_SUCCESS:
+			undelegate_range_desc(out_range);
+			break;
+		case RMI_ERROR_RTT: {
+			int err_level = RMI_RESULT_DATA_LEVEL(ret);
+			int level = find_map_level(realm, addr, end);
+
+			if (WARN_ON(err_level < realm->start_level ||
+				    err_level > KVM_PGTABLE_LAST_LEVEL))
+				return;
+
+			if (err_level >= level) {
+				/* Nothing present, so skip this RTT entry. */
+				next_addr = ALIGN(addr + 1, kvm_granule_size(err_level));
+				break;
+			}
+
+			if (try_topup) {
+				bool lock_dropped;
+
+				if (realm_unmap_cache_topup(kvm, mc,
+							    level - err_level,
+							    &lock_dropped))
+					try_topup = false;
+				if (lock_dropped) {
+					/* Retry the RTT walk with mmu_lock held. */
+					next_addr = addr;
+					break;
+				}
+			}
+
+			ret = realm_create_rtt_levels(realm, addr, err_level,
+						      level, mc);
+			if (ret) {
+				/* A failed split cannot leave the backing pages mapped. */
+				KVM_BUG_ON(1, kvm);
+				next_addr = ALIGN_DOWN(addr, kvm_granule_size(err_level));
+				end = max(end, next_addr + kvm_granule_size(err_level));
+				break;
+			}
+
+			next_addr = addr;
+			break;
+		}
+		default:
+			WARN_ON(1);
+			return;
+		}
+
+		if (next_addr > addr)
+			try_topup = may_block;
+
+		if (may_block)
+			cond_resched_rwlock_write(&kvm->mmu_lock);
+	}
+}
+
+void kvm_realm_unmap_range_filter(struct kvm *kvm, unsigned long start,
+				  unsigned long size, bool may_block,
+				  enum kvm_gfn_range_filter attr_filter)
+{
+	/*
+	 * MMU notifier callbacks only invalidate shared mappings, which can
+	 * fall back to unmapping a larger block if an atomic split fails.
+	 * Private invalidation uses a local cache instead of the eager split
+	 * cache protected by slots_lock.
+	 */
+	struct kvm_mmu_memory_cache cache = { .gfp_zero = __GFP_ZERO };
+	unsigned long end = start + size;
+	struct realm *realm = &kvm->arch.realm;
+
+	if (!kvm_realm_is_created(kvm))
+		return;
+
+	end = min(BIT(realm->ia_bits - 1), end);
+
+	if (attr_filter & KVM_FILTER_SHARED)
+		realm_unmap_shared_range(kvm, start, end, may_block, NULL);
+	if (attr_filter & KVM_FILTER_PRIVATE)
+		realm_unmap_private_range(kvm, start, end, may_block, &cache);
+
+	if (cache.objects) {
+		write_unlock(&kvm->mmu_lock);
+		kvm_mmu_free_memory_cache(&cache);
+		write_lock(&kvm->mmu_lock);
+	}
+}
+
 void kvm_destroy_realm(struct kvm *kvm)
 {
 	struct realm *realm = &kvm->arch.realm;
diff --git a/drivers/firmware/arm_rmm/rmi.c b/drivers/firmware/arm_rmm/rmi.c
index 77255a90e0a6..a9f42c9a4f79 100644
--- a/drivers/firmware/arm_rmm/rmi.c
+++ b/drivers/firmware/arm_rmm/rmi.c
@@ -11,7 +11,6 @@
 #include <linux/slab.h>
 
 #include <asm/memory.h>
-#include <asm/pgtable-hwdef.h>
 
 /* RMM v2.0 defines RmiFeatureRegister0 to RmiFeatureRegister4. */
 static unsigned long rmi_feat_reg_cache[5] __ro_after_init;
@@ -183,15 +182,6 @@ int rmi_free_delegated_page(phys_addr_t phys)
 }
 EXPORT_SYMBOL_GPL(rmi_free_delegated_page);
 
-/*
- * Convert the RmiAddrBlockSize to actual size. This is used in RmiDonateReq
- * and RmiAddrRangeDesc*.
- */
-static unsigned long rmi_addr_block_size_to_bytes(unsigned long block_size_fld)
-{
-	return BIT(ARM64_HW_PGTABLE_LEVEL_SHIFT(3 - block_size_fld));
-}
-
 /*
  * free_addr_range: Free memory described by the address range entry, which may
  *		    be partially consumed by RMM.
diff --git a/include/linux/arm-rmi-cmds.h b/include/linux/arm-rmi-cmds.h
index a84e50ac851c..1a885f1017df 100644
--- a/include/linux/arm-rmi-cmds.h
+++ b/include/linux/arm-rmi-cmds.h
@@ -13,8 +13,16 @@
 #include <linux/string.h>
 #include <linux/types.h>
 
+#include <asm/pgtable-hwdef.h>
+
 #define RMI_MAX_ADDR_LIST	256
 
+/* Convert the block size used by RmiDonateReq and RmiAddrRangeDesc. */
+static inline unsigned long rmi_addr_block_size_to_bytes(unsigned long block_size)
+{
+	return BIT(ARM64_HW_PGTABLE_LEVEL_SHIFT(3 - block_size));
+}
+
 struct rmi_sro_state {
 	struct arm_smccc_1_2_regs regs;
 	int addr_count;
-- 
2.43.0

