Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996790;
	b=OzPLxbFMHh/yK9ve/VvRvFbUEoYRQh//4+fYUYftKp60slGXJBHkXFTlGcAEewjsu9pw
	 8FETTkYGYvY1+vM0UKxb8J3Mj2/jErwDFaUUmQyxSz0XSQ0VM7v2xJpQKAk0HcA6w9/VD
	 2HdMs1bYf1xNyaZln+9pEcwyZatxoK1xQ0cXsPpkPWnP0D4dNMfcTqKOrHqEUAk6v+vY3
	 l1ngRQdayDzYlEEGQM7CzOFWhidlEzGfoVWo1+93kkr0MuXWReWGdYgSEfdm5MXG2lnSP
	 IcjJPaARDEwxU/t4FyTFuqeGZ2TAv5QMCcy5VBYjnB0D7bJTKcpgdadh2YKLydFKeWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996790;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=kraxM0lV2IY2k3fbes0zwoJ8OC1Q1CV1L6s69K5uhaI=;
	b=Pdo7U5i/5AJJs81R+7Fhi+rT7V1fTMPjMnPbPZwF9vyRAXyJsK9Ba3LH1LLxe+L7pRmb
	 KhEytDfxCh1sa5BohflWORxVb5A6lIHjH1fIZ+0HcBR1IUmwnOgeddspzbDVWHB0R/QlL
	 Odt5kFOTRGZy28ekqqx/fZWUxsZ65fbNunhfIdMkSPO/JNJCDXf/vwAixoSUG9hdA5plX
	 jlxO6l8EJaiKzAGzKl3dzHpVZjL5d297aYAKZhjOXL4W32XjYYMD4qro7i3rk6D1ggdVe
	 RIIVxvPuJbpLhA0eoCwUE0nnlWCLOmn4dkCpcndncv2d9pnUAYFjwCjW7h2OfvLh6Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=nVZUzuSF;
	arc=none smtp.remote-ip=113.46.200.221
Received: from canpmsgout06.his.huawei.com (canpmsgout06.his.huawei.com [113.46.200.221])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E46FE606ADFA
	for <kvmarm@lists.linux.dev>; Wed, 23 Dec 2026 03:33:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E46FE606ADFA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=nVZUzuSF
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=kraxM0lV2IY2k3fbes0zwoJ8OC1Q1CV1L6s69K5uhaI=;
	b=nVZUzuSFIfu49jvUgKwTjYGYVSqZOTPvmaR1hVuJUljNAYYpvkkiVN5GVXrAMKQT1PNEHF/o2
	zlGbh+fIrS4yzMTwSl49gPD3botJPiFL7I1XoFPVqT7wOaaV2u59GlLKvErpPCuLGPsgsmkBFlC
	cPKsiXcvEWo+iKut+fq9Ok8=
Received: from mail.maildlp.com (unknown [172.19.162.197])
	by canpmsgout06.his.huawei.com (SkyGuard) with ESMTPS id 4jvHbQ07rbzRhRy;
	Wed, 23 Dec 2026 11:31:30 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id 197574057D;
	Wed, 23 Dec 2026 11:33:07 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:33:04 +0800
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
Subject: [RFC PATCH 84/86] KVM: arm64: pvm: Emulate range and Outer Shareable TLBIs
Date: Wed, 23 Dec 2026 11:29:32 +0800
Message-ID: <20261223032939.2588-85-jiangkunkun@huawei.com>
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

A value of 1 in ID_AA64ISAR0_EL1.TLB advertises Outer Shareable TLBIs.
A value of 2 adds range TLBIs (DDI0487M.c D24.2.83). Cap the field at
2 and check the guest-visible value when decoding each instruction.

For a 4 KiB granule, BaseADDR, SCALE and NUM give the interval to
invalidate (DDI0487M.c C5.5.36 and C5.5.30). Apply the single-address
ASID rules to ranges, including Outer Shareable ranges. Shared kernel
addresses still require invalidation across ASIDs.

Widen the walk for block or contiguous mappings. Fall back to full
shadow invalidation for unsupported granules, intervals that cannot be
bounded and non-range Outer Shareable operations.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/kvm/pvm/mmu.c  | 19 +++++++--
 arch/arm64/kvm/pvm/mmu.h  |  2 +
 arch/arm64/kvm/pvm/tlbi.c | 87 +++++++++++++++++++++++++++++++++++++--
 arch/arm64/kvm/pvm/tlbi.h |  4 +-
 arch/arm64/kvm/sys_regs.c |  2 +
 5 files changed, 106 insertions(+), 8 deletions(-)

diff --git a/arch/arm64/kvm/pvm/mmu.c b/arch/arm64/kvm/pvm/mmu.c
index 1e617834f919..92d72cb9ccf2 100644
--- a/arch/arm64/kvm/pvm/mmu.c
+++ b/arch/arm64/kvm/pvm/mmu.c
@@ -905,14 +905,22 @@ void kvm_pvm_unmap_shadow_asid(struct kvm *kvm, u16 asid)
 	kfree(batch);
 }
 
-void kvm_pvm_unmap_shadow_va(struct kvm *kvm, u64 addr, u16 asid)
+void kvm_pvm_unmap_shadow_range_asid(struct kvm *kvm, u64 addr, u64 size,
+				     u16 asid)
 {
 	struct kvm_arch *arch = &kvm->arch;
 	size_t i;
 
 	lockdep_assert_held_write(&kvm->mmu_lock);
+	if (!size || addr > PVM_SHADOW_S1_ADDR_MASK ||
+	    size - 1 > PVM_SHADOW_S1_ADDR_MASK - addr ||
+	    (addr < PVM_SHADOW_S1_KERNEL_BASE &&
+	     addr + size > PVM_SHADOW_S1_KERNEL_BASE)) {
+		kvm_pvm_unmap_shadows(kvm, true);
+		return;
+	}
 	if (addr >= PVM_SHADOW_S1_KERNEL_BASE) {
-		kvm_pvm_unmap_shadow_range(kvm, addr, PAGE_SIZE);
+		kvm_pvm_unmap_shadow_range(kvm, addr, size);
 		return;
 	}
 	arch->invalidating++;
@@ -922,12 +930,17 @@ void kvm_pvm_unmap_shadow_va(struct kvm *kvm, u64 addr, u16 asid)
 		enum kvm_pgtable_prot keep = pvm_asid_matches(user, asid) ? 0 :
 						 KVM_PGTABLE_PROT_PVM_NONGLOBAL;
 
-		pvm_unmap_selected(user, addr, PAGE_SIZE, keep, NULL);
+		pvm_unmap_selected(user, addr, size, keep, NULL);
 	}
 	arch->invalidate_seq++;
 	arch->invalidating--;
 }
 
+void kvm_pvm_unmap_shadow_va(struct kvm *kvm, u64 addr, u16 asid)
+{
+	kvm_pvm_unmap_shadow_range_asid(kvm, addr, PAGE_SIZE, asid);
+}
+
 static int pvm_check_empty_leaf(const struct kvm_pgtable_visit_ctx *ctx,
 				enum kvm_pgtable_walk_flags visit)
 {
diff --git a/arch/arm64/kvm/pvm/mmu.h b/arch/arm64/kvm/pvm/mmu.h
index 2a6df69a2713..f869c6e0852d 100644
--- a/arch/arm64/kvm/pvm/mmu.h
+++ b/arch/arm64/kvm/pvm/mmu.h
@@ -122,6 +122,8 @@ void kvm_pvm_unmap_shadows(struct kvm *kvm, bool may_block);
 void kvm_pvm_unmap_shadow_range(struct kvm *kvm, u64 addr, u64 size);
 void kvm_pvm_unmap_shadow_asid(struct kvm *kvm, u16 asid);
 void kvm_pvm_unmap_shadow_va(struct kvm *kvm, u64 addr, u16 asid);
+void kvm_pvm_unmap_shadow_range_asid(struct kvm *kvm, u64 addr, u64 size,
+				     u16 asid);
 int kvm_pvm_vcpu_select_mmu(struct kvm_vcpu *vcpu, bool may_block);
 int kvm_pvm_select_private_kernel(struct kvm_vcpu *vcpu, unsigned long shadow_seq,
 				  unsigned long walk_seq);
diff --git a/arch/arm64/kvm/pvm/tlbi.c b/arch/arm64/kvm/pvm/tlbi.c
index e778f29172c7..4518f4ca9627 100644
--- a/arch/arm64/kvm/pvm/tlbi.c
+++ b/arch/arm64/kvm/pvm/tlbi.c
@@ -6,6 +6,7 @@
 
 #include <linux/sort.h>
 #include <linux/kvm_host.h>
+#include <linux/overflow.h>
 
 #include <asm/insn.h>
 #include <asm/kvm_emulate.h>
@@ -213,6 +214,8 @@ enum pvm_tlbi_op {
 	PVM_TLBI_ASID,
 	PVM_TLBI_VA_ASID,
 	PVM_TLBI_VA_ALL_ASIDS,
+	PVM_TLBI_RANGE_ASID,
+	PVM_TLBI_RANGE_ALL_ASIDS,
 };
 
 /*
@@ -220,7 +223,7 @@ enum pvm_tlbi_op {
  * variants. The backend conservatively broadcasts invalidation across vCPUs
  * and revokes all matching levels for each accepted variant.
  */
-static enum pvm_tlbi_op pvm_decode_tlbi(u32 insn)
+static enum pvm_tlbi_op pvm_decode_tlbi(u32 insn, u64 features)
 {
 	if (!aarch64_insn_is_tlbi(insn))
 		return PVM_TLBI_UNSUPPORTED;
@@ -242,20 +245,73 @@ static enum pvm_tlbi_op pvm_decode_tlbi(u32 insn)
 	case OP_TLBI_VAALE1:
 	case OP_TLBI_VAALE1IS:
 		return PVM_TLBI_VA_ALL_ASIDS;
+	case OP_TLBI_VMALLE1OS:
+		return features >= 1 ? PVM_TLBI_ALL :
+				       PVM_TLBI_UNSUPPORTED;
+	case OP_TLBI_ASIDE1OS:
+		return features >= 1 ? PVM_TLBI_ASID :
+				       PVM_TLBI_UNSUPPORTED;
+	case OP_TLBI_VAE1OS:
+	case OP_TLBI_VALE1OS:
+		return features >= 1 ? PVM_TLBI_VA_ASID :
+				       PVM_TLBI_UNSUPPORTED;
+	case OP_TLBI_VAAE1OS:
+	case OP_TLBI_VAALE1OS:
+		return features >= 1 ? PVM_TLBI_VA_ALL_ASIDS :
+				       PVM_TLBI_UNSUPPORTED;
+	case OP_TLBI_RVAE1:
+	case OP_TLBI_RVAE1IS:
+	case OP_TLBI_RVAE1OS:
+	case OP_TLBI_RVALE1:
+	case OP_TLBI_RVALE1IS:
+	case OP_TLBI_RVALE1OS:
+		return features >= 2 ? PVM_TLBI_RANGE_ASID :
+				       PVM_TLBI_UNSUPPORTED;
+	case OP_TLBI_RVAAE1:
+	case OP_TLBI_RVAAE1IS:
+	case OP_TLBI_RVAAE1OS:
+	case OP_TLBI_RVAALE1:
+	case OP_TLBI_RVAALE1IS:
+	case OP_TLBI_RVAALE1OS:
+		return features >= 2 ? PVM_TLBI_RANGE_ALL_ASIDS :
+				       PVM_TLBI_UNSUPPORTED;
 	default:
 		return PVM_TLBI_UNSUPPORTED;
 	}
 }
 
+static bool pvm_tlbi_range(u64 val, u64 tcr, u64 *start, u64 *size)
+{
+	u64 tg = FIELD_GET(GENMASK_ULL(47, 46), val);
+	u64 scale = FIELD_GET(GENMASK_ULL(45, 44), val);
+	u64 num = FIELD_GET(GENMASK_ULL(43, 39), val);
+	u64 base, last;
+
+	/* Fall back to a full invalidation for unsupported encodings. */
+	if (tg != TLBI_TTL_TG_4K || (tcr & BIT_ULL(59)))
+		return false;
+	base = sign_extend64((val & GENMASK_ULL(36, 0)) << PAGE_SHIFT,
+			     36 + PAGE_SHIFT);
+	*size = (num + 1) << (5 * scale + 1 + PAGE_SHIFT);
+	if (check_add_overflow(base, *size - 1, &last))
+		return false;
+
+	/* Complex guest leaves are covered by the context tlbi_broad flag. */
+	*start = base & PVM_SHADOW_S1_ADDR_MASK;
+	return *size && *size - 1 <= PVM_SHADOW_S1_ADDR_MASK - *start;
+}
+
 int kvm_pvm_emulate_tlbi(struct kvm_vcpu *vcpu, u32 insn)
 {
 	enum pvm_tlbi_op op;
-	u64 val, addr;
+	u64 val, addr, size, features;
 
 	if (!is_pvm_mode() || !vcpu_mode_priv(vcpu))
 		return 0;
 
-	op = pvm_decode_tlbi(insn);
+	features = kvm_read_vm_id_reg(vcpu->kvm, SYS_ID_AA64ISAR0_EL1);
+	features = FIELD_GET(ID_AA64ISAR0_EL1_TLB, features);
+	op = pvm_decode_tlbi(insn, features);
 	if (op == PVM_TLBI_UNSUPPORTED)
 		return 0;
 
@@ -263,6 +319,18 @@ int kvm_pvm_emulate_tlbi(struct kvm_vcpu *vcpu, u32 insn)
 	addr = kvm_pvm_shadow_s1_addr(val << 12);
 	/* Revoke software mappings too, or hardware can refill stale translations. */
 	write_lock(&vcpu->kvm->mmu_lock);
+	/* Ordinary Outer Shareable forms still use complete shadow invalidation. */
+	switch (insn & GENMASK(20, 5)) {
+	case OP_TLBI_VMALLE1OS:
+	case OP_TLBI_ASIDE1OS:
+	case OP_TLBI_VAE1OS:
+	case OP_TLBI_VALE1OS:
+	case OP_TLBI_VAAE1OS:
+	case OP_TLBI_VAALE1OS:
+		kvm_pvm_unmap_shadows(vcpu->kvm, true);
+		goto out_unlock;
+	}
+
 	switch (op) {
 	case PVM_TLBI_VA_ASID:
 		kvm_pvm_unmap_shadow_va(vcpu->kvm, addr, val >> 48);
@@ -273,11 +341,24 @@ int kvm_pvm_emulate_tlbi(struct kvm_vcpu *vcpu, u32 insn)
 	case PVM_TLBI_ASID:
 		kvm_pvm_unmap_shadow_asid(vcpu->kvm, val >> 48);
 		break;
+	case PVM_TLBI_RANGE_ASID:
+	case PVM_TLBI_RANGE_ALL_ASIDS:
+		if (pvm_tlbi_range(val, ctxt_sys_reg(&vcpu->arch.ctxt, TCR_EL1),
+				   &addr, &size)) {
+			if (op == PVM_TLBI_RANGE_ASID)
+				kvm_pvm_unmap_shadow_range_asid(vcpu->kvm, addr, size,
+								val >> 48);
+			else
+				kvm_pvm_unmap_shadow_range(vcpu->kvm, addr, size);
+			break;
+		}
+		fallthrough;
 	case PVM_TLBI_ALL:
 	default:
 		kvm_pvm_unmap_shadows(vcpu->kvm, true);
 		break;
 	}
+out_unlock:
 	write_unlock(&vcpu->kvm->mmu_lock);
 	kvm_incr_pc(vcpu);
 	return 1;
diff --git a/arch/arm64/kvm/pvm/tlbi.h b/arch/arm64/kvm/pvm/tlbi.h
index 3be6cd2c68e0..f28573591433 100644
--- a/arch/arm64/kvm/pvm/tlbi.h
+++ b/arch/arm64/kvm/pvm/tlbi.h
@@ -23,8 +23,8 @@ void kvm_pvm_flush_shadow_tlb_ipa(struct kvm_s2_mmu *mmu, u64 addr, int level);
 void kvm_pvm_flush_shadow_tlb_ipa_nsh(struct kvm_s2_mmu *mmu, u64 addr, int level);
 
 /*
- * Decode base EL1 operations and perform shadow invalidation.
- * Range and Outer Shareable extensions are not accepted.
+ * Decode guest-visible EL1 TLBI forms and perform shadow invalidation.
+ * Unsupported operand layouts fall back to complete shadow invalidation.
  * Return one after shadow invalidation and PC advancement, or zero if rejected.
  * Call from a sleepable host context without mmu_lock held. This function
  * acquires mmu_lock, and the full unmap may drop the lock and reschedule.
diff --git a/arch/arm64/kvm/sys_regs.c b/arch/arm64/kvm/sys_regs.c
index 9fc2894dc40d..3855af5e34e0 100644
--- a/arch/arm64/kvm/sys_regs.c
+++ b/arch/arm64/kvm/sys_regs.c
@@ -2291,7 +2291,9 @@ static u64 pvm_filter_id_reg(u32 id, u64 val)
 		val = 0;
 		break;
 	case SYS_ID_AA64ISAR0_EL1:
+		field = min_t(u64, FIELD_GET(ID_AA64ISAR0_EL1_TLB, val), 2);
 		val &= ~(ID_AA64ISAR0_EL1_TLB | ID_AA64ISAR0_EL1_RES0);
+		val |= FIELD_PREP(ID_AA64ISAR0_EL1_TLB, field);
 		break;
 	case SYS_ID_AA64ISAR1_EL1:
 		val &= ~(GENMASK_ULL(63, 56) | ID_AA64ISAR1_EL1_SPECRES |
