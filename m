Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996694;
	b=h8ca7n84ctaA4le0M8lgLC5vWIw7hXStUdP/wrFAbp3YF8TAURZCZO1Uh0Wq87SpY5D8
	 sFuFe2p+hPS5OStpGjbNclE0+C0j9+nnIjfpsJPshfugf9RZC9tDtOHy9y7PWd31CvkXT
	 jw4CV0bR7Lf+suOBFmkcQHJsQ/+mkh5+bx85mAUWBv6K0YyZsU/ZNcQbFlqDP3lZTh08a
	 kkHOKbAna+cnc96bjjNt6kUgbNuikVMCr3Jyv2c5pyZvO+IqZV0RpbjM4Mz1V9A6wxANv
	 O2oZrXexznwdJZJODzlbn4nHT5Q2FpQ3ygZ4Jig78Kq3ieT0manmGyx8h3+jFgTPs2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996694;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=e3rOzC1XV5zL7F3MP23baTaq9oE+J+rM16WZr+krgyQ=;
	b=qOcRFWyfkfgTCm/CkTeTKUnCTQbqyBDaz5ItZr4t1SkMN3eXK2O/RrHPcIP4aes59WOE
	 nan4mml/xgbbTAhd5PPd7Kh9bVlvN4iFZYviqNOclmh9uUxyTqNAW5X/zqSUQDp7AkzTU
	 MmRh9pXkc3Mck1GWZIAknXUy9j7k2pnLhpAiiL2/8jQ1099Aot1Iq77tHUtOKQba2TEul
	 xskd+6sl0Glaq6rfhzuLJaW90GXve6rBkDJvsODphxTsUif7anJJO11K7Kkval5/jH+zF
	 F5jI5OSjTFnRk6lvTBNgmdcFQ/NREXIDtQQlpPGhBCXl+biTheDSzSTidr762L/Pz4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=BFFhVegD;
	arc=none smtp.remote-ip=113.46.200.220
Received: from canpmsgout05.his.huawei.com (canpmsgout05.his.huawei.com [113.46.200.220])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7FBB606A33B
	for <kvmarm@lists.linux.dev>; Wed, 23 Dec 2026 03:31:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7FBB606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=BFFhVegD
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=e3rOzC1XV5zL7F3MP23baTaq9oE+J+rM16WZr+krgyQ=;
	b=BFFhVegD07SZEgeHQQvJD26D3JkM4df44iaaH1ZkoNTcW65F7AbnnO1CMgMu+KKyyTKPMgj1O
	blGFDE7EyXoGkLhlpGiJ1yl9zxtbfs5lNuhXWHUV4uxcfEUhwnFfO7jAvEppj62pio/ZmXYtd38
	FtIBJCMFA+Iknr0FZBo5qys=
Received: from mail.maildlp.com (unknown [172.19.162.140])
	by canpmsgout05.his.huawei.com (SkyGuard) with ESMTPS id 4jvHYf131kz12LDM;
	Wed, 23 Dec 2026 11:29:58 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id BAFA1202E6;
	Wed, 23 Dec 2026 11:31:31 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:31:29 +0800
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
Subject: [RFC PATCH 40/86] KVM: arm64: pvm: Emulate guest timer and counter accesses
Date: Wed, 23 Dec 2026 11:28:48 +0800
Message-ID: <20261223032939.2588-41-jiangkunkun@huawei.com>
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

Letting the guest read either hardware counter directly would bypass
the VM's software offset. Save the host CNTKCTL_EL1 and load only
the guest's event stream controls, EVNTEN, EVNTDIR and EVNTI. This
traps timer and counter accesses in both guest modes. Restore the
host value on exit.

If the guest's CNTKCTL_EL1 traps an access from guest EL0, reflect the
original system register syndrome to guest EL1. For CNTFRQ_EL0 reads,
do this only when both EL0PCTEN and EL0VCTEN are clear (DDI0487M.c
D24.10.1 and D24.10.15).

Emulate both sets of timer registers with the same software timer.
Inject UNDEF for counter writes even from guest EL1. PVM does not
expose FEAT_ECV, so leave CNTPCTSS_EL0 and CNTVCTSS_EL0 undefined
(DDI0487M.c D24.10.16 and D24.10.25) and clear EVNTIS on guest writes
and userspace restore.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/kvm/hyp/include/hyp/switch.h |   3 +
 arch/arm64/kvm/hyp/vhe/switch.c         |  13 +++
 arch/arm64/kvm/sys_regs.c               | 111 +++++++++++++++++++++---
 3 files changed, 114 insertions(+), 13 deletions(-)

diff --git a/arch/arm64/kvm/hyp/include/hyp/switch.h b/arch/arm64/kvm/hyp/include/hyp/switch.h
index 2790b87e6e39..af56ea5eeb28 100644
--- a/arch/arm64/kvm/hyp/include/hyp/switch.h
+++ b/arch/arm64/kvm/hyp/include/hyp/switch.h
@@ -737,6 +737,9 @@ static bool kvm_handle_cntxct(struct kvm_vcpu *vcpu)
 	u32 sysreg;
 	u64 val;
 
+	if (is_pvm_mode())
+		return false;
+
 	/*
 	 * We only get here for 64bit guests, 32bit guests will hit
 	 * the long and winding road all the way to the standard
diff --git a/arch/arm64/kvm/hyp/vhe/switch.c b/arch/arm64/kvm/hyp/vhe/switch.c
index 044ac4f21e61..ec8d08b35b14 100644
--- a/arch/arm64/kvm/hyp/vhe/switch.c
+++ b/arch/arm64/kvm/hyp/vhe/switch.c
@@ -91,6 +91,12 @@ DEFINE_PER_CPU(unsigned long, kvm_hyp_vector);
 /* PVM does not switch SVE or SME state. */
 #define PVM_CPACR_FLAGS		(CPACR_EL1_ZEN_EL0EN | CPACR_EL1_SMEN_EL0EN)
 
+/*
+ * Only EVNTI, EVNTDIR and EVNTEN drive the guest event stream. Keep
+ * all EL0 timer and counter accesses trapped for software emulation.
+ */
+#define PVM_CNTKCTL_EVT_MASK	GENMASK_ULL(7, 2)
+
 /*
  * HCR_EL2 bits that the NV guest can freely change (no RES0/RES1
  * semantics, irrespective of the configuration), but that cannot be
@@ -179,6 +185,11 @@ static void __activate_traps(struct kvm_vcpu *vcpu)
 	u64 val;
 
 	if (is_pvm_mode()) {
+		u64 cntkctl;
+
+		cntkctl = __vcpu_sys_reg(vcpu, CNTKCTL_EL1);
+		write_sysreg_el2(cntkctl & PVM_CNTKCTL_EVT_MASK, SYS_CNTKCTL);
+
 		write_sysreg(__this_cpu_read(kvm_hyp_vector), vbar_el1);
 		return;
 	}
@@ -741,6 +752,7 @@ static void __sysreg_save_host_state_pvm(struct kvm_cpu_context *ctxt)
 
 	ctxt_sys_reg(ctxt, SCTLR_EL1) = read_sysreg_el2(SYS_SCTLR);
 	ctxt_sys_reg(ctxt, CPACR_EL1) = read_sysreg_el2(SYS_CPACR);
+	ctxt_sys_reg(ctxt, CNTKCTL_EL1) = read_sysreg_el2(SYS_CNTKCTL);
 
 	if (host_data_test_flag(PVM_GENERIC_AUTH)) {
 		__ptrauth_save_key(ctxt, APGA);
@@ -756,6 +768,7 @@ static void __sysreg_restore_host_state_pvm(struct kvm_cpu_context *ctxt)
 		return;
 
 	write_sysreg_el2(ctxt_sys_reg(ctxt, CPACR_EL1), SYS_CPACR);
+	write_sysreg_el2(ctxt_sys_reg(ctxt, CNTKCTL_EL1), SYS_CNTKCTL);
 	if (host_data_test_flag(PVM_GENERIC_AUTH)) {
 		write_sysreg_s(ctxt_sys_reg(ctxt, APGAKEYLO_EL1), SYS_APGAKEYLO_EL1);
 		write_sysreg_s(ctxt_sys_reg(ctxt, APGAKEYHI_EL1), SYS_APGAKEYHI_EL1);
diff --git a/arch/arm64/kvm/sys_regs.c b/arch/arm64/kvm/sys_regs.c
index 90e99ccbd97a..b17224bff072 100644
--- a/arch/arm64/kvm/sys_regs.c
+++ b/arch/arm64/kvm/sys_regs.c
@@ -1774,6 +1774,28 @@ static unsigned int ptrauth_visibility(const struct kvm_vcpu *vcpu,
 	__PTRAUTH_KEY(k ## KEYLO_EL1),					\
 	__PTRAUTH_KEY(k ## KEYHI_EL1)
 
+static int set_cntkctl(struct kvm_vcpu *vcpu, const struct sys_reg_desc *r,
+		       u64 val)
+{
+	/* EVNTIS is RES0 without FEAT_ECV. */
+	if (is_pvm_mode())
+		val &= CNTKCTL_VALID_BITS & ~ARCH_TIMER_EVT_INTERVAL_SCALE;
+
+	__vcpu_assign_sys_reg(vcpu, r->reg, val);
+	return 0;
+}
+
+static bool pvm_access_cntkctl(struct kvm_vcpu *vcpu,
+			       struct sys_reg_params *p,
+			       const struct sys_reg_desc *r)
+{
+	if (!p->is_write)
+		return access_rw(vcpu, p, r);
+
+	set_cntkctl(vcpu, r, p->regval);
+	return true;
+}
+
 static bool access_arch_timer(struct kvm_vcpu *vcpu,
 			      struct sys_reg_params *p,
 			      const struct sys_reg_desc *r)
@@ -1929,6 +1951,33 @@ static bool access_arch_timer(struct kvm_vcpu *vcpu,
 		return undef_access(vcpu, p, r);
 	}
 
+	/* Architectural counters are read-only, including in the guest kernel. */
+	if (is_pvm_mode() && treg == TIMER_REG_CNT && p->is_write) {
+		kvm_inject_undefined(vcpu);
+		return false;
+	}
+
+	/*
+	 * A PVM guest's userspace traps at the same physical EL0 as its kernel,
+	 * so apply the guest's own CNTKCTL_EL1 EL0 access controls, as the
+	 * hardware would for a native EL0 access.
+	 */
+	if (pvm_vcpu_in_user_ctxt(vcpu)) {
+		u64 en;
+
+		if (treg == TIMER_REG_CNT)
+			en = tmr == TIMER_VTIMER ? ARCH_TIMER_USR_VCT_ACCESS_EN :
+						     ARCH_TIMER_USR_PCT_ACCESS_EN;
+		else
+			en = tmr == TIMER_VTIMER ? ARCH_TIMER_USR_VT_ACCESS_EN :
+						     ARCH_TIMER_USR_PT_ACCESS_EN;
+
+		if (!(__vcpu_sys_reg(vcpu, CNTKCTL_EL1) & en)) {
+			kvm_inject_sync(vcpu, kvm_vcpu_get_esr(vcpu));
+			return false;
+		}
+	}
+
 	if (p->is_write)
 		kvm_arm_timer_write_sysreg(vcpu, tmr, treg, p->regval);
 	else
@@ -3069,9 +3118,19 @@ static bool bad_redir_trap(struct kvm_vcpu *vcpu,
 	EL2_REG_VNCR_FILT(name, hidden_visibility)
 #define EL2_REG_REDIR(name, rst, v)	EL2_REG(name, bad_redir_trap, rst, v)
 
-#define TIMER_REG(name, vis)					   \
-	SYS_REG_USER_FILTER(name, access_arch_timer, reset_val, 0, \
-			    arch_timer_get_user, arch_timer_set_user, vis)
+#define __TIMER_REG(name, vis, pvm) { \
+	SYS_DESC(SYS_##name), \
+	.access = access_arch_timer, \
+	.reset = reset_val, \
+	.reg = name, \
+	.get_user = arch_timer_get_user, \
+	.set_user = arch_timer_set_user, \
+	.visibility = vis, \
+	.pvm_access = pvm, \
+}
+
+#define TIMER_REG(name, vis)	__TIMER_REG(name, vis, NULL)
+#define PVM_TIMER_REG(name)	__TIMER_REG(name, NULL, access_arch_timer)
 
 /*
  * Since reset() callback and field val are not used for idregs, they will be
@@ -3566,6 +3625,25 @@ static bool access_tpidrro(struct kvm_vcpu *vcpu,
 	return true;
 }
 
+
+static bool access_pvm_counter_freq(struct kvm_vcpu *vcpu,
+				    struct sys_reg_params *p,
+				    const struct sys_reg_desc *r)
+{
+	if (p->is_write)
+		return undef_access(vcpu, p, r);
+
+	if (pvm_vcpu_in_user_ctxt(vcpu) &&
+	    !(__vcpu_sys_reg(vcpu, CNTKCTL_EL1) &
+	      (ARCH_TIMER_USR_PCT_ACCESS_EN | ARCH_TIMER_USR_VCT_ACCESS_EN))) {
+		kvm_inject_sync(vcpu, kvm_vcpu_get_esr(vcpu));
+		return false;
+	}
+
+	p->regval = read_sysreg(cntfrq_el0);
+	return true;
+}
+
 /*
  * For historical (ahem ABI) reasons, KVM treated MIDR_EL1, REVIDR_EL1, and
  * AIDR_EL1 as "invariant" registers, meaning userspace cannot change them.
@@ -4069,7 +4147,8 @@ static const struct sys_reg_desc sys_reg_descs[] = {
 
 	{ SYS_DESC(SYS_SCXTNUM_EL1), undef_access },
 
-	{ SYS_DESC(SYS_CNTKCTL_EL1), NULL, reset_val, CNTKCTL_EL1, 0},
+	{ SYS_DESC(SYS_CNTKCTL_EL1), NULL, reset_val, CNTKCTL_EL1, 0,
+	  .set_user = set_cntkctl, .pvm_access = pvm_access_cntkctl },
 
 	{ SYS_DESC(SYS_CCSIDR_EL1), access_ccsidr,
 	  .pvm_access = access_ccsidr },
@@ -4212,19 +4291,25 @@ static const struct sys_reg_desc sys_reg_descs[] = {
 	AMU_AMEVTYPER1_EL0(14),
 	AMU_AMEVTYPER1_EL0(15),
 
+	{ SYS_DESC(SYS_CNTFRQ_EL0), undef_access,
+	  .pvm_access = access_pvm_counter_freq },
 	{ SYS_DESC(SYS_CNTPCT_EL0), .access = access_arch_timer,
-	  .get_user = arch_timer_get_user, .set_user = arch_timer_set_user },
+	  .get_user = arch_timer_get_user, .set_user = arch_timer_set_user,
+	  .pvm_access = access_arch_timer },
 	{ SYS_DESC(SYS_CNTVCT_EL0), .access = access_arch_timer,
-	  .get_user = arch_timer_get_user, .set_user = arch_timer_set_user },
+	  .get_user = arch_timer_get_user, .set_user = arch_timer_set_user,
+	  .pvm_access = access_arch_timer },
 	{ SYS_DESC(SYS_CNTPCTSS_EL0), access_arch_timer },
 	{ SYS_DESC(SYS_CNTVCTSS_EL0), access_arch_timer },
-	{ SYS_DESC(SYS_CNTP_TVAL_EL0), access_arch_timer },
-	TIMER_REG(CNTP_CTL_EL0, NULL),
-	TIMER_REG(CNTP_CVAL_EL0, NULL),
-
-	{ SYS_DESC(SYS_CNTV_TVAL_EL0), access_arch_timer },
-	TIMER_REG(CNTV_CTL_EL0, NULL),
-	TIMER_REG(CNTV_CVAL_EL0, NULL),
+	{ SYS_DESC(SYS_CNTP_TVAL_EL0), access_arch_timer,
+	  .pvm_access = access_arch_timer },
+	PVM_TIMER_REG(CNTP_CTL_EL0),
+	PVM_TIMER_REG(CNTP_CVAL_EL0),
+
+	{ SYS_DESC(SYS_CNTV_TVAL_EL0), access_arch_timer,
+	  .pvm_access = access_arch_timer },
+	PVM_TIMER_REG(CNTV_CTL_EL0),
+	PVM_TIMER_REG(CNTV_CVAL_EL0),
 
 	/* PMEVCNTRn_EL0 */
 	PMU_PMEVCNTR_EL0(0),
