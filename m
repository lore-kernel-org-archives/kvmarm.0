Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.218
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996638;
	b=iTSSdFcdTfM0Oo3dlNLFVDRLtuSYrMGKzcMFg/AMBCvYgdw5y1funhzjuS2uKJZT4oIm
	 e6BKB8YU4HQFL8FnTmVL+jzPSpYOcx1qJkFAwF+j3BzIty+UfsSocF8nK3Y25srFw+BBJ
	 8NJnsROqGzIyQCs4GvTXrZ7zTBgkuYBCBoGSZK8wvWY4kT+DYjJHYrOguhnf2ex1zuTad
	 16W//5rqKJr+sYhWD8HWEH+5q0tW3W5Fu5bKZMlGirY2LtWW34Uus8UdqPRjoZfSeSyWa
	 x3ZTwg44V0aDGDOF2dDDQrI0drVUQpp+o7SjG5+XstEHkJZJM0ig6A0BAFmICjiKIQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996638;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=IV/BK/yanAf2sxFQK+xF73tdavruNptNOWdixSnuy48=;
	b=hTxNXLvczuES7YRBqc/lknnaTmJTMBEHx07FNZhEEWoTReEJmBoDBc/BylPftvtu9yOw
	 cyYCm7w/e/BNSdHtsd7udYEwRNtBTqoEXUo1zlKjqBwDzmRHUnZjBhsXOWYuOsZuUxNpX
	 Hq7Nxm0HqWjELlwxij0cXgPTFxkJTxXLznnWtX5DtxLyn8YTPmT3zdjEaS3vKApf055Rs
	 KwmL7I6D8mPmYTwwfx3MhvE4alETVhr4S2Lb1+R6c7SeECoUjK/5Z9/b4zxdegY2gOVNd
	 +dCSLZAGSYeU8unZIATDLKPJhT4FX3lO+kTSelp4soo29ryljSTJx+9ZzZydBeDXeeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=ulIPrDd1;
	arc=none smtp.remote-ip=113.46.200.218
Received: from canpmsgout03.his.huawei.com (canpmsgout03.his.huawei.com [113.46.200.218])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19986606A337
	for <kvmarm@lists.linux.dev>; Wed, 23 Dec 2026 03:30:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19986606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=ulIPrDd1
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=IV/BK/yanAf2sxFQK+xF73tdavruNptNOWdixSnuy48=;
	b=ulIPrDd1XwenHTmzGurQWluctuGmEYeU31xzfR8UWwJm32Xm+fIj16OPoRYjbvTLz7v/7XJ9w
	pRqoM2w2IsDumaIl4FXetf3IL+vZEAeK/acTs7zKdJpMTuGwCXrSGZ9dVEac2nDvAGHPnxvwNFP
	XSQ3QINfAh1vMpjB0yykb5g=
Received: from mail.maildlp.com (unknown [172.19.163.104])
	by canpmsgout03.his.huawei.com (SkyGuard) with ESMTPS id 4jvHXC39fmzpStn;
	Wed, 23 Dec 2026 11:28:43 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id 3D5844057F;
	Wed, 23 Dec 2026 11:30:35 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:30:33 +0800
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
Subject: [RFC PATCH 14/86] KVM: arm64: pvm: Save and clear the host generic authentication key
Date: Wed, 23 Dec 2026 11:28:22 +0800
Message-ID: <20261223032939.2588-15-jiangkunkun@huawei.com>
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

Clearing the address authentication enables in SCTLR_EL1 does not
disable PACGA. The instruction uses APGAKey_EL1 directly (DDI0487M.c
C6.2.305 and J1.2.3.175). A guest could therefore use the host's generic
authentication key even though PVM exposes no PAuth state.

Check the local CPU's ID registers when initializing its KVM context,
even if the host kernel has pointer authentication disabled. Cache
the result per CPU. Reading both registers on every entry and exit
can cause four additional traps to the outer hypervisor per switch.

Save both halves of APGAKey_EL1 and clear them before guest entry.
Restore the host key on normal and panic exits.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/include/asm/kvm_host.h |  1 +
 arch/arm64/kvm/arm.c              | 19 +++++++++++++++++++
 arch/arm64/kvm/hyp/vhe/switch.c   | 12 ++++++++++++
 3 files changed, 32 insertions(+)

diff --git a/arch/arm64/include/asm/kvm_host.h b/arch/arm64/include/asm/kvm_host.h
index b20bcc18ddb9..e0cef2f375ae 100644
--- a/arch/arm64/include/asm/kvm_host.h
+++ b/arch/arm64/include/asm/kvm_host.h
@@ -840,6 +840,7 @@ struct kvm_host_data {
 #define KVM_HOST_DATA_FLAG_VCPU_IN_HYP_CONTEXT		4
 #define KVM_HOST_DATA_FLAG_L1_VNCR_MAPPED		5
 #define KVM_HOST_DATA_FLAG_HAS_BRBE			6
+#define KVM_HOST_DATA_FLAG_PVM_GENERIC_AUTH		7
 	unsigned long flags;
 
 	struct kvm_cpu_context host_ctxt;
diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
index fb215004416f..26195955048d 100644
--- a/arch/arm64/kvm/arm.c
+++ b/arch/arm64/kvm/arm.c
@@ -2522,11 +2522,30 @@ static void cpu_set_hyp_vector(void)
 		kvm_call_hyp_nvhe(__pkvm_cpu_set_vector, data->slot);
 }
 
+/* PACGA remains executable even when the address-key enables are clear. */
+static bool pvm_has_generic_auth(void)
+{
+	u64 isar1 = read_cpuid(ID_AA64ISAR1_EL1);
+	u64 isar2 = read_cpuid(ID_AA64ISAR2_EL1);
+
+	/* Check hardware even when the host kernel has PAuth disabled. */
+	return SYS_FIELD_GET(ID_AA64ISAR1_EL1, GPA, isar1) ||
+	       SYS_FIELD_GET(ID_AA64ISAR1_EL1, GPI, isar1) ||
+	       SYS_FIELD_GET(ID_AA64ISAR2_EL1, GPA3, isar2);
+}
+
 static void cpu_hyp_init_context(void)
 {
 	kvm_init_host_cpu_context(host_data_ptr(host_ctxt));
 	kvm_init_host_debug_data();
 
+	if (is_pvm_mode()) {
+		if (pvm_has_generic_auth())
+			host_data_set_flag(PVM_GENERIC_AUTH);
+		else
+			host_data_clear_flag(PVM_GENERIC_AUTH);
+	}
+
 	if (!is_kernel_in_hyp_mode() && !is_pvm_mode())
 		cpu_init_hyp_mode();
 }
diff --git a/arch/arm64/kvm/hyp/vhe/switch.c b/arch/arm64/kvm/hyp/vhe/switch.c
index 23c128366abd..c60c52eac314 100644
--- a/arch/arm64/kvm/hyp/vhe/switch.c
+++ b/arch/arm64/kvm/hyp/vhe/switch.c
@@ -23,6 +23,7 @@
 #include <asm/kvm_emulate.h>
 #include <asm/kvm_hyp.h>
 #include <asm/kvm_mmu.h>
+#include <asm/kvm_ptrauth.h>
 #include <asm/fpsimd.h>
 #include <asm/debug-monitors.h>
 #include <asm/processor.h>
@@ -738,6 +739,13 @@ static void __sysreg_save_host_state_pvm(struct kvm_cpu_context *ctxt)
 
 	ctxt_sys_reg(ctxt, SCTLR_EL1) = read_sysreg_el2(SYS_SCTLR);
 	ctxt_sys_reg(ctxt, CPACR_EL1) = read_sysreg_el2(SYS_CPACR);
+
+	if (host_data_test_flag(PVM_GENERIC_AUTH)) {
+		__ptrauth_save_key(ctxt, APGA);
+		/* PVM exposes no PAuth state; never run PACGA with a host key. */
+		write_sysreg_s(0, SYS_APGAKEYLO_EL1);
+		write_sysreg_s(0, SYS_APGAKEYHI_EL1);
+	}
 }
 
 static void __sysreg_restore_host_state_pvm(struct kvm_cpu_context *ctxt)
@@ -746,6 +754,10 @@ static void __sysreg_restore_host_state_pvm(struct kvm_cpu_context *ctxt)
 		return;
 
 	write_sysreg_el2(ctxt_sys_reg(ctxt, CPACR_EL1), SYS_CPACR);
+	if (host_data_test_flag(PVM_GENERIC_AUTH)) {
+		write_sysreg_s(ctxt_sys_reg(ctxt, APGAKEYLO_EL1), SYS_APGAKEYLO_EL1);
+		write_sysreg_s(ctxt_sys_reg(ctxt, APGAKEYHI_EL1), SYS_APGAKEYHI_EL1);
+	}
 }
 
 static void __pvm_load_cpacr(struct kvm_vcpu *vcpu, u64 cpacr)
