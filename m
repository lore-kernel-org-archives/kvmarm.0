Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996620;
	b=PHkuJC8apKKYP38u2CZ+LzwHAs5W6M7dXg+d0JSu7XVrRWyZScEdmA0QS7FRzn7Mp9Ye
	 ESSU2IHp+mjroGiM8xSu3wSAzebsMCpOc3Yb2+OKBKhtAXbH0P9zBeir5hlTdY3VAKWPn
	 5WT1zIzCpcvAeOWYW59KeMW+D0ZA2As0mKpVayvQEgLN/sdW0pjoI9gaP8oDhMsMXTE3Z
	 1z+2uPUcaZ6puiM/FlvA/K1Yd7W/LyUt4Y84PyxhwCAsfkQ8bs6NBlexdhRTCU4wjEH7t
	 ifCjgQgyhFSnDNiccKTmnPJiGjOw+auyytlk5gNTpVHnHVHasxM2ZQSGSDHY1qCZhDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996620;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=3L1rnFJN0YJCmamkN0GRQ6xUmqjL1LTVbf2dX44c+Xo=;
	b=cjCYeW32aPwVHaq0CwACHfpuUvdagv9W89V6f4Bp1N48Qyj/GF0+xbh3vToWk6TKazlq
	 7u5wZjTvx3zw8MrKjE/lb2pSN8zUOsy0JQn8NNaYOFRwfmhhvaksB0DP0tozos1W9eypb
	 sb0b6b6CyJ6QiaxrCwKAYvc8pMcUva3AkElQVBMoplH3+Pl84Z6HWMF/uzOmIkFMciImN
	 2UGdSFxTDXfyUiTOPwFGTqCLj3u26yp7WYGhEJ0gNwjHBnL+qJH2C5bXmGYGOVxr6ESR6
	 TNEmB377LGfliMgSfIwTRrJVaOFat9TjMeJx/wERpph04+wkjYOI0+5xjzlGkh73MpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=sJDEPsuH;
	arc=none smtp.remote-ip=113.46.200.216
Received: from canpmsgout01.his.huawei.com (canpmsgout01.his.huawei.com [113.46.200.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25711606A31A
	for <kvmarm@lists.linux.dev>; Wed, 23 Dec 2026 03:30:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25711606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=sJDEPsuH
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=3L1rnFJN0YJCmamkN0GRQ6xUmqjL1LTVbf2dX44c+Xo=;
	b=sJDEPsuHTbB5S0V+jmxuRGcoP/HcC1JkhTNqBp7ynFtaHpJ8A2osnfYdO3EPn4X0sWhxcG2kH
	EYY6iga9d0HdonP1Vg6zJx/DUimtJN3yRrzEIHTKd/hEYJ88TMZvzPjxwdLfcQkU27hG+SUO8l1
	JsTtclH93vHdQ2STRzBxV9Y=
Received: from mail.maildlp.com (unknown [172.19.163.104])
	by canpmsgout01.his.huawei.com (SkyGuard) with ESMTPS id 4jvHX9574Hz1T4h9;
	Wed, 23 Dec 2026 11:28:41 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id 3D0A64057F;
	Wed, 23 Dec 2026 11:30:11 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:30:09 +0800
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
Subject: [RFC PATCH 03/86] KVM: arm64: pvm: Add guest context-switch assembly for EL1 hosts
Date: Wed, 23 Dec 2026 11:28:11 +0800
Message-ID: <20261223032939.2588-4-jiangkunkun@huawei.com>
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

Add __pvm_guest_enter() as the EL1 counterpart to __guest_enter().
Save the host's callee-saved registers and SP_EL0, load the guest
registers and enter EL0 with ERET.

On a normal exit, save x2 and x3 before using them to recover the
guest's x0 and x1 from the vector's stack frame. The panic path
restores the host registers directly because the vector has already
unwound that frame.

An SError can arrive while KVM is saving the guest registers. On CPUs
with RAS, check DISR_EL1 for an SError deferred by the vector's ESB
(Arm ARM, R_NPPGJ).

Without RAS, save ELR_EL1, ESR_EL1 and SPSR_EL1 before unmasking
SError. An SError taken at EL1 overwrites all three (Arm ARM,
R_DQXFW). Restore them in the fixup and return the original exit
reason with the SError flag set.

Keep kprobes out of the switch and hyp_panic() while the host
registers are only partially restored. Annotate each inner label as
kallsyms ends the preceding symbol there.

Signed-off-by: Yuyi Hu <huyuyi1@huawei.com>
Signed-off-by: Qinxiong Yang <yangqinxiong@huawei.com>
Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/include/asm/kvm_hyp.h |   1 +
 arch/arm64/kvm/hyp/pvm-switch.S  | 138 +++++++++++++++++++++++++++++++
 arch/arm64/kvm/hyp/vhe/Makefile  |   2 +
 arch/arm64/kvm/hyp/vhe/switch.c  |   1 +
 4 files changed, 142 insertions(+)
 create mode 100644 arch/arm64/kvm/hyp/pvm-switch.S

diff --git a/arch/arm64/include/asm/kvm_hyp.h b/arch/arm64/include/asm/kvm_hyp.h
index b0e42be3d9ee..39298239c78a 100644
--- a/arch/arm64/include/asm/kvm_hyp.h
+++ b/arch/arm64/include/asm/kvm_hyp.h
@@ -126,6 +126,7 @@ void __debug_restore_host_buffers_nvhe(struct kvm_vcpu *vcpu);
 #endif
 
 u64 __guest_enter(struct kvm_vcpu *vcpu);
+u64 __pvm_guest_enter(struct kvm_vcpu *vcpu);
 
 bool kvm_host_psci_handler(struct kvm_cpu_context *host_ctxt, u32 func_id);
 
diff --git a/arch/arm64/kvm/hyp/pvm-switch.S b/arch/arm64/kvm/hyp/pvm-switch.S
new file mode 100644
index 000000000000..2ddcc17f3310
--- /dev/null
+++ b/arch/arm64/kvm/hyp/pvm-switch.S
@@ -0,0 +1,138 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * PVM guest context switching at physical EL1.
+ *
+ * Copyright (C) 2015 - ARM Ltd
+ * Based on entry.S by Marc Zyngier <marc.zyngier@arm.com>.
+ */
+
+#include <linux/linkage.h>
+
+#include <asm/alternative.h>
+#include <asm/assembler.h>
+#include <asm/kvm.h>
+#include <asm/kvm_arm.h>
+#include <asm/kvm_asm.h>
+#include <asm/ptrace.h>
+
+	.text
+
+/* x0: vcpu, x1-x17: scratch, x29: guest context. */
+SYM_FUNC_START(__pvm_guest_enter)
+	adr_this_cpu x1, kvm_hyp_ctxt, x2
+	save_callee_saved_regs x1
+	save_sp_el0	x1, x2
+
+	/* Defer entry if an asynchronous exception is already pending. */
+alternative_if ARM64_HAS_RAS_EXTN
+	dsb	nshst
+	isb
+alternative_else_nop_endif
+	mrs	x1, isr_el1
+	cbz	x1, 1f
+	isb
+	mov	x0, #ARM_EXCEPTION_IRQ
+	ret
+1:
+	set_loaded_vcpu x0, x1, x2
+	add	x29, x0, #VCPU_CONTEXT
+
+	restore_sp_el0 x29, x0
+	ldp	x0, x1,   [x29, #CPU_XREG_OFFSET(0)]
+	ldp	x2, x3,   [x29, #CPU_XREG_OFFSET(2)]
+	ldp	x4, x5,   [x29, #CPU_XREG_OFFSET(4)]
+	ldp	x6, x7,   [x29, #CPU_XREG_OFFSET(6)]
+	ldp	x8, x9,   [x29, #CPU_XREG_OFFSET(8)]
+	ldp	x10, x11, [x29, #CPU_XREG_OFFSET(10)]
+	ldp	x12, x13, [x29, #CPU_XREG_OFFSET(12)]
+	ldp	x14, x15, [x29, #CPU_XREG_OFFSET(14)]
+	ldp	x16, x17, [x29, #CPU_XREG_OFFSET(16)]
+	restore_callee_saved_regs x29
+
+	/* Do not touch any register after restoring the guest state. */
+	eret
+	sb
+
+SYM_INNER_LABEL(__pvm_guest_exit_panic, SYM_L_GLOBAL)
+	/*
+	 * The vector has already unwound its frame. The normal guest exit
+	 * expects x0/x1 on the stack, so restore the host registers here.
+	 */
+	get_loaded_vcpu x0, x1
+	cbz	x0, 1f
+	ALTERNATIVE(nop, SET_PSTATE_PAN(1), ARM64_HAS_PAN)
+	restore_sp_el0 x1, x2
+	restore_callee_saved_regs x1
+	set_loaded_vcpu xzr, x1, x2
+1:	b	hyp_panic
+
+SYM_INNER_LABEL(__pvm_guest_exit, SYM_L_GLOBAL)
+	/* x0: exit code, x1: vcpu; guest x0-x1 are on the host stack. */
+	add	x1, x1, #VCPU_CONTEXT
+	ALTERNATIVE(nop, SET_PSTATE_PAN(1), ARM64_HAS_PAN)
+	stp	x2, x3,   [x1, #CPU_XREG_OFFSET(2)]
+	ldp	x2, x3, [sp], #16
+	stp	x2, x3,   [x1, #CPU_XREG_OFFSET(0)]
+	stp	x4, x5,   [x1, #CPU_XREG_OFFSET(4)]
+	stp	x6, x7,   [x1, #CPU_XREG_OFFSET(6)]
+	stp	x8, x9,   [x1, #CPU_XREG_OFFSET(8)]
+	stp	x10, x11, [x1, #CPU_XREG_OFFSET(10)]
+	stp	x12, x13, [x1, #CPU_XREG_OFFSET(12)]
+	stp	x14, x15, [x1, #CPU_XREG_OFFSET(14)]
+	stp	x16, x17, [x1, #CPU_XREG_OFFSET(16)]
+	save_callee_saved_regs x1
+
+	save_sp_el0	x1, x2
+	adr_this_cpu x2, kvm_hyp_ctxt, x3
+	restore_sp_el0 x2, x3
+	restore_callee_saved_regs x2
+	set_loaded_vcpu xzr, x2, x3
+
+alternative_if ARM64_HAS_RAS_EXTN
+	/* The vector ESB consumed any pending guest SError. */
+	mrs_s	x2, SYS_DISR_EL1
+	str	x2, [x1, #(VCPU_FAULT_DISR - VCPU_CONTEXT)]
+	cbz	x2, 1f
+	msr_s	SYS_DISR_EL1, xzr
+	orr	x0, x0, #(1 << ARM_EXIT_WITH_SERROR_BIT)
+1:	ret
+alternative_else
+	dsb	sy
+	isb
+	mrs	x2, isr_el1
+	tbnz	x2, #ISR_EL1_A_SHIFT, 2f
+	ret
+	nop
+2:
+alternative_endif
+	/*
+	 * PVM takes guest exits at EL1. A pending SError is taken at the
+	 * same EL and overwrites ELR_EL1, ESR_EL1 and SPSR_EL1. Save the
+	 * original exit state before unmasking SError.
+	 */
+	mrs	x2, elr_el1
+	mrs	x3, esr_el1
+	mrs	x4, spsr_el1
+	mov	x5, x0
+	msr	daifclr, #4
+.Lpvm_abort_guest_exit_start:
+	isb
+.Lpvm_abort_guest_exit_end:
+	msr	daifset, #4
+	ret
+
+	_kvm_extable	.Lpvm_abort_guest_exit_start, 9997f
+	_kvm_extable	.Lpvm_abort_guest_exit_end, 9997f
+9997:
+	msr	daifset, #4
+	mov	x0, #(1 << ARM_EXIT_WITH_SERROR_BIT)
+	/* Return the original exit to KVM with the SError flag set. */
+	msr	elr_el1, x2
+	msr	esr_el1, x3
+	msr	spsr_el1, x4
+	orr	x0, x0, x5
+	ret
+SYM_FUNC_END(__pvm_guest_enter)
+NOKPROBE(__pvm_guest_enter)
+NOKPROBE(__pvm_guest_exit_panic)
+NOKPROBE(__pvm_guest_exit)
diff --git a/arch/arm64/kvm/hyp/vhe/Makefile b/arch/arm64/kvm/hyp/vhe/Makefile
index d6b3475145c0..0c2790eb12c3 100644
--- a/arch/arm64/kvm/hyp/vhe/Makefile
+++ b/arch/arm64/kvm/hyp/vhe/Makefile
@@ -11,3 +11,5 @@ CFLAGS_switch.o += -Wno-override-init
 obj-y := timer-sr.o sysreg-sr.o debug-sr.o switch.o tlb.o
 obj-y += ../vgic-v3-sr.o ../aarch32.o ../vgic-v2-cpuif-proxy.o ../entry.o \
 	 ../hyp-entry.o ../exception.o ../vgic-v5-sr.o
+
+obj-y += ../pvm-switch.o
diff --git a/arch/arm64/kvm/hyp/vhe/switch.c b/arch/arm64/kvm/hyp/vhe/switch.c
index 3f2390a13173..9758c97c4bd2 100644
--- a/arch/arm64/kvm/hyp/vhe/switch.c
+++ b/arch/arm64/kvm/hyp/vhe/switch.c
@@ -719,6 +719,7 @@ void __noreturn hyp_panic(void)
 
 	__hyp_call_panic(spsr, elr, par);
 }
+NOKPROBE_SYMBOL(hyp_panic);
 
 asmlinkage void kvm_unexpected_el2_exception(void)
 {
