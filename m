Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996681;
	b=tg8v/KmvEBstMUXJxsnhVkSsl7iKnelR+GVlOXqcv+0uHufTq95mwY3Tq2PtXVzt3mNX
	 4KFOSTeO4LcqG3hXdj9/VxZo2byNsABK4zyS695iLVajGpin24q+Fnq4RXwuUIgruJqsY
	 wAMCoefcB1ynkE//4W5/ArXmJfdtwxpnfj8sTNptZS+ODINNhz7rDoLMNfqdisIkddmg5
	 FL5K8RTrKtV0J1lW7WeltIyaljXY1eJRL2m30u738N3xd+0kKLEiyGqWbW0Toxrb2aoTt
	 3CxgySuZA7NWK61reuCuEvfnaEud9bqN8O+T8cwjHpWdPEq0znUrNO/o3zlHxPqNccA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996681;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=nvEaJE8C+m+7PHLDLy47SJNwPT5gvV3VvElSUb3aH8Y=;
	b=yMSw4tBH/U7n9wKjZ3FJ4+eXji22CshMT6XbCiJMDc6vqymMbUKzHW6NjEewYdUdJhuz
	 EpwyxJYTM0SsbQKCcs1Kya+i4ku0pNbWpEEsnBP2HLwidoNyflcF+FErBhpaybE4ns1Hh
	 ST5eZMH0H4To0/g10z7SibtbvhORryt1E0k5EdCCDE7M28Gv0AzToAewMF2nOax6UHL9M
	 XSzY8XuiI+njeE3X60QpKmG4E3rmZeO3SHbFVz43LJPxxP/GRgHDY4Cx3nSVBdTR0/dCO
	 Ob+/FQip8EpdsA5g/uJtSNTkgUZR3GpU6AmsZLrPGUooVp28s24MzlgmX8fJz6K3Nfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=EB3JBAkk;
	arc=none smtp.remote-ip=113.46.200.225
Received: from canpmsgout10.his.huawei.com (canpmsgout10.his.huawei.com [113.46.200.225])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9972606A33B
	for <kvmarm@lists.linux.dev>; Wed, 23 Dec 2026 03:31:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9972606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=EB3JBAkk
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=nvEaJE8C+m+7PHLDLy47SJNwPT5gvV3VvElSUb3aH8Y=;
	b=EB3JBAkkjJk24yzbVDybFE4+FU3npLZz2WTZJnrymbEvM54pO9bY5FdqxJxPA8HRfJosRUf/S
	WWSRFnp30P2vgUf7nE7uU8maMTGP9na7y0k1X7HMqcWhXkcsriG7IFm61U6npxP8j3QLk/ybus7
	LjlinAWmCtj4FmaHKrzG8qA=
Received: from mail.maildlp.com (unknown [172.19.163.15])
	by canpmsgout10.his.huawei.com (SkyGuard) with ESMTPS id 4jvHYL1npBz1K99M;
	Wed, 23 Dec 2026 11:29:42 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id AB39740586;
	Wed, 23 Dec 2026 11:31:18 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:31:16 +0800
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
Subject: [RFC PATCH 34/86] KVM: arm64: pvm: Emulate the GICv3 CPU interface
Date: Wed, 23 Dec 2026 11:28:42 +0800
Message-ID: <20261223032939.2588-35-jiangkunkun@huawei.com>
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

From: Qinxiong Yang <yangqinxiong@huawei.com>

With no hardware list registers, KVM must select interrupts directly
from the VGIC active and pending (AP) list. Emulate the Group 1 ICC
registers for Linux guests using combined EOI. Keep the per-vCPU state
in VMCR and AP1R0 and reuse the VGIC interrupt and SGI paths. Group 0
and FIQ delivery remain unsupported.

HPPIR1 reports the highest priority pending interrupt without
acknowledging it. IAR1 must also check the priority mask and
preemption level. Pending state can change during the scan, so recheck
the chosen IRQ under its lock before acknowledging it (IHI0069H.b
sections 13.1.5 and 13.1.7).

Changing BPR1 can affect preemption without changing the running
priority. Record the implemented priority in AP1R0 and apply the
current BPR1 when comparing active and pending priorities (IHI0069H.b
sections 4.8.3 to 4.8.6).

With EOImode 0, ignore writes to DIR. EOIR1 drops the active priority
even for an LPI, which has no active state. For other interrupts it
also deactivates the IRQ (IHI0069H.b sections 12.2.8 and 13.1.3).

An active SPI stays on the acknowledging vCPU until deactivation. For
a pending, inactive SPI, update the AP lists on a GICD_IROUTER write
as the old target may never run again. After resampling, let the VGIC
update the list if the IRQ no longer belongs on this vCPU.

An individually disabled SPI leaves the AP list and can be queued again
on enable. Disabling Group 1 at the Distributor leaves an enabled,
pending SPI on its target's list so re-enabling Group 1 can find it.

Expose the same fixed CTLR to the guest and userspace. Reject a
mismatched restore before touching PMR, BPR1 or the advertised
priority width. Mask unimplemented PMR bits and enforce the Group 1
binary point minimum, including at reset.

Signed-off-by: Qinxiong Yang <yangqinxiong@huawei.com>
Co-developed-by: Kunkun Jiang <jiangkunkun@huawei.com>
Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/include/asm/kvm_pvm.h   |  16 ++
 arch/arm64/kvm/Makefile            |   2 +-
 arch/arm64/kvm/pvm/vgic.c          | 351 +++++++++++++++++++++++++++++
 arch/arm64/kvm/sys_regs.c          |  74 ++++--
 arch/arm64/kvm/vgic-sys-reg-v3.c   |   9 +
 arch/arm64/kvm/vgic/vgic-mmio-v3.c |  39 +++-
 arch/arm64/kvm/vgic/vgic-v3.c      |  15 ++
 arch/arm64/kvm/vgic/vgic.c         |  11 +-
 arch/arm64/kvm/vgic/vgic.h         |   5 +
 9 files changed, 493 insertions(+), 29 deletions(-)
 create mode 100644 arch/arm64/include/asm/kvm_pvm.h
 create mode 100644 arch/arm64/kvm/pvm/vgic.c

diff --git a/arch/arm64/include/asm/kvm_pvm.h b/arch/arm64/include/asm/kvm_pvm.h
new file mode 100644
index 000000000000..e3851540740f
--- /dev/null
+++ b/arch/arm64/include/asm/kvm_pvm.h
@@ -0,0 +1,16 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (C) 2026 Huawei Technologies Co., Ltd.
+ * Author: Kunkun Jiang <jiangkunkun@huawei.com>
+ */
+
+#ifndef __ARM64_KVM_PVM_H__
+#define __ARM64_KVM_PVM_H__
+
+#include <linux/types.h>
+
+struct kvm_vcpu;
+bool kvm_pvm_vgic_cpuif_access(struct kvm_vcpu *vcpu, u32 sysreg,
+			       bool is_write, u64 *val);
+
+#endif /* __ARM64_KVM_PVM_H__ */
diff --git a/arch/arm64/kvm/Makefile b/arch/arm64/kvm/Makefile
index 403d7fd6500d..8ab8f48beba0 100644
--- a/arch/arm64/kvm/Makefile
+++ b/arch/arm64/kvm/Makefile
@@ -27,7 +27,7 @@ kvm-y += arm.o mmu.o mmio.o psci.o hypercalls.o pvtime.o \
 	 vgic/vgic-v5.o vgic/vgic-v5-tables.o vgic/vgic-irs-v5.o \
 	 vgic-sys-reg-v5.o
 
-kvm-y += pvm/pvm.o pvm/exception.o
+kvm-y += pvm/pvm.o pvm/exception.o pvm/vgic.o
 
 kvm-$(CONFIG_HW_PERF_EVENTS)  += pmu-emul.o pmu.o
 kvm-$(CONFIG_ARM64_PTR_AUTH)  += pauth.o
diff --git a/arch/arm64/kvm/pvm/vgic.c b/arch/arm64/kvm/pvm/vgic.c
new file mode 100644
index 000000000000..7a2e8930c993
--- /dev/null
+++ b/arch/arm64/kvm/pvm/vgic.c
@@ -0,0 +1,351 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (C) 2026 Huawei Technologies Co., Ltd.
+ * Author: Qinxiong Yang <yangqinxiong@huawei.com>
+ */
+
+/*
+ * PVM supports only Linux guests using Group 1 interrupts. All Group 0
+ * functionality is outside the supported guest configuration, including
+ * its CPU-interface state and register operations, interrupt delivery,
+ * and FIQ injection. Existing Group 0 register accessors do not imply
+ * support for Group 0 functionality.
+ */
+
+#include <linux/irqchip/arm-gic-v3.h>
+#include <linux/kvm_host.h>
+
+#include <kvm/arm_vgic.h>
+
+#include <asm/kvm_emulate.h>
+#include <asm/kvm_pvm.h>
+#include <asm/sysreg.h>
+
+#include "../vgic/vgic.h"
+
+#define PVM_VGIC_IDLE_PRIORITY	0xff
+#define PVM_VGIC_INTID_MASK	GENMASK(23, 0)
+
+static u8 pvm_vgic_group_priority(u8 priority, const struct vgic_vmcr *vmcr)
+{
+	return priority & (u8)(0xffU << vmcr->abpr);
+}
+
+static u8 pvm_vgic_running_priority(struct kvm_vcpu *vcpu)
+{
+	struct vgic_v3_cpu_if *cpu_if = &vcpu->arch.vgic_cpu.vgic_v3;
+	u32 apr = (u32)cpu_if->vgic_ap1r[0];
+
+	if (!apr)
+		return PVM_VGIC_IDLE_PRIORITY;
+
+	return (u8)(__ffs(apr) << PVM_VGIC_BPR_MIN);
+}
+
+static void pvm_vgic_set_active_priority(struct kvm_vcpu *vcpu, u8 priority)
+{
+	struct vgic_v3_cpu_if *cpu_if = &vcpu->arch.vgic_cpu.vgic_v3;
+
+	/* APR records the acknowledged priority independently of BPR1. */
+	cpu_if->vgic_ap1r[0] |= BIT(priority >> PVM_VGIC_BPR_MIN);
+}
+
+static void pvm_vgic_drop_priority(struct kvm_vcpu *vcpu)
+{
+	struct vgic_v3_cpu_if *cpu_if = &vcpu->arch.vgic_cpu.vgic_v3;
+	u32 apr = (u32)cpu_if->vgic_ap1r[0];
+	unsigned int bit;
+
+	if (!apr)
+		return;
+
+	bit = __ffs(apr);
+	cpu_if->vgic_ap1r[0] &= ~BIT_ULL(bit);
+}
+
+static bool pvm_vgic_irq_pending(struct kvm_vcpu *vcpu,
+				 struct vgic_irq *irq,
+				 const struct vgic_vmcr *vmcr)
+{
+	if (!READ_ONCE(vcpu->kvm->arch.vgic.enabled) || !vmcr->grpen1)
+		return false;
+
+	if (!irq->group || !irq->enabled || irq->active ||
+	    !irq_is_pending(irq))
+		return false;
+
+	return vgic_target_oracle(irq) == vcpu;
+}
+
+static bool pvm_vgic_irq_deliverable(struct kvm_vcpu *vcpu,
+				     struct vgic_irq *irq,
+				     const struct vgic_vmcr *vmcr,
+				     u8 running_priority)
+{
+	if (!pvm_vgic_irq_pending(vcpu, irq, vmcr))
+		return false;
+
+	if (irq->priority >= vmcr->pmr)
+		return false;
+
+	if (running_priority == PVM_VGIC_IDLE_PRIORITY)
+		return true;
+
+	return pvm_vgic_group_priority(irq->priority, vmcr) <
+	       pvm_vgic_group_priority(running_priority, vmcr);
+}
+
+/* Must be called with the VCPU AP-list lock held. */
+static struct vgic_irq *pvm_vgic_pick_irq(struct kvm_vcpu *vcpu,
+					  const struct vgic_vmcr *vmcr,
+					  u8 running_priority)
+{
+	struct vgic_cpu *vgic_cpu = &vcpu->arch.vgic_cpu;
+	struct vgic_irq *irq, *best = NULL;
+	u8 best_priority = PVM_VGIC_IDLE_PRIORITY;
+	u32 best_intid = U32_MAX;
+
+	lockdep_assert_held(&vgic_cpu->ap_list_lock);
+
+	list_for_each_entry(irq, &vgic_cpu->ap_list_head, ap_list) {
+		raw_spin_lock(&irq->irq_lock);
+		if (pvm_vgic_irq_deliverable(vcpu, irq, vmcr,
+					     running_priority) &&
+		    (irq->priority < best_priority ||
+		     (irq->priority == best_priority && irq->intid < best_intid))) {
+			best = irq;
+			best_priority = irq->priority;
+			best_intid = irq->intid;
+		}
+		raw_spin_unlock(&irq->irq_lock);
+	}
+
+	return best;
+}
+
+static u32 pvm_vgic_peek_hppir1(struct kvm_vcpu *vcpu)
+{
+	struct vgic_cpu *vgic_cpu = &vcpu->arch.vgic_cpu;
+	struct vgic_irq *irq, *best = NULL;
+	struct vgic_vmcr vmcr;
+	unsigned long flags;
+	u8 best_priority = PVM_VGIC_IDLE_PRIORITY;
+	u32 best_intid = U32_MAX;
+
+	vgic_v3_get_vmcr(vcpu, &vmcr);
+	raw_spin_lock_irqsave(&vgic_cpu->ap_list_lock, flags);
+	list_for_each_entry(irq, &vgic_cpu->ap_list_head, ap_list) {
+		raw_spin_lock(&irq->irq_lock);
+		if (pvm_vgic_irq_pending(vcpu, irq, &vmcr) &&
+		    (irq->priority < best_priority ||
+		     (irq->priority == best_priority &&
+		      irq->intid < best_intid))) {
+			best = irq;
+			best_priority = irq->priority;
+			best_intid = irq->intid;
+		}
+		raw_spin_unlock(&irq->irq_lock);
+	}
+	raw_spin_unlock_irqrestore(&vgic_cpu->ap_list_lock, flags);
+
+	return best ? best_intid : ICC_IAR1_EL1_SPURIOUS;
+}
+
+static u32 pvm_vgic_read_iar1(struct kvm_vcpu *vcpu)
+{
+	struct vgic_cpu *vgic_cpu = &vcpu->arch.vgic_cpu;
+	struct vgic_irq *irq;
+	struct vgic_vmcr vmcr;
+	unsigned long flags;
+	u32 intid = ICC_IAR1_EL1_SPURIOUS;
+
+	vgic_v3_get_vmcr(vcpu, &vmcr);
+	raw_spin_lock_irqsave(&vgic_cpu->ap_list_lock, flags);
+
+	/*
+	 * An injector can change pending state while we scan.  Revalidate the
+	 * selected interrupt under its lock before performing the acknowledge.
+	 */
+	irq = pvm_vgic_pick_irq(vcpu, &vmcr,
+				pvm_vgic_running_priority(vcpu));
+	if (irq) {
+		raw_spin_lock(&irq->irq_lock);
+		if (!pvm_vgic_irq_deliverable(vcpu, irq, &vmcr,
+					      pvm_vgic_running_priority(vcpu)))
+			goto unlock_irq;
+
+		intid = irq->intid;
+		/* IAR consumes the current software pending instance. */
+		irq->pending_latch = false;
+		/* Mapped level IRQ inputs report rising edges, not line levels. */
+		if (vgic_irq_is_mapped_level(irq))
+			irq->line_level = false;
+		/* LPIs have no architectural active state. */
+		if (irq->intid < VGIC_MIN_LPI)
+			irq->active = true;
+		pvm_vgic_set_active_priority(vcpu, irq->priority);
+unlock_irq:
+		raw_spin_unlock(&irq->irq_lock);
+	}
+
+	raw_spin_unlock_irqrestore(&vgic_cpu->ap_list_lock, flags);
+	return intid;
+}
+
+static void pvm_vgic_write_eoir1(struct kvm_vcpu *vcpu, u32 intid)
+{
+	struct vgic_cpu *vgic_cpu = &vcpu->arch.vgic_cpu;
+	struct vgic_irq *irq;
+	unsigned long flags;
+	bool prune = false;
+	bool notify = false;
+
+	/* Special INTIDs written to EOIR are ignored. */
+	if (intid > VGIC_MAX_SPI && intid < VGIC_MIN_LPI)
+		return;
+
+	/*
+	 * Drop the acknowledged priority recorded in APR, independently of
+	 * the IRQ's current configured priority. Out-of-order EOIR writes
+	 * are architecturally UNPREDICTABLE; no INTID stack is maintained.
+	 */
+	raw_spin_lock_irqsave(&vgic_cpu->ap_list_lock, flags);
+	pvm_vgic_drop_priority(vcpu);
+
+	/* LPIs contribute to running priority but have no active state. */
+	if (intid >= VGIC_MIN_LPI)
+		goto unlock;
+
+	list_for_each_entry(irq, &vgic_cpu->ap_list_head, ap_list) {
+		if (irq->intid != intid)
+			continue;
+
+		raw_spin_lock(&irq->irq_lock);
+		if (!irq->active) {
+			raw_spin_unlock(&irq->irq_lock);
+			break;
+		}
+
+		/* Preserve software pending state set after the acknowledge. */
+		irq->active = false;
+
+		/* No LR.HW is available to deactivate the physical interrupt. */
+		if (irq->hw && !vgic_irq_needs_resampling(irq))
+			vgic_irq_set_phys_active(irq, false);
+
+		vgic_irq_handle_resampling(irq, true, irq_is_pending(irq));
+		notify = irq->config == VGIC_CONFIG_LEVEL &&
+			 vgic_valid_spi(vcpu->kvm, intid);
+
+		/* A masked pending IRQ can lose its current owner too. */
+		prune = vgic_target_oracle(irq) != vcpu;
+		raw_spin_unlock(&irq->irq_lock);
+		break;
+	}
+unlock:
+	raw_spin_unlock_irqrestore(&vgic_cpu->ap_list_lock, flags);
+
+	if (prune)
+		kvm_vgic_process_async_update(vcpu);
+
+	if (notify)
+		kvm_notify_acked_irq(vcpu->kvm, 0, intid - VGIC_NR_PRIVATE_IRQS);
+}
+
+bool kvm_pvm_vgic_cpuif_access(struct kvm_vcpu *vcpu, u32 sysreg,
+			       bool is_write, u64 *val)
+{
+	struct vgic_cpu *vgic_cpu = &vcpu->arch.vgic_cpu;
+	struct vgic_v3_cpu_if *cpu_if = &vgic_cpu->vgic_v3;
+	struct vgic_vmcr vmcr;
+
+	if (!kvm_has_gicv3(vcpu->kvm))
+		return false;
+
+	vgic_v3_get_vmcr(vcpu, &vmcr);
+
+	switch (sysreg) {
+	case SYS_ICC_IAR0_EL1:
+	case SYS_ICC_HPPIR0_EL1:
+		if (!is_write)
+			*val = ICC_IAR1_EL1_SPURIOUS;
+		return !is_write;
+	case SYS_ICC_EOIR0_EL1:
+	case SYS_ICC_DIR_EL1:
+		return is_write;
+	case SYS_ICC_IAR1_EL1:
+		if (!is_write)
+			*val = pvm_vgic_read_iar1(vcpu);
+		return !is_write;
+	case SYS_ICC_HPPIR1_EL1:
+		if (!is_write)
+			*val = pvm_vgic_peek_hppir1(vcpu);
+		return !is_write;
+	case SYS_ICC_EOIR1_EL1:
+		if (is_write)
+			pvm_vgic_write_eoir1(vcpu, *val & PVM_VGIC_INTID_MASK);
+		return is_write;
+	case SYS_ICC_PMR_EL1:
+		if (is_write) {
+			vmcr.pmr = *val & ICC_PMR_EL1_MASK;
+			vgic_v3_set_vmcr(vcpu, &vmcr);
+		} else {
+			*val = vmcr.pmr;
+		}
+		return true;
+	case SYS_ICC_BPR0_EL1:
+		/* Group 0 is outside the supported guest configuration. */
+		if (!is_write)
+			*val = 0;
+		return true;
+	case SYS_ICC_BPR1_EL1:
+		if (is_write) {
+			vmcr.abpr = *val & ICC_BPR1_EL1_MASK;
+			vgic_v3_set_vmcr(vcpu, &vmcr);
+		} else {
+			*val = vmcr.abpr;
+		}
+		return true;
+	case SYS_ICC_CTLR_EL1:
+		if (!is_write)
+			*val = PVM_VGIC_CTLR;
+		return true;
+	case SYS_ICC_IGRPEN0_EL1:
+		/* Group 0 is outside the supported guest configuration. */
+		if (!is_write)
+			*val = 0;
+		return true;
+	case SYS_ICC_IGRPEN1_EL1:
+		if (is_write) {
+			vmcr.grpen1 = *val & 1;
+			vgic_v3_set_vmcr(vcpu, &vmcr);
+		} else {
+			*val = vmcr.grpen1;
+		}
+		return true;
+	case SYS_ICC_RPR_EL1:
+		if (!is_write)
+			*val = pvm_vgic_running_priority(vcpu);
+		return !is_write;
+	case SYS_ICC_SRE_EL1:
+		if (!is_write)
+			*val = cpu_if->vgic_sre;
+		/* GICv3-only mode exposes SRE/DIB/DFB as RAO/WI. */
+		return true;
+	case SYS_ICC_AP0R0_EL1:
+		/* Group 0 is outside the supported guest configuration. */
+		if (!is_write)
+			*val = 0;
+		return true;
+	case SYS_ICC_AP1R0_EL1:
+		if (is_write) {
+			guard(raw_spinlock_irqsave)(&vgic_cpu->ap_list_lock);
+			cpu_if->vgic_ap1r[0] = (u32)*val;
+		} else {
+			*val = (u32)cpu_if->vgic_ap1r[0];
+		}
+		return true;
+	default:
+		return false;
+	}
+}
diff --git a/arch/arm64/kvm/sys_regs.c b/arch/arm64/kvm/sys_regs.c
index ad1734d7b353..605a8373cbb7 100644
--- a/arch/arm64/kvm/sys_regs.c
+++ b/arch/arm64/kvm/sys_regs.c
@@ -31,6 +31,7 @@
 #include <asm/kvm_hyp.h>
 #include <asm/kvm_mmu.h>
 #include <asm/kvm_nested.h>
+#include <asm/kvm_pvm.h>
 #include <asm/perf_event.h>
 #include <asm/sysreg.h>
 
@@ -930,6 +931,19 @@ static bool access_gicv5_ppi_enabler(struct kvm_vcpu *vcpu,
 	return true;
 }
 
+static bool access_pvm_vgic_cpuif(struct kvm_vcpu *vcpu,
+				  struct sys_reg_params *p,
+				  const struct sys_reg_desc *r)
+{
+	if (!kvm_pvm_vgic_cpuif_access(vcpu, reg_to_encoding(r),
+				       p->is_write, &p->regval)) {
+		kvm_inject_undefined(vcpu);
+		return false;
+	}
+
+	return true;
+}
+
 static bool trap_raz_wi(struct kvm_vcpu *vcpu,
 			struct sys_reg_params *p,
 			const struct sys_reg_desc *r)
@@ -3899,7 +3913,8 @@ static const struct sys_reg_desc sys_reg_descs[] = {
 	{ SYS_DESC(SYS_CurrentEL), undef_access,
 	  .pvm_access = access_currentel },
 
-	{ SYS_DESC(SYS_ICC_PMR_EL1), undef_access },
+	{ SYS_DESC(SYS_ICC_PMR_EL1), undef_access,
+	  .pvm_access = access_pvm_vgic_cpuif },
 
 	{ SYS_DESC(SYS_AFSR0_EL1), access_vm_reg, reset_unknown, AFSR0_EL1 },
 	{ SYS_DESC(SYS_AFSR1_EL1), access_vm_reg, reset_unknown, AFSR1_EL1 },
@@ -3975,15 +3990,21 @@ static const struct sys_reg_desc sys_reg_descs[] = {
 	  .set_user = set_vbar, .pvm_access = pvm_access_vbar },
 	{ SYS_DESC(SYS_DISR_EL1), NULL, reset_val, DISR_EL1, 0 },
 
-	{ SYS_DESC(SYS_ICC_IAR0_EL1), undef_access },
-	{ SYS_DESC(SYS_ICC_EOIR0_EL1), undef_access },
-	{ SYS_DESC(SYS_ICC_HPPIR0_EL1), undef_access },
-	{ SYS_DESC(SYS_ICC_BPR0_EL1), undef_access },
-	{ SYS_DESC(SYS_ICC_AP0R0_EL1), undef_access },
+	{ SYS_DESC(SYS_ICC_IAR0_EL1), undef_access,
+	  .pvm_access = access_pvm_vgic_cpuif },
+	{ SYS_DESC(SYS_ICC_EOIR0_EL1), undef_access,
+	  .pvm_access = access_pvm_vgic_cpuif },
+	{ SYS_DESC(SYS_ICC_HPPIR0_EL1), undef_access,
+	  .pvm_access = access_pvm_vgic_cpuif },
+	{ SYS_DESC(SYS_ICC_BPR0_EL1), undef_access,
+	  .pvm_access = access_pvm_vgic_cpuif },
+	{ SYS_DESC(SYS_ICC_AP0R0_EL1), undef_access,
+	  .pvm_access = access_pvm_vgic_cpuif },
 	{ SYS_DESC(SYS_ICC_AP0R1_EL1), undef_access },
 	{ SYS_DESC(SYS_ICC_AP0R2_EL1), undef_access },
 	{ SYS_DESC(SYS_ICC_AP0R3_EL1), undef_access },
-	{ SYS_DESC(SYS_ICC_AP1R0_EL1), undef_access },
+	{ SYS_DESC(SYS_ICC_AP1R0_EL1), undef_access,
+	  .pvm_access = access_pvm_vgic_cpuif },
 	{ SYS_DESC(SYS_ICC_AP1R1_EL1), undef_access },
 	{ SYS_DESC(SYS_ICC_AP1R2_EL1), undef_access },
 	{ SYS_DESC(SYS_ICC_AP1R3_EL1), undef_access },
@@ -3991,19 +4012,32 @@ static const struct sys_reg_desc sys_reg_descs[] = {
 	{ SYS_DESC(SYS_ICC_IAFFIDR_EL1), access_gicv5_iaffid },
 	{ SYS_DESC(SYS_ICC_PPI_ENABLER0_EL1), access_gicv5_ppi_enabler },
 	{ SYS_DESC(SYS_ICC_PPI_ENABLER1_EL1), access_gicv5_ppi_enabler },
-	{ SYS_DESC(SYS_ICC_DIR_EL1), access_gic_dir },
-	{ SYS_DESC(SYS_ICC_RPR_EL1), undef_access },
-	{ SYS_DESC(SYS_ICC_SGI1R_EL1), access_gic_sgi },
-	{ SYS_DESC(SYS_ICC_ASGI1R_EL1), access_gic_sgi },
-	{ SYS_DESC(SYS_ICC_SGI0R_EL1), access_gic_sgi },
-	{ SYS_DESC(SYS_ICC_IAR1_EL1), undef_access },
-	{ SYS_DESC(SYS_ICC_EOIR1_EL1), undef_access },
-	{ SYS_DESC(SYS_ICC_HPPIR1_EL1), undef_access },
-	{ SYS_DESC(SYS_ICC_BPR1_EL1), undef_access },
-	{ SYS_DESC(SYS_ICC_CTLR_EL1), undef_access },
-	{ SYS_DESC(SYS_ICC_SRE_EL1), access_gic_sre },
-	{ SYS_DESC(SYS_ICC_IGRPEN0_EL1), undef_access },
-	{ SYS_DESC(SYS_ICC_IGRPEN1_EL1), undef_access },
+	{ SYS_DESC(SYS_ICC_DIR_EL1), access_gic_dir,
+	  .pvm_access = access_pvm_vgic_cpuif },
+	{ SYS_DESC(SYS_ICC_RPR_EL1), undef_access,
+	  .pvm_access = access_pvm_vgic_cpuif },
+	{ SYS_DESC(SYS_ICC_SGI1R_EL1), access_gic_sgi,
+	  .pvm_access = access_gic_sgi },
+	{ SYS_DESC(SYS_ICC_ASGI1R_EL1), access_gic_sgi,
+	  .pvm_access = access_gic_sgi },
+	{ SYS_DESC(SYS_ICC_SGI0R_EL1), access_gic_sgi,
+	  .pvm_access = access_gic_sgi },
+	{ SYS_DESC(SYS_ICC_IAR1_EL1), undef_access,
+	  .pvm_access = access_pvm_vgic_cpuif },
+	{ SYS_DESC(SYS_ICC_EOIR1_EL1), undef_access,
+	  .pvm_access = access_pvm_vgic_cpuif },
+	{ SYS_DESC(SYS_ICC_HPPIR1_EL1), undef_access,
+	  .pvm_access = access_pvm_vgic_cpuif },
+	{ SYS_DESC(SYS_ICC_BPR1_EL1), undef_access,
+	  .pvm_access = access_pvm_vgic_cpuif },
+	{ SYS_DESC(SYS_ICC_CTLR_EL1), undef_access,
+	  .pvm_access = access_pvm_vgic_cpuif },
+	{ SYS_DESC(SYS_ICC_SRE_EL1), access_gic_sre,
+	  .pvm_access = access_pvm_vgic_cpuif },
+	{ SYS_DESC(SYS_ICC_IGRPEN0_EL1), undef_access,
+	  .pvm_access = access_pvm_vgic_cpuif },
+	{ SYS_DESC(SYS_ICC_IGRPEN1_EL1), undef_access,
+	  .pvm_access = access_pvm_vgic_cpuif },
 
 	{ SYS_DESC(SYS_CONTEXTIDR_EL1), access_vm_reg, reset_val, CONTEXTIDR_EL1, 0,
 	  .pvm_access = access_rw },
diff --git a/arch/arm64/kvm/vgic-sys-reg-v3.c b/arch/arm64/kvm/vgic-sys-reg-v3.c
index 89315336b9d3..12291fef300d 100644
--- a/arch/arm64/kvm/vgic-sys-reg-v3.c
+++ b/arch/arm64/kvm/vgic-sys-reg-v3.c
@@ -17,6 +17,10 @@ static int set_gic_ctlr(struct kvm_vcpu *vcpu, const struct sys_reg_desc *r,
 	struct vgic_cpu *vgic_v3_cpu = &vcpu->arch.vgic_cpu;
 	struct vgic_vmcr vmcr;
 
+	/* The software CPU interface has no writable CTLR fields. */
+	if (is_pvm_mode())
+		return val == PVM_VGIC_CTLR ? 0 : -EINVAL;
+
 	vgic_get_vmcr(vcpu, &vmcr);
 
 	/*
@@ -63,6 +67,11 @@ static int get_gic_ctlr(struct kvm_vcpu *vcpu, const struct sys_reg_desc *r,
 	struct vgic_vmcr vmcr;
 	u64 val;
 
+	if (is_pvm_mode()) {
+		*valp = PVM_VGIC_CTLR;
+		return 0;
+	}
+
 	vgic_get_vmcr(vcpu, &vmcr);
 	val = 0;
 	val |= FIELD_PREP(ICC_CTLR_EL1_PRI_BITS_MASK, vgic_v3_cpu->num_pri_bits - 1);
diff --git a/arch/arm64/kvm/vgic/vgic-mmio-v3.c b/arch/arm64/kvm/vgic/vgic-mmio-v3.c
index f9ff553bbbf1..4eef09936f8a 100644
--- a/arch/arm64/kvm/vgic/vgic-mmio-v3.c
+++ b/arch/arm64/kvm/vgic/vgic-mmio-v3.c
@@ -14,6 +14,7 @@
 #include <asm/kvm_emulate.h>
 #include <asm/kvm_arm.h>
 #include <asm/kvm_mmu.h>
+#include <asm/virt.h>
 
 #include "vgic.h"
 #include "vgic-mmio.h"
@@ -130,7 +131,7 @@ static void vgic_mmio_write_v3_misc(struct kvm_vcpu *vcpu,
 		was_enabled = dist->enabled;
 		is_hwsgi = dist->nassgireq;
 
-		dist->enabled = val & GICD_CTLR_ENABLE_SS_G1;
+		WRITE_ONCE(dist->enabled, val & GICD_CTLR_ENABLE_SS_G1);
 
 		/* Not a GICv4.1? No HW SGIs */
 		if (!vgic_supports_direct_sgis(vcpu->kvm))
@@ -205,7 +206,7 @@ static int vgic_mmio_uaccess_write_v3_misc(struct kvm_vcpu *vcpu,
 		if (!vgic_supports_direct_sgis(vcpu->kvm))
 			val &= ~GICD_CTLR_nASSGIreq;
 
-		dist->enabled = val & GICD_CTLR_ENABLE_SS_G1;
+		WRITE_ONCE(dist->enabled, val & GICD_CTLR_ENABLE_SS_G1);
 		dist->nassgireq = val & GICD_CTLR_nASSGIreq;
 		return 0;
 	}
@@ -232,6 +233,35 @@ static unsigned long vgic_mmio_read_irouter(struct kvm_vcpu *vcpu,
 	return ret;
 }
 
+/*
+ * An SPI can already be queued on a vCPU that will not run again.
+ * Update its AP list here so the new target can acknowledge it.
+ */
+static void pvm_requeue_spi(struct kvm *kvm, struct vgic_irq *irq,
+			   unsigned long flags) __releases(&irq->irq_lock)
+{
+	while (irq->vcpu) {
+		struct kvm_vcpu *owner = irq->vcpu;
+
+		if (owner == vgic_target_oracle(irq)) {
+			raw_spin_unlock_irqrestore(&irq->irq_lock, flags);
+			return;
+		}
+
+		/* Take the AP list lock first, then recheck ownership and routing. */
+		raw_spin_unlock(&irq->irq_lock);
+		raw_spin_lock(&owner->arch.vgic_cpu.ap_list_lock);
+		raw_spin_lock(&irq->irq_lock);
+		if (irq->vcpu == owner && owner != vgic_target_oracle(irq)) {
+			list_del(&irq->ap_list);
+			irq->vcpu = NULL;
+		}
+		raw_spin_unlock(&owner->arch.vgic_cpu.ap_list_lock);
+	}
+
+	vgic_queue_irq_unlock(kvm, irq, flags);
+}
+
 static void vgic_mmio_write_irouter(struct kvm_vcpu *vcpu,
 				    gpa_t addr, unsigned int len,
 				    unsigned long val)
@@ -255,7 +285,10 @@ static void vgic_mmio_write_irouter(struct kvm_vcpu *vcpu,
 	irq->mpidr = val & GENMASK(23, 0);
 	irq->target_vcpu = kvm_mpidr_to_vcpu(vcpu->kvm, irq->mpidr);
 
-	raw_spin_unlock_irqrestore(&irq->irq_lock, flags);
+	if (is_pvm_mode())
+		pvm_requeue_spi(vcpu->kvm, irq, flags);
+	else
+		raw_spin_unlock_irqrestore(&irq->irq_lock, flags);
 	vgic_put_irq(vcpu->kvm, irq);
 }
 
diff --git a/arch/arm64/kvm/vgic/vgic-v3.c b/arch/arm64/kvm/vgic/vgic-v3.c
index 7ce26e500299..ed3430ba18fa 100644
--- a/arch/arm64/kvm/vgic/vgic-v3.c
+++ b/arch/arm64/kvm/vgic/vgic-v3.c
@@ -410,6 +410,16 @@ void vgic_v3_clear_lr(struct kvm_vcpu *vcpu, int lr)
 	vcpu->arch.vgic_cpu.vgic_v3.vgic_lr[lr] = 0;
 }
 
+static u32 pvm_vgic_sanitise_vmcr(u32 vmcr)
+{
+	u32 bpr = FIELD_GET(ICH_VMCR_EL2_VBPR1, vmcr);
+	u32 pmr = FIELD_GET(ICH_VMCR_EL2_VPMR, vmcr);
+
+	FIELD_MODIFY(ICH_VMCR_EL2_VBPR1, &vmcr, max(bpr, PVM_VGIC_BPR_MIN));
+	FIELD_MODIFY(ICH_VMCR_EL2_VPMR, &vmcr, pmr & (0xffU << PVM_VGIC_BPR_MIN));
+	return vmcr;
+}
+
 void vgic_v3_set_vmcr(struct kvm_vcpu *vcpu, struct vgic_vmcr *vmcrp)
 {
 	struct vgic_v3_cpu_if *cpu_if = &vcpu->arch.vgic_cpu.vgic_v3;
@@ -435,6 +445,8 @@ void vgic_v3_set_vmcr(struct kvm_vcpu *vcpu, struct vgic_vmcr *vmcrp)
 	vmcr |= FIELD_PREP(ICH_VMCR_EL2_VENG0, vmcrp->grpen0);
 	vmcr |= FIELD_PREP(ICH_VMCR_EL2_VENG1, vmcrp->grpen1);
 
+	if (is_pvm_mode())
+		vmcr = pvm_vgic_sanitise_vmcr(vmcr);
 	cpu_if->vgic_vmcr = vmcr;
 }
 
@@ -445,6 +457,9 @@ void vgic_v3_get_vmcr(struct kvm_vcpu *vcpu, struct vgic_vmcr *vmcrp)
 	u32 vmcr;
 
 	vmcr = cpu_if->vgic_vmcr;
+	/* The zeroed reset state also has to expose the implemented BPR1. */
+	if (is_pvm_mode())
+		vmcr = pvm_vgic_sanitise_vmcr(vmcr);
 
 	if (model == KVM_DEV_TYPE_ARM_VGIC_V2) {
 		vmcrp->ackctl = FIELD_GET(ICH_VMCR_EL2_VAckCtl, vmcr);
diff --git a/arch/arm64/kvm/vgic/vgic.c b/arch/arm64/kvm/vgic/vgic.c
index ad0c60840291..e627ff51f54f 100644
--- a/arch/arm64/kvm/vgic/vgic.c
+++ b/arch/arm64/kvm/vgic/vgic.c
@@ -270,7 +270,7 @@ void vgic_irq_set_phys_active(struct vgic_irq *irq, bool active)
  *
  * Based on the current state of the interrupt (enabled, pending,
  * active, vcpu and target_vcpu), compute the next vcpu this should be
- * given to. Return NULL if this shouldn't be injected at all.
+ * queued on. Return NULL if the interrupt should be off the AP lists.
  *
  * Requires the IRQ lock to be held.
  */
@@ -285,12 +285,13 @@ struct kvm_vcpu *vgic_target_oracle(struct vgic_irq *irq)
 	/*
 	 * If the IRQ is not active but enabled and pending, we should direct
 	 * it to its configured target VCPU.
-	 * If the distributor is disabled, pending interrupts shouldn't be
-	 * forwarded.
+	 * PVM keeps the IRQ on its target's AP list while the Distributor
+	 * is disabled. Its software CPU interface checks the group enable
+	 * before signalling or acknowledging the IRQ.
 	 */
 	if (irq->enabled && irq_is_pending(irq)) {
-		if (unlikely(irq->target_vcpu &&
-			     !irq->target_vcpu->kvm->arch.vgic.enabled))
+		if (!is_pvm_mode() && irq->target_vcpu &&
+		    unlikely(!READ_ONCE(irq->target_vcpu->kvm->arch.vgic.enabled)))
 			return NULL;
 
 		return irq->target_vcpu;
diff --git a/arch/arm64/kvm/vgic/vgic.h b/arch/arm64/kvm/vgic/vgic.h
index 97fc3bdf520e..edb36004bb77 100644
--- a/arch/arm64/kvm/vgic/vgic.h
+++ b/arch/arm64/kvm/vgic/vgic.h
@@ -336,6 +336,11 @@ static inline void vgic_get_irq_ref(struct vgic_irq *irq)
 	WARN_ON_ONCE(!vgic_try_get_irq_ref(irq));
 }
 
+/* AP1R0 represents the 32 priority levels implemented by PVM. */
+static_assert(VGIC_PRI_BITS == 5);
+#define PVM_VGIC_BPR_MIN	(8U - VGIC_PRI_BITS)
+#define PVM_VGIC_CTLR		FIELD_PREP(ICC_CTLR_EL1_PRI_BITS_MASK, VGIC_PRI_BITS - 1)
+
 void vgic_v3_fold_lr_state(struct kvm_vcpu *vcpu);
 void vgic_v3_populate_lr(struct kvm_vcpu *vcpu, struct vgic_irq *irq, int lr);
 void vgic_v3_clear_lr(struct kvm_vcpu *vcpu, int lr);
