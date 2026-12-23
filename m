Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996623;
	b=APa/V2ZJuUPGe08PvsWy+56/7fZ1RbWKFGJgXRQS1gAgBsDpkvwhCy9BcmGozO5R0IRd
	 u1oNUDPQNo75Tsn9RH5LaWQdr/4m1laCXYSHUtCTXx9GGYbqFlb78+l+kEsTHfZPDB4U4
	 0hnr5fpLuUvNOYRn3EC/ePwijGRVEDD2xsaLIVTiECY+rgPbzxVnRuRzgiGnCvMtByLGV
	 IK1BCX70VH0zXQos8xVTophKD3hi6DBBZFIRPr3ZndUUL8EVKRcx02rsosnK1JEMNkLrU
	 wpnRJusILP8f3GWWYwjBY8fHlcOujbuW82TJgqTJICX6UNdp2/EpLFkZ3QymZZ6/ByA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996623;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=sVg7tL+pk0KhKvzE5jp3Y85Ya/vOkpg/sPkxznt3c+I=;
	b=4qebywGxUfRKaTMFo7gcktMTTzNJI61wkic1VF2MyZtcRMq++rjc0Cpi+3AzlKMwz7yq
	 6BglCMmTSPTDzkPi03vrL+Eidj4rD8M52UxFPw8XPz0PN0ZtvJplFWRBosqUYXOEOVDN0
	 ygBdIS53hJQu/jpMS7ofvdBvo3cwfjw6vxtYxXFKNjIbnC1pmf3c4fBUAunuCDn/VtnPL
	 KEXHOo21sBXpVr1yV+B+rv8COPPu+FiyLllNv427uyuV6L38cJbgWfhfF3LNGnV4fbg2D
	 18ufacSmassWIH2Yb5zsjH83JFKINO+pCFDpnmyj6zmJlhQM5XhL/0dCqPJ8aWTNLog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=eb0wWdDg;
	arc=none smtp.remote-ip=113.46.200.225
Received: from canpmsgout10.his.huawei.com (canpmsgout10.his.huawei.com [113.46.200.225])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E464606A337
	for <kvmarm@lists.linux.dev>; Wed, 23 Dec 2026 03:30:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E464606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=eb0wWdDg
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=sVg7tL+pk0KhKvzE5jp3Y85Ya/vOkpg/sPkxznt3c+I=;
	b=eb0wWdDgpHoqx3EOOT8w3+5NGLc3/dNJbZAxV4/MQjAJCuBBX3Wx2ydButhDceLcp0XcFbtYW
	N9InEd+sE+erBNzVWHwUw2ef4NQyAXTikHgpVBwS3pin4c5ci5UKp3wdLDkequ0b6F7A5RKETgD
	7wvblz29tg6oAB54nA6VljU=
Received: from mail.maildlp.com (unknown [172.19.163.200])
	by canpmsgout10.his.huawei.com (SkyGuard) with ESMTPS id 4jvHX50Nnjz1K99M;
	Wed, 23 Dec 2026 11:28:37 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id 85AE540563;
	Wed, 23 Dec 2026 11:30:13 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:30:11 +0800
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
Subject: [RFC PATCH 04/86] KVM: arm64: pvm: Define EL1 exception vectors for guest exits
Date: Wed, 23 Dec 2026 11:28:12 +0800
Message-ID: <20261223032939.2588-5-jiangkunkun@huawei.com>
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

A PVM guest exits to EL1 with the kernel mapped. Populate KVM's
existing vector slots with EL1 entry points so each CPU can use its
usual Spectre mitigation. Keep the firmware and software BHB sequences
in the same slots as the EL2 vectors and use the host's SMCCC conduit
for firmware calls.

Route synchronous exceptions from physical EL0 to the guest trap
handler. Pass interrupts and SErrors to the switch code with their KVM
exit codes. An invalid vector must discard the saved register pair
before branching to the panic path.

A breakpoint in kvm_unexpected_el2_exception() would re-enter the same
synchronous exception handler. Keep kprobes out of the vectors and
handlers. Inline the exception table lookup so the handler's
NOKPROBE_SYMBOL() covers it too.

Follow both host exception returns with a speculation barrier to
prevent straight-line speculation past ERET.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/include/asm/kvm_asm.h        |   2 +
 arch/arm64/kvm/arm.c                    |  13 +-
 arch/arm64/kvm/hyp/include/hyp/switch.h |   2 +-
 arch/arm64/kvm/hyp/pvm-entry.S          | 182 ++++++++++++++++++++++++
 arch/arm64/kvm/hyp/vhe/Makefile         |   2 +-
 arch/arm64/kvm/hyp/vhe/switch.c         |   1 +
 6 files changed, 197 insertions(+), 5 deletions(-)
 create mode 100644 arch/arm64/kvm/hyp/pvm-entry.S

diff --git a/arch/arm64/include/asm/kvm_asm.h b/arch/arm64/include/asm/kvm_asm.h
index 5f964ae4f0d2..57e6a04fd3e0 100644
--- a/arch/arm64/include/asm/kvm_asm.h
+++ b/arch/arm64/include/asm/kvm_asm.h
@@ -259,6 +259,8 @@ struct kvm_s2_mmu;
 
 DECLARE_KVM_NVHE_SYM(__kvm_hyp_init);
 DECLARE_KVM_HYP_SYM(__kvm_hyp_vector);
+DECLARE_KVM_VHE_SYM(__pvm_hyp_vector);
+DECLARE_KVM_VHE_SYM(__bp_harden_pvm_vecs);
 #define __kvm_hyp_init		CHOOSE_NVHE_SYM(__kvm_hyp_init)
 #define __kvm_hyp_vector	CHOOSE_HYP_SYM(__kvm_hyp_vector)
 
diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
index 22cae93d6483..39714c16e9f9 100644
--- a/arch/arm64/kvm/arm.c
+++ b/arch/arm64/kvm/arm.c
@@ -2351,13 +2351,20 @@ static int kvm_init_vector_slots(void)
 	int err;
 	void *base;
 
-	base = kern_hyp_va(kvm_ksym_ref(__kvm_hyp_vector));
+	if (is_pvm_mode())
+		base = __pvm_hyp_vector;
+	else
+		base = kern_hyp_va(kvm_ksym_ref(__kvm_hyp_vector));
 	kvm_init_vector_slot(base, HYP_VECTOR_DIRECT);
 
-	base = kern_hyp_va(kvm_ksym_ref(__bp_harden_hyp_vecs));
+	if (is_pvm_mode())
+		base = __bp_harden_pvm_vecs;
+	else
+		base = kern_hyp_va(kvm_ksym_ref(__bp_harden_hyp_vecs));
 	kvm_init_vector_slot(base, HYP_VECTOR_SPECTRE_DIRECT);
 
-	if (kvm_system_needs_idmapped_vectors() &&
+	/* PVM uses the kernel mappings, not an EL2 idmapped trampoline. */
+	if (!is_pvm_mode() && kvm_system_needs_idmapped_vectors() &&
 	    !is_protected_kvm_enabled()) {
 		err = create_hyp_exec_mappings(__pa_symbol(__bp_harden_hyp_vecs),
 					       __BP_HARDEN_HYP_VECS_SZ, &base);
diff --git a/arch/arm64/kvm/hyp/include/hyp/switch.h b/arch/arm64/kvm/hyp/include/hyp/switch.h
index e0c55644224c..22c15e7fef0f 100644
--- a/arch/arm64/kvm/hyp/include/hyp/switch.h
+++ b/arch/arm64/kvm/hyp/include/hyp/switch.h
@@ -964,7 +964,7 @@ static inline bool __fixup_guest_exit(struct kvm_vcpu *vcpu, u64 *exit_code,
 	return true;
 }
 
-static inline void __kvm_unexpected_el2_exception(void)
+static __always_inline void __kvm_unexpected_el2_exception(void)
 {
 	extern char __guest_exit_restore_elr_and_panic[];
 	unsigned long addr, fixup;
diff --git a/arch/arm64/kvm/hyp/pvm-entry.S b/arch/arm64/kvm/hyp/pvm-entry.S
new file mode 100644
index 000000000000..6a89539bee5b
--- /dev/null
+++ b/arch/arm64/kvm/hyp/pvm-entry.S
@@ -0,0 +1,182 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * PVM exception entry at physical EL1.
+ * Based on hyp-entry.S, Copyright (C) 2015-2018 - ARM Ltd.
+ */
+
+#include <linux/arm-smccc.h>
+#include <linux/linkage.h>
+
+#include <asm/alternative.h>
+#include <asm/assembler.h>
+#include <asm/cpufeature.h>
+#include <asm/kvm_arm.h>
+#include <asm/kvm_asm.h>
+#include <asm/mmu.h>
+#include <asm/spectre.h>
+
+	.text
+
+pvm_guest_trap:
+	get_vcpu_ptr	x1, x0
+	mov	x0, #ARM_EXCEPTION_TRAP
+	b	__pvm_guest_exit
+NOKPROBE(pvm_guest_trap)
+
+pvm_guest_irq:
+	get_vcpu_ptr	x1, x0
+	mov	x0, #ARM_EXCEPTION_IRQ
+	b	__pvm_guest_exit
+NOKPROBE(pvm_guest_irq)
+
+pvm_guest_error:
+	get_vcpu_ptr	x1, x0
+	mov	x0, #ARM_EXCEPTION_EL1_SERROR
+	b	__pvm_guest_exit
+NOKPROBE(pvm_guest_error)
+
+.macro pvm_save_caller_saved_regs
+	/* x0 and x1 were saved in the vector entry. */
+	stp	x2, x3,   [sp, #-16]!
+	stp	x4, x5,   [sp, #-16]!
+	stp	x6, x7,   [sp, #-16]!
+	stp	x8, x9,   [sp, #-16]!
+	stp	x10, x11, [sp, #-16]!
+	stp	x12, x13, [sp, #-16]!
+	stp	x14, x15, [sp, #-16]!
+	stp	x16, x17, [sp, #-16]!
+.endm
+
+.macro pvm_restore_caller_saved_regs
+	ldp	x16, x17, [sp], #16
+	ldp	x14, x15, [sp], #16
+	ldp	x12, x13, [sp], #16
+	ldp	x10, x11, [sp], #16
+	ldp	x8, x9,   [sp], #16
+	ldp	x6, x7,   [sp], #16
+	ldp	x4, x5,   [sp], #16
+	ldp	x2, x3,   [sp], #16
+	ldp	x0, x1,   [sp], #16
+.endm
+
+pvm_host_sync:
+	/* Check for illegal exception return. */
+	mrs	x0, spsr_el1
+	tbnz	x0, #20, 1f
+
+	pvm_save_caller_saved_regs
+	stp	x29, x30, [sp, #-16]!
+	bl	kvm_unexpected_el2_exception
+	ldp	x29, x30, [sp], #16
+	pvm_restore_caller_saved_regs
+	eret
+	sb
+
+1:
+	get_vcpu_ptr	x1, x0
+	mov	x0, #ARM_EXCEPTION_IL
+	b	__pvm_guest_exit
+NOKPROBE(pvm_host_sync)
+
+pvm_host_error:
+	pvm_save_caller_saved_regs
+	stp	x29, x30, [sp, #-16]!
+	bl	kvm_unexpected_el2_exception
+	ldp	x29, x30, [sp], #16
+	pvm_restore_caller_saved_regs
+	eret
+	sb
+NOKPROBE(pvm_host_error)
+
+pvm_invalid:
+	/* Discard the x0/x1 pair saved by this vector. */
+	add	sp, sp, #16
+	b	__pvm_guest_exit_panic
+NOKPROBE(pvm_invalid)
+
+	.ltorg
+
+.macro pvm_vect target, valid = 1
+	.align 7
+661:
+	.if \valid
+	esb
+	.else
+	nop
+	.endif
+	stp	x0, x1, [sp, #-16]!
+662:
+	/* Hardened vectors branch past the preamble to this BTI. */
+	bti j
+	b	\target
+	.if ((662b - 661b) != KVM_VECTOR_PREAMBLE)
+	.error "PVM vector preamble length mismatch"
+	.endif
+.endm
+
+	.align 11
+SYM_CODE_START(__pvm_hyp_vector)
+	pvm_vect	pvm_invalid, 0		// Current EL, SP0
+	pvm_vect	pvm_invalid, 0
+	pvm_vect	pvm_invalid, 0
+	pvm_vect	pvm_invalid, 0
+
+	pvm_vect	pvm_host_sync		// Current EL, SPx
+	pvm_vect	pvm_invalid, 0
+	pvm_vect	pvm_invalid, 0
+	pvm_vect	pvm_host_error
+
+	pvm_vect	pvm_guest_trap		// Lower EL, AArch64
+	pvm_vect	pvm_guest_irq
+	pvm_vect	pvm_guest_irq
+	pvm_vect	pvm_guest_error
+
+	pvm_vect	pvm_guest_trap		// Lower EL, AArch32
+	pvm_vect	pvm_guest_irq
+	pvm_vect	pvm_guest_irq
+	pvm_vect	pvm_guest_error
+	.org __pvm_hyp_vector + SZ_2K
+SYM_CODE_END(__pvm_hyp_vector)
+NOKPROBE(__pvm_hyp_vector)
+
+.macro pvm_smccc_workaround
+	stp	x2, x3, [sp, #-16]!
+	alternative_cb ARM64_ALWAYS_SYSTEM, spectre_bhb_patch_wa3
+	mov	w0, #ARM_SMCCC_ARCH_WORKAROUND_1
+	alternative_cb_end
+	alternative_cb ARM64_ALWAYS_SYSTEM, smccc_patch_fw_mitigation_conduit
+	nop				/* Patched to the host firmware conduit. */
+	alternative_cb_end
+	ldp	x2, x3, [sp], #16
+.endm
+
+.macro pvm_ventry spectrev2
+	.align 7
+1:	esb
+	stp	x0, x1, [sp, #-16]!
+	.if \spectrev2
+	pvm_smccc_workaround
+	.else
+	mitigate_spectre_bhb_loop	x0
+	mitigate_spectre_bhb_clear_insn
+	.endif
+	b	__pvm_hyp_vector + (1b - 0b + KVM_VECTOR_PREAMBLE)
+.endm
+
+.macro pvm_generate_vectors spectrev2
+0:
+	.rept 16
+	pvm_ventry \spectrev2
+	.endr
+	.org 0b + SZ_2K
+.endm
+
+	.align 11
+SYM_CODE_START(__bp_harden_pvm_vecs)
+	pvm_generate_vectors 1	// HYP_VECTOR_SPECTRE_DIRECT
+	pvm_generate_vectors 0	// HYP_VECTOR_INDIRECT
+	pvm_generate_vectors 1	// HYP_VECTOR_SPECTRE_INDIRECT
+1:	.org __bp_harden_pvm_vecs + __BP_HARDEN_HYP_VECS_SZ
+	.org 1b
+SYM_CODE_END(__bp_harden_pvm_vecs)
+NOKPROBE(__bp_harden_pvm_vecs)
diff --git a/arch/arm64/kvm/hyp/vhe/Makefile b/arch/arm64/kvm/hyp/vhe/Makefile
index 0c2790eb12c3..ab28e482f458 100644
--- a/arch/arm64/kvm/hyp/vhe/Makefile
+++ b/arch/arm64/kvm/hyp/vhe/Makefile
@@ -12,4 +12,4 @@ obj-y := timer-sr.o sysreg-sr.o debug-sr.o switch.o tlb.o
 obj-y += ../vgic-v3-sr.o ../aarch32.o ../vgic-v2-cpuif-proxy.o ../entry.o \
 	 ../hyp-entry.o ../exception.o ../vgic-v5-sr.o
 
-obj-y += ../pvm-switch.o
+obj-y += ../pvm-entry.o ../pvm-switch.o
diff --git a/arch/arm64/kvm/hyp/vhe/switch.c b/arch/arm64/kvm/hyp/vhe/switch.c
index 9758c97c4bd2..537903a7ec7e 100644
--- a/arch/arm64/kvm/hyp/vhe/switch.c
+++ b/arch/arm64/kvm/hyp/vhe/switch.c
@@ -725,3 +725,4 @@ asmlinkage void kvm_unexpected_el2_exception(void)
 {
 	__kvm_unexpected_el2_exception();
 }
+NOKPROBE_SYMBOL(kvm_unexpected_el2_exception);
