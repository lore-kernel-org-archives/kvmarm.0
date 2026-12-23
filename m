Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996760;
	b=IxTOc1R56ITWL8hqrN2eyVyioGGh3WBLQMZPLoHI8uoIgaNVqZRVZ/g7CST8JMv2Qncu
	 hjxD+5YAMinFYk7B/OzAIYtQR/bvLvEjhdtLIzqVnd4r1J/VVhwzokxe2dXtvk6r2/Wt/
	 83Mtqnd80ZXSH+T3cjXLP3GAn797OKz1D1S6m5V4JhWVqIiSrnNOHTJzu80Q4Y5AB1cqt
	 3635ko+QLtXHlNi/F+YwreVBOj7h57lJX04DppglbrE1Nj3GtdNRHbWLaZARUU2lxxlMI
	 7jAJx4jVg1Z8ge+qo9yZFk9mrS5SOq+hZLcaNRyeJWaURSs101rLPMmycfRhqMknm2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996760;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=iBx6xFQCOrNwCmyRiBtgHE0VWbWDQU6M8qwyKZmE4b4=;
	b=0x3GFbZJZ5CPN4XzmS0EFe1HZx+lE39hi5IDIsDNDHTV8W4UGIqrG1R4Kr0UJm2lM0xJ
	 4QSjxZ7G1t7JgZBulPEEYu/9/HwSdMrM7sKCJXljNXBv+FvDSxbrCT+WWVuerJa+O516w
	 sRCs9N5814Z7ungvtKJ4joCcdNqJ241v0aWqo3Cqzj/NLK0SqU92IA9tdQTpuzxcyWNzr
	 nQFgeO8EOy0yrV0B0LISmUmSpi3eQNBsXpxVtFkvcClUBbsl/iPFSq2+LEBGkbJQSBg9T
	 MeIVMbvFSnqEo4wdpjy8gS0z2Ef0dtbgLLeM96Z7bMsgDU8zuFyx7cosyZE15D93K7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=aMRuwSxN;
	arc=none smtp.remote-ip=113.46.200.216
Received: from canpmsgout01.his.huawei.com (canpmsgout01.his.huawei.com [113.46.200.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAB3F606B9D6
	for <kvmarm@lists.linux.dev>; Wed, 23 Dec 2026 03:32:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAB3F606B9D6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=aMRuwSxN
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=iBx6xFQCOrNwCmyRiBtgHE0VWbWDQU6M8qwyKZmE4b4=;
	b=aMRuwSxNzyFEBKQKNyhi2np9+y1ZBnSMqFUEKBOu0LauwKXAnwExjZzvDdLzDszX5/sThnTmt
	nww/nVJvTI1PmyOrhOees1bQFNvtCejD7NDLrczqcMeIMBcpCJAfvQrwa0HLKNn+DgRt63alVNg
	6mQyTlVxpnH32hAHTI44AqI=
Received: from mail.maildlp.com (unknown [172.19.163.0])
	by canpmsgout01.his.huawei.com (SkyGuard) with ESMTPS id 4jvHZz2Ywvz1T4Gw;
	Wed, 23 Dec 2026 11:31:07 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id D7D3940561;
	Wed, 23 Dec 2026 11:32:36 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:32:34 +0800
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
Subject: [RFC PATCH 70/86] KVM: arm64: Share AArch64 exception entry calculations
Date: Wed, 23 Dec 2026 11:29:18 +0800
Message-ID: <20261223032939.2588-71-jiangkunkun@huawei.com>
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

From: Yuyi Hu <huyuyi1@huawei.com>

Delivering an SVC in the PVM run loop requires the same vector offset
and entry PSTATE as enter_exception64(). Factor out both calculations
so the two paths can share the exception entry rules. Leave the
exception register reads and writes in enter_exception64().

Signed-off-by: Yuyi Hu <huyuyi1@huawei.com>
Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/kvm/hyp/exception.c             | 71 +---------------------
 arch/arm64/kvm/hyp/include/hyp/adjust_pc.h | 71 ++++++++++++++++++++++
 2 files changed, 74 insertions(+), 68 deletions(-)

diff --git a/arch/arm64/kvm/hyp/exception.c b/arch/arm64/kvm/hyp/exception.c
index f8b69fc011fd..f22c5345df85 100644
--- a/arch/arm64/kvm/hyp/exception.c
+++ b/arch/arm64/kvm/hyp/exception.c
@@ -54,35 +54,15 @@ static void __vcpu_write_spsr_und(struct kvm_vcpu *vcpu, u64 val)
  * and PSTATE into ELR and SPSR respectively, and compute the new PC/PSTATE.
  * The EL passed to this function *must* be a non-secure, privileged mode with
  * bit 0 being set (PSTATE.SP == 1).
- *
- * When an exception is taken, most PSTATE fields are left unchanged in the
- * handler. However, some are explicitly overridden (e.g. M[4:0]). Luckily all
- * of the inherited bits have the same position in the AArch64/AArch32 SPSR_ELx
- * layouts, so we don't need to shuffle these for exceptions from AArch32 EL0.
- *
- * For the SPSR_ELx layout for AArch64, see ARM DDI 0487E.a page C5-429.
- * For the SPSR_ELx layout for AArch32, see ARM DDI 0487E.a page C5-426.
- *
- * Here we manipulate the fields in order of the AArch64 SPSR_ELx layout, from
- * MSB to LSB.
  */
 static void enter_exception64(struct kvm_vcpu *vcpu, unsigned long target_mode,
 			      enum exception_type type)
 {
-	unsigned long sctlr, vbar, old, new, mode;
-	struct kvm *kvm;
+	unsigned long sctlr, vbar, old, mode;
 	u64 exc_offset;
 
 	mode = *vcpu_cpsr(vcpu) & (PSR_MODE_MASK | PSR_MODE32_BIT);
-
-	if      (mode == target_mode)
-		exc_offset = CURRENT_EL_SP_ELx_VECTOR;
-	else if ((mode | PSR_MODE_THREAD_BIT) == target_mode)
-		exc_offset = CURRENT_EL_SP_EL0_VECTOR;
-	else if (!(mode & PSR_MODE32_BIT))
-		exc_offset = LOWER_EL_AArch64_VECTOR;
-	else
-		exc_offset = LOWER_EL_AArch32_VECTOR;
+	exc_offset = kvm_exception64_offset(mode, target_mode);
 
 	switch (target_mode) {
 	case PSR_MODE_EL1h:
@@ -103,52 +83,7 @@ static void enter_exception64(struct kvm_vcpu *vcpu, unsigned long target_mode,
 	*vcpu_pc(vcpu) = vbar + exc_offset + type;
 
 	old = *vcpu_cpsr(vcpu);
-	new = 0;
-
-	new |= (old & PSR_N_BIT);
-	new |= (old & PSR_Z_BIT);
-	new |= (old & PSR_C_BIT);
-	new |= (old & PSR_V_BIT);
-
-	kvm = vcpu_get_kvm(vcpu);
-	if (kvm && kvm_has_mte(kvm))
-		new |= PSR_TCO_BIT;
-	vcpu_put_kvm(vcpu, kvm);
-
-	new |= (old & PSR_DIT_BIT);
-
-	// PSTATE.UAO is set to zero upon any exception to AArch64
-	// See ARM DDI 0487E.a, page D5-2579.
-
-	// PSTATE.PAN is unchanged unless SCTLR_ELx.SPAN == 0b0
-	// SCTLR_ELx.SPAN is RES1 when ARMv8.1-PAN is not implemented
-	// See ARM DDI 0487E.a, page D5-2578.
-	new |= (old & PSR_PAN_BIT);
-	if (!(sctlr & SCTLR_EL1_SPAN))
-		new |= PSR_PAN_BIT;
-
-	// PSTATE.SS is set to zero upon any exception to AArch64
-	// See ARM DDI 0487E.a, page D2-2452.
-
-	// PSTATE.IL is set to zero upon any exception to AArch64
-	// See ARM DDI 0487E.a, page D1-2306.
-
-	// PSTATE.SSBS is set to SCTLR_ELx.DSSBS upon any exception to AArch64
-	// See ARM DDI 0487E.a, page D13-3258
-	if (sctlr & SCTLR_ELx_DSSBS)
-		new |= PSR_SSBS_BIT;
-
-	// PSTATE.BTYPE is set to zero upon any exception to AArch64
-	// See ARM DDI 0487E.a, pages D1-2293 to D1-2294.
-
-	new |= PSR_D_BIT;
-	new |= PSR_A_BIT;
-	new |= PSR_I_BIT;
-	new |= PSR_F_BIT;
-
-	new |= target_mode;
-
-	*vcpu_cpsr(vcpu) = new;
+	*vcpu_cpsr(vcpu) = kvm_exception64_pstate(vcpu, old, sctlr, target_mode);
 	__vcpu_write_spsr(vcpu, target_mode, old);
 }
 
diff --git a/arch/arm64/kvm/hyp/include/hyp/adjust_pc.h b/arch/arm64/kvm/hyp/include/hyp/adjust_pc.h
index 71669364911f..292dc7c53b1c 100644
--- a/arch/arm64/kvm/hyp/include/hyp/adjust_pc.h
+++ b/arch/arm64/kvm/hyp/include/hyp/adjust_pc.h
@@ -12,6 +12,7 @@
 
 #include <asm/kvm_emulate.h>
 #include <asm/kvm_host.h>
+#include <asm/kvm_mmu.h>
 
 #ifdef __KVM_NVHE_HYPERVISOR__
 #include <nvhe/pkvm.h>
@@ -69,6 +70,76 @@ static inline void __kvm_skip_instr(struct kvm_vcpu *vcpu)
 	write_sysreg_el2(*vcpu_pc(vcpu), SYS_ELR);
 }
 
+/*
+ * Vector offset for an exception taken from @mode to @target_mode, which
+ * must be a privileged mode with PSTATE.SP == 1.
+ */
+static inline u64 kvm_exception64_offset(unsigned long mode,
+					 unsigned long target_mode)
+{
+	if (mode == target_mode)
+		return CURRENT_EL_SP_ELx_VECTOR;
+	if ((mode | PSR_MODE_THREAD_BIT) == target_mode)
+		return CURRENT_EL_SP_EL0_VECTOR;
+	if (!(mode & PSR_MODE32_BIT))
+		return LOWER_EL_AArch64_VECTOR;
+	return LOWER_EL_AArch32_VECTOR;
+}
+
+static inline u64 kvm_exception64_pstate(struct kvm_vcpu *vcpu, u64 old,
+					 u64 sctlr, unsigned long target_mode)
+{
+	u64 new;
+	struct kvm *kvm;
+
+	new = 0;
+
+	new |= (old & PSR_N_BIT);
+	new |= (old & PSR_Z_BIT);
+	new |= (old & PSR_C_BIT);
+	new |= (old & PSR_V_BIT);
+
+	kvm = vcpu_get_kvm(vcpu);
+	if (kvm && kvm_has_mte(kvm))
+		new |= PSR_TCO_BIT;
+	vcpu_put_kvm(vcpu, kvm);
+
+	new |= (old & PSR_DIT_BIT);
+
+	// PSTATE.UAO is set to zero upon any exception to AArch64
+	// See ARM DDI 0487E.a, page D5-2579.
+
+	// PSTATE.PAN is unchanged unless SCTLR_ELx.SPAN == 0b0
+	// SCTLR_ELx.SPAN is RES1 when ARMv8.1-PAN is not implemented
+	// See ARM DDI 0487E.a, page D5-2578.
+	new |= (old & PSR_PAN_BIT);
+	if (!(sctlr & SCTLR_EL1_SPAN))
+		new |= PSR_PAN_BIT;
+
+	// PSTATE.SS is set to zero upon any exception to AArch64
+	// See ARM DDI 0487E.a, page D2-2452.
+
+	// PSTATE.IL is set to zero upon any exception to AArch64
+	// See ARM DDI 0487E.a, page D1-2306.
+
+	// PSTATE.SSBS is set to SCTLR_ELx.DSSBS upon any exception to AArch64
+	// See ARM DDI 0487E.a, page D13-3258
+	if (sctlr & SCTLR_ELx_DSSBS)
+		new |= PSR_SSBS_BIT;
+
+	// PSTATE.BTYPE is set to zero upon any exception to AArch64
+	// See ARM DDI 0487E.a, pages D1-2293 to D1-2294.
+
+	new |= PSR_D_BIT;
+	new |= PSR_A_BIT;
+	new |= PSR_I_BIT;
+	new |= PSR_F_BIT;
+
+	new |= target_mode;
+
+	return new;
+}
+
 /*
  * Skip an instruction while host sysregs are live.
  * Assumes host is always 64-bit.
