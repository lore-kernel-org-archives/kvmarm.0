Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796048821;
	b=THZfQo9iuyJOeAETJMHT27TZ2BZkmSSIu7LbLn8DDBn9qtBdzatmAuI+REPl0DDR/REZ
	 VckKnckBznMMe+aSgrXj91g3jaj8SDX/IpZEQfi9ksPwFP7T/98sPhOw16GBj23RLZrcs
	 ytefAb5RxR+LxkzBvBoI+xaDP5YUypII2/Ca19lb1kRkBD8n2NtqV7lJ4ezLiF/FXLXvH
	 ocKR+FX0u5Af7t+wiTH3Ohqp0PIhqzR1s04SWS37ppVrDrIP18oKpZK+8idsCxfndRZ0V
	 yFUvEjNpoklvFvCSLa+BDps+ywtMULU4dd9XHWaDGq2FNzQBnsxh4ewH8FswLvD4YBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796048821;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=v04B2nWHFSOypxX3U9OhDg/AsIgnKnOYXCtAh9B1xLw=;
	b=Tg3JfGONMPealKXBYyFbjIToYai7cXFCQepUaqvrAxQBxqTzCBXW211h/WhkAxsHoprZ
	 8S/eId2myTKr5CBtPyoU8SR2JMCO5swsRzpErlXOlc94Cfa4ZzqUQZuI9pzR5FkDIiC8M
	 TbnGb8O3b24o7tzw/D+eQan2fcuhq/aMPOX0ZO7d10uJP1OewnmQojeB8vNtfydlM3XNP
	 ZXgb3SwLq2nWkNgp+YT6aQ2Vl5xi64GUC2z+pR3IitLBcGHMYfy03+3CPg9A0C0R70MBb
	 bnHmRiamcLEXNtfWNgosQxEET2H0f5aJLcfqLegskxXq29M38OAffG1piQ9ZqSqRdkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=bPRkQaIx;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2D2AC606A32F;
	Mon, 30 Nov 2026 14:26:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D2AC606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=bPRkQaIx
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id AA7711650;
	Mon, 30 Nov 2026 06:26:56 -0800 (PST)
Received: from e122027.arm.com (unknown [10.57.63.145])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 383A83F7D8;
	Mon, 30 Nov 2026 06:26:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796048819; bh=nj0ekVJSh1hE/G/r4U1rvAOQi4ocMq+J+jjssTiBSK4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=bPRkQaIxjFCy4f6U1CWZpBRk3SYXCVYufQTXWjm0Y4xZeGfKe0lGXhm1YZj4tQr8k
	 DC82CvF5JCikKO9fZL3QOsuu3iRSOc5Ii6g9Z2oRfmIXqipYc/ZFBLaEFwzq5R0gck
	 dT/zTjK/lnXoGMDs6aF9Ldz8QIIr1Ghz4GEGSya0=
From: Steven Price <steven.price@arm.com>
To: kvm@vger.kernel.org,
	kvmarm@lists.linux.dev
Cc: Suzuki K Poulose <suzuki.poulose@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Marc Zyngier <maz@kernel.org>,
	Will Deacon <will@kernel.org>,
	James Morse <james.morse@arm.com>,
	Oliver Upton <oliver.upton@linux.dev>,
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
	Steven Price <steven.price@arm.com>
Subject: [PATCH v5 11/11] KVM: arm64: CCA: Add Realm stage-2 MMU operations
Date: Mon, 30 Nov 2026 14:25:32 +0000
Message-ID: <20261130142534.219108-12-steven.price@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130142534.219108-1-steven.price@arm.com>
References: <20261130142534.219108-1-steven.price@arm.com>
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

From: Suzuki K Poulose <suzuki.poulose@arm.com>

Register the Realm stage-2 MMU operations now that the RMM mapping
and unmapping helpers are available. Route unmapping through the
RMM, and use the Realm-specific fault handler for Realm memory faults.

The RMM handles TLB invalidation when stage-2 mappings change, so
the host has no separate TLB flush to perform. Realm stage-2 does
not support access flags, including for shared IPAs.

Realm teardown destroys non-root RTTs through RMI, so the Realm
stage-2 destruction callback frees only the root RTT pages.

Signed-off-by: Suzuki K Poulose <suzuki.poulose@arm.com>
Signed-off-by: Steven Price <steven.price@arm.com>

---
Changes since v4:
- Omit Realm stage-2 debugfs dumps because the host cannot access RTTs.

Changes since v3:
- Register realm_mem_abort() as the Realm stage-2 fault handler.

Changes since v2:
- Move common stage-2 destruction dispatch to a separate patch;
  retain the Realm-specific destruction callback here.
---
 arch/arm64/kvm/mmu.c    | 47 +++++++++++++++++++++++++++++++++++++++--
 arch/arm64/kvm/ptdump.c |  4 ++--
 2 files changed, 47 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
index c64dbf947979..3bfbe3c99203 100644
--- a/arch/arm64/kvm/mmu.c
+++ b/arch/arm64/kvm/mmu.c
@@ -191,6 +191,12 @@ static int kvm_vm_flush_remote_tlbs(struct kvm *kvm)
 	return 0;
 }
 
+static int realm_flush_remote_tlbs(struct kvm *kvm)
+{
+	/* Nothing to do here, RMM does the job */
+	return 0;
+}
+
 /**
  * kvm_arch_flush_remote_tlbs() - flush all VM TLB entries for v7/8
  * @kvm:	pointer to kvm structure.
@@ -218,6 +224,13 @@ static int kvm_vm_flush_remote_tlbs_range(struct kvm *kvm,
 	return 0;
 }
 
+static int realm_flush_remote_tlbs_range(struct kvm *kvm,
+					 gfn_t gfn, u64 nr_pages)
+{
+	/* Nothing to do here, RMM does the job */
+	return 0;
+}
+
 int kvm_arch_flush_remote_tlbs_range(struct kvm *kvm,
 				     gfn_t gfn, u64 nr_pages)
 {
@@ -353,6 +366,15 @@ static void no_stage2_unmap_range(struct kvm_s2_mmu *mmu,
 {
 }
 
+static void realm_stage2_unmap_range(struct kvm_s2_mmu *mmu,
+				     phys_addr_t start, u64 size, bool may_block,
+				     enum kvm_gfn_range_filter filter)
+{
+	struct kvm *kvm = kvm_s2_mmu_to_kvm(mmu);
+
+	kvm_realm_unmap_range_filter(kvm, start, size, may_block, filter);
+}
+
 /*
  * Unmapping vs dcache management:
  *
@@ -1054,6 +1076,17 @@ static void pkvm_stage2_destroy(struct kvm_pgtable *pgt)
 	pkvm_pgtable_stage2_destroy_pgd(pgt);
 }
 
+static void realm_stage2_destroy(struct kvm_pgtable *pgt)
+{
+	/*
+	 * Realm RTTs are inaccessible to the host and may contain stale data
+	 * after the RMM has released them. The non-root RTTs are explicitly
+	 * destroyed through RMI before the RD is destroyed; only the root PGD
+	 * pages remain to be freed here.
+	 */
+	kvm_pgtable_stage2_destroy_pgd(pgt);
+}
+
 static void kvm_stage2_destroy(struct kvm_pgtable *pgt)
 {
 	struct kvm *kvm = kvm_s2_mmu_to_kvm(pgt->mmu);
@@ -2478,7 +2511,7 @@ static int kvm_vm_mem_abort(const struct kvm_s2_fault_desc *s2fd)
 		return user_mem_abort(s2fd, NULL, kvm_s2_fault_map);
 }
 
-static int __maybe_unused realm_mem_abort(const struct kvm_s2_fault_desc *s2fd)
+static int realm_mem_abort(const struct kvm_s2_fault_desc *s2fd)
 {
 	struct kvm *kvm = s2fd->vcpu->kvm;
 
@@ -3350,6 +3383,16 @@ static const struct kvm_vm_s2_ops kvm_default_vm_s2_ops = {
 	.vm_mem_abort			= kvm_vm_mem_abort,
 };
 
+static const struct kvm_vm_s2_ops realm_vm_s2_ops = {
+	.vm_stage2_destroy		= realm_stage2_destroy,
+	.vm_flush_remote_tlbs		= realm_flush_remote_tlbs,
+	.vm_flush_remote_tlbs_range	= realm_flush_remote_tlbs_range,
+	.vm_age_gfn			= no_age_gfn,
+	.vm_test_age_gfn		= no_age_gfn,
+	.vm_stage2_unmap_range		= realm_stage2_unmap_range,
+	.vm_mem_abort			= realm_mem_abort,
+};
+
 #define KVM_VM_S2_OPS(flavor, ops)		\
 		[(flavor)] = &(ops)
 
@@ -3358,7 +3401,7 @@ static const struct kvm_vm_s2_ops *arm64_vm_s2_ops[] = {
 	KVM_VM_S2_OPS(VM_NVHE, kvm_default_vm_s2_ops),
 	KVM_VM_S2_OPS(VM_PKVM, pkvm_vm_s2_ops),
 	KVM_VM_S2_OPS(VM_PROTECTED_PKVM, protected_pkvm_vm_s2_ops),
-	[VM_REALM] = NULL,
+	KVM_VM_S2_OPS(VM_REALM, realm_vm_s2_ops),
 };
 
 static int kvm_vm_init_vm_s2_ops(struct kvm *kvm)
diff --git a/arch/arm64/kvm/ptdump.c b/arch/arm64/kvm/ptdump.c
index 9f0aebacea5b..ec3acbefa1be 100644
--- a/arch/arm64/kvm/ptdump.c
+++ b/arch/arm64/kvm/ptdump.c
@@ -321,8 +321,8 @@ void kvm_nested_s2_ptdump_create_debugfs(struct kvm_s2_mmu *mmu, int idx)
 
 void kvm_s2_ptdump_create_debugfs(struct kvm *kvm)
 {
-	/* pKVM handles the page-tables in the hypervisor */
-	if (is_protected_kvm_enabled())
+	/* Protected VMs have stage-2 tables outside the host's access. */
+	if (kvm_vm_hyp_is_distrusting(kvm))
 		return;
 
 	debugfs_create_file("stage2_page_tables", 0400, kvm->debugfs_dentry,
-- 
2.43.0

