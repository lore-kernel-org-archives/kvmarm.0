Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.223
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996631;
	b=v8jd2SOUN5pS+Acpt5orh30xpIfFETkeWi5W5VCWzBmkYM+NVAd+Tmr0r/LjLQe3+TBT
	 +nLtTx5vj0sVQyfYBbqMbdDz5gfwGDk5UbPgCihErSW5MZt/R3Bjk70/N2CL5JC5nxkqG
	 ZZAWaht5xdbJpHGSeoS2E+eePcvIuXC5lWygXTWlXNgoxfri1Xtvl9gttw26IkC1uFw20
	 ZQR6IroGNg2PFbkauyvtj2MzSoFkNYDrqP4QDG+yhm0sBjP+kykDCK3tjReJnoK3e6a77
	 rYhXQJTzV3HSHbq7asntCWjB0XBbR34gQxv6mQ4kyBDK+M+3+3tWqBhzGlXGaRWtbHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996631;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=zv5gOEt7vyf8lu+T19fP6Q1AEopL1xUI+lBeHF8OIeI=;
	b=AzfYm4gq8QzAYeE13WNx+eZ3TjsjHLGDeP+NkQFPTEvKg+exI5P/VHkTLIx4WCf7b/iV
	 lyQT6DlyA+GM+McaBWyBu7GNZVcKH4yJ6V7hO3H3bGedb/g6jcvQLLjKmE4wJ84pUN1yc
	 KYxLtHu5Fmb5gM4RMjwKLz3mNA5ZMfED7TiJ/MWM3E9zaiwLDpv2cxF7agdHIGjg0N31E
	 G+xgifM2m7WQ1xoOuT2tNlLvzrCmDw2sGWXS4RpHjXMETJtKsmMZjpo8B0z7NUI21yOe9
	 mBhlbLvyxTnLwcjf9Gol9LbwNnzFdKwEZdyaDUSkj6JRu0rmwak5z/sv3v4gi5dN94w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=dNpw+hP1;
	arc=none smtp.remote-ip=113.46.200.223
Received: from canpmsgout08.his.huawei.com (canpmsgout08.his.huawei.com [113.46.200.223])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73DF2606A33E
	for <kvmarm@lists.linux.dev>; Wed, 23 Dec 2026 03:30:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73DF2606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=dNpw+hP1
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=zv5gOEt7vyf8lu+T19fP6Q1AEopL1xUI+lBeHF8OIeI=;
	b=dNpw+hP1tSTehFumu1WXPP43hPUiNO3HR/4bX32fAcXmXtLAml0f7tLyWDXhBuae71QkvGHoC
	toN2PL1Y94hPIkiS4ZHjn1/vZ1Of2DJ1hKC0NGafZ0h8i27tPWot8DRs3AICZl4MbGEZ1/n1eBJ
	6OLo3ZyQk+jP3lRECrzMFpo=
Received: from mail.maildlp.com (unknown [172.19.163.200])
	by canpmsgout08.his.huawei.com (SkyGuard) with ESMTPS id 4jvHXF23q4zmV6v;
	Wed, 23 Dec 2026 11:28:45 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id B59AB40563;
	Wed, 23 Dec 2026 11:30:28 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:30:26 +0800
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
Subject: [RFC PATCH 11/86] KVM: arm64: pvm: Load guest FPSIMD state before entry
Date: Wed, 23 Dec 2026 11:28:19 +0800
Message-ID: <20261223032939.2588-12-jiangkunkun@huawei.com>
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

PVM has no EL2 first-use trap to load the guest's FPSIMD state.
Reloading it unconditionally on entry could overwrite live guest
registers with a stale copy from memory.

Load the guest state only when TIF_FOREIGN_FPSTATE is set and mark the
registers as guest-owned. The existing exit path then binds the live
state to the vCPU.

Restore FPMR as part of that load if the host supports it, matching
the host save path. PVM has no EL2 trap for FPMR accesses even when
the guest ID registers hide the feature.

On a host with FPSIMD, an FP/ASIMD trap now belongs to the guest.
Inject it with the original syndrome and leave the PC at the faulting
instruction so the guest can enable FP and retry.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/kvm/fpsimd.c                 | 17 +++++++++++++++--
 arch/arm64/kvm/handle_exit.c            | 14 ++++++++++++--
 arch/arm64/kvm/hyp/include/hyp/switch.h |  2 +-
 arch/arm64/kvm/hyp/vhe/switch.c         |  6 ++++--
 4 files changed, 32 insertions(+), 7 deletions(-)

diff --git a/arch/arm64/kvm/fpsimd.c b/arch/arm64/kvm/fpsimd.c
index 3f6b1e29cd6b..f62010b9b84b 100644
--- a/arch/arm64/kvm/fpsimd.c
+++ b/arch/arm64/kvm/fpsimd.c
@@ -9,6 +9,7 @@
 #include <linux/sched.h>
 #include <linux/kvm_host.h>
 #include <asm/fpsimd.h>
+#include <asm/virt.h>
 #include <asm/kvm_asm.h>
 #include <asm/kvm_hyp.h>
 #include <asm/kvm_mmu.h>
@@ -16,7 +17,8 @@
 
 /*
  * Prepare vcpu for saving the host's FPSIMD state and loading the guest's.
- * The actual loading is done by the FPSIMD access trap taken to hyp.
+ * The actual loading is done by the FPSIMD access trap taken to hyp,
+ * or before guest entry in PVM mode.
  *
  * Here, we just set the correct metadata to indicate that the FPSIMD
  * state in the cpu regs (if any) belongs to current on the host.
@@ -62,11 +64,22 @@ void kvm_arch_vcpu_load_fp(struct kvm_vcpu *vcpu)
  * FP while we were preemptible (such as off the back of an interrupt),
  * then neither the host nor the guest own the FP hardware (and it was the
  * responsibility of the code that used FP to save the existing state).
+ *
+ * PVM cannot trap the first FP access at EL2. Reload the guest state
+ * only if the registers have been invalidated. Otherwise they still
+ * hold the live guest state, which may be newer than the memory copy.
  */
 void kvm_arch_vcpu_ctxflush_fp(struct kvm_vcpu *vcpu)
 {
-	if (test_thread_flag(TIF_FOREIGN_FPSTATE))
+	if (test_thread_flag(TIF_FOREIGN_FPSTATE)) {
 		*host_data_ptr(fp_owner) = FP_STATE_FREE;
+		if (is_pvm_mode()) {
+			fpsimd_load_state(&vcpu->arch.ctxt.fp_regs);
+			if (system_supports_fpmr())
+				write_sysreg_s(__vcpu_sys_reg(vcpu, FPMR), SYS_FPMR);
+			*host_data_ptr(fp_owner) = FP_STATE_GUEST_OWNED;
+		}
+	}
 }
 
 /*
diff --git a/arch/arm64/kvm/handle_exit.c b/arch/arm64/kvm/handle_exit.c
index 9931192735d4..58f23cbe9a1d 100644
--- a/arch/arm64/kvm/handle_exit.c
+++ b/arch/arm64/kvm/handle_exit.c
@@ -99,14 +99,24 @@ static int handle_smc(struct kvm_vcpu *vcpu)
  * we are running nested virtualization and the guest hypervisor is trapping
  * FP/ASIMD accesses by its guest guest.
  *
- * All other handling of guest vs. host FP/ASIMD register state is handled in
- * fixup_guest_exit().
+ * In PVM mode, this also handles traps caused by the guest's CPACR_EL1.
+ * On VHE and nVHE, fixup_guest_exit() handles the first-use trap to load
+ * the guest's FP/ASIMD state.
  */
 static int kvm_handle_fpasimd(struct kvm_vcpu *vcpu)
 {
 	if (guest_hyp_fpsimd_traps_enabled(vcpu))
 		return kvm_inject_nested_sync(vcpu, kvm_vcpu_get_esr(vcpu));
 
+	/*
+	 * PVM has already loaded the guest FP state. Reflect the access
+	 * trap to the guest at the faulting instruction.
+	 */
+	if (is_pvm_mode() && system_supports_fpsimd()) {
+		kvm_inject_sync(vcpu, kvm_vcpu_get_esr(vcpu));
+		return 1;
+	}
+
 	/* This is the case when the system doesn't support FP/ASIMD. */
 	kvm_inject_undefined(vcpu);
 	return 1;
diff --git a/arch/arm64/kvm/hyp/include/hyp/switch.h b/arch/arm64/kvm/hyp/include/hyp/switch.h
index 13d7ecdfbc8f..1177cba49909 100644
--- a/arch/arm64/kvm/hyp/include/hyp/switch.h
+++ b/arch/arm64/kvm/hyp/include/hyp/switch.h
@@ -610,7 +610,7 @@ static inline bool kvm_hyp_handle_fpsimd(struct kvm_vcpu *vcpu, u64 *exit_code)
 	bool sve_guest;
 	u8 esr_ec;
 
-	if (!system_supports_fpsimd())
+	if (!system_supports_fpsimd() || is_pvm_mode())
 		return false;
 
 	sve_guest = vcpu_has_sve(vcpu);
diff --git a/arch/arm64/kvm/hyp/vhe/switch.c b/arch/arm64/kvm/hyp/vhe/switch.c
index 6ce1f2261546..8f1eedaa7989 100644
--- a/arch/arm64/kvm/hyp/vhe/switch.c
+++ b/arch/arm64/kvm/hyp/vhe/switch.c
@@ -652,7 +652,8 @@ static int __kvm_vcpu_run_vhe(struct kvm_vcpu *vcpu)
 	host_ctxt = host_data_ptr(host_ctxt);
 	guest_ctxt = &vcpu->arch.ctxt;
 
-	fpsimd_lazy_switch_to_guest(vcpu);
+	if (!is_pvm_mode())
+		fpsimd_lazy_switch_to_guest(vcpu);
 
 	sysreg_save_host_state_vhe(host_ctxt);
 
@@ -695,7 +696,8 @@ static int __kvm_vcpu_run_vhe(struct kvm_vcpu *vcpu)
 	 */
 	isb();
 
-	fpsimd_lazy_switch_to_host(vcpu);
+	if (!is_pvm_mode())
+		fpsimd_lazy_switch_to_host(vcpu);
 
 	if (guest_owns_fp_regs())
 		__fpsimd_save_fpexc32(vcpu);
