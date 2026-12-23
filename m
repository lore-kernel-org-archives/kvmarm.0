Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996650;
	b=i6jr/ePAIduR7C8KYbK2zdqeGrmdcqWNVCQDNKCycSw5zvuKGMucKBUG9On+jOqVxwop
	 K4nY8d2ZAW+Rs46sOsJUbu9ilQVLy9VnflfijKwRmAaC9cs+TncR3qhckuGB1YG+vVyC+
	 er7GAk9BdJ0k8N0EDE5gE1g+qutivp3mQVfwVDXNxDMsSjj+W59U4nKjC7xks3wmBxFji
	 RcR6F7fDrJVTtFSoMGveVuWI5cpjn26MJdA1PA1Sp21+ROzsYNNsrRlYNOQMSmNAZxTF5
	 R9LPJUvTaxIv0L6YeKixmgV6aT2xxkaKoivaTwNRqPgTYJzU3v1U4ssGgDwfyR+JovQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996650;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=nJFAr58P7TxpwRr5JwR9aK33o7xThyM1sayHM7i0gtg=;
	b=aumVTskGTLUv47yBxj9yMFxEWKZx56Bq6qWE4VanvC7XtibaGQbgczAGaum+izzNZWAu
	 FRr5Y0dA1xe3cBxsuPx7ocejIiYMW80K7uJHMHyQcfVgbtC1MvZbc3SkCUnTgIOIjcBut
	 oygrmyqDJGkzQaWPBHYLg6dhVWM/L8l4aiKu7KKbUk0mmL8HfHTkTyzHEIP7WEBJcVi3M
	 m7I2ngMfFhuwnE3GW8MEx8Qeg//vp5Rih4EIe20X8nDjseZryPhssOI9EGi0MulBKbwq3
	 zB9kv25qTUOFnCqrVgq7toz535hCcXP8nmkv/eeN3yDthGIGzR36nSLs2f2BSqT5jVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=IuaOiGF5;
	arc=none smtp.remote-ip=113.46.200.227
Received: from canpmsgout12.his.huawei.com (canpmsgout12.his.huawei.com [113.46.200.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18194606A33D
	for <kvmarm@lists.linux.dev>; Wed, 23 Dec 2026 03:30:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18194606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=IuaOiGF5
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=nJFAr58P7TxpwRr5JwR9aK33o7xThyM1sayHM7i0gtg=;
	b=IuaOiGF5EZkcr+Tp7fr7MsN+QYQq3bHvNhW1vSMIkoOYphkuJNULQ2x3La4FdWMvhpbHNQGWJ
	GT73L7q1A/jy+n4we0q8qLGS8rLrMviyp3/ho/cuHv6FGtevZ4iWoXqaY7SKljYh1Kn538eTYmK
	N2bidGVoqiQwW4nDEngs1Ac=
Received: from mail.maildlp.com (unknown [172.19.163.214])
	by canpmsgout12.his.huawei.com (SkyGuard) with ESMTPS id 4jvHXd6WZbznTV6;
	Wed, 23 Dec 2026 11:29:05 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id B60F64057C;
	Wed, 23 Dec 2026 11:30:41 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:30:39 +0800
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
Subject: [RFC PATCH 17/86] KVM: arm64: pvm: Reflect SVC, BRK and PC/SP alignment faults to EL1
Date: Wed, 23 Dec 2026 11:28:25 +0800
Message-ID: <20261223032939.2588-18-jiangkunkun@huawei.com>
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

SVC, BRK and PC/SP alignment faults reach the host's EL1 vectors from
both guest modes. Queue a synchronous exception for guest EL1 with the
original syndrome and return address.

BRK leaves the PC on the breakpoint (DDI0487M.c D2.7.3.2), whereas SVC
advances it past the instruction (Arm ARM, R_DKWPP). If a pending
physical SError defers the SVC, rewind the PC so the guest retries it.

A PC alignment fault reports the full misaligned PC in both ELR and
FAR (Arm ARM, R_MVTQT). Save FAR in hyp before a host fault can
overwrite it and copy it to the guest's FAR_EL1.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/kvm/handle_exit.c            | 29 +++++++++++++++++++++++++
 arch/arm64/kvm/hyp/include/hyp/switch.h | 27 +++++++++++++++++------
 arch/arm64/kvm/hyp/vhe/switch.c         |  1 +
 3 files changed, 50 insertions(+), 7 deletions(-)

diff --git a/arch/arm64/kvm/handle_exit.c b/arch/arm64/kvm/handle_exit.c
index 58f23cbe9a1d..e842fd02ff15 100644
--- a/arch/arm64/kvm/handle_exit.c
+++ b/arch/arm64/kvm/handle_exit.c
@@ -203,6 +203,11 @@ static int kvm_handle_guest_debug(struct kvm_vcpu *vcpu)
 	struct kvm_run *run = vcpu->run;
 	u64 esr = kvm_vcpu_get_esr(vcpu);
 
+	if (is_pvm_mode() && ESR_ELx_EC(esr) == ESR_ELx_EC_BRK64) {
+		kvm_inject_sync(vcpu, esr);
+		return 1;
+	}
+
 	if (!vcpu->guest_debug && forward_debug_exception(vcpu))
 		return 1;
 
@@ -305,6 +310,11 @@ static int kvm_handle_eret(struct kvm_vcpu *vcpu)
 
 static int handle_svc(struct kvm_vcpu *vcpu)
 {
+	if (is_pvm_mode()) {
+		kvm_inject_sync(vcpu, kvm_vcpu_get_esr(vcpu));
+		return 1;
+	}
+
 	/*
 	 * So far, SVC traps only for NV via HFGITR_EL2. A SVC from a
 	 * 32bit guest would be caught by vpcu_mode_is_bad_32bit(), so
@@ -383,6 +393,23 @@ static int handle_other(struct kvm_vcpu *vcpu)
 	return 1;
 }
 
+/*
+ * A PVM guest runs at physical EL0, so its alignment faults trap to the host
+ * instead of reaching the guest kernel's vector.  Reflect them, along with the
+ * faulting PC that the hypervisor recorded for a PC alignment fault.
+ */
+static int handle_align_fault(struct kvm_vcpu *vcpu)
+{
+	if (!is_pvm_mode())
+		return kvm_handle_unknown_ec(vcpu);
+
+	if (kvm_vcpu_trap_get_class(vcpu) == ESR_ELx_EC_PC_ALIGN)
+		__vcpu_assign_sys_reg(vcpu, FAR_EL1, kvm_vcpu_get_hfar(vcpu));
+
+	kvm_inject_sync(vcpu, kvm_vcpu_get_esr(vcpu));
+	return 1;
+}
+
 static exit_handle_fn arm_exit_handlers[] = {
 	[0 ... ESR_ELx_EC_MAX]	= kvm_handle_unknown_ec,
 	[ESR_ELx_EC_WFx]	= kvm_handle_wfx,
@@ -402,7 +429,9 @@ static exit_handle_fn arm_exit_handlers[] = {
 	[ESR_ELx_EC_SVE]	= handle_sve,
 	[ESR_ELx_EC_ERET]	= kvm_handle_eret,
 	[ESR_ELx_EC_IABT_LOW]	= kvm_handle_guest_abort,
+	[ESR_ELx_EC_PC_ALIGN]	= handle_align_fault,
 	[ESR_ELx_EC_DABT_LOW]	= kvm_handle_guest_abort,
+	[ESR_ELx_EC_SP_ALIGN]	= handle_align_fault,
 	[ESR_ELx_EC_DABT_CUR]	= kvm_handle_vncr_abort,
 	[ESR_ELx_EC_SOFTSTP_LOW]= kvm_handle_guest_debug,
 	[ESR_ELx_EC_WATCHPT_LOW]= kvm_handle_guest_debug,
diff --git a/arch/arm64/kvm/hyp/include/hyp/switch.h b/arch/arm64/kvm/hyp/include/hyp/switch.h
index 1177cba49909..2db3c27e294b 100644
--- a/arch/arm64/kvm/hyp/include/hyp/switch.h
+++ b/arch/arm64/kvm/hyp/include/hyp/switch.h
@@ -851,6 +851,20 @@ static inline bool kvm_hyp_handle_memory_fault(struct kvm_vcpu *vcpu,
 #define kvm_hyp_handle_iabt_low		kvm_hyp_handle_memory_fault
 #define kvm_hyp_handle_watchpt_low	kvm_hyp_handle_memory_fault
 
+/*
+ * A PC alignment fault of a PVM guest reports the faulting PC in FAR, which
+ * the host may overwrite with faults of its own before handle_exit() reflects
+ * the exception, so record it here.
+ */
+static inline bool kvm_hyp_handle_pc_align(struct kvm_vcpu *vcpu,
+					   u64 *exit_code)
+{
+	if (is_pvm_mode())
+		vcpu->arch.fault.far_el2 = read_sysreg_el2(SYS_FAR);
+
+	return false;
+}
+
 static inline bool kvm_hyp_handle_dabt_low(struct kvm_vcpu *vcpu, u64 *exit_code)
 {
 	if (kvm_hyp_handle_memory_fault(vcpu, exit_code))
@@ -931,14 +945,13 @@ static inline bool __fixup_guest_exit(struct kvm_vcpu *vcpu, u64 *exit_code,
 		u8 esr_ec = kvm_vcpu_trap_get_class(vcpu);
 
 		/*
-		 * HVC already have an adjusted PC, which we need to
-		 * correct in order to return to after having injected
-		 * the SError.
-		 *
-		 * SMC, on the other hand, is *trapped*, meaning its
-		 * preferred return address is the SMC itself.
+		 * HVC and a guest SVC taken at EL1 in PVM leave the PC
+		 * past the instruction. Rewind it for replay after SError.
+		 * A trapped SMC already points at the instruction itself.
 		 */
-		if (esr_ec == ESR_ELx_EC_HVC32 || esr_ec == ESR_ELx_EC_HVC64)
+		if (esr_ec == ESR_ELx_EC_HVC32 || esr_ec == ESR_ELx_EC_HVC64 ||
+		    (is_pvm_mode() && esr_ec == ESR_ELx_EC_SVC64 &&
+		     ARM_EXCEPTION_IS_TRAP(*exit_code)))
 			write_sysreg_el2(read_sysreg_el2(SYS_ELR) - 4, SYS_ELR);
 	}
 
diff --git a/arch/arm64/kvm/hyp/vhe/switch.c b/arch/arm64/kvm/hyp/vhe/switch.c
index c60c52eac314..d5dd0fc05a7f 100644
--- a/arch/arm64/kvm/hyp/vhe/switch.c
+++ b/arch/arm64/kvm/hyp/vhe/switch.c
@@ -638,6 +638,7 @@ static bool kvm_hyp_handle_impdef(struct kvm_vcpu *vcpu, u64 *exit_code)
 
 static const exit_handler_fn hyp_exit_handlers[] = {
 	[0 ... ESR_ELx_EC_MAX]		= NULL,
+	[ESR_ELx_EC_PC_ALIGN]		= kvm_hyp_handle_pc_align,
 	[ESR_ELx_EC_CP15_32]		= kvm_hyp_handle_cp15_32,
 	[ESR_ELx_EC_SYS64]		= kvm_hyp_handle_sysreg_vhe,
 	[ESR_ELx_EC_SVE]		= kvm_hyp_handle_fpsimd,
