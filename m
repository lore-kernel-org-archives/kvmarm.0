Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.218
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996628;
	b=xMOxGTFHk+VK4Eo7/IeYdFdmKKOf27YR2RcliiLvZf2n7vATvv00stlyEJBcfsXZblYN
	 MtsyrCGfY97Oe4KPkanxaT+CQIxFS7zWei3a8dflu7yIV2ZpPncShyUMQpw5v4gOy3jSh
	 sfSnIYelkkbhK0blIAZdorO64rUL35jqkT1b4IpHr0aXXc/p4KJj+Ra+UQU610ikYwBn/
	 VTLi0+J2iuKxcd22bm76Lr8EYYUr7VNqJYEQSC5J1l7eYvOFO6JPzdVkgKJWvRryBjJ0f
	 yCBrMYvyXm673yJAaXfZYKLRcSWldCbEqAFpnRZ8411zjfN4/OsqjKyOiV3BavGmQww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996628;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=+uF8+49mFHHzfZWJvLgi1UUOKaciC7Jh4EIlksNKsm0=;
	b=zptaI5RM0bYRFS65WNHJEuAnetEe70i3kOG6YYRTe+iocph1LbBCVwpkyVbpAptdggpQ
	 iLYnuOw9R9UPGWGhK68Sjoyf79NGMCb/tLf/QTcCZ6+iysNK4g41Np/NbDkcUcCqvrxgb
	 UauDtLFPJjFV9A2HLMz0IBxPvLJS8UY47aHzi/26S/BmsVtlI5VlIAw7btLbfPZcHV1vd
	 c3WaqjkzhJ6pSNSxy3m4e6h44N+0Euebo0JB2B2THXZl1VmADvfA9YEz0PdFqX27YWjIJ
	 lB9UFC8Iq8V835qnEklzAsNNHPOhK68VByWPc1azY6q4LPLEl/rG5mAePzMeqqObX9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=bz0TSoWj;
	arc=none smtp.remote-ip=113.46.200.218
Received: from canpmsgout03.his.huawei.com (canpmsgout03.his.huawei.com [113.46.200.218])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D41B606A31A
	for <kvmarm@lists.linux.dev>; Wed, 23 Dec 2026 03:30:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D41B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=bz0TSoWj
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=+uF8+49mFHHzfZWJvLgi1UUOKaciC7Jh4EIlksNKsm0=;
	b=bz0TSoWjL0JRlY8AvN/dfw4e5X8zgcoMCLvCevUv8PXSBH7bKNq62zMqTQgwfHbCua8buRLYa
	69QN6htKfzaWd/NWa3RlDa3+jAq0MBbqb1JbxdPKOzzh22OVT0wkGLxdgjCWUKc5wVEVt0eAT7l
	rNNewXycB10mQjyeEt6q/WY=
Received: from mail.maildlp.com (unknown [172.19.162.197])
	by canpmsgout03.his.huawei.com (SkyGuard) with ESMTPS id 4jvHWw1g4vzpStH;
	Wed, 23 Dec 2026 11:28:28 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id 067DF4057D;
	Wed, 23 Dec 2026 11:30:20 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:30:17 +0800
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
Subject: [RFC PATCH 07/86] KVM: arm64: pvm: Preserve the virtual PSTATE mode across guest runs
Date: Wed, 23 Dec 2026 11:28:15 +0800
Message-ID: <20261223032939.2588-8-jiangkunkun@huawei.com>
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

SPSR_EL1 records EL0t on exit even if the guest was running at EL1h.
Keep the guest mode in the vCPU and substitute EL0t only when writing
SPSR_EL1.

Restore the saved guest mode when reading SPSR_EL1. Use the same
helpers in __kvm_skip_instr() to preserve the virtual mode when
advancing the guest PC.

An indirect branch followed by a fault fetching its target can leave
BTYPE set in SPSR_EL1 (Arm ARM, R_YWFHD and R_PMQBM). Clear BTYPE in
both directions. PVM hides FEAT_BTI, making this field RES0 for the
guest (DDI0487M.c C5.2.21).

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/include/asm/kvm_emulate.h       | 39 ++++++++++++++++++++++
 arch/arm64/kvm/hyp/include/hyp/adjust_pc.h |  4 +--
 arch/arm64/kvm/hyp/include/hyp/switch.h    |  4 +--
 arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h |  2 +-
 4 files changed, 44 insertions(+), 5 deletions(-)

diff --git a/arch/arm64/include/asm/kvm_emulate.h b/arch/arm64/include/asm/kvm_emulate.h
index 334211b8b2ee..4d9b4924b516 100644
--- a/arch/arm64/include/asm/kvm_emulate.h
+++ b/arch/arm64/include/asm/kvm_emulate.h
@@ -169,6 +169,45 @@ static __always_inline __u32 *vcpu_fpcr(struct kvm_vcpu *vcpu)
 	return &vcpu->arch.ctxt.fp_regs.fpcr;
 }
 
+/* Keep the virtual mode in memory, never in the EL0 target. */
+#define PVM_PSTATE_VIRT_MASK	(PSR_MODE_MASK | PSR_MODE32_BIT)
+
+/* A branch can set BTYPE on the host even though PVM hides FEAT_BTI. */
+static __always_inline u64 pvm_sanitize_pstate(u64 pstate)
+{
+	return pstate & ~PSR_BTYPE_MASK;
+}
+
+static __always_inline unsigned long pvm_restore_virtual_pstate(unsigned long phys,
+								unsigned long virt)
+{
+	return (pvm_sanitize_pstate(phys) & ~PVM_PSTATE_VIRT_MASK) |
+	       (virt & PVM_PSTATE_VIRT_MASK);
+}
+
+static __always_inline unsigned long pvm_to_phys_pstate(unsigned long virt)
+{
+	return (pvm_sanitize_pstate(virt) & ~PVM_PSTATE_VIRT_MASK) | PSR_MODE_EL0t;
+}
+
+static __always_inline u64 kvm_read_guest_pstate(struct kvm_vcpu *vcpu)
+{
+	u64 pstate = read_sysreg_el2(SYS_SPSR);
+
+	if (is_pvm_mode())
+		pstate = pvm_restore_virtual_pstate(pstate, *vcpu_cpsr(vcpu));
+
+	return pstate;
+}
+
+static __always_inline void kvm_write_guest_pstate(u64 pstate)
+{
+	if (is_pvm_mode())
+		pstate = pvm_to_phys_pstate(pstate);
+
+	write_sysreg_el2(pstate, SYS_SPSR);
+}
+
 static __always_inline bool vcpu_mode_is_32bit(const struct kvm_vcpu *vcpu)
 {
 	return !!(*vcpu_cpsr(vcpu) & PSR_MODE32_BIT);
diff --git a/arch/arm64/kvm/hyp/include/hyp/adjust_pc.h b/arch/arm64/kvm/hyp/include/hyp/adjust_pc.h
index d2b9a98bf703..71669364911f 100644
--- a/arch/arm64/kvm/hyp/include/hyp/adjust_pc.h
+++ b/arch/arm64/kvm/hyp/include/hyp/adjust_pc.h
@@ -61,11 +61,11 @@ static inline void kvm_skip_instr(struct kvm_vcpu *vcpu)
 static inline void __kvm_skip_instr(struct kvm_vcpu *vcpu)
 {
 	*vcpu_pc(vcpu) = read_sysreg_el2(SYS_ELR);
-	*vcpu_cpsr(vcpu) = read_sysreg_el2(SYS_SPSR);
+	*vcpu_cpsr(vcpu) = kvm_read_guest_pstate(vcpu);
 
 	kvm_skip_instr(vcpu);
 
-	write_sysreg_el2(*vcpu_cpsr(vcpu), SYS_SPSR);
+	kvm_write_guest_pstate(*vcpu_cpsr(vcpu));
 	write_sysreg_el2(*vcpu_pc(vcpu), SYS_ELR);
 }
 
diff --git a/arch/arm64/kvm/hyp/include/hyp/switch.h b/arch/arm64/kvm/hyp/include/hyp/switch.h
index 4b40c0461b37..13d7ecdfbc8f 100644
--- a/arch/arm64/kvm/hyp/include/hyp/switch.h
+++ b/arch/arm64/kvm/hyp/include/hyp/switch.h
@@ -910,9 +910,9 @@ static inline void synchronize_vcpu_pstate(struct kvm_vcpu *vcpu)
 	    vcpu->guest_debug & KVM_GUESTDBG_SINGLESTEP			&&
 	    *vcpu_cpsr(vcpu) & DBG_SPSR_SS				&&
 	    ESR_ELx_EC(read_sysreg_el2(SYS_ESR)) == ESR_ELx_EC_PAC)
-		write_sysreg_el2(*vcpu_cpsr(vcpu), SYS_SPSR);
+		kvm_write_guest_pstate(*vcpu_cpsr(vcpu));
 
-	vcpu->arch.ctxt.regs.pstate = read_sysreg_el2(SYS_SPSR);
+	*vcpu_cpsr(vcpu) = kvm_read_guest_pstate(vcpu);
 }
 
 /*
diff --git a/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h b/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h
index c382848d3194..a0fa1f475561 100644
--- a/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h
+++ b/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h
@@ -336,7 +336,7 @@ static inline void __sysreg_restore_el2_return_state(struct kvm_cpu_context *ctx
 		pstate = PSR_MODE_EL2h | PSR_IL_BIT;
 
 	write_sysreg_el2(ctxt->regs.pc,			SYS_ELR);
-	write_sysreg_el2(pstate,			SYS_SPSR);
+	kvm_write_guest_pstate(pstate);
 
 	if (!cpus_have_final_cap(ARM64_HAS_RAS_EXTN))
 		return;
