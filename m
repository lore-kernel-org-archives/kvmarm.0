Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.224
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996691;
	b=uqwKnamXoXMp5EC9lA9Ow48QTw2XvOe74/PirEp3T2kZoF/N+uglxXrCVVBGU5DYLiRp
	 hcW72SCEZCh1lvJs9Jh3J98hrqd++oiLPh5Gq3FHMPw157dcLXE58qghCZcdLjbvBwvlg
	 xFvO4uML5kiLMoQEqerUlykDRR7a99YymzEMawbdBN1TUpPlepweM7l1boPbFhDhFvCKu
	 Jn4n8j95tRtctXUcfi8Ndh8LoCg+7xpDhGhYEfwEhD1BDEcCEds//JkaNk0xGpcg1a5+G
	 uY9KPbSd+wV/QFU2sI2x+0aF3zDuUuwwmg40A9bs5x/52h167VQvrmMZqwFnCanJY4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996691;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=QnzJb2TW8Hsin4YtzWl0yaIuX0M7t6ZJyXDSncmsGxw=;
	b=D2QYBx11lrOB05bbXKY5m/bLn1moIKNVDOz0A2JFHUGWQPeRmr7qwMDkMRcKro0uZ0R4
	 I6zKZksSc9cJ4kc94tGdT99LsNcnnbJpvPxx9f1p6Cg6slO7Nc9GhDcC7EUWO7EAn36sd
	 bF1kZDhWpLl3JPjaldK7yzIR5F0IMSEN9hV4z9MCyIzqrpPEiDtl+DlEieR3b95fHF8e6
	 cgYs9KE57qXOeXf9aa7p5y4IKBMGjnzAGluVwA9to9KfheYQBKK2m4WuTup3wvLLLSssw
	 DYTfvfmfB75W3LTQI+2/SfGzANVdzfDTTRA1JP/e/YDjhGCzmcIy5k/LvRBRyxBD1iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=EufwTktq;
	arc=none smtp.remote-ip=113.46.200.224
Received: from canpmsgout09.his.huawei.com (canpmsgout09.his.huawei.com [113.46.200.224])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4104606A31A
	for <kvmarm@lists.linux.dev>; Wed, 23 Dec 2026 03:31:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4104606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=EufwTktq
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=QnzJb2TW8Hsin4YtzWl0yaIuX0M7t6ZJyXDSncmsGxw=;
	b=EufwTktqyH5OdD1HFalfvyAXsAk77mtNaSXt6wgKN6emWMQF6BfXtNhu38rUysJJ6V/MZe3bu
	h49SCy2qzjRMjKp2nyrV1ditxM/qjMH0iGPquPVh7TrH+mtgAvaK9pZAjDjrf2e18l+EyUGSC+a
	ulUiknPrWwvFRxhYlqxWAW8=
Received: from mail.maildlp.com (unknown [172.19.163.15])
	by canpmsgout09.his.huawei.com (SkyGuard) with ESMTPS id 4jvHYN3c50z1cyT5;
	Wed, 23 Dec 2026 11:29:44 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id 5F82640586;
	Wed, 23 Dec 2026 11:31:27 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:31:25 +0800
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
Subject: [RFC PATCH 38/86] KVM: arm64: pvm: Back the guest virtual timer with an hrtimer
Date: Wed, 23 Dec 2026 11:28:46 +0800
Message-ID: <20261223032939.2588-39-jiangkunkun@huawei.com>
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

An EL1 host cannot program CNTVOFF_EL2. Subtract a VM-wide offset from
the host clocksource reading so all vCPUs see the same counter epoch.

Back each vCPU's virtual timer with an hrtimer and bypass host timer
IRQ setup. Physical timer accesses refer to the same timer. On enable,
claim the virtual timer PPI (27 by default) and prevent further
changes to the VM's timer PPI configuration.

A TVAL write sets the compare value relative to the guest counter.
Sign-extend the low 32 bits before adding them to the count (DDI0487M.c
D24.10.30). Save only ENABLE and IMASK in the control register. Compute
ISTATUS by comparing the count directly with CVAL. This avoids
disturbing the fractional remainder used to schedule the hrtimer.

If a vCPU is preempted after cancelling the hrtimer, the load path can
rearm it before the guest's write to disable it takes effect. Disable
preemption across cancellation, the register update and reprogramming.

Allocate the timer context when creating the vCPU and unwind it on
failure. Cancel the hrtimer synchronously before resetting or
freeing its state.

Signed-off-by: Tong Lu <lutong14@huawei.com>
Co-developed-by: Haibin Wang <wanghaibin.wang@huawei.com>
Signed-off-by: Haibin Wang <wanghaibin.wang@huawei.com>
Co-developed-by: Kunkun Jiang <jiangkunkun@huawei.com>
Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/include/asm/kvm_host.h |   6 +
 arch/arm64/kvm/Makefile           |   2 +-
 arch/arm64/kvm/arch_timer.c       |  62 +++-
 arch/arm64/kvm/arm.c              |  17 +-
 arch/arm64/kvm/pvm/rv_timer.c     | 450 ++++++++++++++++++++++++++++++
 arch/arm64/kvm/pvm/rv_timer.h     |  73 +++++
 include/kvm/arm_arch_timer.h      |   2 +-
 7 files changed, 602 insertions(+), 10 deletions(-)
 create mode 100644 arch/arm64/kvm/pvm/rv_timer.c
 create mode 100644 arch/arm64/kvm/pvm/rv_timer.h

diff --git a/arch/arm64/include/asm/kvm_host.h b/arch/arm64/include/asm/kvm_host.h
index 03ca9fb96a8d..668fda057be4 100644
--- a/arch/arm64/include/asm/kvm_host.h
+++ b/arch/arm64/include/asm/kvm_host.h
@@ -512,6 +512,9 @@ struct kvm_arch {
 	/* Nested virtualization info */
 	struct dentry *debugfs_nv_dentry;
 #endif
+
+	/* PVM state */
+	u64 pvm_timer_offset;
 };
 
 struct kvm_vcpu_fault_info {
@@ -923,6 +926,8 @@ extern u64 kvm_nvhe_sym(hyp_cpu_logical_map)[NR_CPUS];
 
 struct vncr_tlb;
 
+struct rv_timer_cpu;
+
 struct kvm_vcpu_arch {
 	struct kvm_cpu_context ctxt;
 	const struct kvm_vcpu_ops *vcpu_ops;
@@ -1030,6 +1035,7 @@ struct kvm_vcpu_arch {
 	pid_t pid;
 
 	/* PVM state */
+	struct rv_timer_cpu *rv_timer_cpu;
 	/* Opcode handed from hyp to host for the current UNKNOWN exit. */
 	u32 trapped_insn;
 	bool trapped_insn_valid;
diff --git a/arch/arm64/kvm/Makefile b/arch/arm64/kvm/Makefile
index 8ab8f48beba0..6bbbbe4a27ea 100644
--- a/arch/arm64/kvm/Makefile
+++ b/arch/arm64/kvm/Makefile
@@ -27,7 +27,7 @@ kvm-y += arm.o mmu.o mmio.o psci.o hypercalls.o pvtime.o \
 	 vgic/vgic-v5.o vgic/vgic-v5-tables.o vgic/vgic-irs-v5.o \
 	 vgic-sys-reg-v5.o
 
-kvm-y += pvm/pvm.o pvm/exception.o pvm/vgic.o
+kvm-y += pvm/pvm.o pvm/exception.o pvm/vgic.o pvm/rv_timer.o
 
 kvm-$(CONFIG_HW_PERF_EVENTS)  += pmu-emul.o pmu.o
 kvm-$(CONFIG_ARM64_PTR_AUTH)  += pauth.o
diff --git a/arch/arm64/kvm/arch_timer.c b/arch/arm64/kvm/arch_timer.c
index b2c5ba499aa5..8fa9a12cecf1 100644
--- a/arch/arm64/kvm/arch_timer.c
+++ b/arch/arm64/kvm/arch_timer.c
@@ -21,6 +21,7 @@
 #include <kvm/arm_vgic.h>
 #include <kvm/arm_arch_timer.h>
 
+#include "pvm/rv_timer.h"
 #include "trace.h"
 
 static struct timecounter *timecounter;
@@ -213,6 +214,9 @@ static irqreturn_t kvm_arch_timer_handler(int irq, void *dev_id)
 	struct arch_timer_context *ctx;
 	struct timer_map map;
 
+	if (is_pvm_mode())
+		return IRQ_HANDLED;
+
 	/*
 	 * We may see a timer interrupt after vcpu_put() has been called which
 	 * sets the CPU's vcpu pointer to NULL, because even though the timer
@@ -414,6 +418,9 @@ static u64 kvm_timer_needs_notify(struct kvm_vcpu *vcpu)
 {
 	u64 v = vcpu->run->s.regs.device_irq_level;
 
+	if (is_pvm_mode())
+		return 0;
+
 	v ^= kvm_timer_pending(vcpu_vtimer(vcpu)) ? KVM_ARM_DEV_EL1_VTIMER : 0;
 	v ^= kvm_timer_pending(vcpu_ptimer(vcpu)) ? KVM_ARM_DEV_EL1_PTIMER : 0;
 
@@ -888,6 +895,11 @@ void kvm_timer_vcpu_load(struct kvm_vcpu *vcpu)
 	struct arch_timer_cpu *timer = vcpu_timer(vcpu);
 	struct timer_map map;
 
+	if (is_pvm_mode()) {
+		kvm_rv_timer_vcpu_load(vcpu);
+		return;
+	}
+
 	if (unlikely(!timer->enabled))
 		return;
 
@@ -923,6 +935,11 @@ void kvm_timer_vcpu_put(struct kvm_vcpu *vcpu)
 	struct arch_timer_cpu *timer = vcpu_timer(vcpu);
 	struct timer_map map;
 
+	if (is_pvm_mode()) {
+		kvm_rv_timer_vcpu_put(vcpu);
+		return;
+	}
+
 	if (unlikely(!timer->enabled))
 		return;
 
@@ -1016,6 +1033,9 @@ void kvm_timer_sync_user(struct kvm_vcpu *vcpu)
 {
 	struct arch_timer_cpu *timer = vcpu_timer(vcpu);
 
+	if (is_pvm_mode())
+		return;
+
 	if (unlikely(!timer->enabled))
 		return;
 
@@ -1028,6 +1048,11 @@ void kvm_timer_vcpu_reset(struct kvm_vcpu *vcpu)
 	struct arch_timer_cpu *timer = vcpu_timer(vcpu);
 	struct timer_map map;
 
+	if (is_pvm_mode()) {
+		kvm_rv_timer_vcpu_reset(vcpu);
+		return;
+	}
+
 	get_timer_map(vcpu, &map);
 
 	/*
@@ -1099,10 +1124,13 @@ static void timer_context_init(struct kvm_vcpu *vcpu, int timerid)
 	}
 }
 
-void kvm_timer_vcpu_init(struct kvm_vcpu *vcpu)
+int kvm_timer_vcpu_init(struct kvm_vcpu *vcpu)
 {
 	struct arch_timer_cpu *timer = vcpu_timer(vcpu);
 
+	if (is_pvm_mode())
+		return kvm_rv_timer_vcpu_init(vcpu);
+
 	for (int i = 0; i < NR_KVM_TIMERS; i++)
 		timer_context_init(vcpu, i);
 
@@ -1114,6 +1142,8 @@ void kvm_timer_vcpu_init(struct kvm_vcpu *vcpu)
 
 	hrtimer_setup(&timer->bg_timer, kvm_bg_timer_expire, CLOCK_MONOTONIC,
 		      HRTIMER_MODE_ABS_HARD);
+
+	return 0;
 }
 
 /*
@@ -1130,6 +1160,11 @@ void kvm_timer_init_vm(struct kvm *kvm)
 	for (int i = 0; i < NR_KVM_TIMERS; i++)
 		kvm->arch.timer_data.ppi[i] = get_vgic_ppi(kvm, default_ppi[i]);
 
+	if (is_pvm_mode()) {
+		kvm_rv_timer_init_vm(kvm);
+		return;
+	}
+
 	/*
 	 * Protected VMs don't allow the userspace to set counter offsets,
 	 * either set via counter register writes or the dedicated ioctls.
@@ -1142,6 +1177,9 @@ void kvm_timer_init_vm(struct kvm *kvm)
 
 void kvm_timer_cpu_up(void)
 {
+	if (is_pvm_mode())
+		return;
+
 	enable_percpu_irq(host_vtimer_irq, host_vtimer_irq_flags);
 	if (host_ptimer_irq)
 		enable_percpu_irq(host_ptimer_irq, host_ptimer_irq_flags);
@@ -1149,6 +1187,9 @@ void kvm_timer_cpu_up(void)
 
 void kvm_timer_cpu_down(void)
 {
+	if (is_pvm_mode())
+		return;
+
 	disable_percpu_irq(host_vtimer_irq);
 	if (host_ptimer_irq)
 		disable_percpu_irq(host_ptimer_irq);
@@ -1213,6 +1254,9 @@ u64 kvm_arm_timer_read_sysreg(struct kvm_vcpu *vcpu,
 	struct timer_map map;
 	u64 val;
 
+	if (is_pvm_mode())
+		return kvm_rv_timer_read_sysreg(vcpu, tmr, treg);
+
 	get_timer_map(vcpu, &map);
 	timer = vcpu_get_timer(vcpu, tmr);
 
@@ -1265,6 +1309,11 @@ void kvm_arm_timer_write_sysreg(struct kvm_vcpu *vcpu,
 	struct arch_timer_context *timer;
 	struct timer_map map;
 
+	if (is_pvm_mode()) {
+		kvm_rv_timer_write_sysreg(vcpu, tmr, treg, val);
+		return;
+	}
+
 	get_timer_map(vcpu, &map);
 	timer = vcpu_get_timer(vcpu, tmr);
 	if (timer == map.emul_vtimer || timer == map.emul_ptimer) {
@@ -1446,6 +1495,9 @@ int __init kvm_timer_hyp_init(bool has_gic)
 	struct arch_timer_kvm_info *info;
 	int err;
 
+	if (is_pvm_mode())
+		return 0;
+
 	info = arch_timer_get_kvm_info();
 	timecounter = &info->timecounter;
 
@@ -1524,6 +1576,11 @@ void kvm_timer_vcpu_terminate(struct kvm_vcpu *vcpu)
 {
 	struct arch_timer_cpu *timer = vcpu_timer(vcpu);
 
+	if (is_pvm_mode()) {
+		kvm_rv_timer_vcpu_terminate(vcpu);
+		return;
+	}
+
 	soft_timer_cancel(&timer->bg_timer);
 }
 
@@ -1596,6 +1653,9 @@ int kvm_timer_enable(struct kvm_vcpu *vcpu)
 	struct timer_map map;
 	int ret;
 
+	if (is_pvm_mode())
+		return kvm_rv_timer_enable(vcpu);
+
 	if (timer->enabled)
 		return 0;
 
diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
index 1824bd4571f7..81f0dfae069f 100644
--- a/arch/arm64/kvm/arm.c
+++ b/arch/arm64/kvm/arm.c
@@ -584,7 +584,9 @@ int kvm_arch_vcpu_create(struct kvm_vcpu *vcpu)
 	vcpu->arch.mmu_page_cache.gfp_zero = __GFP_ZERO;
 
 	/* Set up the timer */
-	kvm_timer_vcpu_init(vcpu);
+	err = kvm_timer_vcpu_init(vcpu);
+	if (err)
+		return err;
 
 	kvm_pmu_vcpu_init(vcpu);
 
@@ -601,15 +603,16 @@ int kvm_arch_vcpu_create(struct kvm_vcpu *vcpu)
 	kvm_destroy_mpidr_data(vcpu->kvm);
 
 	err = kvm_vgic_vcpu_init(vcpu);
-	if (err) {
-		kvm_vgic_vcpu_destroy(vcpu);
-		return err;
-	}
+	if (err)
+		goto err_destroy_vgic;
 
 	err = kvm_share_hyp(vcpu, vcpu + 1);
-	if (err)
-		kvm_vgic_vcpu_destroy(vcpu);
+	if (!err)
+		return 0;
 
+err_destroy_vgic:
+	kvm_timer_vcpu_terminate(vcpu);
+	kvm_vgic_vcpu_destroy(vcpu);
 	return err;
 }
 
diff --git a/arch/arm64/kvm/pvm/rv_timer.c b/arch/arm64/kvm/pvm/rv_timer.c
new file mode 100644
index 000000000000..8a29e523f8f8
--- /dev/null
+++ b/arch/arm64/kvm/pvm/rv_timer.c
@@ -0,0 +1,450 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (C) 2026 Huawei Technologies Co., Ltd.
+ * Author: Haibin Wang <wanghaibin.wang@huawei.com>
+ */
+
+#include <linux/cpu.h>
+#include <linux/kvm.h>
+#include <linux/kvm_host.h>
+#include <linux/interrupt.h>
+#include <linux/irq.h>
+#include <linux/slab.h>
+#include <linux/uaccess.h>
+
+#include <clocksource/arm_arch_timer.h>
+#include <asm/kvm_emulate.h>
+#include <asm/kvm_hyp.h>
+
+#include <kvm/arm_vgic.h>
+#include <kvm/arm_arch_timer.h>
+
+#include "../vgic/vgic.h"
+#include "rv_timer.h"
+
+#define vcpu_rv_timer(v)	((v)->arch.rv_timer_cpu)
+#define vcpu_rv_vtimer(v)	(&vcpu_rv_timer(v)->vtimer)
+
+static void kvm_rv_timer_update_irq(struct kvm_vcpu *vcpu, bool new_level,
+				    struct rv_timer_context *timer_ctx);
+static bool kvm_rv_timer_should_fire(struct rv_timer_context *timer_ctx);
+static void rv_timer_emulate(struct rv_timer_context *ctx);
+
+static struct timecounter *timecounter;
+
+/*
+ * Also called from the PVM hyp counter fast path with interrupts masked.
+ * Keep this reader and its counter/offset callees non-sleeping and safe
+ * in that context; do not add locking or tracing without auditing callers.
+ */
+static u64 rv_counter_read(void)
+{
+	/*
+	 * Use the architected clocksource selected by the L1 timer driver.
+	 * In the current PVM L1 this is CNTVCT, with the required access
+	 * ordering and any architected counter workarounds applied.
+	 */
+	return timecounter->cc->read(timecounter->cc);
+}
+
+static u64 rv_timer_get_offset(struct rv_timer_context *ctxt)
+{
+	u64 offset = 0;
+
+	if (!ctxt)
+		return 0;
+
+	if (ctxt->offset.vm_offset)
+		offset += READ_ONCE(*ctxt->offset.vm_offset);
+
+	return offset;
+}
+
+static u64 kvm_rv_timer_compute_delta(struct rv_timer_context *timer_ctx);
+
+static void soft_timer_start(struct hrtimer *hrt, u64 ns)
+{
+	hrtimer_start(hrt, ktime_add_ns(ktime_get(), ns),
+		      HRTIMER_MODE_ABS_HARD);
+}
+
+static void soft_timer_cancel(struct hrtimer *hrt)
+{
+	hrtimer_cancel(hrt);
+}
+
+u32 rv_timer_get_ctl(struct rv_timer_context *ctxt)
+{
+	struct kvm_vcpu *vcpu = ctxt->vcpu;
+
+	return __vcpu_sys_reg(vcpu, CNTV_CTL_EL0);
+}
+
+u64 rv_timer_get_cval(struct rv_timer_context *ctxt)
+{
+	struct kvm_vcpu *vcpu = ctxt->vcpu;
+
+	return __vcpu_sys_reg(vcpu, CNTV_CVAL_EL0);
+}
+
+static u64 read_rv_timer_ctl(struct rv_timer_context *timer)
+{
+	/*
+	 * ISTATUS reflects the timer condition independently of IMASK.
+	 * It is UNKNOWN when ENABLE is clear, so use the same comparison
+	 * in both cases (DDI0487M.c D24.10.28, CNTV_CTL_EL0.ISTATUS).
+	 */
+	u32 ctl = rv_timer_get_ctl(timer);
+
+	if (rv_timer_get_cval(timer) <= rv_counter_read() - rv_timer_get_offset(timer))
+		ctl |= ARCH_TIMER_CTRL_IT_STAT;
+
+	return ctl;
+}
+
+static void rv_timer_set_ctl(struct rv_timer_context *ctxt, u32 ctl)
+{
+	struct kvm_vcpu *vcpu = ctxt->vcpu;
+
+	__vcpu_assign_sys_reg(vcpu, CNTV_CTL_EL0, ctl);
+}
+
+static void rv_timer_set_cval(struct rv_timer_context *ctxt, u64 cval)
+{
+	struct kvm_vcpu *vcpu = ctxt->vcpu;
+
+	__vcpu_assign_sys_reg(vcpu, CNTV_CVAL_EL0, cval);
+}
+
+static enum hrtimer_restart kvm_hrtimer_expire(struct hrtimer *hrt)
+{
+	struct rv_timer_context *ctx;
+	struct kvm_vcpu *vcpu;
+	u64 ns;
+
+	ctx = container_of(hrt, struct rv_timer_context, hrtimer);
+	vcpu = ctx->vcpu;
+
+	/*
+	 * Check that the timer has really expired from the guest's
+	 * PoV (NTP on the host may have forced it to expire
+	 * early). If not ready, schedule for a later time.
+	 */
+	ns = kvm_rv_timer_compute_delta(ctx);
+	if (unlikely(ns)) {
+		hrtimer_forward_now(hrt, ns_to_ktime(ns));
+		return HRTIMER_RESTART;
+	}
+
+	kvm_rv_timer_update_irq(vcpu, true, ctx);
+	return HRTIMER_NORESTART;
+}
+
+void kvm_rv_timer_vcpu_load(struct kvm_vcpu *vcpu)
+{
+	struct rv_timer_cpu *timer = vcpu_rv_timer(vcpu);
+	struct rv_timer_context *ctx = vcpu_rv_vtimer(vcpu);
+
+	if (unlikely(!timer->enabled))
+		return;
+
+	/*
+	 * Update the timer output so that it is likely to match the
+	 * state we're about to restore. If the timer expires between
+	 * this point and the register restoration, we'll take the
+	 * interrupt anyway.
+	 */
+	kvm_rv_timer_update_irq(vcpu,
+				kvm_rv_timer_should_fire(ctx),
+				ctx);
+
+	rv_timer_emulate(ctx);
+}
+
+void kvm_rv_timer_vcpu_put(struct kvm_vcpu *vcpu)
+{
+	struct rv_timer_cpu *timer = vcpu_rv_timer(vcpu);
+	struct rv_timer_context *ctx = vcpu_rv_vtimer(vcpu);
+
+	if (unlikely(!timer->enabled))
+		return;
+
+	soft_timer_cancel(&ctx->hrtimer);
+}
+
+static inline bool userspace_irqchip(struct kvm *kvm)
+{
+	return unlikely(!irqchip_in_kernel(kvm));
+}
+
+static u64 kvm_counter_compute_delta(struct rv_timer_context *timer_ctx,
+				     u64 val)
+{
+	u64 now = rv_counter_read() - rv_timer_get_offset(timer_ctx);
+
+	if (now < val) {
+		u64 ns;
+
+		ns = cyclecounter_cyc2ns(timecounter->cc,
+					 val - now,
+					 timecounter->mask,
+					 &timer_ctx->ns_frac);
+		return ns;
+	}
+
+	return 0;
+}
+
+static u64 kvm_rv_timer_compute_delta(struct rv_timer_context *timer_ctx)
+{
+	return kvm_counter_compute_delta(timer_ctx, rv_timer_get_cval(timer_ctx));
+}
+
+static void kvm_rv_timer_update_irq(struct kvm_vcpu *vcpu, bool new_level,
+				    struct rv_timer_context *timer_ctx)
+{
+	u32 irq = vcpu->kvm->arch.timer_data.ppi[TIMER_VTIMER];
+	int ret;
+
+	timer_ctx->irq.level = new_level;
+
+	if (!userspace_irqchip(vcpu->kvm)) {
+		ret = kvm_vgic_inject_irq(vcpu->kvm, vcpu, irq, new_level,
+					  timer_ctx);
+
+		WARN_ON(ret);
+	}
+}
+
+static bool kvm_rv_timer_irq_can_fire(struct rv_timer_context *timer_ctx)
+{
+	return timer_ctx &&
+		((rv_timer_get_ctl(timer_ctx) &
+		  (ARCH_TIMER_CTRL_IT_MASK | ARCH_TIMER_CTRL_ENABLE)) == ARCH_TIMER_CTRL_ENABLE);
+}
+
+static bool kvm_rv_timer_should_fire(struct rv_timer_context *timer_ctx)
+{
+	u64 cval, now;
+
+	if (!timer_ctx)
+		return false;
+
+	if (!kvm_rv_timer_irq_can_fire(timer_ctx))
+		return false;
+
+	cval = rv_timer_get_cval(timer_ctx);
+	now = rv_counter_read() - rv_timer_get_offset(timer_ctx);
+
+	return cval <= now;
+}
+
+/* Only called for a fully emulated timer */
+static void rv_timer_emulate(struct rv_timer_context *ctx)
+{
+	bool should_fire = kvm_rv_timer_should_fire(ctx);
+
+	if (should_fire != ctx->irq.level)
+		kvm_rv_timer_update_irq(ctx->vcpu, should_fire, ctx);
+
+	/*
+	 * If the timer can fire now, we don't need to have a soft timer
+	 * scheduled for the future.  If the timer cannot fire at all,
+	 * then we also don't need a soft timer.
+	 */
+	if (should_fire || !kvm_rv_timer_irq_can_fire(ctx))
+		return;
+
+	soft_timer_start(&ctx->hrtimer, kvm_rv_timer_compute_delta(ctx));
+}
+
+static u64 kvm_rv_timer_read(struct kvm_vcpu *vcpu,
+			     struct rv_timer_context *timer,
+			     enum kvm_arch_timer_regs treg)
+{
+	u64 val;
+
+	switch (treg) {
+	case TIMER_REG_TVAL:
+		val = rv_timer_get_cval(timer) - rv_counter_read() + rv_timer_get_offset(timer);
+		val = lower_32_bits(val);
+		break;
+
+	case TIMER_REG_CTL:
+		val = read_rv_timer_ctl(timer);
+		break;
+
+	case TIMER_REG_CVAL:
+		val = rv_timer_get_cval(timer);
+		break;
+
+	case TIMER_REG_CNT:
+		val = rv_counter_read() - rv_timer_get_offset(timer);
+		break;
+
+	default:
+		WARN_ON_ONCE(1);
+		return 0;
+	}
+
+	return val;
+}
+
+/*
+ * Only the virtual timer is implemented. Physical timer accesses are
+ * compatibility aliases of this same state, not an independent timer.
+ * Userspace enumerates the virtual timer state for save and restore.
+ */
+u64 kvm_rv_timer_read_sysreg(struct kvm_vcpu *vcpu,
+			     enum kvm_arch_timers tmr,
+			     enum kvm_arch_timer_regs treg)
+{
+	struct rv_timer_context *timer;
+
+	WARN_ON_ONCE(tmr != TIMER_VTIMER && tmr != TIMER_PTIMER);
+	timer = vcpu_rv_vtimer(vcpu);
+
+	return kvm_rv_timer_read(vcpu, timer, treg);
+}
+
+static void kvm_rv_timer_write(struct kvm_vcpu *vcpu,
+			       struct rv_timer_context *timer,
+			       enum kvm_arch_timer_regs treg,
+			       u64 val)
+{
+	switch (treg) {
+	case TIMER_REG_TVAL:
+		rv_timer_set_cval(timer, rv_counter_read() -
+				  rv_timer_get_offset(timer) + (s32)val);
+		break;
+
+	case TIMER_REG_CTL:
+		rv_timer_set_ctl(timer, val & (ARCH_TIMER_CTRL_ENABLE | ARCH_TIMER_CTRL_IT_MASK));
+		break;
+
+	case TIMER_REG_CVAL:
+		rv_timer_set_cval(timer, val);
+		break;
+
+	default:
+		WARN_ON_ONCE(1);
+		return;
+	}
+}
+
+void kvm_rv_timer_write_sysreg(struct kvm_vcpu *vcpu,
+			       enum kvm_arch_timers tmr,
+			       enum kvm_arch_timer_regs treg,
+			       u64 val)
+{
+	struct rv_timer_context *timer;
+
+	WARN_ON_ONCE(tmr != TIMER_VTIMER && tmr != TIMER_PTIMER);
+	timer = vcpu_rv_vtimer(vcpu);
+
+	/* Keep vCPU load and put from rearming the timer with old state. */
+	guard(preempt)();
+	soft_timer_cancel(&timer->hrtimer);
+	kvm_rv_timer_write(vcpu, timer, treg, val);
+	rv_timer_emulate(timer);
+}
+
+int kvm_rv_timer_vcpu_reset(struct kvm_vcpu *vcpu)
+{
+	struct rv_timer_cpu *timer = vcpu_rv_timer(vcpu);
+	struct rv_timer_context *ctx = vcpu_rv_vtimer(vcpu);
+
+	soft_timer_cancel(&ctx->hrtimer);
+
+	/*
+	 * The bits in CNTV_CTL are architecturally reset to UNKNOWN for ARMv8
+	 * and to 0 for ARMv7.  We provide an implementation that always
+	 * resets the timer to be disabled and unmasked and is compliant with
+	 * the ARMv7 architecture.
+	 */
+	rv_timer_set_ctl(ctx, 0);
+
+	if (timer->enabled)
+		kvm_rv_timer_update_irq(vcpu, false, ctx);
+
+	return 0;
+}
+
+int kvm_rv_timer_enable(struct kvm_vcpu *vcpu)
+{
+	struct rv_timer_cpu *timer = vcpu_rv_timer(vcpu);
+	struct kvm *kvm = vcpu->kvm;
+	u32 irq;
+
+	if (timer->enabled)
+		return 0;
+	if (!kvm_has_gicv3(kvm))
+		return -EINVAL;
+
+	guard(mutex)(&kvm->arch.config_lock);
+
+	irq = kvm->arch.timer_data.ppi[TIMER_VTIMER];
+	if (kvm_vgic_set_owner(vcpu, irq, &timer->vtimer))
+		return -EINVAL;
+
+	set_bit(KVM_ARCH_FLAG_TIMER_PPIS_IMMUTABLE, &kvm->arch.flags);
+	timer->enabled = true;
+
+	return 0;
+}
+
+void kvm_rv_timer_vcpu_terminate(struct kvm_vcpu *vcpu)
+{
+	struct rv_timer_cpu *timer = vcpu_rv_timer(vcpu);
+
+	soft_timer_cancel(&vcpu_rv_vtimer(vcpu)->hrtimer);
+	kfree(timer);
+	vcpu->arch.rv_timer_cpu = NULL;
+}
+
+static void rv_timer_context_init(struct kvm_vcpu *vcpu)
+{
+	struct rv_timer_context *ctxt = vcpu_rv_vtimer(vcpu);
+	struct kvm *kvm = vcpu->kvm;
+
+	ctxt->vcpu = vcpu;
+	ctxt->offset.vm_offset = &kvm->arch.pvm_timer_offset;
+
+	hrtimer_setup(&ctxt->hrtimer, kvm_hrtimer_expire, CLOCK_MONOTONIC,
+		      HRTIMER_MODE_ABS_HARD);
+}
+
+int kvm_rv_timer_vcpu_init(struct kvm_vcpu *vcpu)
+{
+	struct rv_timer_cpu *timer;
+
+	timer = kzalloc_obj(*timer, GFP_KERNEL_ACCOUNT);
+	if (!timer)
+		return -ENOMEM;
+	vcpu->arch.rv_timer_cpu = timer;
+
+	rv_timer_context_init(vcpu);
+
+	return 0;
+}
+
+void kvm_rv_timer_init_vm(struct kvm *kvm)
+{
+	/* All vCPUs share one counter epoch, initialized only once. */
+	kvm->arch.pvm_timer_offset = rv_counter_read();
+}
+
+int __init kvm_rv_timer_hyp_init(void)
+{
+	struct arch_timer_kvm_info *info;
+
+	info = arch_timer_get_kvm_info();
+	timecounter = &info->timecounter;
+
+	if (!timecounter->cc) {
+		kvm_err("pvm: uninitialized timer timecounter\n");
+		return -ENODEV;
+	}
+
+	return 0;
+}
diff --git a/arch/arm64/kvm/pvm/rv_timer.h b/arch/arm64/kvm/pvm/rv_timer.h
new file mode 100644
index 000000000000..17dc9f45bb36
--- /dev/null
+++ b/arch/arm64/kvm/pvm/rv_timer.h
@@ -0,0 +1,73 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (C) 2026 Huawei Technologies Co., Ltd.
+ * Author: Haibin Wang <wanghaibin.wang@huawei.com>
+ */
+
+#ifndef __ARM64_KVM_PVM_RV_TIMER_H__
+#define __ARM64_KVM_PVM_RV_TIMER_H__
+
+#include <linux/clocksource.h>
+#include <linux/hrtimer.h>
+#include <linux/init.h>
+
+#include <kvm/arm_arch_timer.h>
+
+struct kvm;
+struct kvm_vcpu;
+
+struct rv_timer_offset {
+	/*
+	 * If set, pointer to one of the offsets in the kvm's offset
+	 * structure. If NULL, assume a zero offset.
+	 */
+	u64	*vm_offset;
+};
+
+struct rv_timer_context {
+	struct kvm_vcpu			*vcpu;
+
+	/* Host hrtimer backing the virtual timer. */
+	struct hrtimer			hrtimer;
+	u64				ns_frac;
+
+	/* Offset for this counter/timer */
+	struct rv_timer_offset		offset;
+
+	/* Output level of the timer IRQ */
+	struct {
+		bool			level;
+	} irq;
+};
+
+struct rv_timer_cpu {
+	struct rv_timer_context vtimer;
+
+	/* Is the timer enabled */
+	bool			enabled;
+};
+
+int __init kvm_rv_timer_hyp_init(void);
+
+void kvm_rv_timer_init_vm(struct kvm *kvm);
+int kvm_rv_timer_vcpu_init(struct kvm_vcpu *vcpu);
+int kvm_rv_timer_enable(struct kvm_vcpu *vcpu);
+void kvm_rv_timer_vcpu_terminate(struct kvm_vcpu *vcpu);
+int kvm_rv_timer_vcpu_reset(struct kvm_vcpu *vcpu);
+
+u64 kvm_rv_timer_read_sysreg(struct kvm_vcpu *vcpu,
+			     enum kvm_arch_timers tmr,
+			     enum kvm_arch_timer_regs treg);
+void kvm_rv_timer_write_sysreg(struct kvm_vcpu *vcpu,
+			       enum kvm_arch_timers tmr,
+			       enum kvm_arch_timer_regs treg,
+			       u64 val);
+
+void kvm_rv_timer_vcpu_load(struct kvm_vcpu *vcpu);
+void kvm_rv_timer_vcpu_put(struct kvm_vcpu *vcpu);
+
+/* Needed for tracing */
+u32 rv_timer_get_ctl(struct rv_timer_context *ctxt);
+u64 rv_timer_get_cval(struct rv_timer_context *ctxt);
+
+#endif
diff --git a/include/kvm/arm_arch_timer.h b/include/kvm/arm_arch_timer.h
index 80f96ea59f1a..80368b680046 100644
--- a/include/kvm/arm_arch_timer.h
+++ b/include/kvm/arm_arch_timer.h
@@ -95,7 +95,7 @@ struct arch_timer_cpu {
 int __init kvm_timer_hyp_init(bool has_gic);
 int kvm_timer_enable(struct kvm_vcpu *vcpu);
 void kvm_timer_vcpu_reset(struct kvm_vcpu *vcpu);
-void kvm_timer_vcpu_init(struct kvm_vcpu *vcpu);
+int kvm_timer_vcpu_init(struct kvm_vcpu *vcpu);
 void kvm_timer_sync_nested(struct kvm_vcpu *vcpu);
 void kvm_timer_sync_user(struct kvm_vcpu *vcpu);
 bool kvm_timer_should_notify_user(struct kvm_vcpu *vcpu);
