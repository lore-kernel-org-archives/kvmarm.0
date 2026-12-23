Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996741;
	b=b5SpPkrKYLwqexQtbzoJvCiyRp50GFIIcXHGEZg8DK5sFeh2dkk9v/kXEdTvGUaJwqLn
	 8IcJnHfBf26oGol1gcqbiTNGC0wrLjgr7gvJYpz7Ft5KPN9DNt1LKDdqOPfpl0yGMCR+l
	 mlRVcWSbVEnOMm0u/b2bEPZGHT46oGs8C1bDKyRD5kPe2E+UXYa13p3pRRfTCijUlbEuy
	 xQ2ZOxI07ZVvt2AHGo8N3cqTjdvloCSd78/2riTaH9QMYtwa202Nj2Yy0MWItYDA/8A0l
	 mh1HKrDkRzgmsl9S1hnmhaM13dnBjF6QcEyq0baoWL4qUOYBMz/+60QQ4hixhZaAPzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996741;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=bWrHgS6nQR2OP4gfJbsVIeHuoWBe/aGwr+CXCYjKoDk=;
	b=s6lD+ljnUthBZ0q81nh8SThtooEFKWMcHSyD+2Pg9WsZ+7o1oly+Lhm2fWJUo5/iNUVc
	 iUIsPeylEKrOOj1+aBwheHl3T1RxjE9lufyP097YXoUNsAZBnzc+x7i2sGl2rtY2FdxV7
	 A+kU3v9fgYMZJNSbaBb/w9EdFASGbL4ynzuvLhUuTBCG5vel7HQwx4yg7UXmTfA/rXFVV
	 m4Pvs3Li6FBRFCd8z87H426j0Trr2z8qYw2h7hjaj6Gftup88laweuym9DaFE09eymEdA
	 Fg3Zs4mTG1BEXlB0EPN5u4p0bhQ/n21aRYnD4icIp8P4YaCtRHRQ5jdM2qUECgDt3Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=dSqfXvJw;
	arc=none smtp.remote-ip=113.46.200.226
Received: from canpmsgout11.his.huawei.com (canpmsgout11.his.huawei.com [113.46.200.226])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25C4660A3825
	for <kvmarm@lists.linux.dev>; Wed, 23 Dec 2026 03:32:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25C4660A3825
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=dSqfXvJw
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=bWrHgS6nQR2OP4gfJbsVIeHuoWBe/aGwr+CXCYjKoDk=;
	b=dSqfXvJwGeV5Yn//KRrVI5QcKQmjPPyTQHRiR81jIDxmqugQ9zspeVLLb0eLYh93wW69u1cWB
	+AXB5z1S3iSYnFHt3V/HOgFDQupM7vpLbOKaK4zcGJHS/iF5SGOL50fqmFCmmLN2EB0UyXONj/b
	7VaXVz9IsjZNRv0SHjYD7Vg=
Received: from mail.maildlp.com (unknown [172.19.162.92])
	by canpmsgout11.his.huawei.com (SkyGuard) with ESMTPS id 4jvHZT3qhTzKmSx;
	Wed, 23 Dec 2026 11:30:41 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id 721344058F;
	Wed, 23 Dec 2026 11:32:19 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:32:17 +0800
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
Subject: [RFC PATCH 62/86] KVM: arm64: pvm: Recover missing MMIO abort syndrome information
Date: Wed, 23 Dec 2026 11:29:10 +0800
Message-ID: <20261223032939.2588-63-jiangkunkun@huawei.com>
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

A stage-1 Data Abort from physical EL0 can leave ISV clear in ESR_EL1
(DDI0487M.c D24.2.44). KVM has the fault address but lacks the
transfer size and target register needed for MMIO.

Recover the size, register and direction from single loads and stores
with unsigned immediate or X-register offsets, including scaled offsets.
The common MMIO handler can then use the reconstructed syndrome.

A missing shadow mapping can mask a Device alignment fault. When the
access size is known, inject an alignment fault for an unaligned
Device access before calling io_mem_abort() (DDI0487M.c B2.8.2). Treat
data accesses with the guest MMU off as Device accesses (Arm ARM,
R_WFZPW). For integer pairs, check alignment against the element size
and leave emulation to the existing NISV path.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/kvm/mmu.c           |  2 +-
 arch/arm64/kvm/pvm/exception.c | 64 ++++++++++++++++++++++++++++++++++
 arch/arm64/kvm/pvm/mmu.h       |  2 ++
 3 files changed, 67 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
index 7b4eddd579e8..fc97f6d470fb 100644
--- a/arch/arm64/kvm/mmu.c
+++ b/arch/arm64/kvm/mmu.c
@@ -2745,7 +2745,7 @@ static int pvm_handle_guest_abort(struct kvm_vcpu *vcpu)
 			kvm_incr_pc(vcpu);
 			ret = 1;
 		} else {
-			ret = io_mem_abort(vcpu, ipa);
+			ret = kvm_pvm_handle_mmio(vcpu, ipa, s2fd.s1);
 		}
 		goto out;
 	}
diff --git a/arch/arm64/kvm/pvm/exception.c b/arch/arm64/kvm/pvm/exception.c
index 384838be76b5..d2e1a5d336cd 100644
--- a/arch/arm64/kvm/pvm/exception.c
+++ b/arch/arm64/kvm/pvm/exception.c
@@ -77,6 +77,70 @@ int kvm_pvm_emulate_sysreg(struct kvm_vcpu *vcpu, u32 insn)
 	return kvm_handle_sys_reg(vcpu);
 }
 
+static void pvm_set_mmio_iss(struct kvm_vcpu *vcpu, u32 insn, bool write)
+{
+	u32 size = insn >> 30;
+	u64 iss;
+
+	iss = ESR_ELx_ISV | (size << ESR_ELx_SAS_SHIFT) |
+	      ((insn & 0x1f) << ESR_ELx_SRT_SHIFT);
+	if (write)
+		iss |= ESR_ELx_WNR;
+	if (size == AARCH64_INSN_SIZE_64)
+		iss |= ESR_ELx_SF;
+	vcpu->arch.fault.esr_el2 &= ~(ESR_ELx_ISV | ESR_ELx_WNR |
+				       ESR_ELx_SAS | ESR_ELx_SSE |
+				       ESR_ELx_SRT_MASK | ESR_ELx_SF | ESR_ELx_AR);
+	vcpu->arch.fault.esr_el2 |= iss;
+}
+
+int kvm_pvm_handle_mmio(struct kvm_vcpu *vcpu, phys_addr_t ipa,
+			const struct kvm_s1_trans *s1)
+{
+	unsigned int len;
+	bool recover = false, write = false;
+	u32 insn = 0;
+	int ret;
+
+	if (kvm_vcpu_dabt_isvalid(vcpu)) {
+		len = kvm_vcpu_dabt_get_as(vcpu);
+	} else {
+		ret = kvm_pvm_read_guest_insn(vcpu, &insn);
+		if (ret == -EAGAIN)
+			return 1;
+		if (ret)
+			goto out;
+
+		write = aarch64_insn_is_str_imm(insn) ||
+			aarch64_insn_is_str_reg(insn);
+		if (write || aarch64_insn_is_ldr_imm(insn) ||
+		    aarch64_insn_is_ldr_reg(insn)) {
+			len = 1U << (insn >> 30);
+			recover = true;
+		} else if (aarch64_insn_is_load_pair(insn) ||
+			   aarch64_insn_is_store_pair(insn)) {
+			/* Check each element, but leave the pair to NISV. */
+			len = (insn & BIT(31)) ? 8 : 4;
+		} else {
+			goto out;
+		}
+	}
+
+	/*
+	 * A missing shadow mapping can hide a Device alignment fault.
+	 * With stage 1 disabled, data accesses default to Device memory.
+	 */
+	if (!IS_ALIGNED(ipa, len) &&
+	    (!s1 || pvm_s1_attr_type(ctxt_sys_reg(&vcpu->arch.ctxt, MAIR_EL1),
+				     s1->desc) == PVM_S1_ATTR_DEVICE))
+		return kvm_pvm_inject_s1_fault(vcpu, PVM_FSC_ALIGN);
+
+	if (recover)
+		pvm_set_mmio_iss(vcpu, insn, write);
+out:
+	return io_mem_abort(vcpu, ipa);
+}
+
 void kvm_pvm_emulate_eret(struct kvm_vcpu *vcpu)
 {
 	u64 spsr = ctxt_sys_reg(&vcpu->arch.ctxt, SPSR_EL1);
diff --git a/arch/arm64/kvm/pvm/mmu.h b/arch/arm64/kvm/pvm/mmu.h
index 071444104d9f..4a2b889489ca 100644
--- a/arch/arm64/kvm/pvm/mmu.h
+++ b/arch/arm64/kvm/pvm/mmu.h
@@ -115,6 +115,8 @@ int kvm_pvm_walk_shadow_s1(struct kvm_vcpu *vcpu, u64 va,
 bool kvm_pvm_s1_access_denied(struct kvm_vcpu *vcpu,
 			      struct kvm_s1_trans *result);
 int kvm_pvm_inject_s1_fault(struct kvm_vcpu *vcpu, u32 fsc);
+int kvm_pvm_handle_mmio(struct kvm_vcpu *vcpu, phys_addr_t ipa,
+			const struct kvm_s1_trans *s1);
 /*
  * Decode guest TTBR0 widths through 48 bits, including Linux's early idmap.
  * The hardware TTBR0 shadow covers only the low 47 bits. CPU accesses to a
