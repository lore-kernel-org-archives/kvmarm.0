Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900883;
	b=3Sv7V02hAAy0iJxVbac7KXrK5wUYHCzM1wad10i2MwyEeo4Dnqylyo3v7t4UeGQQ+BLQ
	 RZkMgaAQBvSlsewrCiz7tq9uWR7LyynRwVsdAmM2o3Cbc4cl9L+I1mrYgjWRslXPm+hdk
	 hLKx2dFbIiJNVInMruIDLYbY+ElWsMVltm0Ukj+hWaDiOGkL7QAQQk0EnIzDGeP/WlXiw
	 G7TjpYnmsru83SNd+2ABFjKaVwZOmmBk7qcF9agV1rsgY9DGcrl42+IqxN7b0byIxqm6p
	 c6zV67YJ3aQHNX33iX9Y1Z6q3uebtVEHL4cUg0PqCFzF/+eBkcZCG7chS5kGrIVeLLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900883;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RKpUnrpu37gffvtnkcTNJiCZYu72hKp7xGU0cQJwhD8=;
	b=wtg9vH+V3/CjaP0rRvfjTa1/WMHlAMxWhgsFm0vsLJY0u/YYr0s4F3mqtg/ASI0swqLg
	 i8qJ56122SVEf3RA8uPrx4bwKlHElOi43YCvYcpQ4K795VOdrwEANo5TWryYDMQXuKhgg
	 TPYkm4R+Auck/Nvfq/b7NrzaVz0wENACrCAIecQEws6ufRpvzIBIPuDHjWMylBX+z2xa6
	 wSvCe7XzmPeywNj7D0BiRq/W323jffhIZ5SdI1wEpG8sk7P2jAVgeYaQtl8nnLrPZZAwm
	 aNNoXoYCq9LnorRhLTyenUrwdTC1MBgg3RAxJzf2JV411DD022lRHJ1k+OfkLBKzzqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=PFk9IIUH;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BAF27606A69F;
	Thu, 10 Dec 2026 11:08:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAF27606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=PFk9IIUH
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 26F9A16F8;
	Thu, 10 Dec 2026 03:07:59 -0800 (PST)
Received: from e122027.cambridge.arm.com (e122027.cambridge.arm.com [10.0.129.60])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 8DB4C3F871;
	Thu, 10 Dec 2026 03:07:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796900881; bh=mIFMCsvtPvYiaHl8YbiLOorAZS73uTzVDeGIG/cEgB8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=PFk9IIUHgBRk797j9/ktjJmA5aTAI8BvEULx4STb1s4fEyAYXO7IQONI3QuEDn7uh
	 JjSbIX8VVqJ2cmrj1ygVB8WnLl6lGH/oPZO5mc4Em6iI8JtlP+By1CFM0h7f4ZHS7y
	 OEmH4I9p7f7Kr8ipZPwG5js495hYNMImzisofxI4=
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
	Kohei Enju <enju.kohei@fujitsu.com>
Subject: [PATCH v7 06/11] KVM: arm64: CCA: Destroy RTTs
Date: Thu, 10 Dec 2026 11:07:16 +0000
Message-ID: <20261210110722.31693-7-steven.price@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210110722.31693-1-steven.price@arm.com>
References: <20261210110722.31693-1-steven.price@arm.com>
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

REALM_DESTROY requires no RECs, live mappings, or non-root RTTs. Unmap
the protected IPA half, then use REALM_TERMINATE to move the Realm to
ZOMBIE. Destroy non-root RTTs before destroying the RD. Unprotected
entries are not live and need no explicit unmap. Undelegate the root
RTTs only after the RD has gone away.

Signed-off-by: Steven Price <steven.price@arm.com>

---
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
 arch/arm64/include/asm/kvm_rmi.h |   3 +
 arch/arm64/kvm/mmu.c             |  17 ++-
 arch/arm64/kvm/rmi.c             | 177 ++++++++++++++++++++++++++++++-
 3 files changed, 193 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/include/asm/kvm_rmi.h b/arch/arm64/include/asm/kvm_rmi.h
index 4e8d60d1cd7d..9fdd013290e6 100644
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
 
diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
index 5e34555d4fa6..37adc20f0042 100644
--- a/arch/arm64/kvm/mmu.c
+++ b/arch/arm64/kvm/mmu.c
@@ -1149,9 +1149,24 @@ int kvm_init_stage2_mmu(struct kvm *kvm, struct kvm_s2_mmu *mmu, unsigned long t
 	return err;
 }
 
+static void kvm_realm_uninit_stage2(struct kvm_s2_mmu *mmu)
+{
+	struct kvm *kvm = kvm_s2_mmu_to_kvm(mmu);
+
+	guard(mutex)(&kvm->arch.config_lock);
+	if (kvm_realm_state(kvm) == REALM_STATE_NEW ||
+	    kvm_realm_state(kvm) == REALM_STATE_ACTIVE) {
+		kvm_set_realm_state(kvm, REALM_STATE_DYING);
+		kvm_realm_unmap_stage2_all(kvm);
+	}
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
index 1f83b8390b28..94ecdef07509 100644
--- a/arch/arm64/kvm/rmi.c
+++ b/arch/arm64/kvm/rmi.c
@@ -100,6 +100,30 @@ static long realm_rtt_create(struct realm *realm, unsigned long addr,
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
@@ -141,6 +165,122 @@ static int realm_create_rtt_levels(struct realm *realm, unsigned long ipa,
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
+	if (WARN_ON(!IS_ALIGNED(start, map_size)))
+		return -EINVAL;
+
+	for (unsigned long addr = start; addr < end; addr = next_addr) {
+		phys_addr_t rtt_granule;
+		long ret;
+		unsigned long align_addr = ALIGN(addr, map_size);
+
+		next_addr = ALIGN(addr + 1, map_size);
+
+		if (next_addr > end || align_addr != addr) {
+			/*
+			 * The target range is smaller than what this level
+			 * covers, recurse deeper.
+			 */
+			ret = realm_destroy_rtt_level(realm, level + 1, addr,
+						      min(next_addr, end));
+			if (ret)
+				return ret;
+			if (next_addr >= end)
+				break;
+			continue;
+		}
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
+		case RMI_ERROR_RTT:
+			if (next_addr > addr) {
+				/* Missing RTT, skip */
+				break;
+			}
+			/*
+			 * We destroy the RTT range for the full IPA space,
+			 * after everything is unmapped. Also we descend down
+			 * only if we cannot destroy a top level RTT. Thus RMM
+			 * must be able to walk to the requested level. e.g., a
+			 * block mapping exists at L1 or L2.
+			 */
+			if (WARN_ON(RMI_RESULT_DATA_LEVEL(ret) != level))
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
+		default:
+			WARN_ON(1);
+			return -ENXIO;
+		}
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
@@ -346,28 +486,59 @@ void kvm_destroy_realm(struct kvm *kvm)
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
 
 	kvm_set_realm_state(kvm, REALM_STATE_DYING);
 
+	/*
+	 * REALM_DESTROY requires the realm to be non-live: all RECs must have
+	 * been destroyed and the root RTTs must be empty. Unmap protected IPAs
+	 * and destroy any non-root RTTs before tearing down the RD. The root
+	 * RTT pages are still owned by the RMM at this point, so keep the KVM
+	 * pgtable alive until after REALM_DESTROY and undelegation.
+	 */
+	kvm_realm_unmap_stage2_all(kvm);
+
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
+	for (phys = pgd_phys; phys < pgd_phys + pgd_size; phys += PAGE_SIZE)
+		get_page(phys_to_page(phys));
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

