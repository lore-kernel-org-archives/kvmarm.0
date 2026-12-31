Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798702333;
	b=CVYJbz06cZda5DnIQCKSuCLtrvnsfkxF1idClchgJoMtMCJebEsS4gnORn1YRpfBkNec
	 SOCHH+QayjffRAFLMubikvcExZafBugO3ncFFHO4k4V0npPDzckygx5TlSfFA0+skmoCl
	 +LjtHyl7clwQ9BPC1REg0ORPT+MMlqmtc+OZ76wr8mRhsTjnnxNvkgtqUFuNRuMPQ+oGw
	 n3ezI6U2vWnWlLp9x3XDeUy4rm+aZwToZjFH9y6M8bvs/qxvaXyysQZTl81slsF4ZU2yr
	 JST99va2kzsXbnKAFcFDzSgzIxs/vcQAHRI7y6q3HJO0ZrGGMfv+xHkHkrLoSKGKYYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798702333;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oCJRMVNjg2oB3LRP+pPGh5EA76jbjLhXSDrqm3oQ2y8=;
	b=H497mdWJIWwgvXecsn503aEaPRpeNHfLzheH84EzJp7VmisoVLHOQjucDG5UdIYnJDvP
	 jGOGWPappkqwi7ktFqUA0V+FkjXEth7akRvz0MBMVZnnVxE9SLtIoTNRxdDDhzRdT/LFk
	 joC3XvcQ+5xLtgulVzLE+nLUVG5DSsS8TR4d7nXjEbgtHLEXupdMX9eg23W+mSHIz4ST8
	 jJDXFn/RSLtNbEfNfwgf6jKY25/ieKCMmjacO3goY/1wcoh7+i5R+qMNG2C8zcAQwkpIc
	 zwEXRIeOxlJCbbMvuzDNEv47uG01+oSS6G3RSXmHJWGKfqzD+I79wJ+ji4eD3O26qaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0BD4606A687
	for <kvmarm@lists.linux.dev>; Thu, 31 Dec 2026 07:32:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0BD4606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b9c1371301so3697750a91.3
        for <kvmarm@lists.linux.dev>; Wed, 30 Dec 2026 23:32:12 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798702332; x=1799307132;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oCJRMVNjg2oB3LRP+pPGh5EA76jbjLhXSDrqm3oQ2y8=;
        b=VKYHtU+DH3J5cBDXWjt+lExzpwVyV32kuyLs/JoQFzUucKm6IOA9Rp9akbYSVAGNSs
         gwlmQ9AWpeA7fk71328NPZzRh0JzRfEK8auh40wGlYpxzzdJlJpmVF1zAMM2uppx/lIO
         TkN1os7MOsgY2rJLbEsIzfO/fedQrkpPOb46chjDGOyFvWGC2aZL7r0wsSEvShTpFfSM
         B3OeGv9kCO9tBHP4xYcfqVy/+0T/f+4aFTKVggVIs08WA9eZB2SX/6H96WLlWYhQ18bH
         fsDhkcmMjr7Ve4CwXkWdyzm0KITnFEBfE0Vyg/Y5LSc3YP0zmcwx7jBuG/kMECfnAwo8
         ZmMg==
X-Forwarded-Encrypted: i=1; AL+hErFPAW27LM3cUE3l/D5tK82GqZVvxfYogOG5138DXKOG7aix9i998r1DxZx1DN7juFBrUfBKruE=@lists.linux.dev
X-Gm-Message-State: AB4q+uEm/aaIB8p1UFFk0ORtwHDgc7SOdyXqGuOpC31ePld8+lo76eCb
	M3REdUUZpZWYX6ufYQAXIN58MTmzZ4QCPjjxvWLPM8oP6g41uf67AkV/
X-Gm-Gg: AZFdTZeYbHQRfAjd1CRCRasyGwwN7iDn4A0JALVV344zMlzuP0lG9gzsu4lsDBt0dwk
	5XkR0dnGaVRVBjm8O/2MphaAtQ/7ImdtdcqHlcCnA4qZGF+Iww2MjLJ4ecKPlEJOl5PhSAyBLIJ
	YJwhALMD+ujAH2eLkmzgMmG3AgL1p+/spnhMmofQ3sFUtJU+T4hKalZP9X/svZNYt4xbcxMrfMy
	MAk5lUh5QJLJuyQu2cuavGwjg5weD9HE3wVYfMso+s4Cwu60L08K5YVoDY360R//vh3ugp1N82k
	AGjocZiqavVX2ciIgOja7O6uAHb1M+B1EndlOJKVNJlLJbV6qcrlPugAVTkik0i7szQpdw9hBb1
	ASAEQpik3zuMRej+AA4dDY+KfQ0Bp59uDfv0/gHLjxTgb61fcMtizH+L+PaOAp6FXYNKFWAs6Xr
	QrS+FtBHWCRBv5HBmLytxW63YSmYYO+BOFfOAA+twMQNQB1F9qyXra+hmF3FvHVW5/zcevwvaRr
	PJFyN90RWTS2NgBqdY3aAMO0S2MwWuZrNRNMzo3zcdqHvwynY9PABPfLLyzeoMFOjcWATgM7fWE
	lSJ4QxPKG99cMBUE5HVzQ/F9Ue6JDaerU3b99h5I4OX6mUKbWhBI96d6JJo3Ahhul9UaOT4s1a5
	oyHoW7OtUFlpVx0Hk7jbxIA==
X-Received: by 2002:a17:90b:5866:b0:3bb:7551:85d7 with SMTP id 98e67ed59e1d1-3bbbaed2b80mr19843477a91.9.1798702331764;
        Wed, 30 Dec 2026 23:32:11 -0800 (PST)
Received: from localhost.localdomain ([134.195.101.30])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd176597dsm45676663a91.11.2026.12.30.23.32.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 23:32:11 -0800 (PST)
From: Hongyu Xie <xiehongyu1@kylinos.cn>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Kees Cook <kees@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Juergen Gross <jgross@suse.com>,
	Tony Luck <tony.luck@intel.com>,
	"Guilherme G. Piccoli" <gpiccoli@igalia.com>,
	"Paul E. McKenney" <paulmck@kernel.org>,
	Frederic Weisbecker <frederic@kernel.org>,
	Tejun Heo <tj@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-watchdog@vger.kernel.org,
	kvmarm@lists.linux.dev,
	virtualization@lists.linux.dev,
	linux-perf-users@vger.kernel.org,
	linux-doc@vger.kernel.org,
	rcu@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Hongyu Xie <xiehongyu1@kylinos.cn>
Subject: [PATCH v5 5/7] perf: arm_pmuv3: reserve cycle counter for kernel hardlockup watchdog
Date: Thu, 31 Dec 2026 15:31:09 +0800
Message-Id: <20261231073111.22366-6-xiehongyu1@kylinos.cn>
X-Mailer: git-send-email 2.32.0
In-Reply-To: <20261231073111.22366-1-xiehongyu1@kylinos.cn>
References: <20261231073111.22366-1-xiehongyu1@kylinos.cn>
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

On arm64 platforms using CONFIG_HARDLOCKUP_DETECTOR_PERF with NMI-capable
PMU interrupts, pinned userspace or profiling CPU_CYCLES events can
occupy PMCCNTR_EL0 and exhaust hardware counters, causing hardlockup
watchdog scheduling or hotplug re-enablement to fail with -EAGAIN and
move into PERF_EVENT_STATE_ERROR.

Add a read-only (0444) module parameter reserve_cycle_for_watchdog
(enabled by default when CONFIG_HARDLOCKUP_DETECTOR_PERF=y) in
arm_pmuv3 and document arm_pmuv3.reserve_cycle_for_watchdog= in
kernel-parameters.txt. Record per-PMU NMI delivery capability in
armpmu->irq_is_nmi whenever any supported CPU has an NMI-capable PMU
interrupt upon PMU registration and ACPI CPU association. Publish
per-CPU perf watchdog configuration and fallback state via
watchdog_hardlockup_start()/enable()/disable() with O(1) fast-path
counters so lockless queries in hardlockup_detector_perf_uses_cycles()
avoid racy bitmap reads and unnecessary scans. When reservation is
enabled on an NMI-capable PMU with sufficient general-purpose counters
(accounting for chained even/odd counter pairs independently of stale
hw.idx on pre-FEAT_PMUv3p5 PMUs) and the perf hardlockup watchdog uses
CPU_CYCLES, non-watchdog CPU_CYCLES events (identified via
hardlockup_detector_perf_is_watchdog_event()) decline PMCCNTR_EL0 in
armv8pmu_can_use_pmccntr() and fall back to general-purpose
programmable counters (while rejecting 64-bit direct user-access cycle
events on pre-ARMv8.5 PMUs lacking FEAT_PMUv3p5 long event counters),
keeping PMCCNTR_EL0 available for the kernel hardlockup watchdog.

Signed-off-by: Hongyu Xie <xiehongyu1@kylinos.cn>
---
 .../admin-guide/kernel-parameters.txt         |  11 ++
 drivers/perf/arm_pmu.c                        |  48 +++--
 drivers/perf/arm_pmu_acpi.c                   |   1 +
 drivers/perf/arm_pmuv3.c                      | 122 +++++++++++--
 include/linux/nmi.h                           |  19 ++
 include/linux/perf/arm_pmu.h                  |   2 +
 include/linux/perf/arm_pmuv3.h                |   5 +
 kernel/watchdog_perf.c                        | 166 +++++++++++++++++-
 8 files changed, 346 insertions(+), 28 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 9c4afd981d28..76df7f0c483b 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -595,6 +595,17 @@ Kernel parameters
 	arm64.nowfxt    [ARM64] Unconditionally disable Wait For Event with
 			Timeout and Wait For Interrupt with Timeout support
 
+	arm_pmuv3.reserve_cycle_for_watchdog=
+			[ARM64,PERF]
+			Format: <bool>
+			Reserve the dedicated 64-bit cycle counter
+			(PMCCNTR_EL0) for the kernel perf hardlockup
+			watchdog when CONFIG_HARDLOCKUP_DETECTOR_PERF is
+			enabled so non-watchdog CPU_CYCLES events allocate
+			general-purpose programmable counters instead
+			(default: Y if CONFIG_HARDLOCKUP_DETECTOR_PERF=y,
+			otherwise N).
+
 	ataflop=	[HW,M68k]
 
 	atkbd.extra=	[HW] Enable extra LEDs and keys on IBM RapidAccess,
diff --git a/drivers/perf/arm_pmu.c b/drivers/perf/arm_pmu.c
index 115069565389..c6bd20487681 100644
--- a/drivers/perf/arm_pmu.c
+++ b/drivers/perf/arm_pmu.c
@@ -614,6 +614,33 @@ armpmu_find_irq_ops(const struct cpumask *affinity, int irq)
 	return ops;
 }
 
+static int armpmu_get_cpu_irq(struct arm_pmu *pmu, int cpu)
+{
+	struct pmu_hw_events __percpu *hw_events = pmu->hw_events;
+
+	return per_cpu(hw_events->irq, cpu);
+}
+
+void armpmu_update_irq_nmi(struct arm_pmu *pmu)
+{
+	bool any_nmi = false;
+	int cpu;
+
+	for_each_cpu(cpu, &pmu->supported_cpus) {
+		const struct pmu_irq_ops *ops;
+
+		/* Pairs with smp_store_release() in armpmu_request_irq(). */
+		if (!smp_load_acquire(&per_cpu(cpu_irq, cpu)))
+			continue;
+		ops = READ_ONCE(per_cpu(cpu_irq_ops, cpu));
+		if (ops == &pmunmi_ops || ops == &percpu_pmunmi_ops) {
+			any_nmi = true;
+			break;
+		}
+	}
+	WRITE_ONCE(pmu->irq_is_nmi, any_nmi);
+}
+
 void armpmu_free_irq(struct arm_pmu * __percpu *armpmu, int irq, int cpu)
 {
 	if (per_cpu(cpu_irq, cpu) == 0)
@@ -623,8 +650,10 @@ void armpmu_free_irq(struct arm_pmu * __percpu *armpmu, int irq, int cpu)
 
 	per_cpu(cpu_irq_ops, cpu)->free_pmuirq(irq, cpu, armpmu);
 
-	per_cpu(cpu_irq, cpu) = 0;
-	per_cpu(cpu_irq_ops, cpu) = NULL;
+	WRITE_ONCE(per_cpu(cpu_irq, cpu), 0);
+	WRITE_ONCE(per_cpu(cpu_irq_ops, cpu), NULL);
+	if (*per_cpu_ptr(armpmu, cpu))
+		armpmu_update_irq_nmi(*per_cpu_ptr(armpmu, cpu));
 }
 
 int armpmu_request_irq(struct arm_pmu * __percpu *pcpu_armpmu, int irq, int cpu)
@@ -688,8 +717,11 @@ int armpmu_request_irq(struct arm_pmu * __percpu *pcpu_armpmu, int irq, int cpu)
 	if (err)
 		goto err_out;
 
-	per_cpu(cpu_irq, cpu) = irq;
-	per_cpu(cpu_irq_ops, cpu) = irq_ops;
+	WRITE_ONCE(per_cpu(cpu_irq_ops, cpu), irq_ops);
+	/* Publish cpu_irq_ops before cpu_irq; pairs with armpmu_update_irq_nmi(). */
+	smp_store_release(&per_cpu(cpu_irq, cpu), irq);
+	if (*armpmu)
+		armpmu_update_irq_nmi(*armpmu);
 	return 0;
 
 err_out:
@@ -697,12 +729,6 @@ int armpmu_request_irq(struct arm_pmu * __percpu *pcpu_armpmu, int irq, int cpu)
 	return err;
 }
 
-static int armpmu_get_cpu_irq(struct arm_pmu *pmu, int cpu)
-{
-	struct pmu_hw_events __percpu *hw_events = pmu->hw_events;
-	return per_cpu(hw_events->irq, cpu);
-}
-
 bool arm_pmu_irq_is_nmi(void)
 {
 	return has_nmi;
@@ -942,6 +968,8 @@ int armpmu_register(struct arm_pmu *pmu)
 	if (!pmu->set_event_filter)
 		pmu->pmu.capabilities |= PERF_PMU_CAP_NO_EXCLUDE;
 
+	armpmu_update_irq_nmi(pmu);
+
 	ret = perf_pmu_register(&pmu->pmu, pmu->name, -1);
 	if (ret)
 		goto out_destroy;
diff --git a/drivers/perf/arm_pmu_acpi.c b/drivers/perf/arm_pmu_acpi.c
index ca6bf8f86cfe..2746f8289a76 100644
--- a/drivers/perf/arm_pmu_acpi.c
+++ b/drivers/perf/arm_pmu_acpi.c
@@ -305,6 +305,7 @@ static void arm_pmu_acpi_associate_pmu_cpu(struct arm_pmu *pmu,
 	}
 
 	cpumask_set_cpu(cpu, &pmu->supported_cpus);
+	armpmu_update_irq_nmi(pmu);
 }
 
 /*
diff --git a/drivers/perf/arm_pmuv3.c b/drivers/perf/arm_pmuv3.c
index 6dff978deca3..13cfdacac1b1 100644
--- a/drivers/perf/arm_pmuv3.c
+++ b/drivers/perf/arm_pmuv3.c
@@ -18,19 +18,29 @@
 #include <linux/acpi.h>
 #include <linux/bitfield.h>
 #include <linux/clocksource.h>
+#include <kunit/visibility.h>
+#include <linux/moduleparam.h>
+#include <linux/nmi.h>
 #include <linux/of.h>
 #include <linux/perf/arm_pmu.h>
 #include <linux/perf/arm_pmuv3.h>
 #include <linux/platform_device.h>
+#include <linux/rcupdate.h>
+#include <linux/sched.h>
 #include <linux/sched_clock.h>
 #include <linux/smp.h>
-#include <linux/nmi.h>
 
 #include "arm_brbe.h"
 
 /* ARMv8 Cortex-A53 specific event types. */
 #define ARMV8_A53_PERFCTR_PREF_LINEFILL				0xC2
 
+static bool reserve_cycle_for_watchdog =
+	IS_ENABLED(CONFIG_HARDLOCKUP_DETECTOR_PERF);
+module_param(reserve_cycle_for_watchdog, bool, 0444);
+MODULE_PARM_DESC(reserve_cycle_for_watchdog,
+		 "Reserve PMCCNTR_EL0 for kernel hardlockup watchdog cycle event");
+
 /* ARMv8 Cavium ThunderX specific event types. */
 #define ARMV8_THUNDER_PERFCTR_L1D_CACHE_MISS_ST			0xE9
 #define ARMV8_THUNDER_PERFCTR_L1D_CACHE_PREF_ACCESS		0xEA
@@ -502,14 +512,20 @@ static bool armv8pmu_event_has_user_read(struct perf_event *event)
  * except when we have allocated the 64bit cycle counter (for CPU
  * cycles event) or when user space counter access is enabled.
  */
-static bool armv8pmu_event_is_chained(struct perf_event *event)
+static bool armv8pmu_event_needs_chaining(struct perf_event *event)
 {
-	int idx = event->hw.idx;
 	struct arm_pmu *cpu_pmu = to_arm_pmu(event->pmu);
 
 	return !armv8pmu_event_has_user_read(event) &&
 	       armv8pmu_event_is_64bit(event) &&
-	       !armv8pmu_has_long_event(cpu_pmu) &&
+	       !armv8pmu_has_long_event(cpu_pmu);
+}
+
+static bool armv8pmu_event_is_chained(struct perf_event *event)
+{
+	int idx = event->hw.idx;
+
+	return armv8pmu_event_needs_chaining(event) &&
 	       (idx < ARMV8_PMU_MAX_GENERAL_COUNTERS);
 }
 
@@ -983,16 +999,91 @@ static int armv8pmu_get_chain_idx(struct pmu_hw_events *cpuc,
 	return -EAGAIN;
 }
 
+VISIBLE_IF_KUNIT bool
+armv8pmu_is_watchdog_cycle_event(struct perf_event *event)
+{
+	if (hardlockup_detector_perf_is_watchdog_event(event))
+		return true;
+
+	return false;
+}
+EXPORT_SYMBOL_IF_KUNIT(armv8pmu_is_watchdog_cycle_event);
+
+static bool armv8pmu_has_chainable_gp_pair(struct arm_pmu *armpmu)
+{
+	int idx;
+
+	for_each_set_bit(idx, armpmu->cntr_mask,
+			 ARMV8_PMU_MAX_GENERAL_COUNTERS) {
+		if ((idx & 0x1) && test_bit(idx - 1, armpmu->cntr_mask))
+			return true;
+	}
+	return false;
+}
+
+static bool armv8pmu_cycle_reserved_for_watchdog(struct arm_pmu *armpmu,
+						 struct perf_event *event,
+						 int cpu)
+{
+	if (!IS_ENABLED(CONFIG_HARDLOCKUP_DETECTOR_PERF) ||
+	    !reserve_cycle_for_watchdog ||
+	    !READ_ONCE(armpmu->irq_is_nmi))
+		return false;
+
+	if (armv8pmu_is_watchdog_cycle_event(event))
+		return false;
+
+	if (cpu < 0) {
+		struct task_struct *task;
+
+		scoped_guard(rcu) {
+			task = event->hw.target;
+			if (!task && event->ctx)
+				task = READ_ONCE(event->ctx->task);
+			if (task &&
+			    !cpumask_intersects(READ_ONCE(task->cpus_ptr),
+						&armpmu->supported_cpus))
+				return false;
+		}
+	}
+
+	if (!hardlockup_detector_perf_uses_cycles(cpu, &armpmu->supported_cpus,
+						  ARMV8_PMU_EVTYPE_EVENT,
+						  ARMV8_PMUV3_PERFCTR_CPU_CYCLES))
+		return false;
+
+	/*
+	 * Reserve PMCCNTR_EL0 whenever at least one GP counter exists (or
+	 * an even/odd chainable GP pair for non-rdpmc pre-FEAT_PMUv3p5 64-bit
+	 * events) so user 64-bit rdpmc cycle events cannot bypass watchdog
+	 * reservation on 1-GP-counter PMUs.
+	 */
+	if (!armv8pmu_has_long_event(armpmu) &&
+	    armv8pmu_event_is_64bit(event) &&
+	    !armv8pmu_event_want_user_access(event))
+		return armv8pmu_has_chainable_gp_pair(armpmu);
+
+	return bitmap_weight(armpmu->cntr_mask,
+			     ARMV8_PMU_MAX_GENERAL_COUNTERS) >= 1;
+}
+
 static bool armv8pmu_can_use_pmccntr(struct pmu_hw_events *cpuc,
 				     struct perf_event *event)
 {
 	struct arm_pmu *cpu_pmu = to_arm_pmu(event->pmu);
 	struct hw_perf_event *hwc = &event->hw;
 	unsigned long evtype = hwc->config_base & ARMV8_PMU_EVTYPE_EVENT;
+	int cpu = event->cpu;
 
 	if (evtype != ARMV8_PMUV3_PERFCTR_CPU_CYCLES)
 		return false;
 
+	if (cpu < 0 && cpuc == raw_cpu_ptr(cpu_pmu->hw_events))
+		cpu = raw_smp_processor_id();
+
+	if (armv8pmu_cycle_reserved_for_watchdog(cpu_pmu, event, cpu))
+		return false;
+
 	/*
 	 * A CPU_CYCLES event with threshold counting cannot use PMCCNTR_EL0
 	 * since it lacks threshold support.
@@ -1021,15 +1112,22 @@ static int armv8pmu_get_event_idx(struct pmu_hw_events *cpuc,
 	unsigned long evtype = hwc->config_base & ARMV8_PMU_EVTYPE_EVENT;
 
 	/* Always prefer to place a cycle counter into the cycle counter. */
-	if (armv8pmu_can_use_pmccntr(cpuc, event)) {
+	if (!test_bit(ARMV8_PMU_CYCLE_IDX, cpuc->used_mask) &&
+	    armv8pmu_can_use_pmccntr(cpuc, event)) {
 		if (!test_and_set_bit(ARMV8_PMU_CYCLE_IDX, cpuc->used_mask))
 			return ARMV8_PMU_CYCLE_IDX;
-		else if (armv8pmu_event_is_64bit(event) &&
-			   armv8pmu_event_want_user_access(event) &&
-			   !armv8pmu_has_long_event(cpu_pmu))
-				return -EAGAIN;
 	}
 
+	/*
+	 * Reject 64-bit direct user-access cycle events when PMCCNTR_EL0 is
+	 * unavailable or reserved on pre-FEAT_PMUv3p5 PMUs (including after
+	 * task migration onto this PMU).
+	 */
+	if (armv8pmu_event_is_64bit(event) &&
+	    armv8pmu_event_want_user_access(event) &&
+	    !armv8pmu_has_long_event(cpu_pmu))
+		return -EAGAIN;
+
 	/*
 	 * Always prefer to place a instruction counter into the instruction counter,
 	 * but don't expose the instruction counter to userspace access as userspace
@@ -1046,7 +1144,7 @@ static int armv8pmu_get_event_idx(struct pmu_hw_events *cpuc,
 	/*
 	 * Otherwise use events counters
 	 */
-	if (armv8pmu_event_is_chained(event))
+	if (armv8pmu_event_needs_chaining(event))
 		return	armv8pmu_get_chain_idx(cpuc, cpu_pmu);
 	else
 		return armv8pmu_get_single_idx(cpuc, cpu_pmu);
@@ -1250,7 +1348,9 @@ static int __armv8_pmuv3_map_event(struct perf_event *event,
 			return -EINVAL;
 		if (armv8pmu_event_is_64bit(event) &&
 		    (hw_event_id != ARMV8_PMUV3_PERFCTR_CPU_CYCLES ||
-		     armpmu->avoid_pmccntr) &&
+		     armpmu->avoid_pmccntr ||
+		     armv8pmu_cycle_reserved_for_watchdog(armpmu, event,
+							  event->cpu)) &&
 		    !armv8pmu_has_long_event(armpmu))
 			return -EOPNOTSUPP;
 
diff --git a/include/linux/nmi.h b/include/linux/nmi.h
index 493ee019d6ca..c2a9145e097f 100644
--- a/include/linux/nmi.h
+++ b/include/linux/nmi.h
@@ -107,15 +107,34 @@ bool watchdog_touch_budget_allow(bool hrint_advanced, unsigned int *consec,
 #endif
 
 #if defined(CONFIG_HARDLOCKUP_DETECTOR_PERF)
+struct cpumask;
+struct perf_event;
 extern void hardlockup_detector_perf_stop(void);
 extern void hardlockup_detector_perf_restart(void);
 extern void hardlockup_config_perf_event(const char *str);
 extern void hardlockup_detector_perf_adjust_period(u64 period);
+bool hardlockup_detector_perf_is_watchdog_event(const struct perf_event *event);
+bool hardlockup_detector_perf_uses_cycles(int cpu,
+					  const struct cpumask *pmu_cpus,
+					  u64 raw_mask, u64 raw_cycles);
 #else
+struct cpumask;
+struct perf_event;
 static inline void hardlockup_detector_perf_stop(void) { }
 static inline void hardlockup_detector_perf_restart(void) { }
 static inline void hardlockup_config_perf_event(const char *str) { }
 static inline void hardlockup_detector_perf_adjust_period(u64 period) { }
+static inline bool hardlockup_detector_perf_is_watchdog_event(const struct perf_event *event)
+{
+	return false;
+}
+
+static inline bool
+hardlockup_detector_perf_uses_cycles(int cpu, const struct cpumask *pmu_cpus,
+				     u64 raw_mask, u64 raw_cycles)
+{
+	return false;
+}
 #endif
 
 void watchdog_hardlockup_stop(void);
diff --git a/include/linux/perf/arm_pmu.h b/include/linux/perf/arm_pmu.h
index 02d2c7f45b52..d27cf3d01c74 100644
--- a/include/linux/perf/arm_pmu.h
+++ b/include/linux/perf/arm_pmu.h
@@ -110,6 +110,7 @@ struct arm_pmu {
 	int		(*map_pmuv3_event)(unsigned int eventsel);
 	DECLARE_BITMAP(cntr_mask, ARMPMU_MAX_HWEVENTS);
 	bool		secure_access; /* 32-bit ARM only */
+	bool		irq_is_nmi;
 	struct platform_device	*plat_device;
 	struct pmu_hw_events	__percpu *hw_events;
 	struct hlist_node	node;
@@ -191,6 +192,7 @@ void armpmu_free(struct arm_pmu *pmu);
 int armpmu_register(struct arm_pmu *pmu);
 int armpmu_request_irq(struct arm_pmu * __percpu *armpmu, int irq, int cpu);
 void armpmu_free_irq(struct arm_pmu * __percpu *armpmu, int irq, int cpu);
+void armpmu_update_irq_nmi(struct arm_pmu *pmu);
 
 #define ARMV8_PMU_PDEV_NAME "armv8-pmu"
 
diff --git a/include/linux/perf/arm_pmuv3.h b/include/linux/perf/arm_pmuv3.h
index d698efba28a2..500d256474cd 100644
--- a/include/linux/perf/arm_pmuv3.h
+++ b/include/linux/perf/arm_pmuv3.h
@@ -315,4 +315,9 @@
 
 #include <asm/arm_pmuv3.h>
 
+#if IS_ENABLED(CONFIG_KUNIT)
+struct perf_event;
+bool armv8pmu_is_watchdog_cycle_event(struct perf_event *event);
+#endif
+
 #endif
diff --git a/kernel/watchdog_perf.c b/kernel/watchdog_perf.c
index a4f677c16b20..12852c3e0970 100644
--- a/kernel/watchdog_perf.c
+++ b/kernel/watchdog_perf.c
@@ -12,6 +12,7 @@
 
 #define pr_fmt(fmt) "NMI watchdog: " fmt
 
+#include <linux/cpumask.h>
 #include <linux/panic.h>
 #include <linux/nmi.h>
 #include <linux/atomic.h>
@@ -20,10 +21,18 @@
 
 #include <asm/irq_regs.h>
 #include <linux/perf_event.h>
+#include <linux/spinlock.h>
 
+static DEFINE_RAW_SPINLOCK(watchdog_perf_cfg_lock);
 static DEFINE_PER_CPU(struct perf_event *, watchdog_ev);
+static DEFINE_PER_CPU(bool, watchdog_ev_fallback);
+static DEFINE_PER_CPU(bool, watchdog_configured_cpu);
+static DEFINE_PER_CPU(bool, watchdog_configured_fallback);
 
 static atomic_t watchdog_cpus = ATOMIC_INIT(0);
+static atomic_t watchdog_fallback_cpus = ATOMIC_INIT(0);
+static atomic_t watchdog_configured_cpus = ATOMIC_INIT(0);
+static atomic_t watchdog_configured_fallback_cpus = ATOMIC_INIT(0);
 
 #ifdef CONFIG_HARDLOCKUP_CHECK_TIMESTAMP
 static DEFINE_PER_CPU(ktime_t, last_timestamp);
@@ -118,11 +127,129 @@ static void watchdog_overflow_callback(struct perf_event *event,
 	watchdog_hardlockup_check(smp_processor_id(), regs);
 }
 
-static struct perf_event *hardlockup_detector_event_create(unsigned int cpu)
+bool hardlockup_detector_perf_is_watchdog_event(const struct perf_event *event)
+{
+	return event && event->overflow_handler == watchdog_overflow_callback;
+}
+EXPORT_SYMBOL_GPL(hardlockup_detector_perf_is_watchdog_event);
+
+static bool wd_attr_is_cycles(const struct perf_event_attr *attr,
+			      u64 raw_mask, u64 raw_cycles)
+{
+	if (attr->type == PERF_TYPE_HARDWARE &&
+	    attr->config == PERF_COUNT_HW_CPU_CYCLES)
+		return true;
+
+	return raw_mask && attr->type == PERF_TYPE_RAW &&
+	       (attr->config & raw_mask) == raw_cycles;
+}
+
+static void watchdog_perf_update_cpu_cfg_locked(unsigned int cpu, bool on,
+						bool fb)
+{
+	if (per_cpu(watchdog_configured_cpu, cpu) != on) {
+		WRITE_ONCE(per_cpu(watchdog_configured_cpu, cpu), on);
+		if (on)
+			atomic_inc_return_release(&watchdog_configured_cpus);
+		else
+			atomic_dec(&watchdog_configured_cpus);
+	}
+	if (per_cpu(watchdog_configured_fallback, cpu) != fb) {
+		WRITE_ONCE(per_cpu(watchdog_configured_fallback, cpu), fb);
+		if (fb)
+			atomic_inc_return_release(&watchdog_configured_fallback_cpus);
+		else
+			atomic_dec(&watchdog_configured_fallback_cpus);
+	}
+}
+
+static void watchdog_perf_set_cpu_cfg(unsigned int cpu, bool on, bool fb)
+{
+	unsigned long flags;
+
+	raw_spin_lock_irqsave(&watchdog_perf_cfg_lock, flags);
+	watchdog_perf_update_cpu_cfg_locked(cpu, on, fb);
+	raw_spin_unlock_irqrestore(&watchdog_perf_cfg_lock, flags);
+}
+
+void watchdog_hardlockup_start(void)
+{
+	bool active = (watchdog_enabled & WATCHDOG_HARDLOCKUP_ENABLED) &&
+		      watchdog_thresh > 0;
+	unsigned long flags;
+	int cpu;
+
+	raw_spin_lock_irqsave(&watchdog_perf_cfg_lock, flags);
+	for_each_possible_cpu(cpu) {
+		bool on = active && cpumask_test_cpu(cpu, &watchdog_cpumask);
+		bool fb = on && per_cpu(watchdog_configured_fallback, cpu);
+
+		watchdog_perf_update_cpu_cfg_locked(cpu, on, fb);
+	}
+	raw_spin_unlock_irqrestore(&watchdog_perf_cfg_lock, flags);
+}
+
+bool hardlockup_detector_perf_uses_cycles(int cpu,
+					  const struct cpumask *pmu_cpus,
+					  u64 raw_mask, u64 raw_cycles)
+{
+	bool primary_uses_cycles = wd_attr_is_cycles(&wd_hw_attr, raw_mask,
+						     raw_cycles);
+	bool fallback_uses_cycles = wd_attr_is_cycles(&fallback_wd_hw_attr,
+						      raw_mask, raw_cycles);
+	unsigned int c;
+
+	if (cpu >= 0 && (unsigned int)cpu >= nr_cpu_ids)
+		return false;
+
+	if (cpu >= 0) {
+		if (primary_uses_cycles)
+			return READ_ONCE(per_cpu(watchdog_ev, cpu)) ||
+			       READ_ONCE(per_cpu(watchdog_configured_cpu, cpu));
+
+		return fallback_uses_cycles &&
+		       (READ_ONCE(per_cpu(watchdog_ev_fallback, cpu)) ||
+			READ_ONCE(per_cpu(watchdog_configured_fallback, cpu)));
+	}
+
+	if (primary_uses_cycles) {
+		if (!atomic_read_acquire(&watchdog_cpus) &&
+		    !atomic_read_acquire(&watchdog_configured_cpus))
+			return false;
+		if (!pmu_cpus)
+			return true;
+
+		for_each_cpu(c, pmu_cpus) {
+			if (READ_ONCE(per_cpu(watchdog_ev, c)) ||
+			    READ_ONCE(per_cpu(watchdog_configured_cpu, c)))
+				return true;
+		}
+		return false;
+	}
+
+	if (!fallback_uses_cycles ||
+	    (!atomic_read_acquire(&watchdog_fallback_cpus) &&
+	     !atomic_read_acquire(&watchdog_configured_fallback_cpus)))
+		return false;
+	if (!pmu_cpus)
+		return true;
+
+	for_each_cpu(c, pmu_cpus) {
+		if (READ_ONCE(per_cpu(watchdog_ev_fallback, c)) ||
+		    READ_ONCE(per_cpu(watchdog_configured_fallback, c)))
+			return true;
+	}
+	return false;
+}
+EXPORT_SYMBOL_GPL(hardlockup_detector_perf_uses_cycles);
+
+static struct perf_event *hardlockup_detector_event_create(unsigned int cpu,
+							   bool *used_fallback)
 {
 	struct perf_event_attr *wd_attr;
 	struct perf_event *evt;
 
+	*used_fallback = false;
 	wd_attr = &wd_hw_attr;
 	wd_attr->sample_period = hw_nmi_get_sample_period(watchdog_thresh);
 
@@ -134,6 +261,8 @@ static struct perf_event *hardlockup_detector_event_create(unsigned int cpu)
 		wd_attr->sample_period = hw_nmi_get_sample_period(watchdog_thresh);
 		evt = perf_event_create_kernel_counter(wd_attr, cpu, NULL,
 						       watchdog_overflow_callback, NULL);
+		if (!IS_ERR(evt))
+			*used_fallback = true;
 	}
 
 	return evt;
@@ -146,23 +275,32 @@ static struct perf_event *hardlockup_detector_event_create(unsigned int cpu)
 void watchdog_hardlockup_enable(unsigned int cpu)
 {
 	struct perf_event *evt;
+	bool used_fallback;
 
 	WARN_ON_ONCE(cpu != smp_processor_id());
 
-	evt = hardlockup_detector_event_create(cpu);
+	evt = hardlockup_detector_event_create(cpu, &used_fallback);
 	if (IS_ERR(evt)) {
+		watchdog_perf_set_cpu_cfg(cpu, false, false);
 		pr_debug("Perf event create on CPU %d failed with %ld\n", cpu,
 			 PTR_ERR(evt));
 		return;
 	}
 
+	WARN_ONCE(this_cpu_read(watchdog_ev), "unexpected watchdog_ev leak");
+	watchdog_perf_set_cpu_cfg(cpu, true, used_fallback);
+	WRITE_ONCE(*this_cpu_ptr(&watchdog_ev), evt);
+	if (used_fallback) {
+		WRITE_ONCE(*this_cpu_ptr(&watchdog_ev_fallback), true);
+		atomic_inc_return_release(&watchdog_fallback_cpus);
+	} else {
+		WRITE_ONCE(*this_cpu_ptr(&watchdog_ev_fallback), false);
+	}
+
 	/* use original value for check */
 	if (!atomic_fetch_inc(&watchdog_cpus))
 		pr_info("Enabled. Permanently consumes one hw-PMU counter.\n");
 
-	WARN_ONCE(this_cpu_read(watchdog_ev), "unexpected watchdog_ev leak");
-	this_cpu_write(watchdog_ev, evt);
-
 	watchdog_init_timestamp();
 	perf_event_enable(evt);
 }
@@ -180,9 +318,22 @@ void watchdog_hardlockup_disable(unsigned int cpu)
 	if (event) {
 		perf_event_disable(event);
 		perf_event_release_kernel(event);
-		this_cpu_write(watchdog_ev, NULL);
+		WRITE_ONCE(*this_cpu_ptr(&watchdog_ev), NULL);
+		if (this_cpu_read(watchdog_ev_fallback)) {
+			WRITE_ONCE(*this_cpu_ptr(&watchdog_ev_fallback), false);
+			atomic_dec(&watchdog_fallback_cpus);
+		}
 		atomic_dec(&watchdog_cpus);
 	}
+	/*
+	 * Keep watchdog_configured_cpu set across temporary CPU hotplug
+	 * offline while this CPU remains in watchdog_cpumask so system-wide
+	 * CPU_CYCLES events cannot claim PMCCNTR_EL0 before hotplug online.
+	 */
+	if (!(watchdog_enabled & WATCHDOG_HARDLOCKUP_ENABLED) ||
+	    watchdog_thresh <= 0 ||
+	    !cpumask_test_cpu(cpu, &watchdog_cpumask))
+		watchdog_perf_set_cpu_cfg(cpu, false, false);
 }
 
 /**
@@ -260,6 +411,7 @@ int __init watchdog_hardlockup_probe(void)
 {
 	struct perf_event *evt;
 	unsigned int cpu;
+	bool used_fallback;
 	int ret;
 
 	if (!arch_perf_nmi_is_available())
@@ -273,7 +425,7 @@ int __init watchdog_hardlockup_probe(void)
 	 * The event is released immediately.
 	 */
 	cpu = raw_smp_processor_id();
-	evt = hardlockup_detector_event_create(cpu);
+	evt = hardlockup_detector_event_create(cpu, &used_fallback);
 	if (IS_ERR(evt)) {
 		pr_info("Perf NMI watchdog permanently disabled\n");
 		ret = PTR_ERR(evt);
-- 
2.39.5 (Apple Git-154)

