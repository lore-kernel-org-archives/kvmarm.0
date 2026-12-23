Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996677;
	b=21EXPt4ifZH6OWQo6G/UmAs+Yg+9YUG0sGNvexpvvpdSyDElFt8BZ37DSvTM3AQIvm8K
	 7aU8pj/1sw4RlIaF8E2dYGwYHjH3wUj1dOCERHN5937N0/qDoxc3+Uz3x7PYs+plWTn4A
	 cXm33ZCnnWKvoxHonjEF7yb4PdqPzY/fNw6+gii8pLwj9xnbtMGz4CQi4DEt65xPtUEOh
	 j9kNtOmX98av9PAOZq5KUgvW8U+OnPRNUq8udXRffzNMUkOOhwYX4D8ZCPikMFWAXwZv7
	 PqfzNQzNya5YLfuQf3h+VyinqrfDYnl5mnSHD0RXs4F/fiVIkQz5lUhOoBE23CJIeGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996677;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=7SXf0LWwMaGJnQkxgdjRrx0uEVeMlPUEQ4psALOpo+s=;
	b=BM0xBeBngXabs7oRmooBVVNwKLjSRbH9D/4QHlXs+JIJbBiyHKAha7wA3VVH4Zgtaenn
	 cYeeTPM46z0xCgvkIN2C2NJef+lxpdTjOY6ZfoIfzZ8Q/TEznnhr7iGNzOlpYfYMWSE3a
	 NbldIpKIbk+aV+NodkaLCdzI1WY4QtCLQhvzByu3HDdlH6YQS7stW0QGi1yqO0KOrdFO4
	 vHPNWC2bStH86L7GTgbL0R1gogAw1Ph8/SvzIEMUYbW9M1Dw8oZcLB9S7LH09XSuDyUr4
	 oealOmOAycCfqDW87RZRf6ZF3WkWGUjqOrljD02n2oNzUnlXfIeUl5O1KjTCiL3IozA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=Usan1dPY;
	arc=none smtp.remote-ip=113.46.200.221
Received: from canpmsgout06.his.huawei.com (canpmsgout06.his.huawei.com [113.46.200.221])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27E9F606A336
	for <kvmarm@lists.linux.dev>; Wed, 23 Dec 2026 03:31:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27E9F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=Usan1dPY
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=7SXf0LWwMaGJnQkxgdjRrx0uEVeMlPUEQ4psALOpo+s=;
	b=Usan1dPYa37y1nXBZPtrbDmidgbReL1v8mZCnCTDr3RkCUchzHFl34M18txxzLizcc6JLpPFZ
	sCGpsIvzEnxtWE7htw6EZkKkkTjHtuus6GNWfjjnZJG0iod3nxx7BYfwJB/MkzvATX8Ny4hvEAa
	YON05dWQGhs4f4A74KaZb/0=
Received: from mail.maildlp.com (unknown [172.19.162.197])
	by canpmsgout06.his.huawei.com (SkyGuard) with ESMTPS id 4jvHYF1qF5zRhRy;
	Wed, 23 Dec 2026 11:29:37 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id 551384057D;
	Wed, 23 Dec 2026 11:31:14 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:31:12 +0800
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
Subject: [RFC PATCH 32/86] KVM: arm64: pvm: Filter guest ID registers and userspace writes
Date: Wed, 23 Dec 2026 11:28:40 +0800
Message-ID: <20261223032939.2588-33-jiangkunkun@huawei.com>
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

From: Xiaodong Xie <xiexiaodong16@huawei.com>

PVM traps FPMR accesses from both guest modes. Hide FPMR and the FP8
features that depend on it.

Filter the AArch64 ID registers at VM initialization and on guest
reads. Clear TCRX and DoubleFault2 as the guest lacks TCR2_EL1 and the
EASE and NMEA controls in SCTLR2_EL1. Omit WFxT and ATS1A as PVM
emulates neither timed waits nor AT S1E1A.

Match the guest page table walker by capping PARange at 48 bits and
advertising only the 4 KiB stage-1 granule without LPA2 (DDI0487M.c
D24.2.87). Hide mixed-endian support at both guest ELs to match the
fixed byte order in SCTLR_EL1.

PVM supports only AArch64 guests without hardware debug. Return zero
for AArch32 ID registers and report the same no-debug encoding as
protected KVM. Read MPIDR_EL1 from the vCPU's saved affinity.

Privileged ID register reads trap at physical EL0. Emulate valid guest
EL1 reads and inject UNDEF for guest EL0. Report ID_AA64MMFR2_EL1.IDS
as zero to match. This limits the guest CPU model, as Armv8.4 and
later forbid that value (DDI0487M.c D24.2.89).

For CTR_EL0, reflect a guest EL0 read to guest EL1 with the original
SYS64 syndrome and PC if SCTLR_EL1.UCT is clear (DDI0487M.c D24.2.41).
Otherwise supply the virtual value.

Reject userspace writes that would restore unsupported features or
remove the only supported granule. Exclude fixed fields from the
writable masks but accept their current values on restore, including
the no-debug encoding. Keep all bits of a variable field in the mask
even when PVM caps its maximum value.

Signed-off-by: Xiaodong Xie <xiexiaodong16@huawei.com>
Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/kvm/sys_regs.c | 210 ++++++++++++++++++++++++++++++++++++--
 1 file changed, 203 insertions(+), 7 deletions(-)

diff --git a/arch/arm64/kvm/sys_regs.c b/arch/arm64/kvm/sys_regs.c
index 6e20b9fbcfbc..ad1734d7b353 100644
--- a/arch/arm64/kvm/sys_regs.c
+++ b/arch/arm64/kvm/sys_regs.c
@@ -2,6 +2,8 @@
 /*
  * Copyright (C) 2012,2013 - ARM Ltd
  * Author: Marc Zyngier <marc.zyngier@arm.com>
+ * Copyright (C) 2026 - Huawei LLC
+ * PVM ID register filtering: Kunkun Jiang <Jiangkunkun@huawei.com>
  *
  * Derived from arch/arm/kvm/coproc.c:
  * Copyright (C) 2012 - Virtual Open Systems and Columbia University
@@ -527,6 +529,17 @@ static int set_ccsidr(struct kvm_vcpu *vcpu, u32 csselr, u32 val)
 	return 0;
 }
 
+static bool access_mpidr(struct kvm_vcpu *vcpu,
+			 struct sys_reg_params *p,
+			 const struct sys_reg_desc *r)
+{
+	if (p->is_write)
+		return write_to_read_only(vcpu, p, r);
+
+	p->regval = vcpu_read_sys_reg(vcpu, r->reg);
+	return true;
+}
+
 static bool access_rw(struct kvm_vcpu *vcpu,
 		      struct sys_reg_params *p,
 		      const struct sys_reg_desc *r)
@@ -2130,10 +2143,122 @@ static u64 __kvm_read_sanitised_id_reg(const struct kvm_vcpu *vcpu,
 	return val;
 }
 
+/*
+ * A PVM guest runs its kernel and userspace at physical EL0, where it executes
+ * the unprivileged instructions natively whatever its ID registers say.  Hiding
+ * those would only cost performance, so they are exposed.  What is hidden needs
+ * EL1 or EL2 control, or state, that PVM does not virtualize; the guest could
+ * otherwise rely on a feature that does not take effect.
+ */
+static u64 pvm_filter_id_reg(u32 id, u64 val)
+{
+	u64 field;
+
+	switch (id) {
+	case SYS_ID_DFR0_EL1:
+		return 0;
+	case SYS_ID_AA64PFR0_EL1:
+		val &= ~(ID_AA64PFR0_EL1_AMU | ID_AA64PFR0_EL1_MPAM |
+			 ID_AA64PFR0_EL1_SVE | ID_AA64PFR0_EL1_RAS |
+			 ID_AA64PFR0_EL1_SEL2 |
+			 ID_AA64PFR0_EL1_EL3 | ID_AA64PFR0_EL1_EL2 |
+			 ID_AA64PFR0_EL1_EL1 | ID_AA64PFR0_EL1_EL0);
+		val |= FIELD_PREP(ID_AA64PFR0_EL1_EL1, 0b0001) |
+		       FIELD_PREP(ID_AA64PFR0_EL1_EL0, 0b0001);
+		break;
+	case SYS_ID_AA64PFR1_EL1:
+		val &= ~(ID_AA64PFR1_EL1_DF2 | ID_AA64PFR1_EL1_NMI |
+			 ID_AA64PFR1_EL1_RAS_frac | ID_AA64PFR1_EL1_BT);
+		break;
+	case SYS_ID_AA64PFR2_EL1:
+		val &= ~ID_AA64PFR2_EL1_FPMR;
+		break;
+	case SYS_ID_AA64FPFR0_EL1:
+		/* FP8 requires FPMR; F16MM2 is independent. */
+		val &= ID_AA64FPFR0_EL1_F16MM2;
+		break;
+	case SYS_ID_AA64DFR0_EL1:
+		/* Match the no-debug ID view used for protected guests. */
+		val = SYS_FIELD_PREP_ENUM(ID_AA64DFR0_EL1, DoubleLock, NI) |
+		      SYS_FIELD_PREP_ENUM(ID_AA64DFR0_EL1, MTPMU, NI);
+		break;
+	case SYS_ID_AA64DFR1_EL1:
+		val = 0;
+		break;
+	case SYS_ID_AA64ISAR0_EL1:
+		val &= ~(ID_AA64ISAR0_EL1_TLB | ID_AA64ISAR0_EL1_RES0);
+		break;
+	case SYS_ID_AA64ISAR1_EL1:
+		val &= ~(GENMASK_ULL(63, 56) | ID_AA64ISAR1_EL1_SPECRES |
+			 ID_AA64ISAR1_EL1_API | ID_AA64ISAR1_EL1_APA |
+			 ID_AA64ISAR1_EL1_GPA | ID_AA64ISAR1_EL1_GPI);
+		break;
+	case SYS_ID_AA64ISAR2_EL1:
+		val &= ~(ID_AA64ISAR2_EL1_SYSINSTR_128 | ID_AA64ISAR2_EL1_MOPS |
+			 ID_AA64ISAR2_EL1_APA3 | ID_AA64ISAR2_EL1_GPA3 |
+			 ID_AA64ISAR2_EL1_ATS1A | ID_AA64ISAR2_EL1_WFxT);
+		break;
+	case SYS_ID_AA64MMFR0_EL1:
+		val &= ~(ID_AA64MMFR0_EL1_ECV | ID_AA64MMFR0_EL1_FGT |
+			 ID_AA64MMFR0_EL1_EXS | ID_AA64MMFR0_EL1_BIGEND |
+			 ID_AA64MMFR0_EL1_BIGENDEL0 |
+			 ID_AA64MMFR0_EL1_TGRAN4_2 |
+			 ID_AA64MMFR0_EL1_TGRAN16_2 |
+			 ID_AA64MMFR0_EL1_TGRAN64_2 |
+			 ID_AA64MMFR0_EL1_TGRAN4 |
+			 ID_AA64MMFR0_EL1_TGRAN16 |
+			 ID_AA64MMFR0_EL1_TGRAN64 |
+			 ID_AA64MMFR0_EL1_SNSMEM);
+
+		/* TGran4 == IMP and TGran16 == NI both encode as zero. */
+		val |= FIELD_PREP(ID_AA64MMFR0_EL1_TGRAN64,
+				  ID_AA64MMFR0_EL1_TGRAN64_NI);
+
+		field = FIELD_GET(ID_AA64MMFR0_EL1_PARANGE, val);
+		if (field > ID_AA64MMFR0_EL1_PARANGE_48) {
+			val &= ~ID_AA64MMFR0_EL1_PARANGE;
+			val |= FIELD_PREP(ID_AA64MMFR0_EL1_PARANGE,
+					  ID_AA64MMFR0_EL1_PARANGE_48);
+		}
+		break;
+	case SYS_ID_AA64MMFR1_EL1:
+		val &= ~(ID_AA64MMFR1_EL1_HAFDBS | ID_AA64MMFR1_EL1_PAN |
+			 ID_AA64MMFR1_EL1_LO | ID_AA64MMFR1_EL1_HPDS |
+			 ID_AA64MMFR1_EL1_VMIDBits | ID_AA64MMFR1_EL1_VH |
+			 ID_AA64MMFR1_EL1_HCX | ID_AA64MMFR1_EL1_XNX |
+			 ID_AA64MMFR1_EL1_TIDCP1);
+		break;
+	case SYS_ID_AA64MMFR2_EL1:
+		/* E0PD stays, to isolate the guest kernel from its EL0 */
+		val &= ~(ID_AA64MMFR2_EL1_EVT | ID_AA64MMFR2_EL1_BBM |
+			 ID_AA64MMFR2_EL1_ST | ID_AA64MMFR2_EL1_NV |
+			 ID_AA64MMFR2_EL1_FWB | ID_AA64MMFR2_EL1_CCIDX |
+			 ID_AA64MMFR2_EL1_VARange | ID_AA64MMFR2_EL1_IESB |
+			 ID_AA64MMFR2_EL1_UAO | ID_AA64MMFR2_EL1_TTL |
+			 ID_AA64MMFR2_EL1_IDS);
+		val |= FIELD_PREP(ID_AA64MMFR2_EL1_TTL, 0b0001);
+		break;
+	case SYS_ID_AA64MMFR3_EL1:
+	case SYS_ID_AA64MMFR4_EL1:
+	case SYS_ID_AA64ZFR0_EL1:
+		val = 0;
+		break;
+	default:
+		break;
+	}
+
+	return val;
+}
+
 static u64 kvm_read_sanitised_id_reg(struct kvm_vcpu *vcpu,
 				     const struct sys_reg_desc *r)
 {
-	return __kvm_read_sanitised_id_reg(vcpu, r);
+	u64 val = __kvm_read_sanitised_id_reg(vcpu, r);
+
+	if (is_pvm_mode())
+		val = pvm_filter_id_reg(reg_to_encoding(r), val);
+
+	return val;
 }
 
 static u64 read_id_reg(const struct kvm_vcpu *vcpu, const struct sys_reg_desc *r)
@@ -2206,9 +2331,9 @@ static unsigned int aa32_id_visibility(const struct kvm_vcpu *vcpu,
 	/*
 	 * AArch32 ID registers are UNKNOWN if AArch32 isn't implemented at any
 	 * EL. Promote to RAZ/WI in order to guarantee consistency between
-	 * systems.
+	 * systems.  PVM does not support AArch32 at all.
 	 */
-	if (!kvm_supports_32bit_el0())
+	if (!kvm_supports_32bit_el0() || is_pvm_mode())
 		return REG_RAZ | REG_USER_WI;
 
 	return id_visibility(vcpu, r);
@@ -2234,6 +2359,28 @@ static bool access_id_reg(struct kvm_vcpu *vcpu,
 	return true;
 }
 
+static bool pvm_access_id_reg(struct kvm_vcpu *vcpu,
+			      struct sys_reg_params *p,
+			      const struct sys_reg_desc *r)
+{
+	u32 id = reg_to_encoding(r);
+
+	if (p->is_write)
+		return write_to_read_only(vcpu, p, r);
+
+	if (id == SYS_CTR_EL0 && pvm_vcpu_in_user_ctxt(vcpu) &&
+	    !(vcpu_read_sys_reg(vcpu, SCTLR_EL1) & SCTLR_EL1_UCT)) {
+		kvm_inject_sync(vcpu, kvm_vcpu_get_esr(vcpu));
+		return false;
+	}
+
+	if (sysreg_visible_as_raz(vcpu, r))
+		p->regval = 0;
+	else
+		p->regval = pvm_filter_id_reg(id, read_id_reg(vcpu, r));
+	return true;
+}
+
 /* Visibility overrides for SVE-specific control registers */
 static unsigned int sve_visibility(const struct kvm_vcpu *vcpu,
 				   const struct sys_reg_desc *rd)
@@ -2393,6 +2540,10 @@ static int set_id_aa64dfr0_el1(struct kvm_vcpu *vcpu,
 	u8 debugver = SYS_FIELD_GET(ID_AA64DFR0_EL1, DebugVer, val);
 	u8 pmuver = SYS_FIELD_GET(ID_AA64DFR0_EL1, PMUVer, val);
 
+	/* PVM exposes a fixed ID value with DebugVer hidden. */
+	if (is_pvm_mode())
+		return set_id_reg(vcpu, rd, val);
+
 	/*
 	 * Prior to commit 3d0dba5764b9 ("KVM: arm64: PMU: Move the
 	 * ID_AA64DFR0_EL1.PMUver limit to VM creation"), KVM erroneously
@@ -2644,6 +2795,9 @@ static int set_id_reg(struct kvm_vcpu *vcpu, const struct sys_reg_desc *rd,
 	u32 id = reg_to_encoding(rd);
 	int ret;
 
+	if (is_pvm_mode() && val != pvm_filter_id_reg(id, val))
+		return -EINVAL;
+
 	mutex_lock(&vcpu->kvm->arch.config_lock);
 
 	/*
@@ -2688,6 +2842,9 @@ void kvm_set_vm_id_reg(struct kvm *kvm, u32 reg, u64 val)
 	if (KVM_BUG_ON(kvm_id_regs_final(kvm) || !p, kvm))
 		return;
 
+	if (is_pvm_mode())
+		val = pvm_filter_id_reg(reg, val);
+
 	*p = val;
 }
 
@@ -2918,7 +3075,8 @@ static bool bad_redir_trap(struct kvm_vcpu *vcpu,
 	.get_user = get_id_reg,			\
 	.set_user = set_id_reg,			\
 	.visibility = id_visibility,		\
-	.reset = kvm_read_sanitised_id_reg
+	.reset = kvm_read_sanitised_id_reg,	\
+	.pvm_access = pvm_access_id_reg
 
 #define ID_DESC(name)				\
 	SYS_DESC(SYS_##name),			\
@@ -3486,6 +3644,7 @@ static int set_imp_id_reg(struct kvm_vcpu *vcpu, const struct sys_reg_desc *r,
 	.access = access_imp_id_reg,			\
 	.get_user = get_id_reg,				\
 	.set_user = set_imp_id_reg,			\
+	.pvm_access = pvm_access_id_reg,		\
 	.reset = reset_imp_id_reg,			\
 	.val = mask,					\
 	}
@@ -3552,7 +3711,8 @@ static const struct sys_reg_desc sys_reg_descs[] = {
 	{ SYS_DESC(SYS_DBGVCR32_EL2), undef_access, reset_val, DBGVCR32_EL2, 0 },
 
 	IMPLEMENTATION_ID(MIDR_EL1, GENMASK_ULL(31, 0)),
-	{ SYS_DESC(SYS_MPIDR_EL1), NULL, reset_mpidr, MPIDR_EL1 },
+	{ SYS_DESC(SYS_MPIDR_EL1), NULL, reset_mpidr, MPIDR_EL1,
+	  .pvm_access = access_mpidr },
 	IMPLEMENTATION_ID(REVIDR_EL1, GENMASK_ULL(63, 0)),
 
 	/*
@@ -3566,6 +3726,7 @@ static const struct sys_reg_desc sys_reg_descs[] = {
 	AA32_ID_WRITABLE(ID_PFR1_EL1),
 	{ SYS_DESC(SYS_ID_DFR0_EL1),
 	  .access = access_id_reg,
+	  .pvm_access = pvm_access_id_reg,
 	  .get_user = get_id_reg,
 	  .set_user = set_id_dfr0_el1,
 	  .visibility = aa32_id_visibility,
@@ -5908,6 +6069,10 @@ int kvm_sys_reg_set_user(struct kvm_vcpu *vcpu, const struct kvm_one_reg *reg,
 	if (sysreg_user_write_ignore(vcpu, r))
 		return 0;
 
+	if (is_pvm_mode() && is_vm_ftr_id_reg(reg_to_encoding(r)) &&
+	    val != pvm_filter_id_reg(reg_to_encoding(r), val))
+		return -EINVAL;
+
 	if (r->set_user) {
 		ret = (r->set_user)(vcpu, r, val);
 	} else {
@@ -6049,6 +6214,36 @@ int kvm_arm_copy_sys_reg_indices(struct kvm_vcpu *vcpu, u64 __user *uindices)
 		sys_reg_CRm(r),					\
 		sys_reg_Op2(r))
 
+static u64 pvm_id_reg_writable_mask(const struct sys_reg_desc *r)
+{
+	const struct arm64_ftr_reg *ftr_reg;
+	const struct arm64_ftr_bits *ftrp;
+	u32 id = reg_to_encoding(r);
+	u64 variable, mask;
+
+	variable = pvm_filter_id_reg(id, ~0ULL) ^
+		   pvm_filter_id_reg(id, 0);
+	/* Unfiltered implementation IDs need not have a cpufeature entry. */
+	if (variable == ~0ULL || !variable)
+		return r->val & variable;
+
+	/* Also remove fixed fields not described by the cpufeature table. */
+	mask = r->val & variable;
+	ftr_reg = get_arm64_ftr_reg(id);
+	if (!ftr_reg)
+		return mask;
+
+	/* Clamping a field does not make its encoding bits independent. */
+	for (ftrp = ftr_reg->ftr_bits; ftrp->width; ftrp++) {
+		u64 field = arm64_ftr_mask(ftrp);
+
+		if (variable & field)
+			mask |= r->val & field;
+	}
+
+	return mask;
+}
+
 int kvm_vm_ioctl_get_reg_writable_masks(struct kvm *kvm, struct reg_mask_range *range)
 {
 	const void *zero_page = page_to_virt(ZERO_PAGE(0));
@@ -6072,10 +6267,11 @@ int kvm_vm_ioctl_get_reg_writable_masks(struct kvm *kvm, struct reg_mask_range *
 			continue;
 
 		if (!reg->val ||
-		    (is_aa32_id_reg(encoding) && !kvm_supports_32bit_el0())) {
+		    (is_aa32_id_reg(encoding) &&
+		     (!kvm_supports_32bit_el0() || is_pvm_mode()))) {
 			continue;
 		}
-		val = reg->val;
+		val = is_pvm_mode() ? pvm_id_reg_writable_mask(reg) : reg->val;
 
 		if (put_user(val, (masks + KVM_ARM_FEATURE_ID_RANGE_INDEX(encoding))))
 			return -EFAULT;
