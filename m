Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.217
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996636;
	b=vrJhz9quocr+dvTIHDYh2cSOGFCy6CjEUiWYZi9z/eFXijlSDrUJNMUTeK47MwnTN0z/
	 2kqr86CLkFZrxqt8Fvj2NbR6UETBhKu1OPopvJ9AGiQPJJZe4erXsBXA7zKJSAuhjm2GJ
	 W8/Iefk8kiLMsOGiirG1yjfWAsg9Jnn6qvh2rjlTMuJ3w78hH1zLJtfWf+plhRhyZ/y/U
	 1+iXoduzQd/PTZFYuHxar6qZMig0shQfqhdZZ+kFFzdC0mdzG6HXDxJIX749ZVNUedADp
	 R7YWKLkQWydou5+khoZn3xIcyb5hvcemn/Fj6mYXyI3EWMFhBoWuwHMLnIsndDp0HfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996636;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=rcFFQivsXn7cw8IFuyh8j9W8vFMc8ttz7qY5gxUruLY=;
	b=Dc5G5n47Ez9gKnlED3AJXEVfcYfbN4pthtIhX3bQhRI72efvpd8P7JTIHPARHI314JO+
	 iCBiYzHAM00493tMV+vichagPF2pDl9kO5WaelpRH1l7SJGIOIc+DEQWUW3TdL+dKBieD
	 PKNjK6yc/RjPoBgHKSszTrxWcvSt4AVIaEMERcvgm5EIYD/pJJOGE3qJQ1kwvwkIcrt9i
	 m5JZXw5PLnSkqHEdibH6xUsX7gAuj7HOk/GX1R/lt66R8dWbMqfR9hFx5lSpfiC7wjOqz
	 vnM4OiRY0pkL8kkwbCs4Rs5R5FX4CBaCtjprhF97KfW5ooQbAi6RuEkxIq3GdLn+ZVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=z382q8rW;
	arc=none smtp.remote-ip=113.46.200.217
Received: from canpmsgout02.his.huawei.com (canpmsgout02.his.huawei.com [113.46.200.217])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0548F606A33C
	for <kvmarm@lists.linux.dev>; Wed, 23 Dec 2026 03:30:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0548F606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=z382q8rW
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=rcFFQivsXn7cw8IFuyh8j9W8vFMc8ttz7qY5gxUruLY=;
	b=z382q8rWAKDfOP/Nfi6IxkIk1048lLIPsU8KNzu8E/aMm0Y1aAQxT6i6jVpc5M2SDXEnlgqor
	PiX0F1Hn/4GYVglgbQFv6d3vHlaYttN0TaaGrUzUGzm7xkpGVa05joH2PR+yXSqqABDOpU7eANc
	AQWFFVVx4VX0Whz2TVpqrv8=
Received: from mail.maildlp.com (unknown [172.19.162.197])
	by canpmsgout02.his.huawei.com (SkyGuard) with ESMTPS id 4jvHX42zG6zcZyb;
	Wed, 23 Dec 2026 11:28:36 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id 213684057D;
	Wed, 23 Dec 2026 11:30:33 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:30:30 +0800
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
Subject: [RFC PATCH 13/86] KVM: arm64: pvm: Context-switch SCTLR_EL1 across the guest run loop
Date: Wed, 23 Dec 2026 11:28:21 +0800
Message-ID: <20261223032939.2588-14-jiangkunkun@huawei.com>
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

The host handles guest exits under the same SCTLR_EL1 used to run the
guest. Loading the guest's value verbatim would let it disable the MMU
or change the byte order of the host's page table walks.

Start with the host SCTLR_EL1. Keep translation and caching enabled
and preserve EE. Clear E0E for the little-endian guest. Clear A
because its alignment checks would also apply to the host exit path
(DDI0487M.c D24.2.174). For guests with FEAT_LSE2, honour nAA for
accesses such as LDAR and STLR. The host exit path uses aligned
synchronization data.

Both guest modes execute at physical EL0. Set the hardware SA0 bit
from the guest's SA at virtual EL1 and its SA0 at virtual EL0 (Arm
ARM, R_STDYJ). Preserve the host's SA. Guest EL1 must also be able
to maintain caches by VA and issue DC ZVA regardless of the guest's
EL0 permissions.

Hiding a feature from the guest does not stop an EL0 instruction from
using host state. For example, ST64BV0 uses ACCDATA_EL1. Trap all four
LS64 instructions and block access to MOPS, context restriction
instructions and FPMR.

PVM does not switch address authentication keys or tag generation
state. Disable address authentication and clear ATA0 and TCF0, leaving
the host's EL1 tag controls intact. Preserve BT0 as PVM never marks
guest pages as guarded (Arm ARM, R_LJHCL).

Inject any pending exception before selecting the guest's EL0
controls, then load SCTLR_EL1 once for the run loop. Restore the host
value before authenticating the return address. The panic path
bypasses this return and needs its own restore in assembly.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/kernel/asm-offsets.c |  1 +
 arch/arm64/kvm/hyp/pvm-switch.S |  5 ++
 arch/arm64/kvm/hyp/vhe/switch.c | 99 ++++++++++++++++++++++++++++++++-
 3 files changed, 103 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/kernel/asm-offsets.c b/arch/arm64/kernel/asm-offsets.c
index a450ec56d263..6c7c60cacbff 100644
--- a/arch/arm64/kernel/asm-offsets.c
+++ b/arch/arm64/kernel/asm-offsets.c
@@ -131,6 +131,7 @@ int main(void)
 	DEFINE(CPU_ESR_EL2,	offsetof(struct kvm_cpu_context, sys_regs[ESR_EL2]));
 	DEFINE(CPU_FAR_EL2,	offsetof(struct kvm_cpu_context, sys_regs[FAR_EL2]));
 	DEFINE(CPU_SP_EL1,	offsetof(struct kvm_cpu_context, sys_regs[SP_EL1]));
+	DEFINE(CPU_SCTLR_EL1,	offsetof(struct kvm_cpu_context, sys_regs[SCTLR_EL1]));
 #endif
 #ifdef CONFIG_CPU_PM
   DEFINE(CPU_CTX_SP,		offsetof(struct cpu_suspend_ctx, sp));
diff --git a/arch/arm64/kvm/hyp/pvm-switch.S b/arch/arm64/kvm/hyp/pvm-switch.S
index 8b0cf1dd7232..4bbfab5bf945 100644
--- a/arch/arm64/kvm/hyp/pvm-switch.S
+++ b/arch/arm64/kvm/hyp/pvm-switch.S
@@ -97,6 +97,11 @@ SYM_INNER_LABEL(__pvm_guest_exit_restore_elr_and_panic, SYM_L_GLOBAL)
 	msr	far_el1, x1
 
 SYM_INNER_LABEL(__pvm_guest_exit_panic, SYM_L_GLOBAL)
+	/* Restore the host SCTLR saved by __sysreg_save_host_state_pvm(). */
+	adr_this_cpu x0, kvm_host_data, x1
+	ldr	x0, [x0, #(HOST_DATA_CONTEXT + CPU_SCTLR_EL1)]
+	msr	sctlr_el1, x0
+	isb
 	/*
 	 * The vector has already unwound its frame. The normal guest exit
 	 * expects x0/x1 on the stack, so restore the host registers here.
diff --git a/arch/arm64/kvm/hyp/vhe/switch.c b/arch/arm64/kvm/hyp/vhe/switch.c
index efde374bd55d..23c128366abd 100644
--- a/arch/arm64/kvm/hyp/vhe/switch.c
+++ b/arch/arm64/kvm/hyp/vhe/switch.c
@@ -34,6 +34,59 @@ DEFINE_PER_CPU(struct kvm_host_data, kvm_host_data);
 DEFINE_PER_CPU(struct kvm_cpu_context, kvm_hyp_ctxt);
 DEFINE_PER_CPU(unsigned long, kvm_hyp_vector);
 
+/*
+ * Controls shared by both guest modes. Keep the host's EL1 controls
+ * unless overridden below, as the host handles exits under the same SCTLR.
+ * In particular, EE controls host data accesses and translation table walks.
+ */
+#define PVM_SCTLR_GUEST_MASK	(SCTLR_EL1_TWEDEn | SCTLR_EL1_TWEDEL_MASK | \
+				 SCTLR_EL1_nAA)
+
+/*
+ * SCTLR_EL1 bits forced on for the guest run:
+ *  M:           PVM has no stage 2, so stage 1 is the only translation
+ *               between the guest and host memory.
+ *  C, I:        the host maps guest memory cacheable; keep the guest's
+ *               accesses cacheable as well, so the attributes never mismatch.
+ */
+#define PVM_SCTLR_SET		(SCTLR_EL1_M | SCTLR_EL1_C | SCTLR_EL1_I)
+
+/*
+ * SCTLR_EL1 bits forced off for the guest run:
+ *  A:           PVM only supports guests with alignment checking disabled.
+ *  E0E:         PVM supports only little-endian guests.
+ *  ATA0, TCF0:  Both guest modes run at EL0. PVM does not expose MTE or
+ *               switch the host's tag generation state.
+ *  UCT:         trap EL0 reads of CTR_EL0, so the guest sees the VM's value.
+ *  nTWI, nTWE:  trap WFI so KVM can block the vCPU and WFE so it can
+ *               yield to another vCPU.
+ *  SPAN:        set PSTATE.PAN on exception entry to EL1, where the host
+ *               handles guest exits, so the host does not reach
+ *               EL0-accessible guest memory by accident.
+ *  UMA:         trap DAIF accesses so KVM can emulate them against the
+ *               guest kernel's virtual PSTATE.
+ *  EnTP2:       trap TPIDR2_EL0; PVM does not preserve SME thread state.
+ *  EnIA, EnIB, EnDA, EnDB:
+ *               PVM does not switch the address authentication keys, so the
+ *               guest would sign and authenticate with the host's keys.
+ *  MSCEn, EnRCTX, EnFPM:
+ *               Keep MOPS, context restriction instructions and FPMR
+ *               inaccessible to the guest at physical EL0.
+ *  EnALS, EnASR, EnAS0:
+ *               Trap all LS64 instructions at EL0. PVM hides LS64 and
+ *               does not switch ACCDATA_EL1, which ST64BV0 uses.
+ */
+#define PVM_SCTLR_CLEAR		(SCTLR_ELx_A | SCTLR_EL1_E0E | SCTLR_EL1_UCT | \
+				 SCTLR_EL1_ATA0 | SCTLR_EL1_TCF0_MASK | \
+				 SCTLR_EL1_nTWI | SCTLR_EL1_nTWE | \
+				 SCTLR_EL1_SPAN | SCTLR_EL1_UMA | \
+				 SCTLR_ELx_ENTP2 | SCTLR_EL1_EnIA | \
+				 SCTLR_EL1_EnIB | SCTLR_EL1_EnDA | \
+				 SCTLR_EL1_EnDB | SCTLR_EL1_EnALS | \
+				 SCTLR_EL1_EnASR | SCTLR_EL1_EnAS0 | \
+				 SCTLR_EL1_MSCEn | SCTLR_EL1_EnRCTX | \
+				 SCTLR_EL1_EnFPM)
+
 /* PVM does not switch SVE or SME state. */
 #define PVM_CPACR_FLAGS		(CPACR_EL1_ZEN_EL0EN | CPACR_EL1_SMEN_EL0EN)
 
@@ -645,11 +698,45 @@ static bool fixup_guest_exit(struct kvm_vcpu *vcpu, u64 *exit_code)
 	return __fixup_guest_exit(vcpu, exit_code, hyp_exit_handlers);
 }
 
+/*
+ * Both guest modes run at EL0, so use SA0 to enforce the SP alignment
+ * check for the current virtual EL without changing the host's SA.
+ */
+static __always_inline void __pvm_load_sctlr(struct kvm_vcpu *vcpu,
+					     struct kvm_cpu_context *host_ctxt)
+{
+	u64 host = ctxt_sys_reg(host_ctxt, SCTLR_EL1);
+	u64 guest = ctxt_sys_reg(&vcpu->arch.ctxt, SCTLR_EL1);
+	u64 mask = SCTLR_EL1_SA0 | SCTLR_EL1_UCI | SCTLR_EL1_DZE;
+	u64 sctlr;
+
+	if (!kvm_has_feat(vcpu->kvm, ID_AA64MMFR2_EL1, AT, IMP))
+		guest &= ~SCTLR_EL1_nAA;
+
+	sctlr = (host & ~PVM_SCTLR_GUEST_MASK) | (guest & PVM_SCTLR_GUEST_MASK);
+	sctlr = (sctlr | PVM_SCTLR_SET) & ~PVM_SCTLR_CLEAR;
+
+	sctlr &= ~mask;
+	if (vcpu_mode_priv(vcpu)) {
+		if (guest & SCTLR_ELx_SA)
+			sctlr |= SCTLR_EL1_SA0;
+
+		/* Allow guest EL1 to maintain caches by VA and issue DC ZVA. */
+		sctlr |= SCTLR_EL1_UCI | SCTLR_EL1_DZE;
+	} else {
+		sctlr |= guest & mask;
+	}
+
+	write_sysreg_el2(sctlr, SYS_SCTLR);
+	isb();
+}
+
 static void __sysreg_save_host_state_pvm(struct kvm_cpu_context *ctxt)
 {
 	if (!is_pvm_mode())
 		return;
 
+	ctxt_sys_reg(ctxt, SCTLR_EL1) = read_sysreg_el2(SYS_SCTLR);
 	ctxt_sys_reg(ctxt, CPACR_EL1) = read_sysreg_el2(SYS_CPACR);
 }
 
@@ -701,9 +788,11 @@ static int __kvm_vcpu_run_vhe(struct kvm_vcpu *vcpu)
 	sysreg_restore_guest_state_vhe(guest_ctxt);
 	__debug_switch_to_guest(vcpu);
 
-	/* A pending exception may have changed the virtual mode. */
-	if (is_pvm_mode())
+	if (is_pvm_mode()) {
+		/* A pending exception may have changed the virtual mode. */
 		__pvm_load_cpacr(vcpu, ctxt_sys_reg(host_ctxt, CPACR_EL1));
+		__pvm_load_sctlr(vcpu, host_ctxt);
+	}
 
 	do {
 		/* Jump in the fire! */
@@ -715,6 +804,12 @@ static int __kvm_vcpu_run_vhe(struct kvm_vcpu *vcpu)
 		/* And we're baaack! */
 	} while (fixup_guest_exit(vcpu, &exit_code));
 
+	if (is_pvm_mode()) {
+		/* Pair this function's return authentication with its host entry. */
+		write_sysreg_el2(ctxt_sys_reg(host_ctxt, SCTLR_EL1), SYS_SCTLR);
+		isb();
+	}
+
 	sysreg_save_guest_state_vhe(guest_ctxt);
 
 	__deactivate_traps(vcpu);
