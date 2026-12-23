Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996636;
	b=T9mjn6ozrPcW73xUQuhF2QSrfAAckue6ux3UX7MZHGCHtJlyofsy4lduoG68kEjvEz1w
	 mVexHmUzRHdSvjwSsAZjO6H5ylKmG9YdNfWmkUt+u4uPlC99N9aVZterYD0AelAo3yU9J
	 +sOhZ/VyR7kGsVIobF6qwtEX/4tcvqVvbBmXtkdLa4xBl6opAG+yHmKWlSDFUJ2eYnGws
	 RQwzpC0koPUu5daeuiUireA3A8eLATlSU7wrC0l4EFQuST92kPG085ZAof/LsfkOmeV7D
	 whC0bHpmayDzlsxCkY4KQbXMD9/8qH0dSjVbabHatEJthE2Jw8TDLsSRAji+Pch0/FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996636;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=/qxuc+OQpW5kG4wyLYuUyAmwr5oKaVbxFLLpnYZIPpQ=;
	b=32I8q7Ihy9ZRNa2lRzyB6sR3aVKZMHW6krRPr0cBpMG5wtKAbxTWQSWkXsWh+U4qNgqk
	 D0l3ATN2DnkQofrgguz4sCnRsOMhuAIfCKyxchHCby/an1nXctxxS8TmBhTqXmFtTcBwZ
	 dHugdUNd/lAOhFuptddPadxtrTmvLWwP75Su+LdlC6351Go0vtGUQMPfwSu2ijVV0sL7f
	 IY3FSOe2+AyJet9VY94LhWLKsmukNKEzOXpUi9xRzv5zuzHTMAHWQFWbX3TKKAws1s6rL
	 fzOl6Wu6LGQi6nsGJp5G2HZt3K6Jsi5Q/cppso/uoMkuFIuLGvqfMACVqM3vuidTWSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=Yn5pianP;
	arc=none smtp.remote-ip=113.46.200.221
Received: from canpmsgout06.his.huawei.com (canpmsgout06.his.huawei.com [113.46.200.221])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88694606A31A
	for <kvmarm@lists.linux.dev>; Wed, 23 Dec 2026 03:30:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88694606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=Yn5pianP
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=/qxuc+OQpW5kG4wyLYuUyAmwr5oKaVbxFLLpnYZIPpQ=;
	b=Yn5pianPIF0pJCMHlwsz+kF2hnBA9UPUV4/IsG8+aNvdBU/Y7IYnld9RswSxkVUyyQ5eUbYJJ
	92sU19Ci6p/qgfePMCCtrXgcQBWYuzkbZhNJAe5uAi5T604ono19xpAm5WSnOgvq4VHwX6dcDF9
	i6V+JkhATn0M3ZMDj27tdyY=
Received: from mail.maildlp.com (unknown [172.19.162.197])
	by canpmsgout06.his.huawei.com (SkyGuard) with ESMTPS id 4jvHXK3GdDzRhRy;
	Wed, 23 Dec 2026 11:28:49 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id 858254057D;
	Wed, 23 Dec 2026 11:30:26 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:30:24 +0800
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
Subject: [RFC PATCH 10/86] KVM: arm64: pvm: Add vCPU load and put operations for EL1 hosts
Date: Wed, 23 Dec 2026 11:28:18 +0800
Message-ID: <20261223032939.2588-11-jiangkunkun@huawei.com>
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

VHE can load the guest's EL1 registers as soon as the vCPU is
scheduled in. A PVM host still needs those registers for its own use.

Switch just TPIDR_EL0 and TPIDRRO_EL0, which the guest can read
directly. Leave SYSREGS_ON_CPU clear so that KVM accesses the guest's
EL1 registers in the vCPU context.

Track the running vCPU in the PVM load and put callbacks and reuse the
existing timer and FP state handling.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/include/asm/kvm_host.h |  4 ++++
 arch/arm64/kvm/arm.c              | 21 +++++++++++++++++++++
 arch/arm64/kvm/hyp/vhe/switch.c   | 25 +++++++++++++++++++++++++
 3 files changed, 50 insertions(+)

diff --git a/arch/arm64/include/asm/kvm_host.h b/arch/arm64/include/asm/kvm_host.h
index 97332ffcb130..b20bcc18ddb9 100644
--- a/arch/arm64/include/asm/kvm_host.h
+++ b/arch/arm64/include/asm/kvm_host.h
@@ -403,6 +403,7 @@ enum fgt_group_id {
 enum kvm_arm_vm_flavor {
 	VM_NVHE,
 	VM_VHE,
+	VM_PVM,
 	/* VMs running on a hyp that doesn't trust */
 	MARKER(__VM_DISTRUSTING_HYP),
 	VM_PKVM,		/* Normal guests on pKVM */
@@ -1561,6 +1562,9 @@ static inline void kvm_tracing_set_el1_configuration(u64 trfcr_while_in_guest) {
 void kvm_vcpu_load_vhe(struct kvm_vcpu *vcpu);
 void kvm_vcpu_put_vhe(struct kvm_vcpu *vcpu);
 
+void kvm_vcpu_load_pvm(struct kvm_vcpu *vcpu);
+void kvm_vcpu_put_pvm(struct kvm_vcpu *vcpu);
+
 int __init kvm_set_ipa_limit(void);
 u32 kvm_get_pa_bits(struct kvm *kvm);
 
diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
index 39714c16e9f9..fb215004416f 100644
--- a/arch/arm64/kvm/arm.c
+++ b/arch/arm64/kvm/arm.c
@@ -774,6 +774,14 @@ static void vhe_vcpu_load(struct kvm_vcpu *vcpu)
 	vcpu_set_pauth_traps(vcpu);
 }
 
+static void pvm_vcpu_load(struct kvm_vcpu *vcpu)
+{
+	kvm_timer_vcpu_load(vcpu);
+	kvm_vcpu_load_pvm(vcpu);
+	kvm_arch_vcpu_load_fp(vcpu);
+	vcpu_load_pvtime(vcpu);
+}
+
 static void nvhe_vcpu_load(struct kvm_vcpu *vcpu)
 {
 	vcpu_prepare_mmu(vcpu);
@@ -834,6 +842,13 @@ static void vhe_vcpu_put(struct kvm_vcpu *vcpu)
 	vcpu_put_mmu(vcpu);
 }
 
+static void pvm_vcpu_put(struct kvm_vcpu *vcpu)
+{
+	kvm_arch_vcpu_put_fp(vcpu);
+	kvm_vcpu_put_pvm(vcpu);
+	kvm_timer_vcpu_put(vcpu);
+}
+
 static void nvhe_vcpu_put(struct kvm_vcpu *vcpu)
 {
 	kvm_vcpu_put_debug(vcpu);
@@ -2294,6 +2309,11 @@ static const struct kvm_vcpu_ops vhe_vcpu_ops = {
 	.vcpu_put = vhe_vcpu_put,
 };
 
+static const struct kvm_vcpu_ops pvm_vcpu_ops = {
+	.vcpu_load = pvm_vcpu_load,
+	.vcpu_put = pvm_vcpu_put,
+};
+
 static const struct kvm_vcpu_ops nvhe_vcpu_ops = {
 	.vcpu_load = nvhe_vcpu_load,
 	.vcpu_put = nvhe_vcpu_put,
@@ -2310,6 +2330,7 @@ static const struct kvm_vcpu_ops pkvm_vcpu_ops = {
 static const struct kvm_vcpu_ops *arm64_vcpu_ops[] = {
 	KVM_VCPU_OPS(VM_NVHE, nvhe_vcpu_ops),
 	KVM_VCPU_OPS(VM_VHE, vhe_vcpu_ops),
+	KVM_VCPU_OPS(VM_PVM, pvm_vcpu_ops),
 	KVM_VCPU_OPS(VM_PKVM, pkvm_vcpu_ops),
 	KVM_VCPU_OPS(VM_PROTECTED_PKVM, pkvm_vcpu_ops),
 };
diff --git a/arch/arm64/kvm/hyp/vhe/switch.c b/arch/arm64/kvm/hyp/vhe/switch.c
index 8d6c4e509cc5..6ce1f2261546 100644
--- a/arch/arm64/kvm/hyp/vhe/switch.c
+++ b/arch/arm64/kvm/hyp/vhe/switch.c
@@ -5,6 +5,7 @@
  */
 
 #include <hyp/switch.h>
+#include <hyp/sysreg-sr.h>
 
 #include <linux/arm-smccc.h>
 #include <linux/kvm_host.h>
@@ -249,6 +250,30 @@ void kvm_vcpu_put_vhe(struct kvm_vcpu *vcpu)
 	host_data_ptr(host_ctxt)->__hyp_running_vcpu = NULL;
 }
 
+/*
+ * The host runs at EL1, so only switch the EL0 thread IDs here.
+ * Leave SYSREGS_ON_CPU clear to keep guest EL1 accesses in memory.
+ */
+void kvm_vcpu_load_pvm(struct kvm_vcpu *vcpu)
+{
+	struct kvm_cpu_context *host_ctxt = host_data_ptr(host_ctxt);
+
+	host_ctxt->__hyp_running_vcpu = vcpu;
+
+	__sysreg_save_user_state(host_ctxt);
+	__sysreg_restore_user_state(&vcpu->arch.ctxt);
+}
+
+void kvm_vcpu_put_pvm(struct kvm_vcpu *vcpu)
+{
+	struct kvm_cpu_context *host_ctxt = host_data_ptr(host_ctxt);
+
+	__sysreg_save_user_state(&vcpu->arch.ctxt);
+	__sysreg_restore_user_state(host_ctxt);
+
+	host_ctxt->__hyp_running_vcpu = NULL;
+}
+
 static u64 compute_emulated_cntx_ctl_el0(struct kvm_vcpu *vcpu,
 					 enum vcpu_sysreg reg)
 {
