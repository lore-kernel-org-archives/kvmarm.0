Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996765;
	b=PZE1qrw5IEGzSPvv4sCqnbTmxQSk1Ld7mxVUjXY7qgJZrg6CtV39S7Q42JFYRkCi1837
	 c4YhTmjyOUSAhAUXn47kGATINXwSi9SbLRAtRzDdv0fB/aj3IfLSo1VdadWzl3MvoztUD
	 p3kq3P3oTHqkRoG1ujoVUnXtpT/al1SM1w3vu4kofA85vSVL7rqqIK6VjlcSbxQzoczUp
	 awhZAKuFtfKvi7FwfFLtUyAQPXQwm5jZl75LtEc5U8Y+8xEygRUX/wOAXEjsxutKLtHtj
	 Dm8wt6YkgUjym6Asskvk3NZzXYYExsBvD2CpQtm77BOFJRveHIhEsEaWdfcRtqxrQgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996765;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=gAcndW6hGDVSwympUCjNAH5g1tvXZqWuPE4lxskPfuE=;
	b=bnVhlfMGkxL3nD1TFgvGu0T6C7ujlnSYx1S+778OMfkRPSoqHnZENRt+LHbf+zBEocrc
	 Fa3Iivw8BjL0mQGKNrfdj70fvx8/VfdHAjUOslld++ImixipFj6f5782OA699PZm0gyJL
	 HTuT5s6YEk860t9IyLjnLZ6BwqiJkFlnY+u8heldqXe8SmeExFg1hrDh1dqB4axm9mZqG
	 38HQaQsNcxfpG5hcScTAO4RzNYSsMFQyeZ9qMn+ORB39NMxdlaiqcYHeOlveW9bAa60Oq
	 7+kId+wRFYALQmdnV0mSYN244rNRYOTIYNiSD6LZNy4RNTLUEQOw85spTfpau5GiRpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=NUDtqTL8;
	arc=none smtp.remote-ip=113.46.200.216
Received: from canpmsgout01.his.huawei.com (canpmsgout01.his.huawei.com [113.46.200.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14FBB6071670
	for <kvmarm@lists.linux.dev>; Wed, 23 Dec 2026 03:32:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14FBB6071670
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=NUDtqTL8
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=gAcndW6hGDVSwympUCjNAH5g1tvXZqWuPE4lxskPfuE=;
	b=NUDtqTL8/QhNnjHfz3OGXZx1cK2BQREIMKJqYhze9jg6P8nOBocqqWLXEMLJe0WLgtFgIug7b
	1SiNFiWlcFWI/l/4HqF8ZB23r7iQOD7iiowhKkkPT3ppWuuG+Fq4n4oLMFpp9fWkdG+3SNxBLKd
	OibpoIjlWxod3v43R1cNpnQ=
Received: from mail.maildlp.com (unknown [172.19.163.104])
	by canpmsgout01.his.huawei.com (SkyGuard) with ESMTPS id 4jvHb55Cd2z1T4Gw;
	Wed, 23 Dec 2026 11:31:13 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id 3F8BB4057F;
	Wed, 23 Dec 2026 11:32:43 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:32:41 +0800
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
Subject: [RFC PATCH 73/86] KVM: arm64: pvm: Handle counter reads in the vCPU run loop
Date: Wed, 23 Dec 2026 11:29:21 +0800
Message-ID: <20261223032939.2588-74-jiangkunkun@huawei.com>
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

CNTPCT_EL0 and CNTVCT_EL0 share the software timer's VM-wide
offset. Use it to satisfy permitted reads in the vCPU run loop
without returning to the full trap dispatcher. If CNTKCTL_EL1
denies a guest EL0 read, leave the PC and syndrome intact for the
outer handler to reflect the trap.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/kvm/hyp/include/hyp/switch.h | 33 +++++++++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/arch/arm64/kvm/hyp/include/hyp/switch.h b/arch/arm64/kvm/hyp/include/hyp/switch.h
index aac934b53483..e0b4d5859cd2 100644
--- a/arch/arm64/kvm/hyp/include/hyp/switch.h
+++ b/arch/arm64/kvm/hyp/include/hyp/switch.h
@@ -29,6 +29,7 @@
 #include <asm/kvm_hyp.h>
 #include <asm/kvm_mmu.h>
 #include <asm/kvm_nested.h>
+#include <asm/kvm_pvm.h>
 #include <asm/fpsimd.h>
 #include <asm/debug-monitors.h>
 #include <asm/processor.h>
@@ -732,6 +733,35 @@ static inline u64 compute_counter_value(struct arch_timer_context *ctxt)
 	return arch_timer_read_cntpct_el0() - timer_get_offset(ctxt);
 }
 
+static bool kvm_hyp_handle_pvm_counter(struct kvm_vcpu *vcpu)
+{
+	u64 esr = kvm_vcpu_get_esr(vcpu);
+	u64 val, access;
+
+	if (!is_pvm_mode() || !(esr & ESR_ELx_SYS64_ISS_DIR_READ))
+		return false;
+
+	switch (esr_sys64_to_sysreg(esr)) {
+	case SYS_CNTPCT_EL0:
+		access = ARCH_TIMER_USR_PCT_ACCESS_EN;
+		break;
+	case SYS_CNTVCT_EL0:
+		access = ARCH_TIMER_USR_VCT_ACCESS_EN;
+		break;
+	default:
+		return false;
+	}
+
+	if (pvm_vcpu_in_user_ctxt(vcpu) &&
+	    !(__vcpu_sys_reg(vcpu, CNTKCTL_EL1) & access))
+		return false;
+
+	val = kvm_rv_timer_get_reg(vcpu, KVM_REG_ARM_TIMER_CNT);
+	vcpu_set_reg(vcpu, kvm_vcpu_sys_get_rt(vcpu), val);
+	__kvm_skip_instr(vcpu);
+	return true;
+}
+
 static bool kvm_handle_cntxct(struct kvm_vcpu *vcpu)
 {
 	struct arch_timer_context *ctxt;
@@ -871,6 +901,9 @@ static bool kvm_hyp_handle_daif(struct kvm_vcpu *vcpu, u64 *exit_code)
 
 static inline bool kvm_hyp_handle_sysreg(struct kvm_vcpu *vcpu, u64 *exit_code)
 {
+	if (kvm_hyp_handle_pvm_counter(vcpu))
+		return true;
+
 	if (is_pvm_mode() && kvm_hyp_handle_daif(vcpu, exit_code))
 		return true;
 
