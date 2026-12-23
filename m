Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996722;
	b=49B/qpXUwnLtnZGBjtxWDA1QWOZqlEZpimDqnrv5Y07vRtVw0kYR8E74QWRwF3qh8s7J
	 qiDRQKaem8WObG9FNaP3igMyOnNwQwCqy1tjM35xmIU/4h3+oAoVlAg0I7yM1Pow4p+HL
	 XIQFgbM29DBoC3LdZKI71W68HQcJvqjwMiP4SaUGR9GwFBEpcfzBV61EEP27OMJ95kSZD
	 jWlLWdePXDucv9H6q8qpkUVpFm1LiUqy+eE63S39sDYpFBQ8Kr3SPlZ0XWDbbkmKjpRnc
	 DsCP84/US1DHxIwHdusgL7npOicU8j1ZaSJSylN7M6Su1SWv1RzG1QUzbciymLOejew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996722;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=/xWZEf2DNQIFriGapWm7zm/yPq/mjcF3yMa6OyeBae4=;
	b=4o9da5fDT2jkjBHprn9VAzFdo8Bq0a7lFDIyHkXK54zdp3dhXKg4qKo50dp2dJIHPLbM
	 pH0ayJtG3GDTTqTte0zwZTfWaEVGEptZVHl8ugRk5ftwdCyF0PQGUiLmBiCSyTHax3cYR
	 AcVLRJeosm7uLw9UqwYPHQeRWwl3kJiPW81gdC6alU6cMT/n5Jg+wE5vWxeHdmoY4pW7M
	 ha7wffBIEpGo+vpnPQX52CwUAPH5Y2O9/dqIgunU5ixBhX/5AqhXA16gORmGx0HRLG4O6
	 8rgnrVUh+quCWFJAEf9Tv5rpewySuHzHAcenONuD+q//Y2jGe8crtgES8UE8RU3SEdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=iYzRJ16h;
	arc=none smtp.remote-ip=113.46.200.226
Received: from canpmsgout11.his.huawei.com (canpmsgout11.his.huawei.com [113.46.200.226])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF0DB606A31A
	for <kvmarm@lists.linux.dev>; Wed, 23 Dec 2026 03:32:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF0DB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=iYzRJ16h
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=/xWZEf2DNQIFriGapWm7zm/yPq/mjcF3yMa6OyeBae4=;
	b=iYzRJ16he3qyC0yX3fmVhx9r2SOAa/BuxxhiVfCFrf6owdccWoZmPBVw8HILu5gdyrxr1NDzY
	xwE6x6Q6UgNqMn/WjX3VJ+hZtCXGE1B23Aemjh9nAq7t2fvNHnZoNP2GURLa2NhwWNfbzkrNL/Z
	wwL9ukBWR9YbDRy/DU4wVrk=
Received: from mail.maildlp.com (unknown [172.19.163.214])
	by canpmsgout11.his.huawei.com (SkyGuard) with ESMTPS id 4jvHZ608QfzKmSx;
	Wed, 23 Dec 2026 11:30:22 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id E73054057C;
	Wed, 23 Dec 2026 11:31:59 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:31:57 +0800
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
Subject: [RFC PATCH 53/86] KVM: arm64: pvm: Switch shadow translation state at guest entry
Date: Wed, 23 Dec 2026 11:29:01 +0800
Message-ID: <20261223032939.2588-54-jiangkunkun@huawei.com>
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

The guest can select a 48-bit TTBR0 range even though the user shadow
covers at most 47 bits. Build TCR_EL1 from the saved host value and
the shadow input size.

Leave TTBR0 empty while switching TTBR1 and TCR_EL1, then
install the selected root. Use the identity root with the guest
MMU off. An unsupported T0SZ with the MMU on must leave TTBR0
empty so the access faults.

Host code may use tagged pointers while the shadow tables are active.
Keep TBI1 set if the host needs it. In that case, reject a guest with
its MMU enabled and TBI1 clear, as hardware could ignore the top byte of
an invalid guest kernel address and use a cached translation.

For guest EL0, honour E0PD0 when translation is enabled and force
E0PD1 to deny access to the reserved kernel window. Enforce the same
restriction in the software fault path. Clear both bits for guest EL1,
which also runs at physical EL0.

PVM hides pointer authentication from the guest. Clear both TBID bits
so that top byte ignore, when enabled, applies to instruction and data
addresses (DDI0487M.c D8.8.1).

Changing TCR_EL1.TBID1 can change which bits of a return address hold
the PAC (Arm ARM, R_FWYCF and R_XTGWV). Inline both switches so the
vCPU run function signs and authenticates its return address under the
host TCR_EL1. Restore the host translation registers on both normal
and panic exits.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/kvm/hyp/vhe/switch.c | 94 +++++++++++++++++++++++++++++++++
 arch/arm64/kvm/pvm/mmu.c        | 21 ++++++++
 arch/arm64/kvm/pvm/walk.c       | 12 +++++
 3 files changed, 127 insertions(+)

diff --git a/arch/arm64/kvm/hyp/vhe/switch.c b/arch/arm64/kvm/hyp/vhe/switch.c
index ec8d08b35b14..b706d93c2c27 100644
--- a/arch/arm64/kvm/hyp/vhe/switch.c
+++ b/arch/arm64/kvm/hyp/vhe/switch.c
@@ -24,12 +24,16 @@
 #include <asm/kvm_hyp.h>
 #include <asm/kvm_mmu.h>
 #include <asm/kvm_ptrauth.h>
+#include <asm/kvm_pvm.h>
+#include <asm/mmu_context.h>
 #include <asm/fpsimd.h>
 #include <asm/debug-monitors.h>
 #include <asm/processor.h>
 #include <asm/thread_info.h>
 #include <asm/vectors.h>
 
+#include "../../pvm/mmu.h"
+
 /* VHE specific context */
 DEFINE_PER_CPU(struct kvm_host_data, kvm_host_data);
 DEFINE_PER_CPU(struct kvm_cpu_context, kvm_hyp_ctxt);
@@ -88,6 +92,33 @@ DEFINE_PER_CPU(unsigned long, kvm_hyp_vector);
 				 SCTLR_EL1_MSCEn | SCTLR_EL1_EnRCTX | \
 				 SCTLR_EL1_EnFPM)
 
+/*
+ * The guest-run TCR_EL1 describes the page tables installed for the run,
+ * which the host side builds, not the guest's own: it is the host's value,
+ * with the shadow input size and virtual EL0 access controls projected.
+ * TCR2_EL1, PIR_EL1 and PIRE0_EL1 also describe the installed page tables, so
+ * they are not switched at all and keep the host's value. Hosts with S1PIE
+ * are rejected because shadow leaves use the classic AP permission encoding.
+ *
+ * TCR_TBI1 is deliberately not part of this mask.  The run TCR also governs
+ * host EL1 accesses taken before the translation registers are restored: the
+ * entry/exit assembly, the current-EL vectors and the C code they call.
+ * KASAN_SW_TAGS and MTE hosts carry tags in ordinary kernel pointers, which
+ * rely on the host's TBI1.  Clearing it for a guest with TBI1=0 would make
+ * those pointers non-canonical.  Keeping the host bit preserves valid guest
+ * kernel addresses, but it also ignores the top byte of non-canonical ones:
+ * such an address could hit an existing shadow mapping instead of taking the
+ * address-size fault the guest expects.  A guest that requires TBI1=0 is
+ * therefore rejected when its MMU is enabled, and a guest that sets TBI1 is
+ * only added to, never subtracted from, the host value below.
+ *
+ * PVM hides PAuth from the guest, so TBI applies to both instruction and
+ * data addresses. Clear host TBID bits for the run; the host entry/exit
+ * code uses canonical instruction addresses. Restore the saved host TCR
+ * when leaving the run loop.
+ */
+#define PVM_TCR_GUEST_MASK	(TCR_TBI0 | TCR_E0PD0 | TCR_E0PD1)
+
 /* PVM does not switch SVE or SME state. */
 #define PVM_CPACR_FLAGS		(CPACR_EL1_ZEN_EL0EN | CPACR_EL1_SMEN_EL0EN)
 
@@ -712,6 +743,47 @@ static bool fixup_guest_exit(struct kvm_vcpu *vcpu, u64 *exit_code)
 	return __fixup_guest_exit(vcpu, exit_code, hyp_exit_handlers);
 }
 
+/* Keep both TCR switches within the caller's PAC frame. */
+static __always_inline void __pvm_load_stage1(struct kvm_vcpu *vcpu,
+					      struct kvm_cpu_context *host_ctxt)
+{
+	struct kvm_pvm_mmu *shadow = vcpu->arch.suser_mmu;
+	struct kvm_pvm_mmu *kernel = vcpu->arch.skern_mmu;
+	struct kvm_s2_mmu *mmu = shadow ? &shadow->mmu : vcpu->arch.hw_mmu;
+	bool mmu_enabled = kvm_pvm_vcpu_mmu_enabled(vcpu);
+	u64 guest_tcr = mmu_enabled ? ctxt_sys_reg(&vcpu->arch.ctxt, TCR_EL1) : 0;
+	u64 empty_ttbr0 = phys_to_ttbr(__pa_symbol(reserved_pg_dir));
+	u64 ttbr0 = phys_to_ttbr(mmu->pgd_phys);
+	u64 ttbr1 = phys_to_ttbr(kernel ? kernel->kern_pgd_phys : vcpu->kvm->arch.kern_pgd_phys);
+	u64 tcr = ctxt_sys_reg(host_ctxt, TCR_EL1);
+
+	/* Host mappings require table permissions while the guest runs. */
+	tcr &= ~(TCR_T0SZ_MASK | PVM_TCR_GUEST_MASK | TCR_HPD1 |
+		 TCR_TBID0 | TCR_TBID1);
+	tcr |= FIELD_PREP(TCR_T0SZ_MASK, 64 - mmu->pgt->ia_bits);
+	tcr |= guest_tcr & (TCR_TBI0 | TCR_TBI1);
+	if (!vcpu_mode_priv(vcpu)) {
+		tcr |= guest_tcr & TCR_E0PD0;
+		tcr |= TCR_E0PD1;
+	}
+
+	/* Unsupported T0SZ must fault on access, not reuse MMU-off mappings. */
+	if (mmu_enabled && !shadow)
+		ttbr0 = empty_ttbr0;
+
+	/* Keep TTBR0 empty until the table layout is synchronized. */
+	cpu_set_reserved_ttbr0();
+	local_flush_tlb_all();
+	write_sysreg_el2(ttbr1, SYS_TTBR1);
+	isb();
+	write_sysreg_el2(tcr, SYS_TCR);
+	isb();
+	/* Remove host global entries before the restricted root is used. */
+	local_flush_tlb_all();
+	write_sysreg_el2(ttbr0, SYS_TTBR0);
+	isb();
+}
+
 /*
  * Both guest modes run at EL0, so use SA0 to enforce the SP alignment
  * check for the current virtual EL without changing the host's SA.
@@ -745,12 +817,29 @@ static __always_inline void __pvm_load_sctlr(struct kvm_vcpu *vcpu,
 	isb();
 }
 
+static __always_inline void __pvm_restore_stage1(struct kvm_cpu_context *ctxt)
+{
+	cpu_set_reserved_ttbr0();
+	local_flush_tlb_all();
+	write_sysreg_el2(ctxt_sys_reg(ctxt, TTBR1_EL1), SYS_TTBR1);
+	isb();
+	write_sysreg_el2(ctxt_sys_reg(ctxt, TCR_EL1), SYS_TCR);
+	isb();
+	/* Remove guest restrictions before restoring the host TTBR0. */
+	local_flush_tlb_all();
+	write_sysreg_el2(ctxt_sys_reg(ctxt, TTBR0_EL1), SYS_TTBR0);
+	isb();
+}
+
 static void __sysreg_save_host_state_pvm(struct kvm_cpu_context *ctxt)
 {
 	if (!is_pvm_mode())
 		return;
 
 	ctxt_sys_reg(ctxt, SCTLR_EL1) = read_sysreg_el2(SYS_SCTLR);
+	ctxt_sys_reg(ctxt, TCR_EL1) = read_sysreg_el2(SYS_TCR);
+	ctxt_sys_reg(ctxt, TTBR0_EL1) = read_sysreg_el2(SYS_TTBR0);
+	ctxt_sys_reg(ctxt, TTBR1_EL1) = read_sysreg_el2(SYS_TTBR1);
 	ctxt_sys_reg(ctxt, CPACR_EL1) = read_sysreg_el2(SYS_CPACR);
 	ctxt_sys_reg(ctxt, CNTKCTL_EL1) = read_sysreg_el2(SYS_CNTKCTL);
 
@@ -818,6 +907,7 @@ static int __kvm_vcpu_run_vhe(struct kvm_vcpu *vcpu)
 	if (is_pvm_mode()) {
 		/* A pending exception may have changed the virtual mode. */
 		__pvm_load_cpacr(vcpu, ctxt_sys_reg(host_ctxt, CPACR_EL1));
+		__pvm_load_stage1(vcpu, host_ctxt);
 		__pvm_load_sctlr(vcpu, host_ctxt);
 	}
 
@@ -835,6 +925,7 @@ static int __kvm_vcpu_run_vhe(struct kvm_vcpu *vcpu)
 		/* Pair this function's return authentication with its host entry. */
 		write_sysreg_el2(ctxt_sys_reg(host_ctxt, SCTLR_EL1), SYS_SCTLR);
 		isb();
+		__pvm_restore_stage1(host_ctxt);
 	}
 
 	sysreg_save_guest_state_vhe(guest_ctxt);
@@ -900,6 +991,9 @@ static void __noreturn __hyp_call_panic(u64 spsr, u64 elr, u64 par)
 	host_ctxt = host_data_ptr(host_ctxt);
 	vcpu = host_ctxt->__hyp_running_vcpu;
 
+	if (is_pvm_mode())
+		__pvm_restore_stage1(host_ctxt);
+
 	if (vcpu)
 		__deactivate_traps(vcpu);
 	__sysreg_restore_host_state_pvm(host_ctxt);
diff --git a/arch/arm64/kvm/pvm/mmu.c b/arch/arm64/kvm/pvm/mmu.c
index 4ca296f384c2..5e749ee10974 100644
--- a/arch/arm64/kvm/pvm/mmu.c
+++ b/arch/arm64/kvm/pvm/mmu.c
@@ -444,6 +444,24 @@ static struct kvm_pvm_mmu *pvm_get_mmu(struct kvm_vcpu *vcpu,
 	return mmu;
 }
 
+/*
+ * The run TCR keeps the host's TBI1 because host code executes under it
+ * between the guest entry and exit boundaries.  Hardware would then also
+ * ignore the top byte of guest kernel addresses, so a non-canonical
+ * address could hit an existing shadow mapping instead of taking the
+ * address-size fault the guest expects.  Refuse a guest that requires
+ * TBI1=0 on such a host rather than translate it with different
+ * semantics.
+ */
+static int pvm_check_tbi1(u64 guest_tcr)
+{
+	if ((guest_tcr & TCR_TBI1) ||
+	    !(read_sysreg(tcr_el1) & TCR_TBI1))
+		return 0;
+
+	return -EOPNOTSUPP;
+}
+
 static bool pvm_user_va_bits_valid(u64 tcr)
 {
 	unsigned int va_bits = 64 - FIELD_GET(TCR_T0SZ_MASK, tcr);
@@ -506,6 +524,9 @@ int kvm_pvm_vcpu_select_mmu(struct kvm_vcpu *vcpu, bool may_block)
 		goto out;
 	}
 	if (kvm_pvm_vcpu_mmu_enabled(vcpu)) {
+		ret = pvm_check_tbi1(tcr);
+		if (ret)
+			goto out;
 		kernel = pvm_get_mmu(vcpu, PVM_KERNEL, may_block);
 		if (IS_ERR(kernel)) {
 			ret = PTR_ERR(kernel);
diff --git a/arch/arm64/kvm/pvm/walk.c b/arch/arm64/kvm/pvm/walk.c
index 2700cd8225d4..e4115dd9ecef 100644
--- a/arch/arm64/kvm/pvm/walk.c
+++ b/arch/arm64/kvm/pvm/walk.c
@@ -419,8 +419,20 @@ int kvm_pvm_walk_shadow_s1(struct kvm_vcpu *vcpu, u64 va,
 bool kvm_pvm_s1_access_denied(struct kvm_vcpu *vcpu,
 			      struct kvm_s1_trans *result)
 {
+	bool privileged = vcpu_mode_priv(vcpu);
 	bool denied;
 
+	/*
+	 * Virtual EL0 must never reach the reserved kernel window, even
+	 * when the guest leaves E0PD1 clear. Report this PVM restriction
+	 * as a level-0 translation fault.
+	 */
+	if (!privileged && (kvm_vcpu_get_hfar(vcpu) & BIT_ULL(55))) {
+		result->esr = pvm_s1_fault_esr(vcpu,
+					       pvm_s1_fsc(0, ESR_ELx_FSC_FAULT));
+		return true;
+	}
+
 	if (kvm_vcpu_trap_is_iabt(vcpu))
 		denied = !(result->px || result->ux);
 	else if (kvm_is_write_fault(vcpu))
