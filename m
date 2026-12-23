Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996648;
	b=GvrnbHcXL50Am/+A8vvUP300bgoUzCcQEkhAHYz7mlUmDpSH5Ht231rj96KAiwUfeCgA
	 XwqjiXhjDSlkC7+oduG/oSY2bFKUzRY5GsQfnqmVuI8bLZiYDa7MIV9s4SfP4n7VlPXND
	 PnV2Bbf0NvO66trBOd2Psydanp3AcMFVyNq1JxS/Rhld+aJsOPpfgJUU3n32iABhL43l1
	 +G2vemj8QC5gcJiUtDHxQyhrIFb9hSBVRQho2T7WzUnySxp89uL7giiFqeYRbukqpR+kI
	 b5xsl/HdH2Jk9nsAMQIPouI9T2W7ssuTdxL7KRfdb4ly40RJ6fO4b0uVP7Dt2gsAmOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996648;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=tA5njrAuMm+05WAUdAbUPhFNxWk4+WqFrtPOPNSpUIs=;
	b=u9p2RMqxuboKF591vhran0MywwbwV1R82JItxCEo8msCOg6yuyxd4HJ/40Fk+T6y9kgu
	 1qddEYFm52gJegjWH2pzzC559Gm+a4GwCLDA/GVuiuwVMIHHr15d8xLOVGgzPa3d0NP97
	 TNy7nQ4x0+cE8gHRDLgPPFiAeveHEiA2ER4OKIhJzLu1tgzdXIBjK8GWs5d/PDe1nsfiU
	 3gzfybvBhF2lB0UbaAal477IF6Y/QXPgm3kspaxxIkwnNmhFLSp810WJ29N4vfAVew01E
	 EK7NgQAwLfqhD1mGojnxRyc0RNkT6hpMjGsnac4VAyCIR1rx4iHoH9NbDFVf6f/FcQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=rZWL+Pjs;
	arc=none smtp.remote-ip=113.46.200.216
Received: from canpmsgout01.his.huawei.com (canpmsgout01.his.huawei.com [113.46.200.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D26E606A33F
	for <kvmarm@lists.linux.dev>; Wed, 23 Dec 2026 03:30:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D26E606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=rZWL+Pjs
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=tA5njrAuMm+05WAUdAbUPhFNxWk4+WqFrtPOPNSpUIs=;
	b=rZWL+PjsHM7z22EnqZuHBDx1Z0VrpEcN4V8TfsDK+DGCN3YF8Oe1WCPbkj28+h2dtMBiKUKqh
	DAv+MYmN4pVVWqqNVyASgh+s2S7Si3zb7cXbCdyfposWE2lr1cQNY7wH6R7jCQHvguy06MMiRfV
	KTDEHUlVPiNosg3sQk1dKGU=
Received: from mail.maildlp.com (unknown [172.19.162.223])
	by canpmsgout01.his.huawei.com (SkyGuard) with ESMTPS id 4jvHXr4Ht1z1T4H4;
	Wed, 23 Dec 2026 11:29:16 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id 1B0DE40575;
	Wed, 23 Dec 2026 11:30:46 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:30:43 +0800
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
Subject: [RFC PATCH 19/86] KVM: arm64: pvm: Emulate guest HVC instructions
Date: Wed, 23 Dec 2026 11:28:27 +0800
Message-ID: <20261223032939.2588-20-jiangkunkun@huawei.com>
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

An HVC taken to EL2 records the immediate in ESR_EL2 and leaves the
return PC at the next instruction (Arm ARM, R_DKWPP and DDI0487M.c
D24.2.45). At physical EL0, HVC is UNDEFINED and the PC still points
at the HVC (Arm ARM, R_ZVTPR and R_LBLBR).

Inject UNDEF for guest userspace. For a guest kernel HVC, reconstruct
the HVC64 syndrome from the instruction and request a PC increment
before calling handle_hvc().

Return -EFAULT if the instruction fetch failed, as the UNKNOWN
syndrome alone cannot identify the instruction.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/kvm/handle_exit.c | 32 ++++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/arch/arm64/kvm/handle_exit.c b/arch/arm64/kvm/handle_exit.c
index e842fd02ff15..232335bdecc0 100644
--- a/arch/arm64/kvm/handle_exit.c
+++ b/arch/arm64/kvm/handle_exit.c
@@ -13,6 +13,7 @@
 #include <linux/ubsan.h>
 
 #include <asm/esr.h>
+#include <asm/insn.h>
 #include <asm/exception.h>
 #include <asm/kvm_asm.h>
 #include <asm/kvm_emulate.h>
@@ -239,6 +240,36 @@ static int kvm_handle_unknown_ec(struct kvm_vcpu *vcpu)
 	return 1;
 }
 
+static int kvm_handle_unknown(struct kvm_vcpu *vcpu)
+{
+	u32 insn;
+
+	if (!is_pvm_mode())
+		return kvm_handle_unknown_ec(vcpu);
+
+	if (!vcpu_mode_priv(vcpu)) {
+		kvm_inject_undefined(vcpu);
+		return 1;
+	}
+
+	if (!vcpu->arch.trapped_insn_valid)
+		return -EFAULT;
+
+	insn = vcpu->arch.trapped_insn;
+	vcpu->arch.trapped_insn_valid = false;
+
+	if (aarch64_insn_is_hvc(insn)) {
+		vcpu->arch.fault.esr_el2 = ESR_ELx_IL |
+			(ESR_ELx_EC_HVC64 << ESR_ELx_EC_SHIFT) |
+			aarch64_insn_decode_immediate(AARCH64_INSN_IMM_16, insn);
+		/* HVC at EL0 leaves the return PC on the instruction. */
+		kvm_incr_pc(vcpu);
+		return handle_hvc(vcpu);
+	}
+
+	return kvm_handle_unknown_ec(vcpu);
+}
+
 /*
  * Guest access to SVE registers should be routed to this handler only
  * when the system doesn't support SVE.
@@ -412,6 +443,7 @@ static int handle_align_fault(struct kvm_vcpu *vcpu)
 
 static exit_handle_fn arm_exit_handlers[] = {
 	[0 ... ESR_ELx_EC_MAX]	= kvm_handle_unknown_ec,
+	[ESR_ELx_EC_UNKNOWN]	= kvm_handle_unknown,
 	[ESR_ELx_EC_WFx]	= kvm_handle_wfx,
 	[ESR_ELx_EC_CP15_32]	= kvm_handle_cp15_32,
 	[ESR_ELx_EC_CP15_64]	= kvm_handle_cp15_64,
