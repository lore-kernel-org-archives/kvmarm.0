Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437919;
	b=ZwRqicsysSlCSgDH/e3TYaDb3bC/SgOSbMco2HuQrPuzr+wJUE2DOTH0AAbV2EJ57d0b
	 f8W0Pz/fI3b6/t+eBnK4lWiGuJZ9TjxSl2OI8m3niWXsmJFE0y2fC2R4Dpb0nmcRL+WAT
	 NqlKT1euld6vEFmhdZar0SET4sSOaCTgQ50NrjbT0x8KgJsgtpmH8zG70qpalFuL/BjIH
	 SCDaiNb1n8goVsAvO3krFSO9n37cl60soCbfVeP9icdfN3PfAl4G+sAY10ZEqLOb8DarK
	 5Xiz1rMLYOGULa6MBhwDL5PJq6ISWRZ/9f37hP24ru1/dK3yp+kQ1hMPFLiRg2F5SnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437919;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=j5MLGkRheff7GiaMm5zPUSiWmyvAdHD7EUkOwimnY0c=;
	b=XXxzt4zr6qmvuoI+kftdTbbcmWvTBkN939QzlhT3L5mShHIs+ROH1ck4HMJhinLzHeNV
	 tPjeWZAFW9YorE9fDrHEyijxKHNBOZm5uX3b+iwzktaN+PKuGy1OUyLUpqkDxcHquKGKm
	 toO7XiRm3Jz3e0QQTWmjVuNLXTWjfUPrtZuszAauqc+WmlKHLJRnPz95KZ3l0o/+9loq0
	 iiw8LIY1KQrgulKQxaz30H+kkVLPNtAmkMT3cjdhqhyLvQaycRz4RGit4I3flT+n2IcUV
	 4OOMQnJRrtxCY79I86l6B0IzP3bd9vT4ebMuzMblY+bs8iRHaHkyhVcSjBlf52rd8wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=s+1f7POg;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4AC0C606A321;
	Wed, 16 Dec 2026 16:18:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AC0C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=s+1f7POg
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id DAD3A1476;
	Wed, 16 Dec 2026 08:18:35 -0800 (PST)
Received: from e122027.arm.com (unknown [10.57.33.226])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 83BC63F628;
	Wed, 16 Dec 2026 08:18:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797437918; bh=BAWxi5qpmRd3ocB9ufUgu0sPS2tzYXHdZHC2If3oMPU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=s+1f7POg+6roN++nbq/VldPTl9u/fbuz2N+j9XgUb0gCZbCkUca1D2QHun8kV9o1f
	 SrNNgI1IVIzT+FLOL0Xmt0MKI5b14y6dSixil3Os9PcOuF4ae4pjnGij5MiI+scKoq
	 mGaWL1doZVFmS//nhILDxyTTrBsTgOY1phy9l2ZA=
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
Subject: [PATCH v8 07/12] KVM: arm64: CCA: Destroy RTTs
Date: Wed, 16 Dec 2026 16:17:41 +0000
Message-ID: <20261216161749.161009-8-steven.price@arm.com>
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

The RMM owns the stage 2 page tables for a realm, and KVM must request
that the RMM creates/destroys entries as necessary. The physical pages
to store the page tables are delegated to the realm as required, and can
be undelegated when no longer used.

Creating new RTTs is the easy part, destroying them is a little more
tricky. The result of realm_rtt_destroy() can be used to effectively
walk the tree and destroy the entries (undelegating pages that were
given to the realm).

REALM_DESTROY requires no RECs, live mappings, or non-root RTTs. During
stage-2 teardown, mark a NEW or ACTIVE Realm DYING and unmap the protected
IPA half. Also unmap it when failed activation has already marked the
Realm DEAD. After the RECs have been destroyed, use REALM_TERMINATE to
move the Realm to ZOMBIE, then destroy non-root RTTs before destroying
the RD. Unprotected entries are not live and need no explicit unmap.
On successful teardown, undelegate the root RTTs only after the RD has
gone away. If teardown fails, retain references to root RTT pages that
may still be delegated while releasing host bookkeeping.

Signed-off-by: Steven Price <steven.price@arm.com>
Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

---
Changes since v7:
- Move the DYING transition and protected IPA unmap into stage-2
  teardown. Yield during the RTT walk and retain page-table
  accounting for root RTT pages pinned on teardown errors.
- Define the protected IPA helper before its first use in this patch.

Changes since v6:
- Serialize final teardown with config_lock. On teardown errors,
  retain references to root RTT pages that may remain delegated while
  releasing the host stage-2 bookkeeping. Correct the RTT walk at
  the end of a partial range.

Changes since v5:
- Place RTT teardown after the mapping helpers it calls. Use the
  Realm unmap helper directly during destruction.

Changes since v4:
- Clarify Realm liveness and drop the stale start-level explanation.
- Fold the RTT destroy wrapper, use a scoped mutex guard, and unmap
  only private mappings during teardown.

Changes since v3:
- Match VTCR's minimum of two stage-2 levels for Realm RTTs.
- Use explicit config_lock cleanup in Realm destruction.

Changes since v2:
- Use the actual stage-2 start level and correct the RTT skip
  granularity. Free SRO state on final teardown errors.

Changes since v1:
- Tear down created Realms in both NEW and ACTIVE states. Fix the
  RTT start level, page accounting on failed undelegation, and
  handling of RTT granules returned by RMI.
---
 arch/arm64/include/asm/kvm_rmi.h |   9 ++
 arch/arm64/kvm/mmu.c             |  16 ++-
 arch/arm64/kvm/rmi.c             | 171 ++++++++++++++++++++++++++++++-
 3 files changed, 192 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/include/asm/kvm_rmi.h b/arch/arm64/include/asm/kvm_rmi.h
index 4e8d60d1cd7d..878c806a5513 100644
--- a/arch/arm64/include/asm/kvm_rmi.h
+++ b/arch/arm64/include/asm/kvm_rmi.h
@@ -59,6 +59,7 @@ enum realm_state {
  * @state: The lifetime state machine for the realm
  * @ia_bits: Number of valid Input Address bits in the IPA
  * @start_level: Starting level of the Realm Translation Table
+ * @stage2_unmapped: The Realm's protected stage-2 mappings have been removed
  */
 struct realm {
 	phys_addr_t rd_phys;
@@ -72,12 +73,14 @@ struct realm {
 	enum realm_state state;
 	unsigned int ia_bits;
 	int start_level;
+	bool stage2_unmapped;
 };
 
 u32 kvm_rmm_ipa_limit(void);
 
 int kvm_init_realm(struct kvm *kvm);
 void kvm_destroy_realm(struct kvm *kvm);
+void kvm_realm_unmap_stage2_all(struct kvm *kvm);
 
 enum kvm_gfn_range_filter;
 
@@ -87,4 +90,10 @@ void kvm_realm_unmap_range_filter(struct kvm *kvm,
 				  bool may_block,
 				  enum kvm_gfn_range_filter attr_filter);
 
+static inline bool kvm_realm_is_private_address(struct realm *realm,
+						unsigned long addr)
+{
+	return !(addr & BIT(realm->ia_bits - 1));
+}
+
 #endif /* __ASM_KVM_RMI_H */
diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
index 36d21cee04a4..d1f5876fd071 100644
--- a/arch/arm64/kvm/mmu.c
+++ b/arch/arm64/kvm/mmu.c
@@ -1149,9 +1149,23 @@ int kvm_init_stage2_mmu(struct kvm *kvm, struct kvm_s2_mmu *mmu, unsigned long t
 	return err;
 }
 
+static void kvm_realm_uninit_stage2(struct kvm_s2_mmu *mmu)
+{
+	struct kvm *kvm = kvm_s2_mmu_to_kvm(mmu);
+
+	guard(mutex)(&kvm->arch.config_lock);
+	if (kvm_realm_state(kvm) == REALM_STATE_NEW ||
+	    kvm_realm_state(kvm) == REALM_STATE_ACTIVE)
+		kvm_set_realm_state(kvm, REALM_STATE_DYING);
+	kvm_realm_unmap_stage2_all(kvm);
+}
+
 void kvm_uninit_stage2_mmu(struct kvm *kvm)
 {
-	kvm_free_stage2_pgd(&kvm->arch.mmu);
+	if (kvm_realm_is_created(kvm))
+		kvm_realm_uninit_stage2(&kvm->arch.mmu);
+	else
+		kvm_free_stage2_pgd(&kvm->arch.mmu);
 	kvm_mmu_free_memory_cache(&kvm->arch.mmu.split_page_cache);
 }
 
diff --git a/arch/arm64/kvm/rmi.c b/arch/arm64/kvm/rmi.c
index f9daec04ab1e..dd518aed5cd0 100644
--- a/arch/arm64/kvm/rmi.c
+++ b/arch/arm64/kvm/rmi.c
@@ -106,6 +106,30 @@ static long realm_rtt_create(struct realm *realm, unsigned long addr,
 	return rmi_rtt_create(realm->rd_phys, phys, addr, level);
 }
 
+/*
+ * realm_rtt_destroy - Destroy an RTT at @level for @addr.
+ *
+ * Returns - Result of the RMI_RTT_DESTROY call, and:
+ * @rtt_granule:	RTT granule, if the RTT was destroyed.
+ * @next_addr:		IPA corresponding to the next possible valid entry we
+ *			can target
+ */
+static long realm_rtt_destroy(struct realm *realm, unsigned long addr,
+			      int level, phys_addr_t *rtt_granule,
+			      unsigned long *next_addr)
+{
+	unsigned long out_rtt;
+	long ret;
+
+	ret = rmi_rtt_destroy(realm->rd_phys, addr, level,
+			      &out_rtt, next_addr);
+
+	if (ret == RMI_SUCCESS)
+		*rtt_granule = out_rtt;
+
+	return ret;
+}
+
 static int realm_create_rtt_levels(struct realm *realm, unsigned long ipa,
 				   int level, int max_level,
 				   struct kvm_mmu_memory_cache *mc)
@@ -147,6 +171,115 @@ static int realm_create_rtt_levels(struct realm *realm, unsigned long ipa,
 	return ret;
 }
 
+static int realm_destroy_rtt_level(struct realm *realm, int level,
+				   unsigned long start, unsigned long end)
+{
+	ssize_t map_size;
+	unsigned long next_addr;
+
+	if (WARN_ON(level > KVM_PGTABLE_LAST_LEVEL))
+		return -EINVAL;
+
+	map_size = kvm_granule_size(level - 1);
+	if (WARN_ON(!IS_ALIGNED(start, map_size) ||
+		    !IS_ALIGNED(end, map_size)))
+		return -EINVAL;
+
+	for (unsigned long addr = start; addr < end; addr = next_addr) {
+		phys_addr_t rtt_granule;
+		long ret;
+
+		ret = realm_rtt_destroy(realm, addr, level,
+					&rtt_granule, &next_addr);
+		if (ret < 0)
+			return ret;
+
+		switch (RMI_RESULT_STATUS(ret)) {
+		case RMI_SUCCESS:
+			free_rtt(rtt_granule);
+			break;
+		case RMI_ERROR_RTT: {
+			int err_level = RMI_RESULT_DATA_LEVEL(ret);
+
+			if (next_addr > addr) {
+				/* Missing RTT, skip */
+				break;
+			}
+			if (err_level < level &&
+			    !kvm_realm_is_private_address(realm, addr)) {
+				/* A shared block has no child RTT to destroy. */
+				next_addr = ALIGN(addr + 1,
+						  kvm_granule_size(err_level));
+				break;
+			}
+			/*
+			 * We destroy the RTT range for the full IPA space,
+			 * after protected mappings are unmapped. A block mapping
+			 * in the protected IPA space is unexpected here.
+			 */
+			if (WARN_ON(err_level != level))
+				return -EBUSY;
+			if (WARN_ON(level == KVM_PGTABLE_LAST_LEVEL))
+				return -EBUSY;
+
+			/*
+			 * The table has active entries in it, recurse deeper
+			 * and destroy the RTTs.
+			 */
+			next_addr = ALIGN(addr + 1, map_size);
+			ret = realm_destroy_rtt_level(realm, level + 1, addr,
+						      next_addr);
+			if (ret)
+				return ret;
+			/*
+			 * Now that the child RTTs are destroyed, retry at this
+			 * level.
+			 */
+			next_addr = addr;
+			break;
+		}
+		default:
+			WARN_ON(1);
+			return -ENXIO;
+		}
+		cond_resched();
+	}
+
+	return 0;
+}
+
+static int realm_destroy_rtts(struct kvm *kvm)
+{
+	struct realm *realm = &kvm->arch.realm;
+	unsigned int ia_bits = realm->ia_bits;
+
+	lockdep_assert_held(&kvm->arch.config_lock);
+	if (WARN_ON_ONCE(!realm->stage2_unmapped))
+		return -EINVAL;
+
+	/* Root RTTs remain until after the RD has been destroyed. */
+	return realm_destroy_rtt_level(realm, realm->start_level + 1,
+				       0, BIT(ia_bits));
+}
+
+void kvm_realm_unmap_stage2_all(struct kvm *kvm)
+{
+	struct realm *realm = &kvm->arch.realm;
+
+	lockdep_assert_held(&kvm->arch.config_lock);
+
+	if (realm->stage2_unmapped)
+		return;
+
+	write_lock(&kvm->mmu_lock);
+	kvm_realm_unmap_range_filter(kvm, 0,
+				     BIT(realm->ia_bits - 1), true,
+				     KVM_FILTER_PRIVATE);
+	write_unlock(&kvm->mmu_lock);
+
+	realm->stage2_unmapped = true;
+}
+
 static int realm_unmap_cache_topup(struct kvm *kvm,
 				   struct kvm_mmu_memory_cache *mc,
 				   unsigned int needed, bool *lock_dropped)
@@ -351,26 +484,58 @@ void kvm_destroy_realm(struct kvm *kvm)
 {
 	struct realm *realm = &kvm->arch.realm;
 	size_t pgd_size = kvm_pgtable_stage2_pgd_size(kvm->arch.mmu.vtcr);
+	phys_addr_t pgd_phys;
+	phys_addr_t phys;
+
+	/*
+	 * Serialize final Realm destruction with Realm creation and stage-2 unmapping,
+	 * which also access Realm state under config_lock.
+	 */
+	mutex_lock(&kvm->arch.config_lock);
 
 	if (!kvm_realm_is_created(kvm))
 		goto out_free_sro;
+	pgd_phys = kvm->arch.mmu.pgd_phys;
 
+	/*
+	 * REALM_DESTROY requires the realm to be non-live: all RECs must have
+	 * been destroyed and the root RTTs must be empty. Protected IPAs were
+	 * unmapped by kvm_uninit_stage2_mmu(). Destroy non-root RTTs before
+	 * tearing down the RD. The root RTT pages are still owned by the RMM,
+	 * so keep the KVM pgtable alive until after REALM_DESTROY and
+	 * undelegation.
+	 */
 	if (WARN_ON(rmi_realm_terminate(realm->rd_phys, realm->sro)))
-		goto out_free_sro;
+		goto out_keep_pgd;
+
+	if (WARN_ON(realm_destroy_rtts(kvm)))
+		goto out_keep_pgd;
 
 	if (WARN_ON(rmi_realm_destroy(realm->rd_phys, realm->sro)))
-		goto out_free_sro;
+		goto out_keep_pgd;
 	rmi_free_delegated_page(realm->rd_phys);
 
 	if (WARN_ON(rmi_undelegate_range(kvm->arch.mmu.pgd_phys,
 					 pgd_size)))
-		goto out_free_sro;
+		goto out_keep_pgd;
 
 	kvm_set_realm_state(kvm, REALM_STATE_DEAD);
 
+	goto out_free_pgd;
+
+out_keep_pgd:
+	/* Leak the root RTT pages if any are still delegated to the RMM. */
+	for (phys = pgd_phys; phys < pgd_phys + pgd_size; phys += PAGE_SIZE) {
+		get_page(phys_to_page(phys));
+		kvm_account_pgtable_pages(phys_to_virt(phys), 1);
+	}
+out_free_pgd:
+	/* Release host bookkeeping and any unreferenced root RTT pages. */
+	kvm_free_stage2_pgd(&kvm->arch.mmu);
 out_free_sro:
 	kfree(realm->sro);
 	realm->sro = NULL;
+	mutex_unlock(&kvm->arch.config_lock);
 }
 
 int kvm_init_realm(struct kvm *kvm)
-- 
2.43.0

