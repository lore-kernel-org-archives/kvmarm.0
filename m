Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797652911;
	b=FRFU7ztZvm/mOOevmvi75gj5UtyScXpTqYd+1X+eKuFrlGeZwr0qiiliu+WN0WbA8mEz
	 ++6OXnZZScZwn93P0nqM5umP1mg3sXfQelwKPOnkWAox/zPTmeg2m5Rg0VHw4SK2o9fWg
	 ZRbHplvBNiuFvAiH4fCtLHBasswlJXhqEhf4OH5mqrDFn+zX87k1QnBaxVgEgbmi0z/Zf
	 Jz1+zBRnBykebh+xCYsIbEmooNk/qiuQoaFO/XWYtNKGaleZSAIAQpIiOhX83QnXYg6T4
	 eVx7SIMcvnlXre8EYhe+kogGfVYT8+weTVE9xKr8wi8qdo0knW+oAF/4HJFTTJ8MQHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797652911;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=h/3yaOU78YoIy6gpqr039YZkpy1dsvFmQ3AJPaQxF10=;
	b=yqLCWFyHQIKNqnTr1KmeWR1Bx4pj6+cYaGMAL2lMzPJIR7AAavqL/LDqakR+ceTdUnMj
	 ZdCiicx2ISqVj2SR3V2YlSkUTj5kEXUUedNoGch9Pxxy9AnOTeKNgs6I+OWYBY+lxMU42
	 OxQcBC/HEHD0Eq54CrBjpKQ5H67ejkYnGgf3FI0Jcxu/QuE34zkJ1lREuRIQbyR1+1ga6
	 vCSphPyS9VlJSlppi+bALcF2KjiLFxMOQe6YDV5U1IH31QUkMugyHlyQIHio112oaJayP
	 +qtBclxWWG8z4Ub3eeHf/vzfLTuP1xcL246YPkmZ/Fpj4cUEz3GVON7lcO2b6d1ZRQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="Xj0l0K/q";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 857C7606A32D
	for <kvmarm@lists.linux.dev>; Sat, 19 Dec 2026 04:01:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 857C7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Xj0l0K/q
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 9284F1576;
	Fri, 18 Dec 2026 20:01:46 -0800 (PST)
Received: from entos-yitian-01.Arm.com (unknown [10.168.197.87])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 05B233F86F;
	Fri, 18 Dec 2026 20:01:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797652909; bh=aac71q+1y/EfXgct0W+npi3Ml7wrAE1SX4vaz0ezCM8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Xj0l0K/qJe6W2/567igbHTtm65+oshWrSTxut1F/wzm1odRx05M5mw8TQoR33Gkre
	 4VR3emb8ptu8teGyAntA4IMDcyIel5OiW05Xm5Rf/dzUtzV+chINctTaF2rcIoCTsY
	 6DWgQL7huZxwAojcNqv0UTXWbSMhbh/ZvBUqosOU=
From: Jia He <justin.he@arm.com>
To: Marc Zyngier <maz@kernel.org>,
	kvmarm@lists.linux.dev
Cc: linux-arm-kernel@lists.infradead.org,
	kvm@vger.kernel.org,
	Oliver Upton <oupton@kernel.org>,
	Sascha Bischoff <sascha.bischoff@arm.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Fuad Tabba <tabba@google.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	nd@arm.com
Subject: Re: [PATCH 0/8] KVM: arm64: vgic: Rework WFI entry/exit (and a bit more)
Date: Sat, 19 Dec 2026 04:01:23 +0000
Message-Id: <20261219040123.4181308-1-justin.he@arm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218145455.3631025-1-maz@kernel.org>
References: <20261218145455.3631025-1-maz@kernel.org>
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

Hi Marc,

I gave this series a spin on a GICv4.1 host and the GICv5 FVP with
PROVE_LOCKING. The suspend signal issue and the GICv5 WFI hang from the
earlier branch are both gone, and the lockdep, timer, and WFI wakeup
tests all pass.

Tested-by: Jia He <justin.he@arm.com>

Here is the reworked GICv4.1 WFI selftest.

Thanks,
Justin (Jia He)

------------------------ >8 ------------------------

Subject: [PATCH] KVM: arm64: selftests: Add GICv4.1 WFI direct vSGI wakeup
 test

Check that a GICv4.1 vCPU blocked in WFI with Group 1 disabled wakes up
when another vCPU re-enables Group 1 at the distributor and sends a
direct vSGI.

Disable halt-polling for the VM with KVM_CAP_HALT_POLL, pin a spinner
thread onto vCPU 0's CPU so WFI traps, and wait for wfi_exit_stat and
blocking before vCPU 1 re-enables Group 1 and sends the SGI.

Signed-off-by: Jia He <justin.he@arm.com>
---
 tools/testing/selftests/kvm/Makefile.kvm      |   1 +
 .../testing/selftests/kvm/arm64/vgic_v4_wfi.c | 249 ++++++++++++++++++
 2 files changed, 250 insertions(+)
 create mode 100644 tools/testing/selftests/kvm/arm64/vgic_v4_wfi.c

diff --git a/tools/testing/selftests/kvm/Makefile.kvm b/tools/testing/selftests/kvm/Makefile.kvm
index b109eb4cc0e5..a15648076fba 100644
--- a/tools/testing/selftests/kvm/Makefile.kvm
+++ b/tools/testing/selftests/kvm/Makefile.kvm
@@ -197,6 +197,7 @@ TEST_GEN_PROGS_arm64 += arm64/stage2_block_transitions
 TEST_GEN_PROGS_arm64 += arm64/vcpu_width_config
 TEST_GEN_PROGS_arm64 += arm64/vgic_init
 TEST_GEN_PROGS_arm64 += arm64/vgic_irq
+TEST_GEN_PROGS_arm64 += arm64/vgic_v4_wfi
 TEST_GEN_PROGS_arm64 += arm64/vgic_its_save
 TEST_GEN_PROGS_arm64 += arm64/vgic_lpi_stress
 TEST_GEN_PROGS_arm64 += arm64/vgic_v5
diff --git a/tools/testing/selftests/kvm/arm64/vgic_v4_wfi.c b/tools/testing/selftests/kvm/arm64/vgic_v4_wfi.c
new file mode 100644
index 000000000000..3b83f75af7ab
--- /dev/null
+++ b/tools/testing/selftests/kvm/arm64/vgic_v4_wfi.c
@@ -0,0 +1,249 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * vgic_v4_wfi - verify that a GICv4.1 vCPU blocked in WFI with Group 1
+ * disabled wakes up when another vCPU re-enables Group 1 at the
+ * distributor and sends a direct vSGI.
+ */
+#define _GNU_SOURCE
+#include <errno.h>
+#include <pthread.h>
+#include <sched.h>
+#include <time.h>
+#include <unistd.h>
+#include <linux/sizes.h>
+
+#include "kvm_util.h"
+#include "delay.h"
+#include "gic.h"
+#include "gic_v3.h"
+#include "vgic.h"
+#include "ucall.h"
+#include "kselftest.h"
+
+#define SGI_ID			1
+#define ROUNDS			5
+#define RELOAD_WAIT_US		10000
+#define SYNC_DIST_DISABLED	1
+
+static int stage;
+static bool spinner_ready;
+static bool stop_spinner;
+
+static void guest_code(void)
+{
+	gic_init(GIC_V3, 2);
+
+	if (guest_get_vcpuid() == 0) {
+		u32 intid;
+
+		local_irq_disable();
+		gic_irq_enable(SGI_ID);
+		WRITE_ONCE(stage, 1);
+
+		while (READ_ONCE(stage) < 2)
+			cpu_relax();
+
+		while ((intid = gic_get_and_ack_irq()) == IAR_SPURIOUS)
+			wfi();
+
+		GUEST_ASSERT_EQ(intid, SGI_ID);
+		gic_set_eoi(intid);
+	} else {
+		u32 ctlr, val;
+
+		while (READ_ONCE(stage) < 1)
+			cpu_relax();
+
+		/* Enable direct vSGIs with Group 1 disabled */
+		ctlr = readl(GICD_BASE_GVA + GICD_CTLR);
+		val = (ctlr & ~GICD_CTLR_ENABLE_SS_G1) | GICD_CTLR_nASSGIreq;
+		writel(val, GICD_BASE_GVA + GICD_CTLR);
+		val = readl(GICD_BASE_GVA + GICD_CTLR);
+		GUEST_ASSERT((val & GICD_CTLR_nASSGIreq) &&
+			     !(val & GICD_CTLR_ENABLE_SS_G1));
+
+		WRITE_ONCE(stage, 2);
+		GUEST_SYNC(SYNC_DIST_DISABLED);
+
+		writel(ctlr | GICD_CTLR_nASSGIreq | GICD_CTLR_ENABLE_SS_G1,
+		       GICD_BASE_GVA + GICD_CTLR);
+		val = readl(GICD_BASE_GVA + GICD_CTLR);
+		GUEST_ASSERT((val & GICD_CTLR_nASSGIreq) &&
+			     (val & GICD_CTLR_ENABLE_SS_G1));
+
+		udelay(RELOAD_WAIT_US);
+		write_sysreg(((u64)SGI_ID << ICC_SGI1R_SGI_ID_SHIFT) | 1,
+			     icc_sgi1r_el1);
+		isb();
+	}
+
+	GUEST_DONE();
+}
+
+struct vcpu_thread_args {
+	struct kvm_vcpu *vcpu;
+	struct kvm_vcpu *target;
+	int cpu;
+};
+
+static void *spinner_fn(void *arg)
+{
+	pin_self_to_cpu(*(int *)arg);
+	WRITE_ONCE(spinner_ready, true);
+	while (!READ_ONCE(stop_spinner))
+		cpu_relax();
+	return NULL;
+}
+
+static void wait_for_vcpu0_blocking(struct kvm_vcpu *vcpu0)
+{
+	u64 wfi = 0, blocking = 0;
+	int i;
+
+	for (i = 0; i < 2000; i++) {
+		wfi = vcpu_get_stat(vcpu0, wfi_exit_stat);
+		blocking = vcpu_get_stat(vcpu0, blocking);
+		if (wfi > 0 && blocking == 1)
+			return;
+		usleep(1000);
+	}
+
+	if (!wfi)
+		ksft_exit_skip("vCPU 0 did not trap WFI\n");
+
+	ksft_exit_fail_msg("vCPU 0 trapped WFI (%lu) but blocking=%lu\n",
+			   wfi, blocking);
+}
+
+static void *run_vcpu(void *arg)
+{
+	struct vcpu_thread_args *a = arg;
+	struct ucall uc;
+
+	pin_self_to_cpu(a->cpu);
+	for (;;) {
+		vcpu_run(a->vcpu);
+		switch (get_ucall(a->vcpu, &uc)) {
+		case UCALL_SYNC:
+			TEST_ASSERT_EQ(uc.args[1], SYNC_DIST_DISABLED);
+			wait_for_vcpu0_blocking(a->target);
+			break;
+		case UCALL_DONE:
+			return NULL;
+		case UCALL_ABORT:
+			REPORT_GUEST_ASSERT(uc);
+			break;
+		default:
+			TEST_FAIL("vcpu %u unexpected exit %u (ucall %lu)",
+				  a->vcpu->id, a->vcpu->run->exit_reason, uc.cmd);
+		}
+	}
+}
+
+static bool has_gicv4_1_vsgi(void)
+{
+	struct kvm_vcpu *vcpu;
+	struct kvm_vm *vm;
+	u32 typer2 = 0;
+
+	vm = vm_create_with_one_vcpu(&vcpu, NULL);
+	if (vm->arch.has_gic)
+		kvm_device_attr_get(vm->arch.gic_fd,
+				    KVM_DEV_ARM_VGIC_GRP_DIST_REGS,
+				    GICD_TYPER2, &typer2);
+	kvm_vm_free(vm);
+	return !!(typer2 & GICD_TYPER2_nASSGIcap);
+}
+
+static int pick_two_cpus(int cpus[2])
+{
+	cpu_set_t set;
+	int c, found = 0;
+
+	TEST_ASSERT(!sched_getaffinity(0, sizeof(set), &set),
+		    "sched_getaffinity failed: %d", errno);
+
+	for (c = 0; c < CPU_SETSIZE && found < 2; c++) {
+		if (CPU_ISSET(c, &set))
+			cpus[found++] = c;
+	}
+	return found == 2 ? 0 : -1;
+}
+
+static void join_with_deadline(pthread_t tid, const struct timespec *deadline,
+			       const char *timeout_msg)
+{
+	int rc = pthread_timedjoin_np(tid, NULL, deadline);
+
+	if (rc == ETIMEDOUT)
+		ksft_exit_fail_msg("%s\n", timeout_msg);
+	TEST_ASSERT(!rc, "pthread_timedjoin_np failed: %d", rc);
+}
+
+static void run_round(int cpu0, int cpu1)
+{
+	struct vcpu_thread_args a0, a1;
+	struct kvm_vcpu *vcpus[2];
+	struct kvm_vm *vm;
+	pthread_t t0, t1, spin;
+	struct timespec deadline;
+	int rc, i;
+
+	WRITE_ONCE(spinner_ready, false);
+	WRITE_ONCE(stop_spinner, false);
+
+	vm = vm_create_with_vcpus(2, guest_code, vcpus);
+	TEST_ASSERT(vm->arch.has_gic, "Failed to create vGICv3");
+	if (kvm_has_cap(KVM_CAP_HALT_POLL))
+		vm_enable_cap(vm, KVM_CAP_HALT_POLL, 0);
+
+	a0 = (struct vcpu_thread_args){ .vcpu = vcpus[0], .cpu = cpu0 };
+	a1 = (struct vcpu_thread_args){ .vcpu = vcpus[1], .target = vcpus[0], .cpu = cpu1 };
+
+	rc = clock_gettime(CLOCK_REALTIME, &deadline);
+	TEST_ASSERT(!rc, "clock_gettime failed: %d", errno);
+	deadline.tv_sec += 4;
+
+	/* Keep cpu0 busy so single_task_running() is false and WFI traps */
+	rc = pthread_create(&spin, NULL, spinner_fn, &cpu0);
+	TEST_ASSERT(!rc, "pthread_create(spinner) failed: %d", rc);
+	for (i = 0; i < 10000 && !READ_ONCE(spinner_ready); i++)
+		usleep(100);
+	TEST_ASSERT(READ_ONCE(spinner_ready), "spinner failed to start");
+
+	rc = pthread_create(&t0, NULL, run_vcpu, &a0);
+	TEST_ASSERT(!rc, "pthread_create(vcpu0) failed: %d", rc);
+	rc = pthread_create(&t1, NULL, run_vcpu, &a1);
+	TEST_ASSERT(!rc, "pthread_create(vcpu1) failed: %d", rc);
+
+	join_with_deadline(t1, &deadline, "vCPU 1 timed out before sending SGI");
+	join_with_deadline(t0, &deadline, "vCPU 0 missed SGI wakeup in WFI");
+
+	WRITE_ONCE(stop_spinner, true);
+	rc = pthread_join(spin, NULL);
+	TEST_ASSERT(!rc, "pthread_join(spinner) failed: %d", rc);
+
+	kvm_vm_free(vm);
+}
+
+int main(void)
+{
+	int cpus[2], i;
+
+	if (!kvm_has_cap(KVM_CAP_BINARY_STATS_FD))
+		ksft_exit_skip("KVM_CAP_BINARY_STATS_FD not supported\n");
+
+	if (!has_gicv4_1_vsgi())
+		ksft_exit_skip("GICv4.1 direct vSGIs not supported\n");
+
+	if (pick_two_cpus(cpus))
+		ksft_exit_skip("Need at least 2 online CPUs\n");
+
+	for (i = 0; i < ROUNDS; i++)
+		run_round(cpus[0], cpus[1]);
+
+	ksft_print_header();
+	ksft_set_plan(1);
+	ksft_test_result_pass("gicv4_1_wfi_sgi\n");
+	ksft_finished();
+}
-- 
2.34.1

