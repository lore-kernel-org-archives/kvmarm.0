Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.224
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996719;
	b=zPFDEFLXR5Mh7gAm891gt7lQwAA2WNvnf4cNCIXVWzqlWWc+DY/cQOYZfGYW09wA5YV6
	 LUCEtH3vw+rExMQl7z1/IodSbB8yRDZoDc+3+9Mr6jku/q8i+pcCdb7+dcy7yl/sFxgEw
	 oyc7uimV+fvkyUB0VfrYpdJZ8sJSelERV/sXid9+qfwCA0eAO7CXsmGeKW6SPbUD10/oH
	 Q928U+WtAj3P7KoBtSztCfOQ6hJ/+a5iTGZeGbTnXccWMxRiPxDAzD/h/6/9aiRWHsgOH
	 AIihpzF59dcMDo6nvz1t2l0gkdWtehBmuog35KQR+sA/hE85aQTYOIdy8lnidDU9lMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996719;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=uQAhoUG0qUIrAhvpl9xoAjD8UYAUuMW/+RF5sje187o=;
	b=itvv5e2L9N2Y1lhg4WKhDBVMA1G7LQvptk0UVNkzQZFN6kDRXa3+o2jxqT1wzI3nDApX
	 1YGBMVBRXubGQjrrnHzBytpTIZ6HwUzMxMFLjX/NbKYQmebX+f+pY0n3UPPc0ovZmTq5q
	 W2wv0S9B3VFfk3NiwD6GI5wohu4JVI98P+9fKZw82CPsT9c95g22ddBTWRagPK7Ij8xzU
	 NOip3N29WSBNblOh1LaCsHzQs4gz+6XVmLXYRZG4yo60H9tMrSupOytQt641UV7l19xqR
	 oIgbVfc6pX+LMH7JCFOPhhSQej4Jnpu2yJMpBdKh/zPrh6NLMa/TpXhKg6iZWr08DxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=tfQNgWOK;
	arc=none smtp.remote-ip=113.46.200.224
Received: from canpmsgout09.his.huawei.com (canpmsgout09.his.huawei.com [113.46.200.224])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEA6E606A684
	for <kvmarm@lists.linux.dev>; Wed, 23 Dec 2026 03:31:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEA6E606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=tfQNgWOK
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=uQAhoUG0qUIrAhvpl9xoAjD8UYAUuMW/+RF5sje187o=;
	b=tfQNgWOKOlTVHAndEWgLumLPQlZbHZid9kFTlk1ZsArWX6glEBcZVjyt7ZdsEevIJ5kqdCOQ5
	3h6rGcZgqBeJDdINQla/8ty4SGUy0BmaR0VTiQ+Rx6FdpyUX0RrFkc/vCwAYVkl9bpyyAFU/Dsn
	0OHcUMrTyu16D3fO6+ZWAXM=
Received: from mail.maildlp.com (unknown [172.19.163.200])
	by canpmsgout09.his.huawei.com (SkyGuard) with ESMTPS id 4jvHYw55fyz1cyTK;
	Wed, 23 Dec 2026 11:30:12 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id 9747940563;
	Wed, 23 Dec 2026 11:31:55 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:31:53 +0800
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
Subject: [RFC PATCH 51/86] KVM: arm64: pvm: Walk guest stage-1 tables
Date: Wed, 23 Dec 2026 11:28:59 +0800
Message-ID: <20261223032939.2588-52-jiangkunkun@huawei.com>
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

A missing shadow entry does not imply a guest fault. Walk the guest
stage-1 tables through KVM memory slots to obtain the IPA and
effective permissions or a guest abort syndrome.

Decode TTBR0 widths up to 48 bits for the early Linux identity map
and restrict TTBR1 to the 39-bit kernel window. Limit output
addresses to the smallest of the width selected by TCR_EL1.IPS, 48
bits and KVM's IPA limit.

PVM supports only the 4 KiB granule. Preserve TG0 and TG1 on readback,
but use the arm64 helpers to walk 4 KiB tables even for reserved or
unsupported encodings (DDI0487M.c D24.2.193).

An out-of-range VA causes a level 0 translation fault even if the walk
would start at a later level (Arm ARM, R_VZZSZ). Report the same fault
for walks disabled by EPD or, at guest EL0, E0PD.

Return -EAGAIN for a temporarily invalid memslot so the caller can retry
the access. For other descriptor read failures, report a synchronous
external abort at the current walk level (DDI0487M.c D24.2.44).

PVM keeps TCR_EL1.HPD0 and HPD1 clear because it does not expose
FEAT_HPDS. Apply the permissions in table descriptors on every walk
and evaluate WXN separately for guest EL0 and EL1.

The host uses a fixed MAIR. Accept Normal memory only for Inner
Shareable mappings with a MAIR attribute of 0x44 or 0xff. Treat all
four Device encodings as execute-never.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/kvm/Makefile   |   2 +-
 arch/arm64/kvm/pvm/mmu.h  |  59 ++++++
 arch/arm64/kvm/pvm/walk.c | 417 ++++++++++++++++++++++++++++++++++++++
 3 files changed, 477 insertions(+), 1 deletion(-)
 create mode 100644 arch/arm64/kvm/pvm/walk.c

diff --git a/arch/arm64/kvm/Makefile b/arch/arm64/kvm/Makefile
index 8cb6faf9e35d..5478bcd9597d 100644
--- a/arch/arm64/kvm/Makefile
+++ b/arch/arm64/kvm/Makefile
@@ -28,7 +28,7 @@ kvm-y += arm.o mmu.o mmio.o psci.o hypercalls.o pvtime.o \
 	 vgic-sys-reg-v5.o
 
 kvm-y += pvm/pvm.o pvm/exception.o pvm/vgic.o pvm/rv_timer.o \
-	 pvm/mmu.o
+	 pvm/mmu.o pvm/walk.o
 
 kvm-$(CONFIG_HW_PERF_EVENTS)  += pmu-emul.o pmu.o
 kvm-$(CONFIG_ARM64_PTR_AUTH)  += pauth.o
diff --git a/arch/arm64/kvm/pvm/mmu.h b/arch/arm64/kvm/pvm/mmu.h
index 519c852203c6..4d42a1524cb6 100644
--- a/arch/arm64/kvm/pvm/mmu.h
+++ b/arch/arm64/kvm/pvm/mmu.h
@@ -7,8 +7,64 @@
 #ifndef __ARM64_KVM_PVM_MMU_H__
 #define __ARM64_KVM_PVM_MMU_H__
 
+#include <linux/bitfield.h>
 #include <linux/kvm_host.h>
 
+#include <asm/pgtable-hwdef.h>
+
+/*
+ * The host runs PVM guests through a fixed MAIR, so a guest leaf can only
+ * be projected when its ATTRINDX selects an encoding that fixed MAIR
+ * represents: the Device encodings 0x00, 0x04, 0x08 and 0x0c, and the
+ * Normal encodings 0x44 (non-cacheable) and 0xff (write-back).  Normal
+ * descriptors must also be inner shareable.
+ */
+enum pvm_s1_attr {
+	PVM_S1_ATTR_UNSUPPORTED,
+	PVM_S1_ATTR_DEVICE,
+	PVM_S1_ATTR_NORMAL_NC,
+	PVM_S1_ATTR_NORMAL_WB,
+};
+
+static inline enum pvm_s1_attr pvm_s1_attr_type(u64 mair, u64 desc)
+{
+	u8 attr = mair >> (FIELD_GET(PTE_ATTRINDX_MASK, desc) * 8);
+
+	switch (attr) {
+	case 0x00:
+	case 0x04:
+	case 0x08:
+	case 0x0c:
+		return PVM_S1_ATTR_DEVICE;
+	case 0x44:
+	case 0xff:
+		if ((desc & PTE_SHARED) != PTE_SHARED)
+			return PVM_S1_ATTR_UNSUPPORTED;
+		if (attr == 0x44)
+			return PVM_S1_ATTR_NORMAL_NC;
+		return PVM_S1_ATTR_NORMAL_WB;
+	}
+
+	return PVM_S1_ATTR_UNSUPPORTED;
+}
+
+struct kvm_s1_trans {
+	phys_addr_t output;
+	u64 desc;
+	u64 esr;
+	u8 ap_table;
+	u8 level;
+	bool uxn_table;
+	bool pxn_table;
+	bool ur;
+	bool uw;
+	bool ux;
+	bool pr;
+	bool pw;
+	bool px;
+	bool af;
+};
+
 /* A shadow translation context and its PVM-specific state. */
 struct kvm_pvm_mmu {
 	struct kvm_s2_mmu mmu;
@@ -48,6 +104,9 @@ void kvm_pvm_unmap_all(struct kvm *kvm, bool may_block);
 int kvm_pvm_vcpu_select_mmu(struct kvm_vcpu *vcpu, bool may_block);
 void kvm_pvm_vcpu_put_mmu(struct kvm_vcpu *vcpu);
 bool kvm_pvm_vcpu_mmu_enabled(struct kvm_vcpu *vcpu);
+int kvm_pvm_read_guest_page(struct kvm *kvm, u64 ipa, void *data, size_t len);
+int kvm_pvm_walk_shadow_s1(struct kvm_vcpu *vcpu, u64 va,
+			   struct kvm_s1_trans *result);
 u64 kvm_pvm_shadow_s1_addr(u64 va);
 bool kvm_pvm_is_kernel_va(u64 va);
 void kvm_pvm_set_kern_pgd(struct kvm_pvm_mmu *mmu, u64 pte);
diff --git a/arch/arm64/kvm/pvm/walk.c b/arch/arm64/kvm/pvm/walk.c
new file mode 100644
index 000000000000..c9779394b3eb
--- /dev/null
+++ b/arch/arm64/kvm/pvm/walk.c
@@ -0,0 +1,417 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (C) 2026 Huawei Technologies Co., Ltd.
+ * Author: Kunkun Jiang <jiangkunkun@huawei.com>
+ */
+
+#include <linux/kvm_host.h>
+#include <linux/uaccess.h>
+
+#include <asm/cpufeature.h>
+#include <asm/esr.h>
+#include <asm/kvm_emulate.h>
+#include <asm/kvm_mmu.h>
+#include <asm/kvm_pvm.h>
+#include <asm/pgtable-hwdef.h>
+
+#include "mmu.h"
+
+#define PVM_S1_DESC_TYPE	BIT(1)
+#define PVM_S1_DESC_BLOCK	0
+#define PVM_S1_FSC_ADDRSZ	0
+#define PVM_S1_TABLE_AP		GENMASK_ULL(62, 61)
+
+struct pvm_s1_walk_info {
+	u64 baddr;
+	u64 va;
+	unsigned int max_oa_bits;
+	unsigned int txsz;
+	int start_level;
+	bool ttbr1;
+	bool walk_disabled;
+	bool hpd;
+};
+
+static u32 pvm_s1_fsc(int level, u32 type)
+{
+	return type | (level & ESR_ELx_FSC_LEVEL);
+}
+
+static u64 pvm_s1_fault_esr(struct kvm_vcpu *vcpu, u32 fsc)
+{
+	u64 esr = kvm_vcpu_get_esr(vcpu);
+	u64 ec = ESR_ELx_EC(esr);
+
+	if (vcpu_mode_priv(vcpu)) {
+		if (ec == ESR_ELx_EC_DABT_LOW)
+			ec = ESR_ELx_EC_DABT_CUR;
+		else if (ec == ESR_ELx_EC_IABT_LOW)
+			ec = ESR_ELx_EC_IABT_CUR;
+	}
+
+	esr &= ~(ESR_ELx_EC_MASK | ESR_ELx_FSC);
+	esr |= ec << ESR_ELx_EC_SHIFT;
+	esr |= fsc & ESR_ELx_FSC;
+
+	return esr;
+}
+
+static int pvm_s1_check_input_size(const struct pvm_s1_walk_info *wi, u64 va)
+{
+	u64 ia_bits = 64 - wi->txsz;
+
+	if (!wi->ttbr1 && va > GENMASK_ULL(ia_bits - 1, 0))
+		return -EFAULT;
+	if (wi->ttbr1 && va < ~GENMASK_ULL(ia_bits - 1, 0))
+		return -EFAULT;
+
+	return 0;
+}
+
+static int pvm_s1_check_output_size(const struct pvm_s1_walk_info *wi,
+				    phys_addr_t output)
+{
+	if (wi->max_oa_bits != 48 &&
+	    (output & GENMASK_ULL(47, wi->max_oa_bits)))
+		return -EFAULT;
+
+	return 0;
+}
+
+static int pvm_s1_setup_geometry(u64 tcr, struct pvm_s1_walk_info *wi)
+{
+	u64 ia_bits;
+
+	if (wi->ttbr1)
+		wi->txsz = FIELD_GET(TCR_T1SZ_MASK, tcr);
+	else
+		wi->txsz = FIELD_GET(TCR_T0SZ_MASK, tcr);
+	ia_bits = 64 - wi->txsz;
+
+	/*
+	 * The kernel space must fold into the top pgd entry, which
+	 * only lines up for kernel spaces that fill whole pgd slots;
+	 * the guest TTBR0 walk is independent of the narrower hardware shadow.
+	 */
+	if (wi->ttbr1) {
+		if (wi->txsz != PVM_SHADOW_S1_T0SZ)
+			return -EINVAL;
+	} else if (ia_bits < PVM_SHADOW_S1_MIN_VA_BITS || ia_bits > PVM_GUEST_S1_MAX_VA_BITS ||
+		   PVM_PGTABLE_LEVELS(ia_bits) < 2) {
+		return -EINVAL;
+	}
+
+	/*
+	 * PVM supports only the host's 4 KiB granule. Preserve the
+	 * programmed TG fields on readback, but always walk 4 KiB tables.
+	 */
+	wi->start_level = 4 - PVM_PGTABLE_LEVELS(ia_bits);
+
+	/*
+	 * Base-address bits below the starting-level span are RES0 and
+	 * the hardware ignores them; mask the base to the level's lower
+	 * bound so stray bits cannot spill into descriptor addresses.
+	 */
+	wi->baddr &= GENMASK_ULL(47, PTDESC_ORDER + ia_bits -
+				 ARM64_HW_PGTABLE_LEVEL_SHIFT(wi->start_level));
+
+	return 0;
+}
+
+static int pvm_s1_setup_walk(struct kvm_vcpu *vcpu, u64 va,
+			     struct pvm_s1_walk_info *wi)
+{
+	static const u8 oa_bits[] = { 32, 36, 40, 42, 44, 48, 52 };
+	enum vcpu_sysreg ttbr;
+	int ret;
+	u64 ips;
+	u64 tcr;
+
+	wi->ttbr1 = va & BIT(55);
+	ttbr = wi->ttbr1 ? TTBR1_EL1 : TTBR0_EL1;
+	wi->baddr = ctxt_sys_reg(&vcpu->arch.ctxt, ttbr) & TTBRx_EL1_BADDR;
+
+	tcr = ctxt_sys_reg(&vcpu->arch.ctxt, TCR_EL1);
+	wi->hpd = tcr & (wi->ttbr1 ? TCR_HPD1 : TCR_HPD0);
+	if (tcr & (wi->ttbr1 ? TCR_TBI1 : TCR_TBI0)) {
+		if (wi->ttbr1)
+			va |= GENMASK_ULL(63, 56);
+		else
+			va &= GENMASK_ULL(55, 0);
+	}
+	wi->va = va;
+	wi->walk_disabled = tcr & (wi->ttbr1 ? TCR_EPD1_MASK :
+						   TCR_EPD0_MASK);
+
+	/*
+	 * E0PD0 and E0PD1 deny their respective address ranges to virtual
+	 * EL0. Report the translation fault before reading guest tables.
+	 * The L2 kernel also runs at physical EL0 but remains exempt,
+	 * as hardware exempts EL1.
+	 */
+	if (!vcpu_mode_priv(vcpu) &&
+	    (tcr & (wi->ttbr1 ? TCR_E0PD1 : TCR_E0PD0)))
+		wi->walk_disabled = true;
+
+	ret = pvm_s1_setup_geometry(tcr, wi);
+	if (ret)
+		return ret;
+
+	ips = FIELD_GET(TCR_IPS_MASK, tcr);
+	if (ips >= ARRAY_SIZE(oa_bits))
+		return -ERANGE;
+	/* PVM supports at most 48-bit output addresses. */
+	wi->max_oa_bits = min_t(u32, oa_bits[ips], 48);
+	wi->max_oa_bits = min_t(u32, wi->max_oa_bits, get_kvm_ipa_limit());
+
+	return 0;
+}
+
+int kvm_pvm_read_guest_page(struct kvm *kvm, u64 ipa, void *data, size_t len)
+{
+	struct kvm_memory_slot *slot;
+	gfn_t gfn = ipa >> PAGE_SHIFT;
+	unsigned long hva;
+
+	slot = gfn_to_memslot(kvm, gfn);
+	if (slot && (slot->flags & KVM_MEMSLOT_INVALID))
+		return -EAGAIN;
+
+	hva = gfn_to_hva_memslot_prot(slot, gfn, NULL);
+	if (kvm_is_error_hva(hva) || len > PAGE_SIZE - offset_in_page(ipa))
+		return -EFAULT;
+
+	return copy_from_user(data, (void __user *)(hva + offset_in_page(ipa)),
+			      len) ? -EFAULT : 0;
+}
+
+static int pvm_s1_read_desc(struct kvm_vcpu *vcpu, u64 ipa, u64 *desc)
+{
+	__le64 val;
+	int ret;
+
+	/* Aligned descriptors cannot straddle a host page. */
+	ret = kvm_pvm_read_guest_page(vcpu->kvm, ipa, &val, sizeof(val));
+	if (ret)
+		return ret;
+
+	*desc = le64_to_cpu(val);
+	return 0;
+}
+
+static void pvm_s1_compute_permissions(struct kvm_vcpu *vcpu,
+				       struct kvm_s1_trans *result)
+{
+	u64 sctlr;
+	enum pvm_s1_attr type;
+
+	switch (FIELD_GET(PTE_USER | PTE_RDONLY, result->desc)) {
+	case 0:
+		result->pr = true;
+		result->pw = true;
+		break;
+	case 1:
+		result->pr = true;
+		result->pw = true;
+		result->ur = true;
+		result->uw = true;
+		break;
+	case 2:
+		result->pr = true;
+		break;
+	case 3:
+		result->pr = true;
+		result->ur = true;
+		break;
+	}
+
+	result->px = !(result->desc & PTE_PXN);
+	result->ux = !(result->desc & PTE_UXN);
+
+	if (result->ap_table & BIT(0)) {
+		result->ur = false;
+		result->uw = false;
+	}
+	if (result->ap_table & BIT(1)) {
+		result->pw = false;
+		result->uw = false;
+	}
+	if (result->pxn_table)
+		result->px = false;
+	if (result->uxn_table)
+		result->ux = false;
+
+	/* EL0-writable memory is implicitly execute-never at EL1. */
+	if (result->uw)
+		result->px = false;
+
+	/*
+	 * Deny a leaf whose attribute the host's fixed MAIR cannot
+	 * represent.  The consumer then reports a permission fault
+	 * instead of mapping the page with attributes the guest did not
+	 * ask for.
+	 */
+	type = pvm_s1_attr_type(ctxt_sys_reg(&vcpu->arch.ctxt, MAIR_EL1),
+				result->desc);
+	if (type == PVM_S1_ATTR_UNSUPPORTED) {
+		result->pr = false;
+		result->pw = false;
+		result->ur = false;
+		result->uw = false;
+		result->px = false;
+		result->ux = false;
+		return;
+	}
+
+	/* Device memory is never executable. */
+	if (type == PVM_S1_ATTR_DEVICE) {
+		result->px = false;
+		result->ux = false;
+	}
+
+	/*
+	 * WXN revokes execute permission per level, and only where that
+	 * level is also writable: PrivWXN is WXN && PW && PX, UnprivWXN
+	 * is WXN && UW && UX.
+	 */
+	sctlr = ctxt_sys_reg(&vcpu->arch.ctxt, SCTLR_EL1);
+	if (sctlr & SCTLR_ELx_WXN) {
+		if (result->pw && result->px)
+			result->px = false;
+		if (result->uw && result->ux)
+			result->ux = false;
+	}
+}
+
+static int pvm_s1_walk(struct kvm_vcpu *vcpu, u64 va,
+		       struct pvm_s1_walk_info *wi,
+		       struct kvm_s1_trans *result)
+{
+	u64 va_top, va_bottom, baddr, desc, output;
+	int level, ret;
+
+	/* A disabled walk or an out-of-range VA faults at level 0. */
+	if (wi->walk_disabled || pvm_s1_check_input_size(wi, va)) {
+		result->esr = pvm_s1_fsc(0, ESR_ELx_FSC_FAULT);
+		return 1;
+	}
+
+	level = wi->start_level;
+	ret = pvm_s1_check_output_size(wi, wi->baddr);
+	if (ret) {
+		result->esr = pvm_s1_fsc(0, PVM_S1_FSC_ADDRSZ);
+		return 1;
+	}
+
+	baddr = wi->baddr;
+	va_top = 63 - wi->txsz;
+
+	for (;;) {
+		u64 index;
+		u64 ipa;
+
+		va_bottom = ARM64_HW_PGTABLE_LEVEL_SHIFT(level);
+		index = (va & GENMASK_ULL(va_top, va_bottom)) >>
+			(va_bottom - PTDESC_ORDER);
+		ipa = baddr | index;
+
+		ret = pvm_s1_read_desc(vcpu, ipa, &desc);
+		if (ret == -EAGAIN)
+			return ret;
+		if (ret) {
+			/*
+			 * The guest page tables cannot be read through
+			 * the KVM memory slots: report a synchronous
+			 * external abort on the walk instead of failing
+			 * the whole run.
+			 */
+			result->esr = ESR_ELx_FSC_SEA_TTW(level);
+			return 1;
+		}
+
+		if (!(desc & PTE_VALID)) {
+			result->esr = pvm_s1_fsc(level, ESR_ELx_FSC_FAULT);
+			result->desc = desc;
+			return 1;
+		}
+
+		if (FIELD_GET(PVM_S1_DESC_TYPE, desc) == PVM_S1_DESC_BLOCK) {
+			if (level == 1 || level == 2)
+				break;
+
+			result->esr = pvm_s1_fsc(level, ESR_ELx_FSC_FAULT);
+			result->desc = desc;
+			return 1;
+		}
+
+		if (pvm_s1_check_output_size(wi, desc)) {
+			result->esr = pvm_s1_fsc(level, PVM_S1_FSC_ADDRSZ);
+			result->desc = desc;
+			return 1;
+		}
+
+		if (level == 3)
+			break;
+
+		if (!wi->hpd) {
+			result->ap_table |= FIELD_GET(PVM_S1_TABLE_AP, desc);
+			result->uxn_table |= desc & PMD_TABLE_UXN;
+			result->pxn_table |= desc & PMD_TABLE_PXN;
+		}
+		baddr = desc & GENMASK_ULL(47, PAGE_SHIFT);
+		va_top = va_bottom - 1;
+		level++;
+	}
+
+	if (!(desc & PTE_AF)) {
+		result->esr = pvm_s1_fsc(level, ESR_ELx_FSC_ACCESS);
+		result->desc = desc;
+		return 1;
+	}
+
+	output = (desc & GENMASK_ULL(47, va_bottom)) |
+		 (va & GENMASK_ULL(va_bottom - 1, 0));
+	if (pvm_s1_check_output_size(wi, output)) {
+		result->esr = pvm_s1_fsc(level, PVM_S1_FSC_ADDRSZ);
+		result->desc = desc;
+		return 1;
+	}
+	result->output = output;
+	result->level = level;
+	result->desc = desc;
+	result->af = true;
+	pvm_s1_compute_permissions(vcpu, result);
+
+	return 0;
+}
+
+int kvm_pvm_walk_shadow_s1(struct kvm_vcpu *vcpu, u64 va,
+			   struct kvm_s1_trans *result)
+{
+	struct pvm_s1_walk_info wi = {};
+	int ret;
+
+	memset(result, 0, sizeof(*result));
+	ret = pvm_s1_setup_walk(vcpu, va, &wi);
+	if (ret) {
+		u32 fsc;
+
+		/*
+		 * Report an unsupported IPS encoding as a level-0 address-size
+		 * fault, and unsupported table geometry as a level-0 translation
+		 * fault. Actual output addresses are checked during the walk.
+		 */
+		if (ret == -ERANGE)
+			fsc = pvm_s1_fsc(0, PVM_S1_FSC_ADDRSZ);
+		else
+			fsc = pvm_s1_fsc(0, ESR_ELx_FSC_FAULT);
+		result->esr = pvm_s1_fault_esr(vcpu, fsc);
+		return 1;
+	}
+
+	ret = pvm_s1_walk(vcpu, wi.va, &wi, result);
+	if (ret > 0)
+		result->esr = pvm_s1_fault_esr(vcpu, result->esr);
+
+	return ret;
+}
