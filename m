Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996639;
	b=gFu1Y6lctrA7hG/r1fIcIHWjHryuTne1MTJ+9enVXyBpqGl3IBIOGyxNtdQ0WMx+uSNa
	 txYh+y+rMgLZzLogX9WXcsu1bSIwJT4rkm02zXAYk1YaIjfCBkaIoFa3fTnc4cZHyYrrK
	 bSWmALUsQQwz96XFFOnjIQwzlZpIpobBhLSbfKjLOo2G1Z6vDIzqhl+x+lchPP5jD08oG
	 qzbNJ5Pm7ISVhifTagvD9RyF3sFPJcrzbMol//PL1MJ+ixFcwg8h0oBY4GAVe0P82i50I
	 c/SGBmE4QQEoUjn+MW8UrgLpWtHZe+9rTiAeaVYu+Yf6QM0vTbdg/5Iyz7LGXzVmJ/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996639;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=d8awzEiAHuQk2XlpPltb1v0E2otisgNQuWZsqKa+4g8=;
	b=1qflBFArnoViOHD4GSJIr/zqIQQpCSwXkxfgSWs4QL+hULfE0NcLDVMR6j2rjLRRGZNr
	 w8T5USVwxdofnM/2a8D0LZIEOfC6ox9h9DILJgvxoAAIpOa6E/1LQhL1doWBCu3kS+O0A
	 CHgmb04cI/tTl/EA/OzqexRgzyUJllGBMddxsfgkrhhQK/TS/WIvMhTVoW2HPrPFUpHSz
	 d2PFWjVXmuRmqo8qC1lvR5VtWJXd03SBmd32rrTzX/AadAtuFeDkwfH8sfGabP6eq88W7
	 CCCMgekMYzSQ6BA4xXbNzZEvB4nakJZFKkV3zZjBvPRVZZXG7iOUyKBDwS5dry49L/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=D9imeBd0;
	arc=none smtp.remote-ip=113.46.200.221
Received: from canpmsgout06.his.huawei.com (canpmsgout06.his.huawei.com [113.46.200.221])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AC37606A338
	for <kvmarm@lists.linux.dev>; Wed, 23 Dec 2026 03:30:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AC37606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=D9imeBd0
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=d8awzEiAHuQk2XlpPltb1v0E2otisgNQuWZsqKa+4g8=;
	b=D9imeBd00HvriKj3lkAyg4afmg5IeclhtEXyRMseS5cvazg4DaXod0sHk/+xuiRoUJq4ldQCF
	WAnAEMHeUQv/siczjroyLe/RXyx39ZIVYtogyEVfdToIeVuBaP2IVZFJpxiNpSEzOaptf2Y3FrU
	2D8CYIbAvGuS3xGWV7y41sw=
Received: from mail.maildlp.com (unknown [172.19.162.197])
	by canpmsgout06.his.huawei.com (SkyGuard) with ESMTPS id 4jvHXP5jDZzRhXX;
	Wed, 23 Dec 2026 11:28:53 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id DB1994057D;
	Wed, 23 Dec 2026 11:30:30 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:30:28 +0800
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
Subject: [RFC PATCH 12/86] KVM: arm64: pvm: Context-switch CPACR_EL1
Date: Wed, 23 Dec 2026 11:28:20 +0800
Message-ID: <20261223032939.2588-13-jiangkunkun@huawei.com>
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

With FPEN set to 0b01, FP/SIMD accesses trap at guest EL0 but are
allowed at guest EL1 (DDI0487M.c D24.2.35). Copying FPEN into
CPACR_EL1 would trap the guest kernel's accesses too, as it runs at
physical EL0.

Derive the physical EL0 permission from the guest's FPEN and mode. Do
this after __kvm_adjust_pc(), as a pending exception may have taken
the guest from EL0 to EL1.

Build CPACR_EL1 from the saved host value to preserve the EL1 controls
and program FPEN in one write. Trap trace register accesses and
disable EL0 access to SVE and SME as PVM does not switch their state.
Restore the host value on normal and panic exits.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/include/asm/kvm_emulate.h |  9 +++++++
 arch/arm64/kvm/hyp/vhe/switch.c      | 37 ++++++++++++++++++++++++++++
 2 files changed, 46 insertions(+)

diff --git a/arch/arm64/include/asm/kvm_emulate.h b/arch/arm64/include/asm/kvm_emulate.h
index 55cde989e3c0..b7fa3172f89c 100644
--- a/arch/arm64/include/asm/kvm_emulate.h
+++ b/arch/arm64/include/asm/kvm_emulate.h
@@ -405,6 +405,15 @@ static inline bool vcpu_mode_priv(const struct kvm_vcpu *vcpu)
 	return mode != PSR_MODE_EL0t;
 }
 
+/* Resolve the guest's FP/SIMD permission for its current virtual EL. */
+static __always_inline bool pvm_vcpu_fp_enabled(const struct kvm_vcpu *vcpu)
+{
+	u64 fpen = ctxt_sys_reg(&vcpu->arch.ctxt, CPACR_EL1) & CPACR_EL1_FPEN;
+
+	return fpen == CPACR_EL1_FPEN ||
+	       (fpen == CPACR_EL1_FPEN_EL1EN && vcpu_mode_priv(vcpu));
+}
+
 static __always_inline u64 kvm_vcpu_get_esr(const struct kvm_vcpu *vcpu)
 {
 	return vcpu->arch.fault.esr_el2;
diff --git a/arch/arm64/kvm/hyp/vhe/switch.c b/arch/arm64/kvm/hyp/vhe/switch.c
index 8f1eedaa7989..efde374bd55d 100644
--- a/arch/arm64/kvm/hyp/vhe/switch.c
+++ b/arch/arm64/kvm/hyp/vhe/switch.c
@@ -34,6 +34,9 @@ DEFINE_PER_CPU(struct kvm_host_data, kvm_host_data);
 DEFINE_PER_CPU(struct kvm_cpu_context, kvm_hyp_ctxt);
 DEFINE_PER_CPU(unsigned long, kvm_hyp_vector);
 
+/* PVM does not switch SVE or SME state. */
+#define PVM_CPACR_FLAGS		(CPACR_EL1_ZEN_EL0EN | CPACR_EL1_SMEN_EL0EN)
+
 /*
  * HCR_EL2 bits that the NV guest can freely change (no RES0/RES1
  * semantics, irrespective of the configuration), but that cannot be
@@ -642,6 +645,33 @@ static bool fixup_guest_exit(struct kvm_vcpu *vcpu, u64 *exit_code)
 	return __fixup_guest_exit(vcpu, exit_code, hyp_exit_handlers);
 }
 
+static void __sysreg_save_host_state_pvm(struct kvm_cpu_context *ctxt)
+{
+	if (!is_pvm_mode())
+		return;
+
+	ctxt_sys_reg(ctxt, CPACR_EL1) = read_sysreg_el2(SYS_CPACR);
+}
+
+static void __sysreg_restore_host_state_pvm(struct kvm_cpu_context *ctxt)
+{
+	if (!is_pvm_mode())
+		return;
+
+	write_sysreg_el2(ctxt_sys_reg(ctxt, CPACR_EL1), SYS_CPACR);
+}
+
+static void __pvm_load_cpacr(struct kvm_vcpu *vcpu, u64 cpacr)
+{
+	/* Keep the host's EL1 controls and trap trace register accesses. */
+	cpacr &= ~(PVM_CPACR_FLAGS | CPACR_EL1_FPEN_EL0EN);
+	cpacr |= CPACR_EL1_TTA;
+	if (pvm_vcpu_fp_enabled(vcpu))
+		cpacr |= CPACR_EL1_FPEN_EL0EN;
+
+	write_sysreg(cpacr, cpacr_el1);
+}
+
 /* Switch to the guest from EL2 with VHE or from EL1 in PVM mode. */
 static int __kvm_vcpu_run_vhe(struct kvm_vcpu *vcpu)
 {
@@ -656,6 +686,7 @@ static int __kvm_vcpu_run_vhe(struct kvm_vcpu *vcpu)
 		fpsimd_lazy_switch_to_guest(vcpu);
 
 	sysreg_save_host_state_vhe(host_ctxt);
+	__sysreg_save_host_state_pvm(host_ctxt);
 
 	/*
 	 * Note that ARM erratum 1165522 requires us to configure both stage 1
@@ -670,6 +701,10 @@ static int __kvm_vcpu_run_vhe(struct kvm_vcpu *vcpu)
 	sysreg_restore_guest_state_vhe(guest_ctxt);
 	__debug_switch_to_guest(vcpu);
 
+	/* A pending exception may have changed the virtual mode. */
+	if (is_pvm_mode())
+		__pvm_load_cpacr(vcpu, ctxt_sys_reg(host_ctxt, CPACR_EL1));
+
 	do {
 		/* Jump in the fire! */
 		if (is_pvm_mode())
@@ -684,6 +719,7 @@ static int __kvm_vcpu_run_vhe(struct kvm_vcpu *vcpu)
 
 	__deactivate_traps(vcpu);
 
+	__sysreg_restore_host_state_pvm(host_ctxt);
 	sysreg_restore_host_state_vhe(host_ctxt);
 
 	__debug_switch_to_host(vcpu);
@@ -744,6 +780,7 @@ static void __noreturn __hyp_call_panic(u64 spsr, u64 elr, u64 par)
 
 	if (vcpu)
 		__deactivate_traps(vcpu);
+	__sysreg_restore_host_state_pvm(host_ctxt);
 	sysreg_restore_host_state_vhe(host_ctxt);
 
 	if (is_pvm_mode())
