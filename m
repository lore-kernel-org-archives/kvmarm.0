Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.218
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996701;
	b=QhCBpq7d8oQ0k/LAgYWZmrlkc3da3Qmpy4CoZMoZEe3NHKN26/OiVgMY6xc6TyKDxVXe
	 67G3vD0Ymup2CFbuFc0FhqZulolEMTpw7ruIs2rCtAuDc4tQWk9MJ6LowqD3Vc/SOXOT1
	 FLwyDvLD+Kls5uLrlfIfzKadJIwRBY4Uf10XycVzfzo736Zez85eBP4aQsOAMdv754jRp
	 m1vtttY+RPAPwfYEUu8Zl2QAa3ZKHYngaeHSamFPOFFMqwLERwnp4vme0+vJ1KI5sKA9f
	 /UTvD/1A0ljEZFdwQbHzF055Hkls92CMGrFdI//gYb5ry/4gVVrJ4DTMLWK6G0kEB8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996701;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=/PnzPpUnUFVgBP4vgJzP0fyWVCZhk6KWUFDApQUjwa8=;
	b=TZkIBpzjX0VV3R9CDqfwfVQOWQWzG5XhncDiil/1WP+XdD2YdHZDgEBHj2jJR2WQE445
	 HXf91/cUsk4EdZSNWum/ApUxmxRdEfLMjRj6Ycaa67u2eFPJOWk22nmUKpd7U39JOfDfh
	 C/dQv3nIyTWzAsK7anaqYeJEEYpC3LPr3zwX7VzeJdoCFg2BlSH4i89OBVXve2/OI84IR
	 ahPDreaR2csdbN9QT//bea8i86/MhBmnC+aGAHdts92JWY3Afo3P/rlt2Dky98H0196QF
	 LRLBhwfYjPfTBPb+P+TaIGdxjdW16CmMvrAvyMvazvuEBXJhQ0uRp6kACobQCVrEx7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=5fO10EnX;
	arc=none smtp.remote-ip=113.46.200.218
Received: from canpmsgout03.his.huawei.com (canpmsgout03.his.huawei.com [113.46.200.218])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22EFE606A333
	for <kvmarm@lists.linux.dev>; Wed, 23 Dec 2026 03:31:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22EFE606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=5fO10EnX
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=/PnzPpUnUFVgBP4vgJzP0fyWVCZhk6KWUFDApQUjwa8=;
	b=5fO10EnX0Z7ZC1KRDZL4aSAXKBdx9tkn2dAPe+8UyH4kkzMGJsceWVCMQBh9do3XCOICKKW7a
	WdikjuCJ0zUdmU2Osmv0WCIDHQGJP4x2OQooZBYg92mOH2+2M5hyorRaHBKbRj7HAREuQ91gvCj
	rrBaooY1Omz7MjLgRBlVr3c=
Received: from mail.maildlp.com (unknown [172.19.162.140])
	by canpmsgout03.his.huawei.com (SkyGuard) with ESMTPS id 4jvHYQ3632zpStt;
	Wed, 23 Dec 2026 11:29:46 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id 37FB2202E6;
	Wed, 23 Dec 2026 11:31:38 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:31:36 +0800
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
Subject: [RFC PATCH 43/86] KVM: arm64: pvm: Trace software timer expiry and IRQ line updates
Date: Wed, 23 Dec 2026 11:28:51 +0800
Message-ID: <20261223032939.2588-44-jiangkunkun@huawei.com>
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

From: Tong Lu <lutong14@huawei.com>

Loading a vCPU can update the timer IRQ line even if its level has not
changed. An IRQ line update alone does not indicate timer expiry.

Trace hrtimer expiry separately for running and blocked vCPUs. Record
the saved control and compare values on vCPU load and put. Trace the
decision to fire in rv_timer_emulate(). Reuse the common KVM timer IRQ
tracepoint for the PPI and its level.

Signed-off-by: Tong Lu <lutong14@huawei.com>
Co-developed-by: Haibin Wang <wanghaibin.wang@huawei.com>
Signed-off-by: Haibin Wang <wanghaibin.wang@huawei.com>
Co-developed-by: Kunkun Jiang <jiangkunkun@huawei.com>
Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/kvm/pvm/rv_timer.c |  14 +++++
 arch/arm64/kvm/pvm/trace_rv.h | 100 ++++++++++++++++++++++++++++++++++
 2 files changed, 114 insertions(+)
 create mode 100644 arch/arm64/kvm/pvm/trace_rv.h

diff --git a/arch/arm64/kvm/pvm/rv_timer.c b/arch/arm64/kvm/pvm/rv_timer.c
index 23952e01dd81..835e46f48b4d 100644
--- a/arch/arm64/kvm/pvm/rv_timer.c
+++ b/arch/arm64/kvm/pvm/rv_timer.c
@@ -20,9 +20,13 @@
 #include <kvm/arm_vgic.h>
 #include <kvm/arm_arch_timer.h>
 
+#include "../trace.h"
 #include "../vgic/vgic.h"
 #include "rv_timer.h"
 
+#define CREATE_TRACE_POINTS
+#include "trace_rv.h"
+
 #define vcpu_rv_timer(v)	((v)->arch.rv_timer_cpu)
 #define vcpu_rv_vtimer(v)	(&vcpu_rv_timer(v)->vtimer)
 
@@ -185,6 +189,7 @@ static enum hrtimer_restart kvm_hrtimer_expire(struct hrtimer *hrt)
 		return HRTIMER_RESTART;
 	}
 
+	trace_kvm_rv_timer_hrtimer_expire(vcpu->vcpu_id, false);
 	kvm_rv_timer_update_irq(vcpu, true, ctx);
 	return HRTIMER_NORESTART;
 }
@@ -217,6 +222,8 @@ void kvm_rv_timer_vcpu_load(struct kvm_vcpu *vcpu)
 				ctx);
 
 	rv_timer_emulate(ctx);
+
+	trace_kvm_rv_timer_load_state(ctx);
 }
 
 static enum hrtimer_restart kvm_bg_timer_expire(struct hrtimer *hrt)
@@ -239,6 +246,7 @@ static enum hrtimer_restart kvm_bg_timer_expire(struct hrtimer *hrt)
 		return HRTIMER_RESTART;
 	}
 
+	trace_kvm_rv_timer_hrtimer_expire(vcpu->vcpu_id, true);
 	kvm_vcpu_wake_up(vcpu);
 	return HRTIMER_NORESTART;
 }
@@ -268,6 +276,8 @@ void kvm_rv_timer_vcpu_put(struct kvm_vcpu *vcpu)
 	if (unlikely(!timer->enabled))
 		return;
 
+	trace_kvm_rv_timer_put_state(ctx);
+
 	/*
 	 * Cancel soft timer emulation, because the only case where we
 	 * need it after a vcpu_put is in the context of a sleeping VCPU, and
@@ -356,6 +366,8 @@ static void kvm_rv_timer_update_irq(struct kvm_vcpu *vcpu, bool new_level,
 
 	timer_ctx->irq.level = new_level;
 
+	trace_kvm_timer_update_irq(vcpu->vcpu_id, irq, new_level);
+
 	if (!userspace_irqchip(vcpu->kvm)) {
 		ret = kvm_vgic_inject_irq(vcpu->kvm, vcpu, irq, new_level,
 					  timer_ctx);
@@ -392,6 +404,8 @@ static void rv_timer_emulate(struct rv_timer_context *ctx)
 {
 	bool should_fire = kvm_rv_timer_should_fire(ctx);
 
+	trace_kvm_rv_timer_emulate(ctx, should_fire);
+
 	if (should_fire != ctx->irq.level)
 		kvm_rv_timer_update_irq(ctx->vcpu, should_fire, ctx);
 
diff --git a/arch/arm64/kvm/pvm/trace_rv.h b/arch/arm64/kvm/pvm/trace_rv.h
new file mode 100644
index 000000000000..3558c09407ac
--- /dev/null
+++ b/arch/arm64/kvm/pvm/trace_rv.h
@@ -0,0 +1,100 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#if !defined(_TRACE_RV_ARM64_KVM_H) || defined(TRACE_HEADER_MULTI_READ)
+#define _TRACE_RV_ARM64_KVM_H
+
+#include <linux/tracepoint.h>
+
+#include "rv_timer.h"
+
+#undef TRACE_SYSTEM
+#define TRACE_SYSTEM kvm
+
+TRACE_EVENT(kvm_rv_timer_put_state,
+	TP_PROTO(struct rv_timer_context *ctx),
+	TP_ARGS(ctx),
+
+	TP_STRUCT__entry(
+		__field(unsigned long, ctl)
+		__field(unsigned long long, cval)
+		__field(unsigned long, vcpu_id)
+	),
+
+	TP_fast_assign(
+		__entry->ctl			= rv_timer_get_ctl(ctx);
+		__entry->cval			= rv_timer_get_cval(ctx);
+		__entry->vcpu_id		= ctx->vcpu->vcpu_id;
+	),
+
+	TP_printk("   CTL: %#08lx CVAL: %#16llx vcpu: %lu",
+		  __entry->ctl,
+		  __entry->cval,
+		  __entry->vcpu_id)
+);
+
+TRACE_EVENT(kvm_rv_timer_load_state,
+	TP_PROTO(struct rv_timer_context *ctx),
+	TP_ARGS(ctx),
+
+	TP_STRUCT__entry(
+		__field(unsigned long, ctl)
+		__field(unsigned long long, cval)
+		__field(unsigned long, vcpu_id)
+	),
+
+	TP_fast_assign(
+		__entry->ctl			= rv_timer_get_ctl(ctx);
+		__entry->cval			= rv_timer_get_cval(ctx);
+		__entry->vcpu_id		= ctx->vcpu->vcpu_id;
+	),
+
+	TP_printk("CTL: %#08lx CVAL: %#16llx vcpu: %lu",
+		  __entry->ctl,
+		  __entry->cval,
+		  __entry->vcpu_id)
+);
+
+TRACE_EVENT(kvm_rv_timer_hrtimer_expire,
+	TP_PROTO(unsigned long vcpu_id, bool background),
+	TP_ARGS(vcpu_id, background),
+
+	TP_STRUCT__entry(
+		__field(unsigned long, vcpu_id)
+		__field(bool, background)
+	),
+
+	TP_fast_assign(
+		__entry->vcpu_id		= vcpu_id;
+		__entry->background	= background;
+	),
+
+	TP_printk("vcpu: %lu, background: %d",
+		  __entry->vcpu_id, __entry->background)
+);
+
+TRACE_EVENT(kvm_rv_timer_emulate,
+	TP_PROTO(struct rv_timer_context *ctx, bool should_fire),
+	TP_ARGS(ctx, should_fire),
+
+	TP_STRUCT__entry(
+		__field(unsigned long, vcpu_id)
+		__field(bool, should_fire)
+	),
+
+	TP_fast_assign(
+		__entry->vcpu_id		= ctx->vcpu->vcpu_id;
+		__entry->should_fire		= should_fire;
+	),
+
+	TP_printk("vcpu: %lu (should_fire: %d)",
+		  __entry->vcpu_id, __entry->should_fire)
+);
+
+#endif /* _TRACE_RV_ARM64_KVM_H */
+
+#undef TRACE_INCLUDE_PATH
+#define TRACE_INCLUDE_PATH ./pvm
+#undef TRACE_INCLUDE_FILE
+#define TRACE_INCLUDE_FILE trace_rv
+
+/* This part must be outside protection */
+#include <trace/define_trace.h>
