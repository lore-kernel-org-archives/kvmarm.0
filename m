Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996741;
	b=V1eWslx4cHD8URvsWtUaqLUXOxjw+lYunlgWLP2gNPkclMpBraIq/ym3dj7/MQPalsvW
	 dzqCVXE7EEfh2JAOD6VEQNGbh6ODsMGymKKRgib0YaGCznSM8xR60zoe7MTKjruYNDe/s
	 91ncXzBWFVBiI1hHa2skc8NqYNo0zemQWZwyN5ZeoVsMFOOujkiLf5Lo2Qr74BiPNKYUm
	 y69kIBTnxL2YLxgEsU65DQCsG7n8zCK0UpDrOq98w5+VKryntuq5TBTT3pYcZUyVbgEyS
	 7M/m6IKgrqGmyYlCfy+JVOj997HSMYEajGp+cpz5vtW5j+PSkl31d6nLeT9l/S1fyDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996741;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=8LOQmtoTtP9a3SXDRPZPBSrkVlP7h+UevMHd/hUo1E4=;
	b=DwMFWMo0IEmGvWUMSo9fjFsvYrYvabaczZ0ZCQ8LW4EtBrpmR3tKBrQlNcIe+PdJTm9c
	 hIY1ZlgeWx+0gztF0BZp/SFg/Tx/RO9qtgmWD189ouShvchR8pyUC+9ZNthjVZ3lHrU/p
	 CdEKvN7EbEBzxlhVRM9hg+P8LbxhQXPN2I99/SUWo4RkLcd5wUGRXoxqLhojUpOvNeXE2
	 7vzkBOdEdlE1S5W7TbxS5cJzd5fosww0o6JJYJuAbKGiNtJLFgQM51RrMCk87iJ4OAsSo
	 /NPvYFN1wcrmp3WfEBEsRDVmo6YCj0f81+8kS2fyKDfhVdu6HSrogVf9veq/g3I7gwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b="m4/WmGIh";
	arc=none smtp.remote-ip=113.46.200.225
Received: from canpmsgout10.his.huawei.com (canpmsgout10.his.huawei.com [113.46.200.225])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C8EB60A3808
	for <kvmarm@lists.linux.dev>; Wed, 23 Dec 2026 03:32:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C8EB60A3808
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=m4/WmGIh
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=8LOQmtoTtP9a3SXDRPZPBSrkVlP7h+UevMHd/hUo1E4=;
	b=m4/WmGIhEWNiGWk10EwmfHnirAZBwYz6D9fwtN1wrWIIQvYxW0iOJEV9/hXOaqi109u1sZ+KN
	LbKrzJQR9BhMMLoHeK9VkUcOfTMxtZok+GR27+dyCYb1kaI0Wdh96YDdMr88t+kH+mKfiOLyTqO
	kQxczCoIecL1U6k5UqCvxws=
Received: from mail.maildlp.com (unknown [172.19.163.15])
	by canpmsgout10.his.huawei.com (SkyGuard) with ESMTPS id 4jvHZS619Hz1K99M;
	Wed, 23 Dec 2026 11:30:40 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id 52BD140586;
	Wed, 23 Dec 2026 11:32:17 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:32:15 +0800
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
Subject: [RFC PATCH 61/86] KVM: arm64: pvm: Emulate DC IVAC and reflect EL0 cache traps
Date: Wed, 23 Dec 2026 11:29:09 +0800
Message-ID: <20261223032939.2588-62-jiangkunkun@huawei.com>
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

Invalidating a cache line on behalf of the guest can discard dirty
host data. Clean the line before invalidating it.

DC IVAC requires write permission at the guest VA (Arm ARM, R_JYWZL).
Check this in the guest EL1 walk. A read-only pin suffices to keep the
host page stable during cache maintenance.

Retire DC IVAC without cache maintenance for an in-range MMIO hole.
Retry at the same PC if the memslot is being invalidated or if the
pin fails after a slot change. Return -EFAULT if the pin fails on
an unchanged slot.

Reflect guest EL0 traps caused by SCTLR_EL1.UCI or DZE before the
system instruction lookup (DDI0487M.c D24.2.174). This preserves the
SYS64 syndrome and trapping PC even when KVM has no descriptor for
the instruction.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/include/asm/insn.h |   1 +
 arch/arm64/kvm/Makefile       |   2 +-
 arch/arm64/kvm/handle_exit.c  |   6 ++
 arch/arm64/kvm/pvm/cache.c    | 109 ++++++++++++++++++++++++++++++++++
 arch/arm64/kvm/pvm/pvm.h      |   1 +
 arch/arm64/kvm/sys_regs.c     |  31 +++++++++-
 6 files changed, 148 insertions(+), 2 deletions(-)
 create mode 100644 arch/arm64/kvm/pvm/cache.c

diff --git a/arch/arm64/include/asm/insn.h b/arch/arm64/include/asm/insn.h
index f0ce18d2f15d..393fb8c0c6f4 100644
--- a/arch/arm64/include/asm/insn.h
+++ b/arch/arm64/include/asm/insn.h
@@ -453,6 +453,7 @@ __AARCH64_INSN_FUNCS(clrex,	0xFFFFF0FF, 0xD503305F)
 __AARCH64_INSN_FUNCS(ssbb,	0xFFFFFFFF, 0xD503309F)
 __AARCH64_INSN_FUNCS(pssbb,	0xFFFFFFFF, 0xD503349F)
 __AARCH64_INSN_FUNCS(bti,	0xFFFFFF3F, 0xD503241f)
+__AARCH64_INSN_FUNCS(dc_ivac,	0xFFFFFFE0, 0xD5087620)
 __AARCH64_INSN_FUNCS(at_s1e1r,	0xFFFFFFE0, 0xD5087800)
 __AARCH64_INSN_FUNCS(tlbi,	0xFFF8E000, 0xD5088000)
 
diff --git a/arch/arm64/kvm/Makefile b/arch/arm64/kvm/Makefile
index 96b05d83387f..bfed2e2ded77 100644
--- a/arch/arm64/kvm/Makefile
+++ b/arch/arm64/kvm/Makefile
@@ -28,7 +28,7 @@ kvm-y += arm.o mmu.o mmio.o psci.o hypercalls.o pvtime.o \
 	 vgic-sys-reg-v5.o
 
 kvm-y += pvm/pvm.o pvm/exception.o pvm/vgic.o pvm/rv_timer.o \
-	 pvm/mmu.o pvm/walk.o pvm/tlbi.o pvm/at.o
+	 pvm/mmu.o pvm/walk.o pvm/tlbi.o pvm/at.o pvm/cache.o
 
 kvm-$(CONFIG_HW_PERF_EVENTS)  += pmu-emul.o pmu.o
 kvm-$(CONFIG_ARM64_PTR_AUTH)  += pauth.o
diff --git a/arch/arm64/kvm/handle_exit.c b/arch/arm64/kvm/handle_exit.c
index 0fbdb4a606f3..62946490706d 100644
--- a/arch/arm64/kvm/handle_exit.c
+++ b/arch/arm64/kvm/handle_exit.c
@@ -297,6 +297,12 @@ static int kvm_handle_unknown(struct kvm_vcpu *vcpu)
 		return 1;
 	}
 
+	if (aarch64_insn_is_dc_ivac(insn)) {
+		ret = kvm_pvm_emulate_dc_by_va(vcpu, insn);
+		if (ret)
+			return ret;
+	}
+
 	if (aarch64_insn_is_at_s1e1r(insn))
 		return kvm_pvm_emulate_at(vcpu, insn);
 
diff --git a/arch/arm64/kvm/pvm/cache.c b/arch/arm64/kvm/pvm/cache.c
new file mode 100644
index 000000000000..929ef9f89be9
--- /dev/null
+++ b/arch/arm64/kvm/pvm/cache.c
@@ -0,0 +1,109 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/* Copyright (C) 2026 Huawei Technologies Co., Ltd. */
+
+#include <linux/cacheflush.h>
+#include <linux/kvm_host.h>
+#include <linux/mm.h>
+
+#include <asm/esr.h>
+#include <asm/insn.h>
+#include <asm/kvm_emulate.h>
+#include <asm/kvm_mmu.h>
+#include <asm/kvm_pvm.h>
+
+#include "mmu.h"
+#include "pvm.h"
+
+static int pvm_inject_dc_abort(struct kvm_vcpu *vcpu, u64 va, u32 fsc)
+{
+	u64 esr = ((u64)ESR_ELx_EC_DABT_CUR << ESR_ELx_EC_SHIFT) |
+		  ESR_ELx_IL | ESR_ELx_CM | ESR_ELx_WNR | (fsc & ESR_ELx_FSC);
+
+	/* Supply the data-abort syndrome and operand VA for an UNKNOWN trap. */
+	kvm_inject_sea_dabt(vcpu, va);
+	vcpu_write_sys_reg(vcpu, esr, ESR_EL1);
+	return 1;
+}
+
+int kvm_pvm_emulate_dc_by_va(struct kvm_vcpu *vcpu, u32 insn)
+{
+	struct kvm_s1_trans trans = {};
+	unsigned long kaddr, line;
+	struct kvm_memory_slot *slot;
+	struct kvm_host_map map = {};
+	u64 va;
+	gfn_t gfn;
+	u32 fsc;
+	bool mmu_enabled;
+	int idx, ret;
+
+	if (!is_pvm_mode() || !vcpu_mode_priv(vcpu) ||
+	    !aarch64_insn_is_dc_ivac(insn))
+		return 0;
+
+	va = vcpu_get_reg(vcpu, insn & 0x1f);
+	mmu_enabled = kvm_pvm_vcpu_mmu_enabled(vcpu);
+	idx = srcu_read_lock(&vcpu->kvm->srcu);
+	if (mmu_enabled) {
+		ret = kvm_pvm_walk_shadow_s1(vcpu, va, &trans);
+		if (ret == -EAGAIN) {
+			ret = 1;
+			goto out_error;
+		}
+		if (ret) {
+			fsc = trans.esr & ESR_ELx_FSC;
+			goto out_fault;
+		}
+		/* IVAC requires write permission to the target address. */
+		if (!trans.pw) {
+			fsc = ESR_ELx_FSC_PERM | (trans.level & ESR_ELx_FSC_LEVEL);
+			goto out_fault;
+		}
+	} else {
+		trans.output = va;
+	}
+
+	if (trans.output >= min_t(u64, kvm_phys_size(&vcpu->kvm->arch.mmu),
+				  PVM_SHADOW_S1_KERNEL_BASE)) {
+		fsc = ESR_ELx_FSC_EXTABT;
+		goto out_fault;
+	}
+
+	gfn = gpa_to_gfn(trans.output);
+	slot = kvm_vcpu_gfn_to_memslot(vcpu, gfn);
+	if (!slot)
+		goto out_retire;
+	if (slot->flags & KVM_MEMSLOT_INVALID) {
+		ret = 1;
+		goto out_error;
+	}
+
+	/* Direct CMOs need a stable read pin, rather than a shadow-mapping PFN. */
+	ret = kvm_vcpu_map_readonly(vcpu, gfn, &map);
+	if (ret) {
+		/* The pin does its own lookup and may see a new memslot. */
+		ret = kvm_vcpu_gfn_to_memslot(vcpu, gfn) != slot ? 1 : -EFAULT;
+		goto out_error;
+	}
+	if (pfn_is_map_memory(map.pfn)) {
+		kaddr = (unsigned long)map.hva;
+		line = 4UL << FIELD_GET(CTR_EL0_DminLine_MASK,
+				       read_sysreg(ctr_el0));
+		kaddr += offset_in_page(trans.output);
+		kaddr = ALIGN_DOWN(kaddr, line);
+		/* IVAC must not discard dirty cache lines belonging to the host. */
+		dcache_clean_inval_poc(kaddr, kaddr + line);
+	}
+	kvm_vcpu_unmap(vcpu, &map);
+out_retire:
+	/* There is no host cache maintenance to perform for an MMIO hole. */
+	srcu_read_unlock(&vcpu->kvm->srcu, idx);
+	kvm_incr_pc(vcpu);
+	return 1;
+out_fault:
+	srcu_read_unlock(&vcpu->kvm->srcu, idx);
+	return pvm_inject_dc_abort(vcpu, va, fsc);
+out_error:
+	srcu_read_unlock(&vcpu->kvm->srcu, idx);
+	return ret;
+}
diff --git a/arch/arm64/kvm/pvm/pvm.h b/arch/arm64/kvm/pvm/pvm.h
index a9ef7de15c5b..26a797887080 100644
--- a/arch/arm64/kvm/pvm/pvm.h
+++ b/arch/arm64/kvm/pvm/pvm.h
@@ -9,6 +9,7 @@
 #include <linux/kvm_host.h>
 
 int kvm_pvm_emulate_sysreg(struct kvm_vcpu *vcpu, u32 insn);
+int kvm_pvm_emulate_dc_by_va(struct kvm_vcpu *vcpu, u32 insn);
 int kvm_pvm_emulate_at(struct kvm_vcpu *vcpu, u32 insn);
 int kvm_pvm_read_guest_insn(struct kvm_vcpu *vcpu, u32 *insn);
 
diff --git a/arch/arm64/kvm/sys_regs.c b/arch/arm64/kvm/sys_regs.c
index ceb10618567c..9fc2894dc40d 100644
--- a/arch/arm64/kvm/sys_regs.c
+++ b/arch/arm64/kvm/sys_regs.c
@@ -6043,10 +6043,39 @@ int kvm_handle_sys_reg(struct kvm_vcpu *vcpu)
 		return 1;
 	}
 
+	params = esr_sys64_to_params(esr);
+	/*
+	 * Reflect EL0 traps caused by the guest's SCTLR before the
+	 * instruction lookup, which can reject an unhandled encoding.
+	 */
+	if (pvm_vcpu_in_user_ctxt(vcpu) && params.is_write) {
+		u64 sctlr = vcpu_read_sys_reg(vcpu, SCTLR_EL1);
+
+		switch (sys_reg(params.Op0, params.Op1, params.CRn,
+				params.CRm, params.Op2)) {
+		case SYS_DC_CVAC:
+		case SYS_DC_CVAU:
+		case SYS_DC_CIVAC:
+		case SYS_DC_CVAP:
+		case SYS_DC_CVADP:
+		case SYS_IC_IVAU:
+			if (!(sctlr & SCTLR_EL1_UCI)) {
+				kvm_inject_sync(vcpu, esr);
+				return 1;
+			}
+			break;
+		case SYS_DC_ZVA:
+			if (!(sctlr & SCTLR_EL1_DZE)) {
+				kvm_inject_sync(vcpu, esr);
+				return 1;
+			}
+			break;
+		}
+	}
+
 	if (triage_sysreg_trap(vcpu, &sr_idx))
 		return 1;
 
-	params = esr_sys64_to_params(esr);
 	params.regval = vcpu_get_reg(vcpu, Rt);
 
 	/* System registers have Op0=={2,3}, as per DDI487 J.a C5.1.2 */
