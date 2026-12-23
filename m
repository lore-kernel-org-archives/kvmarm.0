Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996655;
	b=KLTrh1BIHBrrCSknyB6ffLFUuEyRL7Cr/+upM+lOK6wA2y54puWkUfnts2gYMERwcmTN
	 H8OSGfS+ka/hCfL2WqnGtQMzkdAhVutgEulQZZQMAXsjH9Kd9GajJJk84QmZDppVQrkAm
	 C7lnKQnBbcXEIP9Ur+ofeBR2vHSV9LDX7228qOUv25JglOvJt1IqOblag8YmBSKvEkmQj
	 KKYT7xLncs4wDuYzQgBpRTKdwgGsrcrZyXQ7H4KtCpWjVq2/XgIg00FWcSDGu+NUVANt/
	 NWM29Mptr3dbrJ2/fawbb31j/bb6BVcmvubcdNaUamHimqxncDksGEaPgBKIPDNCRBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996655;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=A7pR9tbLtLA1mA4jKI6QcoQfs9xpLI+WWPwqz68eZiA=;
	b=xfVuEdGvjfM1rNRvr2OR8xZT3CVnxSf/gk5uxMrWpDW6C7JjfL9Rq6eHztz4MphhaLMY
	 XtULh6kTbQpF+56IfHMMUaVQVemjAvWkbxKa5dRv8ocJhqtm8vOxsRXbCoDnz5tp2zV4G
	 o7hsUYxNsm1pMO+aHxmvAnqy6MiAxoYTvsSffmIK0CncxjpI3OisvrUjADR+2+umGWdKm
	 jLnGO8SvpGjlOc/M4RUQmyAqjZvBv/3jByJarXbFdQquF4u97cQBnu5xOn6Q5DAsTiAne
	 /9ktiqfrclacoYq0RkaptlaIzdr8W6oXykriUsX1grIPTj5UuLbgcWs8LXAPjAoG+3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=zD5bVliI;
	arc=none smtp.remote-ip=113.46.200.225
Received: from canpmsgout10.his.huawei.com (canpmsgout10.his.huawei.com [113.46.200.225])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE372606A336
	for <kvmarm@lists.linux.dev>; Wed, 23 Dec 2026 03:30:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE372606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=zD5bVliI
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=A7pR9tbLtLA1mA4jKI6QcoQfs9xpLI+WWPwqz68eZiA=;
	b=zD5bVliIny8I4A2Yvrp1HnIEKVRI+XGhT0zakuzR7Y6Ip91VzeWNx8gCYIq9zgGLECzNVpM87
	bookzS2EgXLLJzsD+1YmXdH0969agtdU4i1Z3fBBZw96Pv7ZQnXFYSmQ5fBE+R0JLFAp0XTruR+
	tOhsZkOBHDXSut+ZnTF4oUc=
Received: from mail.maildlp.com (unknown [172.19.163.214])
	by canpmsgout10.his.huawei.com (SkyGuard) with ESMTPS id 4jvHXl4mgcz1K99M;
	Wed, 23 Dec 2026 11:29:11 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id 2B6BC40580;
	Wed, 23 Dec 2026 11:30:48 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:30:46 +0800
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
Subject: [RFC PATCH 20/86] KVM: arm64: pvm: Emulate ERET
Date: Wed, 23 Dec 2026 11:28:28 +0800
Message-ID: <20261223032939.2588-21-jiangkunkun@huawei.com>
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

ERET is undefined at physical EL0. Decode it on an UNKNOWN exit and
check the return mode in the guest's SPSR_EL1 before setting up the
physical return to EL0t.

Restore PC and PSTATE from ELR_EL1 and SPSR_EL1 for returns to EL0t
and EL1h. EL1t is a legal return mode, but PVM requires the guest
kernel to use SP_EL1. Inject UNDEF at the ERET in that case.

For an illegal return, reuse nested KVM's PSTATE handling to set
PSTATE.IL. Restore the saved flags and masks while retaining the
current exception level, stack selection and execution state.

A legal return can also restore PSTATE.IL. A PC alignment fault takes
priority over an illegal execution state exception. The relative
priority of the latter and an instruction abort is
implementation-defined (Arm ARM, R_ZFGJP). Let the CPU resolve this at
the return address and reflect the resulting exception to the guest.

Apply the guest's instruction TBI setting to the return PC even when the
guest MMU is off and the identity mapping uses a different TCR. PVM
hides FEAT_PAuth, so bit 55 of the return address selects TBI0 or TBI1
without a TBID override (DDI0487M.c J1.4.3.272).

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/include/asm/kvm_emulate.h | 37 +++++++++++++++++
 arch/arm64/kvm/Makefile              |  2 +-
 arch/arm64/kvm/emulate-nested.c      | 62 ++++++++++++++--------------
 arch/arm64/kvm/handle_exit.c         | 18 +++++---
 arch/arm64/kvm/pvm/exception.c       | 31 ++++++++++++++
 arch/arm64/kvm/pvm/pvm.h             | 13 ++++++
 6 files changed, 126 insertions(+), 37 deletions(-)
 create mode 100644 arch/arm64/kvm/pvm/exception.c
 create mode 100644 arch/arm64/kvm/pvm/pvm.h

diff --git a/arch/arm64/include/asm/kvm_emulate.h b/arch/arm64/include/asm/kvm_emulate.h
index b7fa3172f89c..fd2c62a39132 100644
--- a/arch/arm64/include/asm/kvm_emulate.h
+++ b/arch/arm64/include/asm/kvm_emulate.h
@@ -78,6 +78,7 @@ void kvm_vcpu_wfi(struct kvm_vcpu *vcpu);
 
 #endif /* ARM64_S390_COMMON == 1 */
 
+u64 kvm_illegal_eret_pstate(struct kvm_vcpu *vcpu, u64 spsr);
 void kvm_emulate_nested_eret(struct kvm_vcpu *vcpu);
 int kvm_inject_nested_sync(struct kvm_vcpu *vcpu, u64 esr_el2);
 int kvm_inject_nested_irq(struct kvm_vcpu *vcpu);
@@ -169,6 +170,42 @@ static __always_inline __u32 *vcpu_fpcr(struct kvm_vcpu *vcpu)
 	return &vcpu->arch.ctxt.fp_regs.fpcr;
 }
 
+/*
+ * The physical ERET always targets EL0t. Check the virtual return mode
+ * before projecting it onto EL0t. EL1t is valid but unsupported by PVM.
+ * SPSR.IL can be set even on a legal return.
+ */
+enum pvm_eret_target {
+	PVM_ERET_LEGAL,
+	PVM_ERET_ILLEGAL,
+	PVM_ERET_EL1T,
+};
+
+static __always_inline enum pvm_eret_target pvm_eret_target(u64 spsr)
+{
+	switch (spsr & (PSR_MODE_MASK | PSR_MODE32_BIT)) {
+	case PSR_MODE_EL0t:
+	case PSR_MODE_EL1h:
+		return PVM_ERET_LEGAL;
+	case PSR_MODE_EL1t:
+		return PVM_ERET_EL1T;
+	default:
+		return PVM_ERET_ILLEGAL;
+	}
+}
+
+/* ERET applies instruction TBI to the new PC even with the MMU off. */
+static __always_inline u64 pvm_eret_pc(struct kvm_cpu_context *ctxt)
+{
+	u64 elr = ctxt_sys_reg(ctxt, ELR_EL1);
+	u64 tbi = (elr & BIT(55)) ? TCR_TBI1 : TCR_TBI0;
+
+	if (ctxt_sys_reg(ctxt, TCR_EL1) & tbi)
+		return sign_extend64(elr, 55);
+
+	return elr;
+}
+
 /*
  * Both guest modes run at EL0, where DAIF can mask exceptions targeted
  * at the host's EL1. Keep the virtual mode and DAIF in the vCPU context
diff --git a/arch/arm64/kvm/Makefile b/arch/arm64/kvm/Makefile
index eedee13f4bcb..403d7fd6500d 100644
--- a/arch/arm64/kvm/Makefile
+++ b/arch/arm64/kvm/Makefile
@@ -27,7 +27,7 @@ kvm-y += arm.o mmu.o mmio.o psci.o hypercalls.o pvtime.o \
 	 vgic/vgic-v5.o vgic/vgic-v5-tables.o vgic/vgic-irs-v5.o \
 	 vgic-sys-reg-v5.o
 
-kvm-y += pvm/pvm.o
+kvm-y += pvm/pvm.o pvm/exception.o
 
 kvm-$(CONFIG_HW_PERF_EVENTS)  += pmu-emul.o pmu.o
 kvm-$(CONFIG_ARM64_PTR_AUTH)  += pauth.o
diff --git a/arch/arm64/kvm/emulate-nested.c b/arch/arm64/kvm/emulate-nested.c
index 2bec81668361..a6525678d43d 100644
--- a/arch/arm64/kvm/emulate-nested.c
+++ b/arch/arm64/kvm/emulate-nested.c
@@ -2735,6 +2735,36 @@ bool forward_debug_exception(struct kvm_vcpu *vcpu)
 	return forward_mdcr_traps(vcpu, MDCR_EL2_TDE);
 }
 
+/*
+ * An illegal exception return restores the flags and masks from the SPSR
+ * but preserves PSTATE.{EL,SP,nRW} and, with FEAT_GCS, EXLOCK (R_VWJHB).
+ * Set IL so execution at the return address faults.
+ */
+u64 kvm_illegal_eret_pstate(struct kvm_vcpu *vcpu, u64 spsr)
+{
+	u64 mask;
+
+	mask = PSR_D_BIT | PSR_A_BIT | PSR_I_BIT | PSR_F_BIT |
+	       PSR_N_BIT | PSR_Z_BIT | PSR_C_BIT | PSR_V_BIT;
+
+	if (kvm_has_feat(vcpu->kvm, ID_AA64MMFR1_EL1, PAN, IMP))
+		mask |= PSR_PAN_BIT;
+	if (kvm_has_feat(vcpu->kvm, ID_AA64PFR1_EL1, NMI, IMP))
+		mask |= ALLINT_ALLINT;
+	/* FEAT_SPE_EXC and FEAT_TRBE_EXC also gate PSTATE.PM one day... */
+	if (kvm_has_feat(vcpu->kvm, ID_AA64DFR1_EL1, EBEP, IMP))
+		mask |= BIT_ULL(32);	/* SPSR_ELx.PM */
+
+	spsr &= mask;
+
+	mask = PSR_MODE_MASK | PSR_MODE32_BIT;
+	if (kvm_has_feat(vcpu->kvm, ID_AA64PFR1_EL1, GCS, IMP))
+		mask |= BIT_ULL(34);	/* PSTATE.EXLOCK */
+
+	spsr |= *vcpu_cpsr(vcpu) & mask;
+	return spsr | PSR_IL_BIT;
+}
+
 static u64 kvm_check_illegal_exception_return(struct kvm_vcpu *vcpu, u64 spsr)
 {
 	u64 mode = spsr & PSR_MODE_MASK;
@@ -2750,36 +2780,8 @@ static u64 kvm_check_illegal_exception_return(struct kvm_vcpu *vcpu, u64 spsr)
 	    mode == 0b00001         || (mode & BIT(1))       ||
 	    (spsr & PSR_MODE32_BIT) ||
 	    (vcpu_el2_tge_is_set(vcpu) && (mode == PSR_MODE_EL1t ||
-					   mode == PSR_MODE_EL1h))) {
-		u64 mask;
-
-		/*
-		 * On an illegal exception return, the flags and masks are
-		 * taken from the SPSR while PSTATE.{EL,SP,nRW} and, if
-		 * FEAT_GCS, PSTATE.EXLOCK are unchanged (R_VWJHB). Set IL
-		 * so the HW generates an Illegal State Exception right
-		 * after ERET.
-		 */
-		mask = PSR_D_BIT | PSR_A_BIT | PSR_I_BIT | PSR_F_BIT |
-		       PSR_N_BIT | PSR_Z_BIT | PSR_C_BIT | PSR_V_BIT;
-
-		if (kvm_has_feat(vcpu->kvm, ID_AA64MMFR1_EL1, PAN, IMP))
-			mask |= PSR_PAN_BIT;
-		if (kvm_has_feat(vcpu->kvm, ID_AA64PFR1_EL1, NMI, IMP))
-			mask |= ALLINT_ALLINT;
-		/* FEAT_SPE_EXC and FEAT_TRBE_EXC also gate PSTATE.PM one day... */
-		if (kvm_has_feat(vcpu->kvm, ID_AA64DFR1_EL1, EBEP, IMP))
-			mask |= BIT_ULL(32);	/* SPSR_ELx.PM */
-
-		spsr &= mask;
-
-		mask = PSR_MODE_MASK | PSR_MODE32_BIT;
-		if (kvm_has_feat(vcpu->kvm, ID_AA64PFR1_EL1, GCS, IMP))
-			mask |= BIT_ULL(34);	/* PSTATE.EXLOCK */
-
-		spsr |= *vcpu_cpsr(vcpu) & mask;
-		spsr |= PSR_IL_BIT;
-	}
+					   mode == PSR_MODE_EL1h)))
+		return kvm_illegal_eret_pstate(vcpu, spsr);
 
 	return spsr;
 }
diff --git a/arch/arm64/kvm/handle_exit.c b/arch/arm64/kvm/handle_exit.c
index 232335bdecc0..6b8635140440 100644
--- a/arch/arm64/kvm/handle_exit.c
+++ b/arch/arm64/kvm/handle_exit.c
@@ -24,6 +24,7 @@
 #include <asm/traps.h>
 
 #include <kvm/arm_hypercalls.h>
+#include <pvm/pvm.h>
 
 #define CREATE_TRACE_POINTS
 #include "trace_handle_exit.h"
@@ -267,6 +268,11 @@ static int kvm_handle_unknown(struct kvm_vcpu *vcpu)
 		return handle_hvc(vcpu);
 	}
 
+	if (aarch64_insn_is_eret(insn)) {
+		kvm_pvm_emulate_eret(vcpu);
+		return 1;
+	}
+
 	return kvm_handle_unknown_ec(vcpu);
 }
 
@@ -425,11 +431,10 @@ static int handle_other(struct kvm_vcpu *vcpu)
 }
 
 /*
- * A PVM guest runs at physical EL0, so its alignment faults trap to the host
- * instead of reaching the guest kernel's vector.  Reflect them, along with the
- * faulting PC that the hypervisor recorded for a PC alignment fault.
+ * PVM takes PC and SP alignment faults and illegal execution state
+ * exceptions from physical EL0. Only the PC alignment fault sets FAR.
  */
-static int handle_align_fault(struct kvm_vcpu *vcpu)
+static int handle_pvm_sync(struct kvm_vcpu *vcpu)
 {
 	if (!is_pvm_mode())
 		return kvm_handle_unknown_ec(vcpu);
@@ -459,11 +464,12 @@ static exit_handle_fn arm_exit_handlers[] = {
 	[ESR_ELx_EC_SVC64]	= handle_svc,
 	[ESR_ELx_EC_SYS64]	= kvm_handle_sys_reg,
 	[ESR_ELx_EC_SVE]	= handle_sve,
+	[ESR_ELx_EC_ILL]		= handle_pvm_sync,
 	[ESR_ELx_EC_ERET]	= kvm_handle_eret,
 	[ESR_ELx_EC_IABT_LOW]	= kvm_handle_guest_abort,
-	[ESR_ELx_EC_PC_ALIGN]	= handle_align_fault,
+	[ESR_ELx_EC_PC_ALIGN]	= handle_pvm_sync,
 	[ESR_ELx_EC_DABT_LOW]	= kvm_handle_guest_abort,
-	[ESR_ELx_EC_SP_ALIGN]	= handle_align_fault,
+	[ESR_ELx_EC_SP_ALIGN]	= handle_pvm_sync,
 	[ESR_ELx_EC_DABT_CUR]	= kvm_handle_vncr_abort,
 	[ESR_ELx_EC_SOFTSTP_LOW]= kvm_handle_guest_debug,
 	[ESR_ELx_EC_WATCHPT_LOW]= kvm_handle_guest_debug,
diff --git a/arch/arm64/kvm/pvm/exception.c b/arch/arm64/kvm/pvm/exception.c
new file mode 100644
index 000000000000..17b7fc677dcf
--- /dev/null
+++ b/arch/arm64/kvm/pvm/exception.c
@@ -0,0 +1,31 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (C) 2026 Huawei Technologies Co., Ltd.
+ * Author: Kunkun Jiang <jiangkunkun@huawei.com>
+ */
+
+#include <linux/kvm_host.h>
+
+#include <asm/kvm_emulate.h>
+
+#include <pvm/pvm.h>
+
+void kvm_pvm_emulate_eret(struct kvm_vcpu *vcpu)
+{
+	u64 spsr = ctxt_sys_reg(&vcpu->arch.ctxt, SPSR_EL1);
+
+	switch (pvm_eret_target(spsr)) {
+	case PVM_ERET_LEGAL:
+		break;
+	case PVM_ERET_ILLEGAL:
+		spsr = kvm_illegal_eret_pstate(vcpu, spsr);
+		break;
+	case PVM_ERET_EL1T:
+		kvm_inject_undefined(vcpu);
+		return;
+	}
+
+	/* Let the CPU resolve PSTATE.IL and faults at the return PC. */
+	*vcpu_pc(vcpu) = pvm_eret_pc(&vcpu->arch.ctxt);
+	*vcpu_cpsr(vcpu) = spsr;
+}
diff --git a/arch/arm64/kvm/pvm/pvm.h b/arch/arm64/kvm/pvm/pvm.h
new file mode 100644
index 000000000000..343b84633182
--- /dev/null
+++ b/arch/arm64/kvm/pvm/pvm.h
@@ -0,0 +1,13 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (C) 2026 Huawei Technologies Co., Ltd.
+ * Author: Kunkun Jiang <jiangkunkun@huawei.com>
+ */
+#ifndef __ARM64_KVM_PVM_H
+#define __ARM64_KVM_PVM_H
+
+#include <linux/kvm_host.h>
+
+void kvm_pvm_emulate_eret(struct kvm_vcpu *vcpu);
+
+#endif /* __ARM64_KVM_PVM_H */
