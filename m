Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.218
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996629;
	b=Zr+nfzOxrkFY+451V0aSY27xs9fiYTe6GKHitBIgzJmdqvwJMayIdKWaruuiQiZppbEu
	 fKIf2yApaR0SND3H2qNxPZnTarhC/jsKy8ONhYZLAZMPwRsSNkzgJRttCMVEmG5TpyhC5
	 xLvqtVG4mnbEQp2++xjK0pg4mMzFCqDl+ChUtF4IVEbUFfpNAaMn+ICnZsigTDp5cXjEl
	 l3Cqp6XHdUdvUPBO5/l42vy37YmMPfC1bJuGaJr5dn7Shcd55D5TifYWMisUJwG6xMJJP
	 bc24a2H72y1IXJaQOtMh6NY/A4rrlhqYTymtUKDAHtpjH/VcRrVxjI1vvckySpZq1jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996629;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=HNrtk4AHrM379VUMc2W2tDdqvraijT9xCcVpm60v+/s=;
	b=Uf97tu3ASZ57PrjXVJM/9/tIJQeHAmpwFe0/Wcr5lzqAsKQw+N0aAW/BQIm3HK+sT+mq
	 Ko+WOe/DfiAPoToEiSis+yq+KJFuOPD2VHNgo47QLowCdbsCSmyaN3/XjjOugT+iVm7CF
	 pCORsCclKpUMlQsD+KAiCf/N5gR/oadQhxFqyYKCfNRejD0UJi0H4oRqeAeSKOjbUF2ZJ
	 fLAHLB2buBbtljaJhtHD9jPKZw4fzsm8tmRV90hEh53jIfj45wXT1ZwI5OdKDButTISwn
	 I7uQacbefuMx45xXVuqDKbc3+zgwiVKJI/l058LTSPjpCUv/nfPo/50KrphXUDVZb2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=Sz2RA4Ao;
	arc=none smtp.remote-ip=113.46.200.218
Received: from canpmsgout03.his.huawei.com (canpmsgout03.his.huawei.com [113.46.200.218])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CE17606A336
	for <kvmarm@lists.linux.dev>; Wed, 23 Dec 2026 03:30:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CE17606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=Sz2RA4Ao
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=HNrtk4AHrM379VUMc2W2tDdqvraijT9xCcVpm60v+/s=;
	b=Sz2RA4Aob32/IsLhRusZpZSN1U4PS9XwGvgDme8YLbQus0M1WwWcA/4Ei0QYnyu7u5FhhRsWE
	H5I0jJlBSSdv4DNsyFdeAYRr3vjz835CfVwd++EuE+snbpvqA6Th+/NKY2a1vR5L/+zMcu7yHxs
	cs5sR5sftj63eiW/NCpH8xE=
Received: from mail.maildlp.com (unknown [172.19.162.140])
	by canpmsgout03.his.huawei.com (SkyGuard) with ESMTPS id 4jvHWy34m7zpStH;
	Wed, 23 Dec 2026 11:28:30 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id 32C24202E6;
	Wed, 23 Dec 2026 11:30:22 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:30:19 +0800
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
Subject: [RFC PATCH 08/86] KVM: arm64: pvm: Switch the virtual SP_EL1 through SP_EL0
Date: Wed, 23 Dec 2026 11:28:16 +0800
Message-ID: <20261223032939.2588-9-jiangkunkun@huawei.com>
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

A guest returning to EL1h expects to use SP_EL1 and leave its
userspace stack pointer intact. In PVM both guest modes execute at
physical EL0, where hardware always uses SP_EL0 (Arm ARM, R_CNNQX).

Use the virtual mode in the vCPU context to select which stack pointer
to load into SP_EL0 on entry and where to save it on exit. On exit,
read the virtual mode before synchronizing PSTATE.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/kernel/asm-offsets.c |  1 +
 arch/arm64/kvm/hyp/pvm-switch.S | 37 +++++++++++++++++++++++++++++++--
 2 files changed, 36 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/kernel/asm-offsets.c b/arch/arm64/kernel/asm-offsets.c
index 953912b7ac5e..a450ec56d263 100644
--- a/arch/arm64/kernel/asm-offsets.c
+++ b/arch/arm64/kernel/asm-offsets.c
@@ -130,6 +130,7 @@ int main(void)
 	DEFINE(CPU_SPSR_EL2,	offsetof(struct kvm_cpu_context, sys_regs[SPSR_EL2]));
 	DEFINE(CPU_ESR_EL2,	offsetof(struct kvm_cpu_context, sys_regs[ESR_EL2]));
 	DEFINE(CPU_FAR_EL2,	offsetof(struct kvm_cpu_context, sys_regs[FAR_EL2]));
+	DEFINE(CPU_SP_EL1,	offsetof(struct kvm_cpu_context, sys_regs[SP_EL1]));
 #endif
 #ifdef CONFIG_CPU_PM
   DEFINE(CPU_CTX_SP,		offsetof(struct cpu_suspend_ctx, sp));
diff --git a/arch/arm64/kvm/hyp/pvm-switch.S b/arch/arm64/kvm/hyp/pvm-switch.S
index 5671b2558ca5..8b0cf1dd7232 100644
--- a/arch/arm64/kvm/hyp/pvm-switch.S
+++ b/arch/arm64/kvm/hyp/pvm-switch.S
@@ -17,6 +17,37 @@
 
 	.text
 
+/*
+ * Both guest modes use physical SP_EL0. The virtual mode in the vCPU
+ * context selects the guest's SP_EL1 for EL1h and SP_EL0 for EL0t.
+ */
+.macro pvm_restore_guest_sp ctxt, tmp
+	ldr	\tmp, [\ctxt, #(CPU_USER_PT_REGS + S_PSTATE)]
+	and	\tmp, \tmp, #(PSR_MODE_MASK | PSR_MODE32_BIT)
+	cmp	\tmp, #PSR_MODE_EL1h
+	b.ne	1f
+	ldr	\tmp, [\ctxt, #CPU_SP_EL1]
+	msr	sp_el0, \tmp
+	b	2f
+1:
+	restore_sp_el0 \ctxt, \tmp
+2:
+.endm
+
+/* Save the stack pointer before the exit handler changes the virtual mode. */
+.macro pvm_save_guest_sp ctxt, tmp
+	ldr	\tmp, [\ctxt, #(CPU_USER_PT_REGS + S_PSTATE)]
+	and	\tmp, \tmp, #(PSR_MODE_MASK | PSR_MODE32_BIT)
+	cmp	\tmp, #PSR_MODE_EL1h
+	b.ne	1f
+	mrs	\tmp, sp_el0
+	str	\tmp, [\ctxt, #CPU_SP_EL1]
+	b	2f
+1:
+	save_sp_el0 \ctxt, \tmp
+2:
+.endm
+
 /* x0: vcpu, x1-x17: scratch, x29: guest context. */
 SYM_FUNC_START(__pvm_guest_enter)
 	adr_this_cpu x1, kvm_hyp_ctxt, x2
@@ -37,7 +68,8 @@ alternative_else_nop_endif
 	set_loaded_vcpu x0, x1, x2
 	add	x29, x0, #VCPU_CONTEXT
 
-	restore_sp_el0 x29, x0
+	pvm_restore_guest_sp x29, x0
+
 	ldp	x0, x1,   [x29, #CPU_XREG_OFFSET(0)]
 	ldp	x2, x3,   [x29, #CPU_XREG_OFFSET(2)]
 	ldp	x4, x5,   [x29, #CPU_XREG_OFFSET(4)]
@@ -93,7 +125,8 @@ SYM_INNER_LABEL(__pvm_guest_exit, SYM_L_GLOBAL)
 	stp	x16, x17, [x1, #CPU_XREG_OFFSET(16)]
 	save_callee_saved_regs x1
 
-	save_sp_el0	x1, x2
+	pvm_save_guest_sp x1, x2
+
 	adr_this_cpu x2, kvm_hyp_ctxt, x3
 	restore_sp_el0 x2, x3
 	restore_callee_saved_regs x2
