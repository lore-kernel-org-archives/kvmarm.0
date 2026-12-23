Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996770;
	b=hkBP9dvRYe6n9CJxUc8il74RrP5xrjQrJDGfMLMlF/tCSAq21EsXUNTB7R63HTLSCaof
	 EPMQXmYn4r+UcZUJCHg3eD8SIV/GfyK2wuf6Ilm3uAHeQxmE1wMYik0QzK8JKbgO4MHio
	 NhEEkOnpkfk0cCvY79mLKNvhrulWDtoHLW/LX0om9Je7mSx6KxDIr8zV/JKrBEy+84RIQ
	 VcYawDY0wiggkELngkLfg5zVk7ULubRzATDd86q0qyQ/xeNEvSDr3lvwI6kcUys5K1y4K
	 QgjFs0mKTycjyDJccujPaL4Whx2NZe5Rw3TJfNCD44XC+h6enLp9319qWPrBVVebV5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996770;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=WYJfj+ikMSzswedMQx3TlSVDDmCX1GGQrBcFKe2F9mo=;
	b=qeFIpKwcXeNfFCoub7EdoUYeOTuZeop/XOuDOjZSB3FiSawcfTmT+3y7J9fa0E3XG8dt
	 fQFiM8YfHd9iJgBQQ2wx31gFS1WTCnE9riKq905TX/0hOsYNvKzs7GJESCiK0MB/FSPj2
	 h00n9nLpTn9WQrug0J8HsiJG4gHcnNgfJoX0YjowvXk5PWjBhnD0CIh+EQRYQmYiu9u5a
	 sdhM0CFOQF9/aKqlrMMzHfbNMOew7XYN3tWGZE6Yir3PD8ABu/d0LnfJg1znIJVvYPX5r
	 ZSaAA6UxIoWzpKH4qrY59DGRYj/0/s4gE14Y90l88H9WSoa5ZnWyMoyLdJgnmFG5psg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=x8y3xL4Y;
	arc=none smtp.remote-ip=113.46.200.221
Received: from canpmsgout06.his.huawei.com (canpmsgout06.his.huawei.com [113.46.200.221])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7401560A263B
	for <kvmarm@lists.linux.dev>; Wed, 23 Dec 2026 03:32:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7401560A263B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=x8y3xL4Y
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=WYJfj+ikMSzswedMQx3TlSVDDmCX1GGQrBcFKe2F9mo=;
	b=x8y3xL4YV+/WmOBgYeb1iUCpApkyliNXAtvwcsXWoQBq5CWuhnoDPt6XYaUH39my9k++NfhmY
	rxj7l8qdc5Fz8GjvVB6m3ENKdGBlN1uRGfXEEWVC+jERQezBWE4+sSl5wszkrog6ALDl7SjtX8l
	VFoEXL+v3RKxUnilL7z/X+8=
Received: from mail.maildlp.com (unknown [172.19.163.0])
	by canpmsgout06.his.huawei.com (SkyGuard) with ESMTPS id 4jvHb23k2rzRhSB;
	Wed, 23 Dec 2026 11:31:10 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id 9684C4057A;
	Wed, 23 Dec 2026 11:32:47 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:32:45 +0800
From: Kunkun Jiang <jiangkunkun@huawei.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, Fuad
 Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, Steffen Eiden
	<seiden@linux.ibm.com>, Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu
	<yuzenghui@huawei.com>, Paolo Bonzini <pbonzini@redhat.com>, Sean
 Christopherson <seanjc@google.com>, Will Deacon <will@kernel.org>
CC: <kvmarm@lists.linux.dev>, <linux-arm-kernel@lists.infradead.org>,
	<kvm@vger.kernel.org>, <xiexiaodong16@huawei.com>, <chenlijun42@huawei.com>,
	<liangjiechao@huawei.com>, <huyuyi1@huawei.com>, <lutong14@huawei.com>,
	<yangqinxiong@huawei.com>, <wanghaibin.wang@huawei.com>,
	<wangyanan55@huawei.com>, Kunkun Jiang <jiangkunkun@huawei.com>
Subject: [RFC PATCH 75/86] KVM: arm64: pvm: Scope shadow TLB invalidation to the affected contexts
Date: Wed, 23 Dec 2026 11:29:23 +0800
Message-ID: <20261223032939.2588-76-jiangkunkun@huawei.com>
X-Mailer: git-send-email 2.50.1.windows.1
In-Reply-To: <20261223032939.2588-1-jiangkunkun@huawei.com>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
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
X-ClientProxiedBy: kwepems100001.china.huawei.com (7.221.188.238) To
 whupemk300006.china.huawei.com (7.152.184.9)

A user or identity shadow has a private hardware ASID, so a leaf can
be invalidated by VA and ASID with VAE1IS. A shared kernel leaf can be
cached under several ASIDs. Use VAAE1IS to invalidate it across all
ASIDs (DDI0487M.c C5.5.60 and C5.5.54).

When retiring a subtree, cover intermediate translations as well as
leaves. Use RVAE1IS (DDI0487M.c C5.5.36) for private level 1 and 2
subtrees when available and fall back to a context flush otherwise.

Complete broadcast invalidations before releasing page-table
references. A leaf permission grant can use local invalidation because
a remote CPU can at worst fault on the old, stricter permissions.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/kvm/hyp/pgtable.c |   8 ++-
 arch/arm64/kvm/hyp/vhe/tlb.c |  20 ++++---
 arch/arm64/kvm/pvm/mmu.c     |   1 +
 arch/arm64/kvm/pvm/tlbi.c    | 101 +++++++++++++++++++++++++++++++++++
 arch/arm64/kvm/pvm/tlbi.h    |   5 ++
 5 files changed, 126 insertions(+), 9 deletions(-)

diff --git a/arch/arm64/kvm/hyp/pgtable.c b/arch/arm64/kvm/hyp/pgtable.c
index e520fd8f237e..1dce1b8d2253 100644
--- a/arch/arm64/kvm/hyp/pgtable.c
+++ b/arch/arm64/kvm/hyp/pgtable.c
@@ -15,6 +15,7 @@
 #include <asm/memory.h>
 #include <asm/stage2_pgtable.h>
 
+#include "../pvm/tlbi.h"
 
 struct kvm_pgtable_walk_data {
 	struct kvm_pgtable_walker	*walker;
@@ -977,8 +978,11 @@ static void stage2_unmap_put_pte(const struct kvm_pgtable_visit_ctx *ctx,
 		kvm_clear_pte(ctx->ptep);
 
 		if (kvm_pte_table(ctx->old, ctx->level)) {
-			kvm_call_hyp(__kvm_tlb_flush_vmid_ipa, mmu, ctx->addr,
-				     TLBI_TTL_UNKNOWN);
+			if (is_pvm_mode())
+				kvm_pvm_flush_shadow_tlb_ipa(mmu, ctx->addr, ctx->level);
+			else
+				kvm_call_hyp(__kvm_tlb_flush_vmid_ipa, mmu, ctx->addr,
+					     TLBI_TTL_UNKNOWN);
 		} else if (!stage2_unmap_defer_tlb_flush(pgt)) {
 			kvm_call_hyp(__kvm_tlb_flush_vmid_ipa, mmu, ctx->addr,
 				     ctx->level);
diff --git a/arch/arm64/kvm/hyp/vhe/tlb.c b/arch/arm64/kvm/hyp/vhe/tlb.c
index d6ecc65fb54a..1728fd4aa6b6 100644
--- a/arch/arm64/kvm/hyp/vhe/tlb.c
+++ b/arch/arm64/kvm/hyp/vhe/tlb.c
@@ -11,6 +11,8 @@
 #include <asm/tlbflush.h>
 #include <asm/virt.h>
 
+#include "../../pvm/tlbi.h"
+
 struct tlb_inv_context {
 	struct kvm_s2_mmu	*mmu;
 	unsigned long		flags;
@@ -104,7 +106,7 @@ void __kvm_tlb_flush_vmid_ipa(struct kvm_s2_mmu *mmu,
 	struct tlb_inv_context cxt;
 
 	if (is_pvm_mode()) {
-		pvm_tlb_flush_all();
+		kvm_pvm_flush_shadow_tlb_ipa(mmu, ipa, level);
 		return;
 	}
 
@@ -140,10 +142,7 @@ void __kvm_tlb_flush_vmid_ipa_nsh(struct kvm_s2_mmu *mmu,
 	struct tlb_inv_context cxt;
 
 	if (is_pvm_mode()) {
-		dsb(nshst);
-		__tlbi(vmalle1);
-		dsb(nsh);
-		isb();
+		kvm_pvm_flush_shadow_tlb_ipa_nsh(mmu, ipa, level);
 		return;
 	}
 
@@ -180,7 +179,11 @@ void __kvm_tlb_flush_vmid_range(struct kvm_s2_mmu *mmu,
 	unsigned long stride;
 
 	if (is_pvm_mode()) {
-		pvm_tlb_flush_all();
+		/* A main-MMU range is a GFN request, not a single shadow VA. */
+		if (mmu == &mmu->arch->mmu)
+			pvm_tlb_flush_all();
+		else
+			kvm_pvm_flush_shadow_tlb(mmu);
 		return;
 	}
 
@@ -212,7 +215,10 @@ void __kvm_tlb_flush_vmid(struct kvm_s2_mmu *mmu)
 	struct tlb_inv_context cxt;
 
 	if (is_pvm_mode()) {
-		pvm_tlb_flush_all();
+		if (mmu == &mmu->arch->mmu)
+			pvm_tlb_flush_all();
+		else
+			kvm_pvm_flush_shadow_tlb(mmu);
 		return;
 	}
 
diff --git a/arch/arm64/kvm/pvm/mmu.c b/arch/arm64/kvm/pvm/mmu.c
index ccbcbae84766..07ba6627ff8b 100644
--- a/arch/arm64/kvm/pvm/mmu.c
+++ b/arch/arm64/kvm/pvm/mmu.c
@@ -424,6 +424,7 @@ static void pvm_unmap_mmu(struct kvm_pvm_mmu *mmu, bool may_block)
 		kvm_stage2_unmap_range(&mmu->mmu, 0,
 				   BIT_ULL(mmu->mmu.pgt->ia_bits), may_block);
 	}
+	kvm_pvm_flush_shadow_tlb(&mmu->mmu);
 }
 
 static bool pvm_key_matches(struct kvm_pvm_mmu *mmu, bool kernel, u64 tcr,
diff --git a/arch/arm64/kvm/pvm/tlbi.c b/arch/arm64/kvm/pvm/tlbi.c
index 64db0f0940c4..ad2dbf1435fd 100644
--- a/arch/arm64/kvm/pvm/tlbi.c
+++ b/arch/arm64/kvm/pvm/tlbi.c
@@ -21,6 +21,17 @@ static u64 pvm_tlbi_operand(u64 addr, u16 asid)
 	return ((addr >> 12) & GENMASK_ULL(43, 0)) | ((u64)asid << 48);
 }
 
+/* Private ASIDs do not use the host KPTI user-ASID pairing. */
+static void pvm_vae1is(u64 arg)
+{
+	__tlbi(vae1is, arg);
+}
+
+static void pvm_rvae1is(u64 arg)
+{
+	__tlbi(rvae1is, arg);
+}
+
 void kvm_pvm_flush_tlb_asid(u16 asid)
 {
 	dsb(ishst);
@@ -28,6 +39,96 @@ void kvm_pvm_flush_tlb_asid(u16 asid)
 	__tlbi_sync_s1ish_kernel();
 }
 
+static u16 pvm_mmu_asid(struct kvm_s2_mmu *mmu)
+{
+	struct kvm *kvm = kvm_s2_mmu_to_kvm(mmu);
+
+	if (mmu == &kvm->arch.mmu)
+		return kvm->arch.identity_shadow_asid;
+	return container_of(mmu, struct kvm_pvm_mmu, mmu)->shadow_asid;
+}
+
+static bool pvm_mmu_is_kernel(struct kvm_s2_mmu *mmu)
+{
+	struct kvm *kvm = kvm_s2_mmu_to_kvm(mmu);
+
+	return mmu != &kvm->arch.mmu &&
+	       container_of(mmu, struct kvm_pvm_mmu, mmu)->kern_pgd;
+}
+
+void kvm_pvm_flush_shadow_tlb(struct kvm_s2_mmu *mmu)
+{
+	if (pvm_mmu_is_kernel(mmu)) {
+		dsb(ishst);
+		__tlbi(vmalle1is);
+		__tlbi_sync_s1ish_kernel();
+		isb();
+	} else {
+		kvm_pvm_flush_tlb_asid(pvm_mmu_asid(mmu));
+	}
+}
+
+/**
+ * kvm_pvm_flush_shadow_tlb_ipa() - Invalidate a shadow mapping or subtree
+ * @mmu: Shadow translation context owning the mapping.
+ * @addr: Address within the shadow mapping being invalidated.
+ * @level: Level of the removed shadow page-table descriptor.
+ *
+ * For a table descriptor, use @level to determine the subtree's address
+ * range, not as a hardware TTL hint. Range invalidation must cover all
+ * translation levels, including cached intermediate walks. Fall back to
+ * context invalidation when range maintenance is unavailable or unsuitable.
+ * Complete the broadcast invalidation before returning so the caller can
+ * release the affected page-table references.
+ */
+void kvm_pvm_flush_shadow_tlb_ipa(struct kvm_s2_mmu *mmu, u64 addr, int level)
+{
+	if (level != KVM_PGTABLE_LAST_LEVEL) {
+		if (!pvm_mmu_is_kernel(mmu) && (level == 1 || level == 2) &&
+		    system_supports_tlb_range()) {
+			u64 size = kvm_granule_size(level);
+			u64 start = ALIGN_DOWN(addr, size);
+
+			dsb(ishst);
+			/* Invalidate intermediate walks as well as the retired leaves. */
+			__flush_tlb_range_op(pvm_vae1is, pvm_rvae1is, start, size >> PAGE_SHIFT,
+					     PAGE_SIZE, pvm_mmu_asid(mmu), TLBI_TTL_UNKNOWN, false);
+			__tlbi_sync_s1ish_kernel();
+			return;
+		}
+		kvm_pvm_flush_shadow_tlb(mmu);
+		return;
+	}
+	dsb(ishst);
+	if (pvm_mmu_is_kernel(mmu)) {
+		/* The software walker uses a folded TTBR1 address. */
+		addr = sign_extend64(addr, PVM_SHADOW_S1_VA_BITS - 1);
+		__tlbi(vaae1is, pvm_tlbi_operand(addr, 0));
+	} else {
+		__tlbi(vae1is, pvm_tlbi_operand(addr, pvm_mmu_asid(mmu)));
+	}
+	__tlbi_sync_s1ish_kernel();
+}
+
+void kvm_pvm_flush_shadow_tlb_ipa_nsh(struct kvm_s2_mmu *mmu, u64 addr, int level)
+{
+	/* Permission grants may leave other CPUs to fault on their old permissions. */
+	if (level != KVM_PGTABLE_LAST_LEVEL) {
+		kvm_pvm_flush_shadow_tlb_ipa(mmu, addr, level);
+		return;
+	}
+
+	dsb(nshst);
+	if (pvm_mmu_is_kernel(mmu)) {
+		addr = sign_extend64(addr, PVM_SHADOW_S1_VA_BITS - 1);
+		__tlbi(vaae1, pvm_tlbi_operand(addr, 0));
+	} else {
+		__tlbi(vae1, pvm_tlbi_operand(addr, pvm_mmu_asid(mmu)));
+	}
+	dsb(nsh);
+	isb();
+}
+
 int kvm_pvm_emulate_tlbi(struct kvm_vcpu *vcpu, u32 insn)
 {
 	u32 crm = sys_reg_CRm(insn);
diff --git a/arch/arm64/kvm/pvm/tlbi.h b/arch/arm64/kvm/pvm/tlbi.h
index 0c4bb3c04167..258b4ea31018 100644
--- a/arch/arm64/kvm/pvm/tlbi.h
+++ b/arch/arm64/kvm/pvm/tlbi.h
@@ -11,7 +11,12 @@
 
 struct kvm_vcpu;
 
+struct kvm_s2_mmu;
+
 void kvm_pvm_flush_tlb_asid(u16 asid);
+void kvm_pvm_flush_shadow_tlb(struct kvm_s2_mmu *mmu);
+void kvm_pvm_flush_shadow_tlb_ipa(struct kvm_s2_mmu *mmu, u64 addr, int level);
+void kvm_pvm_flush_shadow_tlb_ipa_nsh(struct kvm_s2_mmu *mmu, u64 addr, int level);
 
 /*
  * Validate base EL1 operations and perform conservative full invalidation.
