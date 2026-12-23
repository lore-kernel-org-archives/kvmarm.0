Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996761;
	b=IsZbe+sccz6eXSBPs79etHzF2KxWmo95nUsGEbmueRfY100IFctk08QAGYlZb4fXzR3x
	 U3hA/7B1q0O3j54LAtg9Uxm7i61h82imjGCWdXn1W7QGisYrO9obG/U+CwrMTIcoHZL+6
	 FVp+H4SqA0Bq4FEuv7wW7ljKRWgxw+Y/oRaANtSJ6YPgaocXoSiA2OA1WQuHQ+4P40Iph
	 /Xcxgbm0Q1V7gf82m72SnyQkjxQj8tw8dAlUHBY5y8RKrgPslYW/i7qIyAHp+9tSeoLIH
	 7K4IhyPydbbm2i3BFETCexAoSUDWWRZogP9D841Yfz9oQW8ZkYJM0kA8iLuxOWtATfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996761;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=JHGLNUf2V1mcxgrUosUuZbSrT/4flEtqwF+QrhGT0FU=;
	b=pHFgvkhFrGAzt7T2N6SDGyKckt/4qcikFjmb+i0JMybRQj8Lcv6m/nGYwOY0/3j7PEou
	 tTLj7Uk+wcFMdXIJpIPawflo3j6mHYGuu29OKJrb97V+8k4WySuenaMIcVX5NCJT0oBOZ
	 S6exENd7Nn22xT9Xox+6y8LywgRe3LrBlrvHHD03ySI+zSlZJ4fcC8CPB7vrZUlpX2ovx
	 8ZwjnGGSOeW1z+4m9Oy+VmaIh8ZsX4naF+unLMNChQa151BqO2ZmhXZYc/RHdoHzjdybD
	 maxNCOq9Z5pmxfmrErrb6Beq3LR1bs7+oBAtoUKKFytKV/bUbC/iCaz5JCKjFIsRlmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=nwQx3Nsl;
	arc=none smtp.remote-ip=113.46.200.226
Received: from canpmsgout11.his.huawei.com (canpmsgout11.his.huawei.com [113.46.200.226])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5FDA606F2B1
	for <kvmarm@lists.linux.dev>; Wed, 23 Dec 2026 03:32:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5FDA606F2B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=nwQx3Nsl
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=JHGLNUf2V1mcxgrUosUuZbSrT/4flEtqwF+QrhGT0FU=;
	b=nwQx3NslfnWHqH90MSLzjrnIZIufbviQ1r/+/jQHT4yaAq6eJjxqM8dF+XzucxWspaTJNSJEg
	hm6nXhzgmkH5JC51oropB+oeJHtdsUikkhcIvMOmNp0/bLFHYOItTRqgfLLr2CEnyY+QSzap0O8
	dqh7juJIqW1oohjQluiy7jU=
Received: from mail.maildlp.com (unknown [172.19.162.92])
	by canpmsgout11.his.huawei.com (SkyGuard) with ESMTPS id 4jvHZs0jQyzKmSx;
	Wed, 23 Dec 2026 11:31:01 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id 041484058F;
	Wed, 23 Dec 2026 11:32:39 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:32:36 +0800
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
Subject: [RFC PATCH 71/86] KVM: arm64: pvm: Deliver guest SVCs in the vCPU run loop
Date: Wed, 23 Dec 2026 11:29:19 +0800
Message-ID: <20261223032939.2588-72-jiangkunkun@huawei.com>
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

On an SVC, ELR_EL1 already points past the instruction (Arm ARM,
R_DKWPP and R_DQXFW). Queuing the exception in fixup_guest_exit()
would resume the guest there and skip the system call. Only the outer
host path calls __kvm_adjust_pc() to deliver pending exceptions.

For PVM guests, deliver the SVC in the run loop. The vCPU's saved PC
is stale, so copy the return address from ELR_EL1. Save it with the
synchronized guest PSTATE and syndrome in the virtual EL1 registers.

Use the common AArch64 helpers to select the vector and entry PSTATE.
Write the handler PC and PSTATE to both the vCPU context and the
hardware return registers so the next ERET enters the guest handler.

An SVC from userspace switches the guest to EL1 while it still runs at
physical EL0. Adjust FP/SIMD access for the new mode. Refresh E0PD on
each entry so the guest kernel can reach its mappings. Recompute SA0,
UCI and DZE on entry as well, leaving the common SCTLR_EL1 setup
outside the loop.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/kvm/hyp/include/hyp/switch.h | 57 +++++++++++++++++++++++++
 arch/arm64/kvm/hyp/vhe/switch.c         | 49 +++++++++++++++------
 2 files changed, 92 insertions(+), 14 deletions(-)

diff --git a/arch/arm64/kvm/hyp/include/hyp/switch.h b/arch/arm64/kvm/hyp/include/hyp/switch.h
index d6983ce60a79..e97bb2396751 100644
--- a/arch/arm64/kvm/hyp/include/hyp/switch.h
+++ b/arch/arm64/kvm/hyp/include/hyp/switch.h
@@ -1223,6 +1223,29 @@ static bool kvm_pvm_try_fast_sysreg(struct kvm_vcpu *vcpu, u32 insn)
 	return true;
 }
 
+/* A fast return changes only the EL0 FP/SIMD enable in CPACR_EL1. */
+static inline void kvm_pvm_sync_fpen(struct kvm_vcpu *vcpu)
+{
+	sysreg_clear_set(cpacr_el1, CPACR_EL1_FPEN_EL0EN,
+			 pvm_vcpu_fp_enabled(vcpu) ? CPACR_EL1_FPEN_EL0EN : 0);
+}
+
+/*
+ * The fixup loop resumes the guest without restoring its system registers.
+ * Update the live return state as well as the virtual PC and PSTATE, then
+ * adjust FP/SIMD access for the new virtual mode.
+ */
+static inline void kvm_pvm_hyp_set_pc_pstate(struct kvm_vcpu *vcpu,
+					     u64 pc, u64 pstate)
+{
+	*vcpu_pc(vcpu) = pc;
+	*vcpu_cpsr(vcpu) = pstate;
+
+	write_sysreg_el2(pc, SYS_ELR);
+	kvm_write_guest_pstate(pstate);
+	kvm_pvm_sync_fpen(vcpu);
+}
+
 static inline bool kvm_hyp_handle_unknown(struct kvm_vcpu *vcpu,
 					  u64 *exit_code)
 {
@@ -1255,4 +1278,38 @@ static inline bool kvm_hyp_handle_unknown(struct kvm_vcpu *vcpu,
 	return false;
 }
 
+/*
+ * An SVC from a PVM guest, typically from its userspace, is the inverse of the
+ * emulated ERET: it moves the guest to virtual EL1 and delivers a synchronous
+ * exception to the guest kernel.  Together with ERET it accounts for most
+ * guest exits under load, so deliver it in the hypervisor as well.
+ *
+ * Deliver the exception here because __kvm_adjust_pc() runs outside the
+ * fixup_guest_exit() loop. Use the hardware return address, which already
+ * points past the SVC, because the vCPU context PC has not been updated.
+ * synchronize_vcpu_pstate() has already saved the trapped PSTATE.
+ */
+static inline bool kvm_hyp_handle_svc(struct kvm_vcpu *vcpu, u64 *exit_code)
+{
+	struct kvm_cpu_context *ctxt = &vcpu->arch.ctxt;
+	u64 old, mode;
+
+	if (!is_pvm_mode())
+		return false;
+
+	old = *vcpu_cpsr(vcpu);
+	mode = old & (PSR_MODE_MASK | PSR_MODE32_BIT);
+
+	ctxt_sys_reg(ctxt, ELR_EL1) = read_sysreg_el2(SYS_ELR);
+	ctxt_sys_reg(ctxt, SPSR_EL1) = old;
+	ctxt_sys_reg(ctxt, ESR_EL1) = kvm_vcpu_get_esr(vcpu);
+
+	kvm_pvm_hyp_set_pc_pstate(vcpu,
+		ctxt_sys_reg(ctxt, VBAR_EL1) + except_type_sync +
+		kvm_exception64_offset(mode, PSR_MODE_EL1h),
+		kvm_exception64_pstate(vcpu, old, ctxt_sys_reg(ctxt, SCTLR_EL1),
+				       PSR_MODE_EL1h));
+	return true;
+}
+
 #endif /* __ARM64_KVM_HYP_SWITCH_H__ */
diff --git a/arch/arm64/kvm/hyp/vhe/switch.c b/arch/arm64/kvm/hyp/vhe/switch.c
index b706d93c2c27..bfbe82360ed4 100644
--- a/arch/arm64/kvm/hyp/vhe/switch.c
+++ b/arch/arm64/kvm/hyp/vhe/switch.c
@@ -681,6 +681,7 @@ static bool kvm_hyp_handle_impdef(struct kvm_vcpu *vcpu, u64 *exit_code)
 static const exit_handler_fn hyp_exit_handlers[] = {
 	[0 ... ESR_ELx_EC_MAX]		= NULL,
 	[ESR_ELx_EC_UNKNOWN]		= kvm_hyp_handle_unknown,
+	[ESR_ELx_EC_SVC64]		= kvm_hyp_handle_svc,
 	[ESR_ELx_EC_PC_ALIGN]		= kvm_hyp_handle_pc_align,
 	[ESR_ELx_EC_CP15_32]		= kvm_hyp_handle_cp15_32,
 	[ESR_ELx_EC_SYS64]		= kvm_hyp_handle_sysreg_vhe,
@@ -784,35 +785,53 @@ static __always_inline void __pvm_load_stage1(struct kvm_vcpu *vcpu,
 	isb();
 }
 
-/*
- * Both guest modes run at EL0, so use SA0 to enforce the SP alignment
- * check for the current virtual EL without changing the host's SA.
- */
-static __always_inline void __pvm_load_sctlr(struct kvm_vcpu *vcpu,
-					     struct kvm_cpu_context *host_ctxt)
+static u64 __pvm_prepare_sctlr(struct kvm_vcpu *vcpu,
+			       struct kvm_cpu_context *host_ctxt)
 {
 	u64 host = ctxt_sys_reg(host_ctxt, SCTLR_EL1);
 	u64 guest = ctxt_sys_reg(&vcpu->arch.ctxt, SCTLR_EL1);
-	u64 mask = SCTLR_EL1_SA0 | SCTLR_EL1_UCI | SCTLR_EL1_DZE;
 	u64 sctlr;
 
 	if (!kvm_has_feat(vcpu->kvm, ID_AA64MMFR2_EL1, AT, IMP))
 		guest &= ~SCTLR_EL1_nAA;
 
 	sctlr = (host & ~PVM_SCTLR_GUEST_MASK) | (guest & PVM_SCTLR_GUEST_MASK);
-	sctlr = (sctlr | PVM_SCTLR_SET) & ~PVM_SCTLR_CLEAR;
+	return (sctlr | PVM_SCTLR_SET) & ~PVM_SCTLR_CLEAR;
+}
+
+/*
+ * Hyp fixups can change the virtual EL without leaving the run loop.
+ * Both guest modes run at EL0, so use SA0 to enforce the SP alignment
+ * check for the current virtual EL without changing the host's SA.
+ * E0PD only affects EL0 accesses and needs no TLB maintenance. The
+ * guest-entry ERET synchronizes the update.
+ */
+static __always_inline void __pvm_load_el0_controls(struct kvm_vcpu *vcpu,
+						    u64 sctlr)
+{
+	u64 guest_tcr = kvm_pvm_vcpu_mmu_enabled(vcpu) ?
+		ctxt_sys_reg(&vcpu->arch.ctxt, TCR_EL1) : 0;
+	u64 tcr = read_sysreg_el2(SYS_TCR);
+	u64 val = tcr & ~(TCR_E0PD0 | TCR_E0PD1);
+	u64 guest_sctlr = ctxt_sys_reg(&vcpu->arch.ctxt, SCTLR_EL1);
+	u64 mask = SCTLR_EL1_SA0 | SCTLR_EL1_UCI | SCTLR_EL1_DZE;
 
 	sctlr &= ~mask;
 	if (vcpu_mode_priv(vcpu)) {
-		if (guest & SCTLR_ELx_SA)
+		if (guest_sctlr & SCTLR_ELx_SA)
 			sctlr |= SCTLR_EL1_SA0;
 
 		/* Allow guest EL1 to maintain caches by VA and issue DC ZVA. */
 		sctlr |= SCTLR_EL1_UCI | SCTLR_EL1_DZE;
 	} else {
-		sctlr |= guest & mask;
+		sctlr |= guest_sctlr & mask;
+		val |= guest_tcr & TCR_E0PD0;
+		val |= TCR_E0PD1;
 	}
 
+	if (val != tcr)
+		write_sysreg_el2(val, SYS_TCR);
+
 	write_sysreg_el2(sctlr, SYS_SCTLR);
 	isb();
 }
@@ -880,7 +899,7 @@ static int __kvm_vcpu_run_vhe(struct kvm_vcpu *vcpu)
 {
 	struct kvm_cpu_context *host_ctxt;
 	struct kvm_cpu_context *guest_ctxt;
-	u64 exit_code;
+	u64 exit_code, run_sctlr = 0;
 
 	host_ctxt = host_data_ptr(host_ctxt);
 	guest_ctxt = &vcpu->arch.ctxt;
@@ -908,15 +927,17 @@ static int __kvm_vcpu_run_vhe(struct kvm_vcpu *vcpu)
 		/* A pending exception may have changed the virtual mode. */
 		__pvm_load_cpacr(vcpu, ctxt_sys_reg(host_ctxt, CPACR_EL1));
 		__pvm_load_stage1(vcpu, host_ctxt);
-		__pvm_load_sctlr(vcpu, host_ctxt);
+		run_sctlr = __pvm_prepare_sctlr(vcpu, host_ctxt);
 	}
 
 	do {
 		/* Jump in the fire! */
-		if (is_pvm_mode())
+		if (is_pvm_mode()) {
+			__pvm_load_el0_controls(vcpu, run_sctlr);
 			exit_code = __pvm_guest_enter(vcpu);
-		else
+		} else {
 			exit_code = __guest_enter(vcpu);
+		}
 
 		/* And we're baaack! */
 	} while (fixup_guest_exit(vcpu, &exit_code));
