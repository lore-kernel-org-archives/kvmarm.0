Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798526225;
	b=Aiu6MarTMZJCh64ekXjUshxnehk/Fyduph9kb99imJ07Mjs2U7eYz98r0AyvvXEPHSb0
	 rntZC5KfERMJh20T82WJZJRzvQyRynoCS8cMCpRa3LunhVNJSLf6MPJXqBUL8UrfiIaVH
	 E/d7NGNNkovPdD4lYNOOfDnTVyQ/ME6bQOa5s7DAhpEAVacUQBLk58ARM+7zNPOeH4ZQz
	 CSeQqBaHDBEbER96vEiicYEILZAQvqSkf4WVLYulcDMv4Qsk/Y+xRys7eyfvAiGZ/hs4U
	 3phX3tQRlpTo0syUj0GU3rSHquYLuq4eTycGYSHyNYrOcBkdhnzyD3GUlU+opMosg7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798526225;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=u/ulTXPmmw5fJNhZ7lQHGjgEk8J0Vqp3Mb0dybGRp54=;
	b=ZPIFumf8hnrT1c1CM+e/jAyDqajl4torMxqtmXCXDu+Cl6HrR3+WqI9Di/GkqzXbfdc1
	 OjwAIysVPNiNr4eP6MDOTwvS1MHEvAKricbHqs7jKvuRebFZH25T5uHyU+T2FdtL2H5gu
	 cPtzRLauHQWGNH7E+/2gNkTRyeZd3s4qb+lQnWHOTIlbcwEqp636KlVTzXYFoNoAikkUm
	 ENdqdo0WfLQGMPZrD4Q3+RO7zAs+1xG8iAVvaEaHLpME9+0weaMrFCg/wVQ/4tyAX1V16
	 vqWRp5fxP6KzjY43civs1WeVSXoWVMUe8E0zw0KBPjGEf4kOLgqeSz6eg7LF9N2bqsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23AD1606A68E
	for <kvmarm@lists.linux.dev>; Tue, 29 Dec 2026 06:37:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23AD1606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8e9cec84da4so4140233b3a.3
        for <kvmarm@lists.linux.dev>; Mon, 28 Dec 2026 22:37:05 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798526224; x=1799131024;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=u/ulTXPmmw5fJNhZ7lQHGjgEk8J0Vqp3Mb0dybGRp54=;
        b=jwAKyWSNnOH6ZhhRYcJmtsCJZzgbrLmyNUqT1Jmb9neAnX6mo8DUM3N4NoKh3iL2eb
         RfGmBAumMGr+UA/4wA0U6iwtcXTRuVhztwRXQOqcBXca/N0c6ngQmaDH6RzGm01FUA9z
         Pdha98X6HbywVqI3JmDwY9DGtehqyCzVa1pW878dj0JEHgXdXFzi7WlgB5nXUBBtSgHE
         /gjyaVvYfpej9tQCthziULUmrEMa68a7prEgHY+kcBXJwE2IsDdu/eXi6Wkd95MVU5TD
         xSuM1wLP/bRfjyxOpeuyVEGkiMei7m8puMyG6r81s/SzX4KFpHuSMzp++ab+75h6VvcV
         HGqA==
X-Forwarded-Encrypted: i=1; AL+hErEEZzHqOhrVO7k9O/C4tG9wQrU0BEpDUYbcLWf41fqsiGiclqWoSiCJo4dZ+9FeiPvHXTd4YZ4=@lists.linux.dev
X-Gm-Message-State: AB4q+uHoCgprj1vlDT/LEOL/90KX8P8MORas51IvEc5zga90JJGXX5Sp
	VOkyCnYgK4L75LqLGLuPL9whmBrgLcpKPNPvXXXKD9EouMabi7+zPGRz
X-Gm-Gg: AZFdTZexP/wce9wabsoY/1c5tyuNlz+oFwdbz4MOqknuKj5vmwVQe8Ynro4ACmaOviz
	qXBC1qIru8F5Fg/z5XFi8d3EeDPAxmQnXsm2cStTjnySkm1B/wmpL8I6wSoJwp/bKKCWZqJFgfM
	XIZurJlvm+JTO0OPo/pFpKtVk80AyaJKyI8yg3A8Ds3RDpD9Y90MegZxbl1/KUdwQhaUc7Y7hMZ
	qnHcVu48ecSXvs7TmsoXSpfjDoBcsxZIRT8K8CK8a9H/SuU9IfCZ/8Lq7+CgwMWeDUDqbcQp5TK
	P+o8uXdTlXAm+h66vGstVtT9nDko/WQdCilofEKtsrbzmRQKwvJp3kSeV/nhLx68rvwllYQ8emB
	NzEcnTw5kugSTdEFZOg/cTigfBCL+jZIfR88auwWu/KyekVUlYo6lFbwjtGUp0WR/dXXsMMeEsd
	9mqXRbxvrgDcKapTgmB/noeYdknCXgKwbwntco8sT0F57PdIEEm0Z/pwOchlczC7RcwFt7dkzez
	eNDmvIBFPTzFyxrDvQGyMEGc5xDldUNsMO1NFnQ4bpjEiRPiSttZ21WYj9/FxCqgwNs6Wh2qwe/
	Tb2T9QTY3swo8RPH76XQ9fs8lqARW0J3r71UOTC6nUFUDTVjN9ZRC0SEnv5KGzPmU6zdxWtiYBQ
	V
X-Received: by 2002:a05:6a00:4c19:b0:8a0:3ed7:93a3 with SMTP id d2e1a72fcca58-8f274dd337amr17912500b3a.29.1798526224140;
        Mon, 28 Dec 2026 22:37:04 -0800 (PST)
Received: from localhost.localdomain ([134.195.101.30])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462525e9sm22178098b3a.21.2026.12.28.22.36.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 22:37:03 -0800 (PST)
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
	"Guilherme G . Piccoli" <gpiccoli@igalia.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-watchdog@vger.kernel.org,
	kvmarm@lists.linux.dev,
	virtualization@lists.linux.dev,
	linux-perf-users@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Hongyu Xie <xiehongyu1@kylinos.cn>
Subject: [PATCH v4 5/7] perf: arm_pmuv3: reserve cycle counter for kernel hardlockup watchdog
Date: Tue, 29 Dec 2026 14:36:05 +0800
Message-Id: <20261229063607.31193-6-xiehongyu1@kylinos.cn>
X-Mailer: git-send-email 2.32.0
In-Reply-To: <20261229063607.31193-1-xiehongyu1@kylinos.cn>
References: <20261229063607.31193-1-xiehongyu1@kylinos.cn>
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
 drivers/perf/arm_pmu.c                        |  36 +++++-
 drivers/perf/arm_pmu_acpi.c                   |   1 +
 drivers/perf/arm_pmuv3.c                      |  86 +++++++++++--
 include/linux/nmi.h                           |  19 +++
 include/linux/perf/arm_pmu.h                  |   2 +
 include/linux/perf/arm_pmuv3.h                |   5 +
 kernel/watchdog_perf.c                        | 119 ++++++++++++++++--
 8 files changed, 255 insertions(+), 24 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index a6869aca7697..73a2abd2fc04 100644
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
index 115069565389..2e0866946698 100644
--- a/drivers/perf/arm_pmu.c
+++ b/drivers/perf/arm_pmu.c
@@ -614,6 +614,32 @@ armpmu_find_irq_ops(const struct cpumask *affinity, int irq)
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
+		if (!armpmu_get_cpu_irq(pmu, cpu))
+			continue;
+		ops = per_cpu(cpu_irq_ops, cpu);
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
@@ -625,6 +651,8 @@ void armpmu_free_irq(struct arm_pmu * __percpu *armpmu, int irq, int cpu)
 
 	per_cpu(cpu_irq, cpu) = 0;
 	per_cpu(cpu_irq_ops, cpu) = NULL;
+	if (*per_cpu_ptr(armpmu, cpu))
+		armpmu_update_irq_nmi(*per_cpu_ptr(armpmu, cpu));
 }
 
 int armpmu_request_irq(struct arm_pmu * __percpu *pcpu_armpmu, int irq, int cpu)
@@ -697,12 +725,6 @@ int armpmu_request_irq(struct arm_pmu * __percpu *pcpu_armpmu, int irq, int cpu)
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
@@ -942,6 +964,8 @@ int armpmu_register(struct arm_pmu *pmu)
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
index 6dff978deca3..0d8c18bdbca6 100644
--- a/drivers/perf/arm_pmuv3.c
+++ b/drivers/perf/arm_pmuv3.c
@@ -18,19 +18,27 @@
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
@@ -502,14 +510,20 @@ static bool armv8pmu_event_has_user_read(struct perf_event *event)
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
 
@@ -983,16 +997,62 @@ static int armv8pmu_get_chain_idx(struct pmu_hw_events *cpuc,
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
+static bool armv8pmu_cycle_reserved_for_watchdog(struct arm_pmu *armpmu,
+						 struct perf_event *event,
+						 int cpu)
+{
+	unsigned int min_gp;
+
+	if (!IS_ENABLED(CONFIG_HARDLOCKUP_DETECTOR_PERF) ||
+	    !reserve_cycle_for_watchdog || !READ_ONCE(armpmu->irq_is_nmi))
+		return false;
+
+	if (armv8pmu_is_watchdog_cycle_event(event))
+		return false;
+
+	if (!hardlockup_detector_perf_uses_cycles(cpu, &armpmu->supported_cpus,
+						  ARMV8_PMU_EVTYPE_EVENT,
+						  ARMV8_PMUV3_PERFCTR_CPU_CYCLES))
+		return false;
+
+	/*
+	 * Pre-FEAT_PMUv3p5 64-bit cycle events require an even/odd chainable
+	 * pair of general-purpose counters; only reserve PMCCNTR_EL0 if the
+	 * PMU has enough GP counters to host the redirected event.
+	 */
+	min_gp = (!armv8pmu_has_long_event(armpmu) &&
+		  armv8pmu_event_is_64bit(event)) ? 2 : 1;
+
+	return bitmap_weight(armpmu->cntr_mask, ARMV8_PMU_CYCLE_IDX) >= min_gp;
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
@@ -1021,15 +1081,17 @@ static int armv8pmu_get_event_idx(struct pmu_hw_events *cpuc,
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
 
+	if (armv8pmu_event_is_64bit(event) &&
+	    armv8pmu_event_want_user_access(event) &&
+	    !armv8pmu_has_long_event(cpu_pmu))
+		return -EAGAIN;
+
 	/*
 	 * Always prefer to place a instruction counter into the instruction counter,
 	 * but don't expose the instruction counter to userspace access as userspace
@@ -1046,7 +1108,7 @@ static int armv8pmu_get_event_idx(struct pmu_hw_events *cpuc,
 	/*
 	 * Otherwise use events counters
 	 */
-	if (armv8pmu_event_is_chained(event))
+	if (armv8pmu_event_needs_chaining(event))
 		return	armv8pmu_get_chain_idx(cpuc, cpu_pmu);
 	else
 		return armv8pmu_get_single_idx(cpuc, cpu_pmu);
@@ -1250,7 +1312,9 @@ static int __armv8_pmuv3_map_event(struct perf_event *event,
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
index 805449f1fa79..27c40e7f8bff 100644
--- a/include/linux/nmi.h
+++ b/include/linux/nmi.h
@@ -106,15 +106,34 @@ bool watchdog_touch_budget_allow(bool hrint_advanced, unsigned int *consec,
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
index a4f677c16b20..3c079b3cc558 100644
--- a/kernel/watchdog_perf.c
+++ b/kernel/watchdog_perf.c
@@ -12,6 +12,7 @@
 
 #define pr_fmt(fmt) "NMI watchdog: " fmt
 
+#include <linux/cpumask.h>
 #include <linux/panic.h>
 #include <linux/nmi.h>
 #include <linux/atomic.h>
@@ -22,8 +23,12 @@
 #include <linux/perf_event.h>
 
 static DEFINE_PER_CPU(struct perf_event *, watchdog_ev);
+static DEFINE_PER_CPU(bool, watchdog_ev_fallback);
+static DEFINE_PER_CPU(bool, watchdog_configured_cpu);
 
 static atomic_t watchdog_cpus = ATOMIC_INIT(0);
+static atomic_t watchdog_fallback_cpus = ATOMIC_INIT(0);
+static atomic_t watchdog_configured_cpus = ATOMIC_INIT(0);
 
 #ifdef CONFIG_HARDLOCKUP_CHECK_TIMESTAMP
 static DEFINE_PER_CPU(ktime_t, last_timestamp);
@@ -118,11 +123,97 @@ static void watchdog_overflow_callback(struct perf_event *event,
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
+void watchdog_hardlockup_start(void)
+{
+	bool active = (watchdog_enabled & WATCHDOG_HARDLOCKUP_ENABLED) &&
+		      watchdog_thresh > 0;
+	int cpu, count = 0;
+
+	for_each_possible_cpu(cpu) {
+		bool on = active && cpumask_test_cpu(cpu, &watchdog_cpumask);
+
+		WRITE_ONCE(per_cpu(watchdog_configured_cpu, cpu), on);
+		if (on)
+			count++;
+	}
+	atomic_set_release(&watchdog_configured_cpus, count);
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
+		       READ_ONCE(per_cpu(watchdog_ev_fallback, cpu));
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
+	    !atomic_read_acquire(&watchdog_fallback_cpus))
+		return false;
+	if (!pmu_cpus)
+		return true;
+
+	for_each_cpu(c, pmu_cpus) {
+		if (READ_ONCE(per_cpu(watchdog_ev_fallback, c)))
+			return true;
+	}
+	return false;
+}
+EXPORT_SYMBOL_GPL(hardlockup_detector_perf_uses_cycles);
+
+static struct perf_event *hardlockup_detector_event_create(unsigned int cpu,
+							  bool *used_fallback)
 {
 	struct perf_event_attr *wd_attr;
 	struct perf_event *evt;
 
+	*used_fallback = false;
 	wd_attr = &wd_hw_attr;
 	wd_attr->sample_period = hw_nmi_get_sample_period(watchdog_thresh);
 
@@ -134,6 +225,8 @@ static struct perf_event *hardlockup_detector_event_create(unsigned int cpu)
 		wd_attr->sample_period = hw_nmi_get_sample_period(watchdog_thresh);
 		evt = perf_event_create_kernel_counter(wd_attr, cpu, NULL,
 						       watchdog_overflow_callback, NULL);
+		if (!IS_ERR(evt))
+			*used_fallback = true;
 	}
 
 	return evt;
@@ -146,23 +239,30 @@ static struct perf_event *hardlockup_detector_event_create(unsigned int cpu)
 void watchdog_hardlockup_enable(unsigned int cpu)
 {
 	struct perf_event *evt;
+	bool used_fallback;
 
 	WARN_ON_ONCE(cpu != smp_processor_id());
 
-	evt = hardlockup_detector_event_create(cpu);
+	evt = hardlockup_detector_event_create(cpu, &used_fallback);
 	if (IS_ERR(evt)) {
 		pr_debug("Perf event create on CPU %d failed with %ld\n", cpu,
 			 PTR_ERR(evt));
 		return;
 	}
 
+	WARN_ONCE(this_cpu_read(watchdog_ev), "unexpected watchdog_ev leak");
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
@@ -180,7 +280,11 @@ void watchdog_hardlockup_disable(unsigned int cpu)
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
 }
@@ -260,6 +364,7 @@ int __init watchdog_hardlockup_probe(void)
 {
 	struct perf_event *evt;
 	unsigned int cpu;
+	bool used_fallback;
 	int ret;
 
 	if (!arch_perf_nmi_is_available())
@@ -273,7 +378,7 @@ int __init watchdog_hardlockup_probe(void)
 	 * The event is released immediately.
 	 */
 	cpu = raw_smp_processor_id();
-	evt = hardlockup_detector_event_create(cpu);
+	evt = hardlockup_detector_event_create(cpu, &used_fallback);
 	if (IS_ERR(evt)) {
 		pr_info("Perf NMI watchdog permanently disabled\n");
 		ret = PTR_ERR(evt);
-- 
2.32.0

