Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.218
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798272160;
	b=IG1urFbqQ0hc3zYcya+uRMmMxK+OfwEtt+3OKTJZ4TLSfnYbvjAulQ+XyvnrOGtLlPD8
	 PSDlxy5/e/xVNBPD9RrYVd+gpnAm+bGiImMccsuiwLkGOuKI8w0/oNkblmuHJo4j4Dhyd
	 kBg0tBZakmSFIozIPweQkQGbpgsYoUmHxjiWpu6pf1EaHQ+MxEuWPrkobtXw2xxv2QPGV
	 XKaTx1rte/9d2H+UrzklD32ttXvU7b8KnuaYE5A2UhKkX11xR0ofzotLJfbw4VZ0G4caj
	 N6CDxhhyRqvXJSZPPUnAk79qCmOVZSY3btO/G1voz5IwlXtFW+6hKQN5II9OFoClIuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798272160;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=O9n3sV4eX5L8ah7og+KFGzc1sY1Ohjp1xrEvC8ipMNo=;
	b=fDQtCFcjAUslF0jDQE+IbDvfTYPPSZAgVBugZAQ6OIS498QaztU/w9sA8GkUnNs+OYND
	 rb0GToV/mIBOTa8IfBzd6qHmB4v8JXaeRO3g/MqoWHQ3KUfJ9Vs5/RMYGhAeyvZ06hDh4
	 C6b28hZF1UeGM5IitdkxGf242UGWAhbHMA1XdTdFGLC7Q0E8VRCJmpeisrM5UXjN2IYEU
	 qOrl3eR2azM9v85t2w9OC5t8v6GVD/wwi8Id3ZMxx1MDHSqyVh4lr5q2CZz4T/zAd7Bgj
	 tZeH/gGIu6kjg7bZrP0AlV26ZKcQXHJ3GqPJchZOMopcSvnuKJk/GSXmMnuLJOn6TUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=ZHFITzx7;
	arc=none smtp.remote-ip=113.46.200.218
Received: from canpmsgout03.his.huawei.com (canpmsgout03.his.huawei.com [113.46.200.218])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B37DA606A31F
	for <kvmarm@lists.linux.dev>; Sat, 26 Dec 2026 08:02:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B37DA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=ZHFITzx7
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=O9n3sV4eX5L8ah7og+KFGzc1sY1Ohjp1xrEvC8ipMNo=;
	b=ZHFITzx7GSqen5dBfRoCUi1JhBrsP3kiM5h0s4DYdA3yyaJulB7TolbtP/Np1/XPUlUWLoz/O
	v9ZE6ndNuYznZBx5N/f7eEeYe3uNIZSmGjwzPUX64+492/esUAQa+vYgkpc06t4I4OiWGDtstGg
	4wwAtXdK7RmlRX/sZtlsOJQ=
Received: from mail.maildlp.com (unknown [172.19.162.197])
	by canpmsgout03.his.huawei.com (SkyGuard) with ESMTPS id 4jxFQQ1fZXzpSy2;
	Sat, 26 Dec 2026 16:00:30 +0800 (CST)
Received: from kwepemr100010.china.huawei.com (unknown [7.202.195.125])
	by mail.maildlp.com (Postfix) with ESMTPS id AC2BB40579;
	Sat, 26 Dec 2026 16:02:27 +0800 (CST)
Received: from huawei.com (10.50.163.32) by kwepemr100010.china.huawei.com
 (7.202.195.125) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Sat, 26 Dec
 2026 16:02:26 +0800
From: Tian Zheng <zhengtian10@huawei.com>
To: <pbonzini@redhat.com>, <corbet@lwn.net>, <catalin.marinas@arm.com>,
	<will@kernel.org>, <maz@kernel.org>, <oupton@kernel.org>,
	<zhengtian10@huawei.com>
CC: <seanjc@google.com>, <skhan@linuxfoundation.org>, <rdunlap@infradead.org>,
	<mark.rutland@arm.com>, <fuad.tabba@linux.dev>, <joey.gouly@arm.com>,
	<seiden@linux.ibm.com>, <suzuki.poulose@arm.com>, <yuzenghui@huawei.com>,
	<kvm@vger.kernel.org>, <linux-doc@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <kvmarm@lists.linux.dev>,
	<linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
	<linuxarm@huawei.com>, <wangzhou1@hisilicon.com>, <yangjinqian1@huawei.com>,
	<caijian18@h-partners.com>, <chenxuebin4@huawei.com>,
	<tangchengchang@huawei.com>, <liuyonglong@huawei.com>,
	<yezhenyu2@huawei.com>, <yubihong@huawei.com>, <leo.bras@arm.com>
Subject: [PATCH v6 02/13] KVM: arm64: pgtables: Select the write bit by FEAT_HAFDBS
Date: Sat, 26 Dec 2026 16:02:12 +0800
Message-ID: <20261226080223.1666764-3-zhengtian10@huawei.com>
X-Mailer: git-send-email 2.33.0
In-Reply-To: <20261226080223.1666764-1-zhengtian10@huawei.com>
References: <20261226080223.1666764-1-zhengtian10@huawei.com>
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
Content-Type: text/plain
X-ClientProxiedBy: kwepems200001.china.huawei.com (7.221.188.67) To
 kwepemr100010.china.huawei.com (7.202.195.125)

From: Leonardo Bras <leo.bras@arm.com>

Switch the stage-2 write bit from S2AP[1] to DBM, selected per
system FEAT_HAFDBS support like the HVHE AP encoding for the hyp
stage-1 page tables.  On a host with FEAT_HAFDBS, DBM carries the
write permission and S2AP[1] the dirty state; without it, both
KVM_PGTABLE_PROT_W and KVM_PGTABLE_PROT_DIRTY alias to S2AP[1].

  with FEAT_HAFDBS:    PROT_W -> DBM,       PROT_DIRTY -> S2AP[1]
  without:             PROT_W -> S2AP[1],   PROT_DIRTY -> S2AP[1]

On a host with FEAT_HAFDBS, the descriptor encodes three states,
valid whether or not the VM runs with HD set.

  RO (DBM=0, S2AP[1]=0)  read-only, write -> permission fault
  WC (DBM=1, S2AP[1]=0)  writable-clean, with HD=1 hardware promotes
                         it to dirty on write with no fault, with
                         HD=0 the write faults and software installs
                         it dirty
  WD (DBM=1, S2AP[1]=1)  writable-dirty, writes do not fault

On the fault path kvm_release_faultin_page() marks the host folio
dirty whenever the mapping is writable, as hardware can promote WC
to WD with no VM exit and a clean folio would lose that write at
reclaim.  mark_page_dirty_in_slot() only fills the dirty bitmap for
WD mappings, since marking WC mappings as well would feed pre-copy
every writable page.

L1 descriptors keep the legacy encoding, where S2AP[1] is the write
permission and DBM is RES0 (the L1-visible HAFDBS is limited to
AF-only).

Link: https://lore.kernel.org/all/20260901171558.2674031-2-leo.bras@arm.com/
Link: https://lore.kernel.org/all/20260901171558.2674031-3-leo.bras@arm.com/
Suggested-by: Oliver Upton <oupton@kernel.org>
Signed-off-by: Leonardo Bras <leo.bras@arm.com>
[zhengtian: select the write bit per system support, gate via
 cpucap_is_possible, document the VHE-only reasoning, reword the message]
Signed-off-by: Tian Zheng <zhengtian10@huawei.com>
---
 arch/arm64/include/asm/cpucaps.h     |  2 ++
 arch/arm64/include/asm/kvm_pgtable.h | 20 ++++++++++++++++++++
 arch/arm64/kvm/hyp/pgtable.c         | 14 +++++++++++---
 arch/arm64/kvm/mmu.c                 | 28 +++++++++++++++++++---------
 arch/arm64/kvm/nested.c              |  1 +
 arch/arm64/kvm/ptdump.c              | 27 +++++++++++++++++++++++----
 6 files changed, 76 insertions(+), 16 deletions(-)

diff --git a/arch/arm64/include/asm/cpucaps.h b/arch/arm64/include/asm/cpucaps.h
index 0c3bfbe99aad..3235a162aeed 100644
--- a/arch/arm64/include/asm/cpucaps.h
+++ b/arch/arm64/include/asm/cpucaps.h
@@ -46,6 +46,8 @@ cpucap_is_possible(const unsigned int cap)
 		return IS_ENABLED(CONFIG_ARM64_GCS);
 	case ARM64_HAFT:
 		return IS_ENABLED(CONFIG_ARM64_HAFT);
+	case ARM64_HW_DBM:
+		return IS_ENABLED(CONFIG_ARM64_HW_AFDBM);
 	case ARM64_UNMAP_KERNEL_AT_EL0:
 		return IS_ENABLED(CONFIG_UNMAP_KERNEL_AT_EL0);
 	case ARM64_WORKAROUND_843419:
diff --git a/arch/arm64/include/asm/kvm_pgtable.h b/arch/arm64/include/asm/kvm_pgtable.h
index 808cdec41d8a..922086844166 100644
--- a/arch/arm64/include/asm/kvm_pgtable.h
+++ b/arch/arm64/include/asm/kvm_pgtable.h
@@ -101,12 +101,32 @@ typedef u64 kvm_pte_t;

 #define KVM_PTE_LEAF_ATTR_HI_S2_XN	GENMASK(54, 53)

+#define KVM_PTE_LEAF_ATTR_HI_S2_DBM	BIT(51)
+
 #define KVM_PTE_LEAF_ATTR_HI_S1_GP	BIT(50)

 #define KVM_PTE_LEAF_ATTR_S2_PERMS	(KVM_PTE_LEAF_ATTR_LO_S2_S2AP_R | \
 					 KVM_PTE_LEAF_ATTR_LO_S2_S2AP_W | \
+					 KVM_PTE_LEAF_ATTR_HI_S2_DBM | \
 					 KVM_PTE_LEAF_ATTR_HI_S2_XN)

+static inline bool kvm_supports_hafdbs(void)
+{
+	/*
+	 * VHE only, as the dirty-mode update and the HDBSS paths are
+	 * implemented in host context, which is EL2 only on VHE.
+	 */
+	return cpucap_is_possible(ARM64_HW_DBM) && has_vhe() &&
+		!cpus_have_final_cap(ARM64_WORKAROUND_AMPERE_AC03_CPU_38) &&
+		cpus_have_final_cap(ARM64_HW_DBM);
+}
+
+static inline kvm_pte_t kvm_pgtable_stage2_write_attr(void)
+{
+	return kvm_supports_hafdbs() ? KVM_PTE_LEAF_ATTR_HI_S2_DBM :
+	       KVM_PTE_LEAF_ATTR_LO_S2_S2AP_W;
+}
+
 /* pKVM invalid pte encodings */
 #define KVM_INVALID_PTE_TYPE_MASK	GENMASK(63, 60)
 #define KVM_INVALID_PTE_ANNOT_MASK	~(KVM_PTE_VALID | \
diff --git a/arch/arm64/kvm/hyp/pgtable.c b/arch/arm64/kvm/hyp/pgtable.c
index 48a275eea53c..d568eba9e69c 100644
--- a/arch/arm64/kvm/hyp/pgtable.c
+++ b/arch/arm64/kvm/hyp/pgtable.c
@@ -754,7 +754,10 @@ static int stage2_set_prot_attr(struct kvm_pgtable *pgt, enum kvm_pgtable_prot p
 	if (prot & KVM_PGTABLE_PROT_R)
 		attr |= KVM_PTE_LEAF_ATTR_LO_S2_S2AP_R;

-	if (prot & (KVM_PGTABLE_PROT_W | KVM_PGTABLE_PROT_DIRTY))
+	if (prot & KVM_PGTABLE_PROT_W)
+		attr |= kvm_pgtable_stage2_write_attr();
+
+	if (prot & KVM_PGTABLE_PROT_DIRTY)
 		attr |= KVM_PTE_LEAF_ATTR_LO_S2_S2AP_W;

 	if (!kvm_lpa2_is_enabled())
@@ -776,8 +779,10 @@ enum kvm_pgtable_prot kvm_pgtable_stage2_pte_prot(kvm_pte_t pte)

 	if (pte & KVM_PTE_LEAF_ATTR_LO_S2_S2AP_R)
 		prot |= KVM_PGTABLE_PROT_R;
+	if (pte & kvm_pgtable_stage2_write_attr())
+		prot |= KVM_PGTABLE_PROT_W;
 	if (pte & KVM_PTE_LEAF_ATTR_LO_S2_S2AP_W)
-		prot |= KVM_PGTABLE_PROT_W | KVM_PGTABLE_PROT_DIRTY;
+		prot |= KVM_PGTABLE_PROT_DIRTY;

 	switch (FIELD_GET(KVM_PTE_LEAF_ATTR_HI_S2_XN, pte)) {
 	case 0b00:
@@ -1402,7 +1407,10 @@ int kvm_pgtable_stage2_relax_perms(struct kvm_pgtable *pgt, u64 addr,
 	if (prot & KVM_PGTABLE_PROT_R)
 		set |= KVM_PTE_LEAF_ATTR_LO_S2_S2AP_R;

-	if (prot & (KVM_PGTABLE_PROT_W | KVM_PGTABLE_PROT_DIRTY))
+	if (prot & KVM_PGTABLE_PROT_W)
+		set |= kvm_pgtable_stage2_write_attr();
+
+	if (prot & KVM_PGTABLE_PROT_DIRTY)
 		set |= KVM_PTE_LEAF_ATTR_LO_S2_S2AP_W;

 	if (prot & KVM_PGTABLE_PROT_X) {
diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
index c21a7763d9de..a399b2445173 100644
--- a/arch/arm64/kvm/mmu.c
+++ b/arch/arm64/kvm/mmu.c
@@ -1302,7 +1302,9 @@ int kvm_phys_addr_ioremap(struct kvm *kvm, phys_addr_t guest_ipa,
 	struct kvm_pgtable *pgt = mmu->pgt;
 	enum kvm_pgtable_prot prot = KVM_PGTABLE_PROT_DEVICE |
 				     KVM_PGTABLE_PROT_R |
-				     (writable ? KVM_PGTABLE_PROT_W : 0);
+				     (writable ?
+				      (KVM_PGTABLE_PROT_W | KVM_PGTABLE_PROT_DIRTY) :
+				      0);

 	if (kvm_vm_hyp_is_distrusting(kvm))
 		return -EPERM;
@@ -1684,7 +1686,7 @@ static enum kvm_pgtable_prot adjust_nested_fault_perms(struct kvm_s2_trans *nest
 						       enum kvm_pgtable_prot prot)
 {
 	if (!kvm_s2_trans_writable(nested))
-		prot &= ~KVM_PGTABLE_PROT_W;
+		prot &= ~(KVM_PGTABLE_PROT_W | KVM_PGTABLE_PROT_DIRTY);
 	if (!kvm_s2_trans_readable(nested))
 		prot &= ~KVM_PGTABLE_PROT_R;

@@ -1786,7 +1788,7 @@ static int gmem_abort(const struct kvm_s2_fault_desc *s2fd,
 	}

 	if (!(s2fd->memslot->flags & KVM_MEM_READONLY))
-		prot |= KVM_PGTABLE_PROT_W;
+		prot |= KVM_PGTABLE_PROT_W | KVM_PGTABLE_PROT_DIRTY;

 	if (s2fd->nested)
 		prot = adjust_nested_fault_perms(s2fd->nested, prot);
@@ -1832,7 +1834,7 @@ static int gmem_abort(const struct kvm_s2_fault_desc *s2fd,
 	kvm_fault_unlock(kvm);
 	kfree(mapping);

-	if ((prot & KVM_PGTABLE_PROT_W) && !ret)
+	if ((prot & KVM_PGTABLE_PROT_DIRTY) && !ret)
 		mark_page_dirty_in_slot(kvm, s2fd->memslot, canonical_gfn);

 	if (ret == -EAGAIN)
@@ -2110,10 +2112,17 @@ static int kvm_s2_fault_compute_prot(const struct kvm_s2_fault_desc *s2fd,

 	*prot = KVM_PGTABLE_PROT_R;

-	if (s2vi->map_writable && (s2vi->device ||
-				   !memslot_is_logging(s2fd->memslot) ||
-				   kvm_s2_fault_is_write(s2fd)))
-		*prot |= KVM_PGTABLE_PROT_W;
+	if (s2vi->map_writable) {
+		if (s2vi->device || !memslot_is_logging(s2fd->memslot) ||
+		    kvm_s2_fault_is_write(s2fd)) {
+			*prot |= KVM_PGTABLE_PROT_W | KVM_PGTABLE_PROT_DIRTY;
+		} else if (kvm_supports_hafdbs()) {
+			/* Logging read fault: map writable-clean. */
+			*prot |= KVM_PGTABLE_PROT_W;
+		}
+
+		/* Without HAFDBS a logging read fault stays read-only. */
+	}

 	if (s2fd->nested)
 		*prot = adjust_nested_fault_perms(s2fd->nested, *prot);
@@ -2147,6 +2156,7 @@ static int kvm_s2_fault_map(const struct kvm_s2_fault_desc *s2fd,
 {
 	enum kvm_pgtable_walk_flags flags = KVM_PGTABLE_WALK_SHARED;
 	struct kvm_guest_s2_mapping *mapping = NULL;
+	bool dirty = prot & KVM_PGTABLE_PROT_DIRTY;
 	bool writable = prot & KVM_PGTABLE_PROT_W;
 	struct kvm *kvm = s2fd->vcpu->kvm;
 	phys_addr_t canonical_ipa;
@@ -2234,7 +2244,7 @@ static int kvm_s2_fault_map(const struct kvm_s2_fault_desc *s2fd,
 	kfree(mapping);

 	/* Mark the page dirty only if the fault is handled successfully. */
-	if (writable && !ret)
+	if (dirty && !ret)
 		mark_page_dirty_in_slot(kvm, s2fd->memslot,
 					gpa_to_gfn(canonical_ipa));

diff --git a/arch/arm64/kvm/nested.c b/arch/arm64/kvm/nested.c
index 98ab98615d73..f0b137add680 100644
--- a/arch/arm64/kvm/nested.c
+++ b/arch/arm64/kvm/nested.c
@@ -382,6 +382,7 @@ static int walk_nested_s2_pgd(struct kvm_vcpu *vcpu, phys_addr_t ipa,
 		(ipa & GENMASK_ULL(addr_bottom - 1, 0));
 	out->output = paddr;
 	out->block_size = 1UL << ((3 - level) * stride + wi->pgshift);
+	/* L1 keeps the legacy encoding, where S2AP[1] is the write bit. */
 	out->readable = desc & KVM_PTE_LEAF_ATTR_LO_S2_S2AP_R;
 	out->writable = desc & KVM_PTE_LEAF_ATTR_LO_S2_S2AP_W;
 	out->level = level;
diff --git a/arch/arm64/kvm/ptdump.c b/arch/arm64/kvm/ptdump.c
index 9f0aebacea5b..2b95ee389de9 100644
--- a/arch/arm64/kvm/ptdump.c
+++ b/arch/arm64/kvm/ptdump.c
@@ -26,7 +26,7 @@ struct kvm_ptdump_guest_state {
 	struct ptdump_pg_level	level[KVM_PGTABLE_MAX_LEVELS];
 };

-static const struct ptdump_prot_bits stage2_pte_bits[] = {
+static struct ptdump_prot_bits stage2_pte_bits[] = {
 	{
 		.mask	= PTE_VALID,
 		.val	= PTE_VALID,
@@ -40,11 +40,17 @@ static const struct ptdump_prot_bits stage2_pte_bits[] = {
 		.clear	= " ",
 	},
 	{
-		.mask	= KVM_PTE_LEAF_ATTR_LO_S2_S2AP_W,
-		.val	= KVM_PTE_LEAF_ATTR_LO_S2_S2AP_W,
+		.mask	= KVM_PTE_LEAF_ATTR_HI_S2_DBM,
+		.val	= KVM_PTE_LEAF_ATTR_HI_S2_DBM,
 		.set	= "W",
 		.clear	= " ",
 	},
+	{
+		.mask	= KVM_PTE_LEAF_ATTR_LO_S2_S2AP_W,
+		.val	= KVM_PTE_LEAF_ATTR_LO_S2_S2AP_W,
+		.set	= "D",
+		.clear	= "C",
+	},
 	{
 		.mask	= KVM_PTE_LEAF_ATTR_HI_S2_XN,
 		.val	= 0b00UL << __bf_shf(KVM_PTE_LEAF_ATTR_HI_S2_XN),
@@ -99,8 +105,21 @@ static int kvm_ptdump_build_levels(struct ptdump_pg_level *level, u32 start_lvl)
 		return -EINVAL;

 	mask = 0;
-	for (i = 0; i < ARRAY_SIZE(stage2_pte_bits); i++)
+	for (i = 0; i < ARRAY_SIZE(stage2_pte_bits); i++) {
+		/*
+		 * Without FEAT_HAFDBS, S2AP[1] is the write permission,
+		 * so relabel that entry.  The entry is found by mask
+		 * rather than position, and the DBM entry needs no
+		 * change, as the bit is RES0 and never set.
+		 */
+		if (!kvm_supports_hafdbs() &&
+		    stage2_pte_bits[i].mask ==
+		    KVM_PTE_LEAF_ATTR_LO_S2_S2AP_W) {
+			stage2_pte_bits[i].set = "W";
+			stage2_pte_bits[i].clear = " ";
+		}
 		mask |= stage2_pte_bits[i].mask;
+	}

 	for (i = start_lvl; i < KVM_PGTABLE_MAX_LEVELS; i++) {
 		snprintf(level[i].name, sizeof(level[i].name), "%u", i);
--
2.33.0

