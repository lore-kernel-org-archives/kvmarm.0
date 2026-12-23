Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.224
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996769;
	b=rYkVesRU7fNijUDkDPQhY0v8svl7IqtwpjAWiGoQ+D39BJgFpHA4697/sYH5PZsPUdmk
	 jxxeNZ1pEXvyDZiPB8dJ1dkdJmpRxlYilcV1OqCwdc+q5GegEFo4ytAHfNMRoE8QYE03x
	 ErROqRZYRQEEYs5sr/4cn/SvqTsp01QqbkJH0l7htwLndR2+WOGJzRjG+1Q4NVc/UnI+j
	 zsM4Xna3eBstJR+FXiNRiAcE9U5g94lYr8YEQgUsPzUCurMPGDKkEm76v7fJcE1dX7lTa
	 5hVCggongOq+KFF2I83aP+nwdhgQoT4/nalZA6D0SG8oiQqOEK20MSGvNxJVVE8Ovdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996769;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=6sLqd8VPP/VTL1U99nwKshqfP06vCLlWxV5MNER8sh8=;
	b=bHrBiZbx4nCnKBByQhqtXhFJufxDPeObatLzqoM5L9C94B5JdkRBoZlSWMCgisLkWwAs
	 vUGI80mIXsAiLAcrEXecEVidUeS3VhNUwV0GfQachUd5a/4dOMce/DgUS2D8QfJvvrB9M
	 NStbjqR0cMFcUpJtG4QY4A60OAhz4azUwfIiPyjcHU9+6g79PwxrPNz1WPc1upgCOzv44
	 rPHi1c6qWMe7Pw+DQTbiSLEmKhN04z4Ri0UOBwSKoQuZBIZr5k6bMy3VevjEk1NXFSozZ
	 WNk4olvXy+JrHaquwNJmXEefVQg8c22+tDAkfUuXKvPQ8Tc9gFwi+yZTt0TDDPHE9hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b="LV/uVits";
	arc=none smtp.remote-ip=113.46.200.224
Received: from canpmsgout09.his.huawei.com (canpmsgout09.his.huawei.com [113.46.200.224])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C38A60A262F
	for <kvmarm@lists.linux.dev>; Wed, 23 Dec 2026 03:32:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C38A60A262F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=LV/uVits
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=6sLqd8VPP/VTL1U99nwKshqfP06vCLlWxV5MNER8sh8=;
	b=LV/uVitsxKSMI5v/Xcu/JfqGhXCVqx8z7qZsKRETLyO6zcxUXHv+AIG3qcz/dWxSE9Rx9Wh22
	qPd78WaQTTHc4mQolEdMMkh+nAjcNXi1QurIftHBSHng64/TQaY0pj8h9cCvvleMrdEN4pUnI8c
	fIDS46SPALXUJKgCSzJ7OwQ=
Received: from mail.maildlp.com (unknown [172.19.163.15])
	by canpmsgout09.his.huawei.com (SkyGuard) with ESMTPS id 4jvHZp1BTLz1cyTc;
	Wed, 23 Dec 2026 11:30:58 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id 19CCB40586;
	Wed, 23 Dec 2026 11:32:41 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:32:38 +0800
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
Subject: [RFC PATCH 72/86] KVM: arm64: pvm: Emulate guest ERET in the vCPU run loop
Date: Wed, 23 Dec 2026 11:29:20 +0800
Message-ID: <20261223032939.2588-73-jiangkunkun@huawei.com>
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

A guest kernel ERET traps at physical EL0. Handle returns to EL0t or
EL1h in the run loop using pvm_eret_pc() for the tagged return address
and the same PC, PSTATE and FP/SIMD update helper as SVC delivery.

Defer illegal and unsupported targets to the outer handler. Also defer
legal returns that restore PSTATE.IL so the CPU can resolve the
exception at the return address.

Fall back when an IRQ is queued or a virtual SError is pending so the
host can check whether the restored masks allow delivery before the
next guest instruction.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/kvm/hyp/include/hyp/switch.h | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/arch/arm64/kvm/hyp/include/hyp/switch.h b/arch/arm64/kvm/hyp/include/hyp/switch.h
index e97bb2396751..aac934b53483 100644
--- a/arch/arm64/kvm/hyp/include/hyp/switch.h
+++ b/arch/arm64/kvm/hyp/include/hyp/switch.h
@@ -1246,6 +1246,22 @@ static inline void kvm_pvm_hyp_set_pc_pstate(struct kvm_vcpu *vcpu,
 	kvm_pvm_sync_fpen(vcpu);
 }
 
+static inline bool kvm_pvm_try_fast_eret(struct kvm_vcpu *vcpu)
+{
+	u64 spsr = ctxt_sys_reg(&vcpu->arch.ctxt, SPSR_EL1);
+
+	/* Leave exception delivery to kvm_pvm_emulate_eret(). */
+	if ((spsr & PSR_IL_BIT) || pvm_eret_target(spsr) != PVM_ERET_LEGAL)
+		return false;
+
+	/* The host must check pending interrupts before resuming the guest. */
+	if (pvm_vcpu_irq_queued(vcpu) || (*vcpu_hcr(vcpu) & HCR_EL2_VSE))
+		return false;
+
+	kvm_pvm_hyp_set_pc_pstate(vcpu, pvm_eret_pc(&vcpu->arch.ctxt), spsr);
+	return true;
+}
+
 static inline bool kvm_hyp_handle_unknown(struct kvm_vcpu *vcpu,
 					  u64 *exit_code)
 {
@@ -1271,6 +1287,9 @@ static inline bool kvm_hyp_handle_unknown(struct kvm_vcpu *vcpu,
 	if (kvm_pvm_try_fast_sysreg(vcpu, insn))
 		return true;
 
+	if (aarch64_insn_is_eret(insn) && kvm_pvm_try_fast_eret(vcpu))
+		return true;
+
 	/* Hand the opcode to the host without reading guest memory again. */
 	vcpu->arch.trapped_insn = insn;
 	vcpu->arch.trapped_insn_valid = true;
