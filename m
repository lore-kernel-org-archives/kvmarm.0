Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798702354;
	b=tTnDj9TgGfBlTN9cT0ZCqPoc9SvTA5rNkOEBb70MJmtSvHK7jaDMwewDR9TnQYqW2/Se
	 GBsqOl5bCKpib1/xGJriyA0rIwRcUZ/iY2zB3wnQXCXwbvs2R3fErKz4khycBkumAuwl+
	 q4+0P7M4p2J2nFdjCQX8uWXzPgMkJZYX9LqSCwNl+7r4bQtj208045q4zqMu+rS1/lXdT
	 YAzx4ppLS4Ueh0mU4eUfCh9AR63BoFctbRJ0+bqQ6TWxJ4D1PKJzCXubWsgmWjAgJQkFa
	 qLKSNg3n4s9pAEbV0TBIw8mmLw+a0+FnX0ErtVYno+yBI7vbw9CdStMzWevRXoSTCrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798702354;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OfkYgbWXyl9dzDt+D/eYPzzwydJjx0+mNEdmivpFTy4=;
	b=qOvnFa9+ss2BV1s2MMGDok+qf8EZWaVXSeKKF1OBwtHN0wS50yjwyf5z12eONLUKUluJ
	 I8xs/CKdKNxUN8G5jEFRx+IWsimlzIFwL9o1R5mgZOfqSLfddz7gGwsVmEY8DrCVEpF2G
	 NGP+g2GOdF01xSK70z0U6ZqxOSFI7DGdZ/RGWt96oSgW84zsCvKJPxSU1rdVQgMljD1ze
	 Y3sCJzVpncc/jjls43zFrKRDLUWwWrypilaQHlFFF3eQ6Oq5Ec+qngsZqKhLKqszTIWwQ
	 WUp2OKmcQl7fnv+QwUstKRxmgHANdTBbrcAGDYhz/Ms0llnUaZ3tiyI48bkoAlAi7WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 245D0606A683
	for <kvmarm@lists.linux.dev>; Thu, 31 Dec 2026 07:32:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 245D0606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3bd0f5f2336so234946a91.0
        for <kvmarm@lists.linux.dev>; Wed, 30 Dec 2026 23:32:33 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798702352; x=1799307152;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OfkYgbWXyl9dzDt+D/eYPzzwydJjx0+mNEdmivpFTy4=;
        b=RSc+cYxswUNlPfWruPVoDJhUxhnvjuhl8/3r7/ddG+BqSlmPsb1RajS+vFLt5H6npE
         PeH9hvFwIKJbJMMRt4EfcaRWCEAS4vwOBwwZXYSW8dRSnFzS0b9h1JjbNEfoviaTOgTZ
         v4OVjQKasNVMgVOhhmx7T8VbHufbX1CjL9+Rgd9Ja5mLVGcXV6wRevBf4otM12+eGtsO
         J8vVUPxnn5avTEYUfJJLz1FJLGn4/xM2PmzFbx0Qkc1bypsoKXhCdwPNC5hABo+tPHLB
         kdr7Eo3AwoDbVmKNRNKy0U0kLtH5DD3NjlQFsRBj7koAEq/svTZ3Jbco1oMU0pLJxoZB
         gw4A==
X-Forwarded-Encrypted: i=1; AL+hErGXs3F/Wchbo1m6dYKT430YW2l+mxU7f5XEWWXUwvmGcLCcIo7E7JCqcEAf3kNG9oTe6qvstH8=@lists.linux.dev
X-Gm-Message-State: AB4q+uGnQb54zFJ2/ssy3hCP6QBkVAbL9+TlC0rx5tfITiuJ2kZ1sqS4
	Q0toeJ9YdF+OflsW5on43zxX3pnLrMlgvBFRVjnQUqATc+OxlAtu7rKj
X-Gm-Gg: AZFdTZeV+QlAKPd2PCJOeQxilMsc4BVBtLntQNQtxW2Lpawr5lIqIvV9jnAyx+X9UlA
	6VIkBDRhgMGW7VMaey9raFHryy/HVPXGMxcwYjWmL5voyvCwAmbbm/uxFLYMzpn//QOVV/8upXY
	YX9Wqmul4vZGhIF+7C973QZ+NkDyV2bb0SE4khOw1GULn87j3QkQQu6se0kgr5DhT+o8pzj6kxo
	e2JFYag+oe5PopAm/9L07gMqBvKBmgxvtxjnCd67VKqiWcYQcD4jf2Tz1UmuV/iCRnznqmsqEl9
	1VH1vGdYJ8Dc/I2NCbHHSPTGbkfVwC3+rrBdxRPYNjRfJBtdyCKgpa7DVDJiY10HoFU4AdKlw/q
	DtxJnpl3K95192gI0vz0t5exZh4BWH4YElVO8/P80on42zpYRuTUfsqaqLPpBzGvOYwHWcxuE5e
	788SwaZmKo+asL38N07NCHgg31erBnBTclVj3ZCraq0GjzqBUiLcUXVeFlFoQ0t8SdxR+0/hGl5
	RDk+t0ipV9ENECIKYs+Quq9sFn0U9Ecrp1zOx250Cvurgv5xtE3uCwQSOYBVCXSzb70Y2wUTm/K
	OkY1UaQh5ExpfYcH0CGwNlv9Ess+yOBhBLdCg+RM3KKTzEXefkPf4YbJ3HfWe6BZ+C6CtLVIrT/
	F
X-Received: by 2002:a17:90b:3c90:b0:3bb:9924:d296 with SMTP id 98e67ed59e1d1-3bbbb4a13a9mr24547620a91.21.1798702351967;
        Wed, 30 Dec 2026 23:32:31 -0800 (PST)
Received: from localhost.localdomain ([134.195.101.30])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd176597dsm45676663a91.11.2026.12.30.23.32.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 23:32:31 -0800 (PST)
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
Subject: [PATCH v5 7/7] lkdtm/bugs & watchdog: add KUnit white-box and arm64 hardlockup fault-injection tests
Date: Thu, 31 Dec 2026 15:31:11 +0800
Message-Id: <20261231073111.22366-8-xiehongyu1@kylinos.cn>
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

Add per-patch KUnit unit/white-box tests and deterministic LKDTM
fault-injection triggers for the arm64 hardlockup blind-spot
mitigations:

- kernel/watchdog_kunit.c (CONFIG_WATCHDOG_KUNIT_TEST): 11 KUnit unit
  and white-box tests covering Patch 1 (touch budget saturation and
  runtime increase), Patch 2 (arm64 PV_TIME_ST threshold & pause
  detection), Patch 3 (WDOG_STOP_ON_PANIC policy & atomic panic stop
  handler), Patch 4 (cpuhp stall state & step name resolution),
  Patch 5 (arm_pmuv3 watchdog cycle counter filter), and Patch 6
  (nohz_full per-CPU heartbeat FSM & APIs).
- drivers/misc/lkdtm/bugs.c: add HARDLOCKUP_TOUCH, HARDLOCKUP_DAIF,
  HARDLOCKUP_WFI, HARDLOCKUP_ALLCPU, CPUHP_AP_STALL, and NOHZ_HB_STALL
  crash types.

Signed-off-by: Hongyu Xie <xiehongyu1@kylinos.cn>
---
 drivers/misc/lkdtm/bugs.c | 173 ++++++++++++
 kernel/Makefile           |   1 +
 kernel/watchdog_kunit.c   | 536 ++++++++++++++++++++++++++++++++++++++
 lib/Kconfig.debug         |  16 ++
 4 files changed, 726 insertions(+)
 create mode 100644 kernel/watchdog_kunit.c

diff --git a/drivers/misc/lkdtm/bugs.c b/drivers/misc/lkdtm/bugs.c
index 7c799fef89a8..74f7e275138c 100644
--- a/drivers/misc/lkdtm/bugs.c
+++ b/drivers/misc/lkdtm/bugs.c
@@ -7,9 +7,13 @@
  */
 #include "lkdtm.h"
 #include <linux/cpu.h>
+#include <linux/cpuhotplug.h>
+#include <linux/delay.h>
 #include <linux/efi.h>
+#include <linux/limits.h>
 #include <linux/list.h>
 #include <linux/hrtimer.h>
+#include <linux/nmi.h>
 #include <linux/sched.h>
 #include <linux/sched/signal.h>
 #include <linux/sched/task_stack.h>
@@ -338,6 +342,169 @@ static void lkdtm_HARDLOCKUP(void)
 		cpu_relax();
 }
 
+static void lkdtm_HARDLOCKUP_TOUCH(void)
+{
+	local_irq_disable();
+	for (;;) {
+		touch_nmi_watchdog();
+		mdelay(100);
+	}
+}
+
+static void lkdtm_HARDLOCKUP_DAIF(void)
+{
+#ifdef CONFIG_ARM64
+	/* Mask both PSTATE.I and PSTATE.F to preserve the arm64 DAIF invariant. */
+	asm volatile("msr daifset, #3" ::: "memory");
+	for (;;)
+		cpu_relax();
+#else
+	pr_info("XFAIL: this test is arm64-only\n");
+#endif
+}
+
+static void lkdtm_HARDLOCKUP_WFI(void)
+{
+#ifdef CONFIG_ARM64
+	/*
+	 * Use local_irq_disable() rather than raw DAIF masking so that on
+	 * CONFIG_ARM64_PSEUDO_NMI kernels normal IRQs are masked via
+	 * ICC_PMR_EL1 (preventing pending timer ticks from waking WFI into a
+	 * busy spin while leaving pseudo-NMIs unmasked).
+	 */
+	if (!system_uses_irq_prio_masking())
+		pr_warn("gicv3_pseudo_nmi inactive; pending IRQs may wake WFI into a busy spin\n");
+	local_irq_disable();
+	for (;;) {
+		dsb(sy);
+		wfi();
+	}
+#else
+	pr_info("XFAIL: this test is arm64-only\n");
+#endif
+}
+
+static void lkdtm_allcpu_lockup_fn(void *unused)
+{
+	local_irq_disable();
+	for (;;)
+		cpu_relax();
+}
+
+static void lkdtm_HARDLOCKUP_ALLCPU(void)
+{
+	on_each_cpu(lkdtm_allcpu_lockup_fn, NULL, 0);
+}
+
+static DEFINE_MUTEX(lkdtm_cpuhp_stall_lock);
+static unsigned int lkdtm_cpuhp_stall_target = UINT_MAX;
+
+static int lkdtm_cpuhp_stall_cb(unsigned int cpu)
+{
+	unsigned long flags;
+
+	if (cpu != READ_ONCE(lkdtm_cpuhp_stall_target))
+		return 0;
+
+	local_irq_save(flags);
+	pr_info("CPU%u stalling inside cpuhp AP callback for 17s\n", cpu);
+	mdelay(17000);
+	local_irq_restore(flags);
+	return 0;
+}
+
+static void lkdtm_CPUHP_AP_STALL(void)
+{
+	unsigned int target;
+	int state;
+
+	mutex_lock(&lkdtm_cpuhp_stall_lock);
+	cpus_read_lock();
+	migrate_disable();
+	target = cpumask_any_but(cpu_online_mask, smp_processor_id());
+	if (target >= nr_cpu_ids) {
+		migrate_enable();
+		cpus_read_unlock();
+		pr_info("XFAIL: requires at least 2 online CPUs\n");
+		mutex_unlock(&lkdtm_cpuhp_stall_lock);
+		return;
+	}
+
+	WRITE_ONCE(lkdtm_cpuhp_stall_target, target);
+	state = cpuhp_setup_state_cpuslocked(CPUHP_AP_ONLINE_DYN,
+					     "lkdtm/cpuhp_ap_stall:online",
+					     lkdtm_cpuhp_stall_cb, NULL);
+	WRITE_ONCE(lkdtm_cpuhp_stall_target, UINT_MAX);
+	if (state >= 0)
+		cpuhp_remove_state_nocalls_cpuslocked(state);
+	migrate_enable();
+	cpus_read_unlock();
+	if (state < 0)
+		pr_err("failed to register cpuhp stall state (%d)\n", state);
+	mutex_unlock(&lkdtm_cpuhp_stall_lock);
+}
+
+static DEFINE_MUTEX(lkdtm_nohz_hb_stall_lock);
+
+static void lkdtm_nohz_hb_kick_fn(void *unused)
+{
+	watchdog_nohz_heartbeat_kick();
+}
+
+static void lkdtm_NOHZ_HB_STALL(void)
+{
+	unsigned int thresh, cpu;
+	int i, ret;
+
+	if (!IS_ENABLED(CONFIG_LOCKUP_DETECTOR)) {
+		pr_info("XFAIL: CONFIG_LOCKUP_DETECTOR is disabled\n");
+		return;
+	}
+
+	mutex_lock(&lkdtm_nohz_hb_stall_lock);
+
+	thresh = watchdog_nohz_heartbeat_thresh();
+	if (!thresh) {
+		pr_info("XFAIL: watchdog_nohz_thresh is 0\n");
+		mutex_unlock(&lkdtm_nohz_hb_stall_lock);
+		return;
+	}
+
+	cpu = task_cpu(current);
+	ret = watchdog_nohz_heartbeat_register(cpu);
+	if (ret) {
+		if (ret == -EBUSY)
+			pr_info("XFAIL: CPU%u already has a live nohz heartbeat monitor\n",
+				cpu);
+		else
+			pr_err("failed to register nohz_full heartbeat on CPU%u (%d)\n",
+			       cpu, ret);
+		mutex_unlock(&lkdtm_nohz_hb_stall_lock);
+		return;
+	}
+
+	pr_info("registering nohz_full heartbeat on CPU%u (thresh=%us)\n",
+		cpu, thresh);
+	for (i = 0; i < 20; i++) {
+		ret = smp_call_function_single(cpu, lkdtm_nohz_hb_kick_fn,
+					       NULL, 1);
+		if (ret) {
+			pr_warn("CPU%u went offline during heartbeat kick (%d)\n",
+				cpu, ret);
+			goto out_unreg;
+		}
+		msleep(50);
+	}
+
+	pr_info("stopping nohz_full heartbeat kicks on CPU%u for %us\n",
+		cpu, thresh + 2);
+	msleep_interruptible((thresh + 2) * 1000);
+out_unreg:
+	watchdog_nohz_heartbeat_unregister(cpu);
+	pr_info("unregistered nohz_full heartbeat on CPU%u cleanly\n", cpu);
+	mutex_unlock(&lkdtm_nohz_hb_stall_lock);
+}
+
 static void __lkdtm_SMP_CALL_LOCKUP(void *unused)
 {
 	for (;;)
@@ -894,6 +1061,12 @@ static struct crashtype crashtypes[] = {
 	CRASHTYPE(UNALIGNED_LOAD_STORE_WRITE),
 	CRASHTYPE(SOFTLOCKUP),
 	CRASHTYPE(HARDLOCKUP),
+	CRASHTYPE(HARDLOCKUP_TOUCH),
+	CRASHTYPE(HARDLOCKUP_DAIF),
+	CRASHTYPE(HARDLOCKUP_WFI),
+	CRASHTYPE(HARDLOCKUP_ALLCPU),
+	CRASHTYPE(CPUHP_AP_STALL),
+	CRASHTYPE(NOHZ_HB_STALL),
 	CRASHTYPE(SMP_CALL_LOCKUP),
 	CRASHTYPE(SPINLOCKUP),
 	CRASHTYPE(HUNG_TASK),
diff --git a/kernel/Makefile b/kernel/Makefile
index 68dd69072462..d74e368ac93e 100644
--- a/kernel/Makefile
+++ b/kernel/Makefile
@@ -143,6 +143,7 @@ obj-$(CONFIG_RESOURCE_KUNIT_TEST) += resource_kunit.o
 obj-$(CONFIG_CRED_KUNIT_TEST) += cred_kunit.o
 obj-$(CONFIG_SYSCTL_KUNIT_TEST) += sysctl-test.o
 obj-$(CONFIG_USER_NS_MAP_KUNIT_TEST) += tests/user_ns_map_kunit.o
+obj-$(CONFIG_WATCHDOG_KUNIT_TEST) += watchdog_kunit.o
 
 CFLAGS_kstack_erase.o += $(DISABLE_KSTACK_ERASE)
 CFLAGS_kstack_erase.o += $(call cc-option,-mgeneral-regs-only)
diff --git a/kernel/watchdog_kunit.c b/kernel/watchdog_kunit.c
new file mode 100644
index 000000000000..2970dbc06c56
--- /dev/null
+++ b/kernel/watchdog_kunit.c
@@ -0,0 +1,536 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Per-patch KUnit unit & white-box tests for arm64 hardlockup detection and
+ * debuggability extensions (Patches 1..6).
+ */
+
+#include <kunit/test.h>
+#include <kunit/visibility.h>
+#include <linux/cpuhotplug.h>
+#include <linux/cpumask.h>
+#include <linux/errno.h>
+#include <linux/jiffies.h>
+#include <linux/ktime.h>
+#include <linux/module.h>
+#include <linux/nmi.h>
+#include <linux/perf_event.h>
+#include <linux/smp.h>
+#include <linux/types.h>
+#include <linux/watchdog.h>
+#ifdef CONFIG_ARM64
+#include <asm/paravirt.h>
+#endif
+#if IS_ENABLED(CONFIG_ARM_PMUV3)
+#include <linux/perf/arm_pmuv3.h>
+#endif
+
+MODULE_IMPORT_NS("EXPORTED_FOR_KUNIT_TESTING");
+
+#ifdef CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER
+/* Patch 1: Normal hrtimer progress resets consecutive touch counter */
+static void p1_touch_budget_normal_advance_test(struct kunit *test)
+{
+	unsigned int consec = 2;
+	int missed = 2;
+
+	KUNIT_EXPECT_TRUE(test,
+			  watchdog_touch_budget_allow(true, &consec, &missed,
+						      3, 1, false));
+	KUNIT_EXPECT_EQ(test, consec, 0U);
+	KUNIT_EXPECT_EQ(test, missed, 0);
+}
+
+/* Patch 1: Consecutive touches saturate at budget and account buddy sub-ticks */
+static void p1_touch_budget_exhaustion_test(struct kunit *test)
+{
+	unsigned int consec = 0;
+	int missed = 0;
+
+	KUNIT_EXPECT_TRUE(test,
+			  watchdog_touch_budget_allow(false, &consec, &missed,
+						      1, 3, false));
+	KUNIT_EXPECT_EQ(test, consec, 1U);
+	KUNIT_EXPECT_TRUE(test,
+			  watchdog_touch_budget_allow(false, &consec, &missed,
+						      1, 3, false));
+	KUNIT_EXPECT_EQ(test, consec, 2U);
+	KUNIT_EXPECT_TRUE(test,
+			  watchdog_touch_budget_allow(false, &consec, &missed,
+						      1, 3, false));
+	KUNIT_EXPECT_EQ(test, consec, 3U);
+	KUNIT_EXPECT_FALSE(test,
+			   watchdog_touch_budget_allow(false, &consec, &missed,
+						       1, 3, false));
+	KUNIT_EXPECT_EQ(test, consec, 3U);
+
+	/* Raising budget at runtime from 3 to 4 grants one more exemption */
+	KUNIT_EXPECT_TRUE(test,
+			  watchdog_touch_budget_allow(false, &consec, &missed,
+						      1, 4, false));
+	KUNIT_EXPECT_EQ(test, consec, 4U);
+	KUNIT_EXPECT_FALSE(test,
+			   watchdog_touch_budget_allow(false, &consec, &missed,
+						       1, 4, false));
+
+	/* Buddy mode (miss_thresh=3): 2 prior misses + touch charges all 3 sub-ticks */
+	consec = 0;
+	missed = 2;
+	KUNIT_EXPECT_TRUE(test,
+			  watchdog_touch_budget_allow(false, &consec, &missed,
+						      3, 1, false));
+	KUNIT_EXPECT_EQ(test, consec, 3U);
+	KUNIT_EXPECT_EQ(test, missed, 0);
+
+	/* Partial buddy exhaustion: 1 sub-tick left against 2 prior misses */
+	consec = 2;
+	missed = 2;
+	KUNIT_EXPECT_FALSE(test,
+			   watchdog_touch_budget_allow(false, &consec, &missed,
+						       3, 1, false));
+	KUNIT_EXPECT_EQ(test, consec, 3U);
+	KUNIT_EXPECT_EQ(test, missed, 1);
+}
+
+/* Patch 1: Budget == 0 preserves legacy unlimited touch exemptions */
+static void p1_touch_budget_zero_unlimited_test(struct kunit *test)
+{
+	unsigned int consec = 0;
+	int missed = 2;
+	int i;
+
+	for (i = 0; i < 10; i++)
+		KUNIT_EXPECT_TRUE(test,
+				  watchdog_touch_budget_allow(false, &consec,
+							      &missed, 3, 0,
+							      false));
+	KUNIT_EXPECT_EQ(test, consec, 0U);
+	KUNIT_EXPECT_EQ(test, missed, 0);
+}
+
+/* Patch 1: Active KGDB debugger session stays exempt past budget */
+static void p1_touch_budget_debugger_exempt_test(struct kunit *test)
+{
+	unsigned int consec = 5;
+	int missed = 1;
+
+	KUNIT_EXPECT_TRUE(test,
+			  watchdog_touch_budget_allow(false, &consec, &missed,
+						      1, 2, true));
+	KUNIT_EXPECT_EQ(test, consec, 5U);
+	KUNIT_EXPECT_EQ(test, missed, 0);
+}
+#endif /* CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER */
+
+#if defined(CONFIG_ARM64) && defined(CONFIG_PARAVIRT)
+/* Patch 2: Steal-time pause threshold (2/5 * watchdog_thresh) & 1s floor */
+static void p2_arm64_pv_steal_thresh_calc_test(struct kunit *test)
+{
+	KUNIT_EXPECT_EQ(test, arm64_pv_steal_thresh_ns(0), NSEC_PER_SEC);
+	KUNIT_EXPECT_EQ(test, arm64_pv_steal_thresh_ns(1), NSEC_PER_SEC);
+	KUNIT_EXPECT_EQ(test, arm64_pv_steal_thresh_ns(2), NSEC_PER_SEC);
+	KUNIT_EXPECT_EQ(test, arm64_pv_steal_thresh_ns(10),
+			4ULL * NSEC_PER_SEC);
+	KUNIT_EXPECT_EQ(test, arm64_pv_steal_thresh_ns(20),
+			8ULL * NSEC_PER_SEC);
+}
+
+/* Patch 2: Split-burst steal accumulation, 1s+4s freeze, overcommit & rollback */
+static void p2_arm64_pv_steal_pause_detection_test(struct kunit *test)
+{
+	u64 last_steal = 0, last_mono = 0, accum = 0;
+	bool inited = false;
+	u64 thresh = 4ULL * NSEC_PER_SEC;
+	int i;
+
+	/* First sample initializes baseline without false positive */
+	KUNIT_EXPECT_FALSE(test,
+			   arm64_pv_steal_check_pause(20ULL * NSEC_PER_SEC,
+						      100ULL * NSEC_PER_SEC,
+						      &last_steal, &last_mono,
+						      &accum, &inited, thresh));
+	KUNIT_EXPECT_TRUE(test, inited);
+	KUNIT_EXPECT_EQ(test, last_steal, 20ULL * NSEC_PER_SEC);
+	KUNIT_EXPECT_EQ(test, accum, 0ULL);
+
+	/* Steady 5% trickle steal stays below burst gate */
+	for (i = 1; i <= 30; i++) {
+		u64 s = (20ULL * NSEC_PER_SEC) + (u64)i * 200000000ULL;
+		u64 m = (100ULL * NSEC_PER_SEC) + (u64)i * 4ULL * NSEC_PER_SEC;
+
+		KUNIT_EXPECT_FALSE(test,
+				   arm64_pv_steal_check_pause(s, m, &last_steal,
+							      &last_mono,
+							      &accum, &inited,
+							      thresh));
+	}
+	KUNIT_EXPECT_EQ(test, accum, 0ULL);
+
+	/* Sustained 50% overcommit must not accumulate into a false pause */
+	for (i = 1; i <= 5; i++) {
+		u64 s = last_steal + 2ULL * NSEC_PER_SEC;
+		u64 m = last_mono + 4ULL * NSEC_PER_SEC;
+
+		KUNIT_EXPECT_FALSE(test,
+				   arm64_pv_steal_check_pause(s, m, &last_steal,
+							      &last_mono,
+							      &accum, &inited,
+							      thresh));
+	}
+	KUNIT_EXPECT_EQ(test, accum, 0ULL);
+
+	/* 1s normal execution followed by a 4s host freeze triggers */
+	KUNIT_EXPECT_TRUE(test,
+			  arm64_pv_steal_check_pause(last_steal + 4ULL * NSEC_PER_SEC,
+						     last_mono + 5ULL * NSEC_PER_SEC,
+						     &last_steal, &last_mono,
+						     &accum, &inited, thresh));
+	KUNIT_EXPECT_EQ(test, accum, 0ULL);
+
+	/* Split host pause across two callers (2.2s + 2.2s >= 4.0s) triggers */
+	KUNIT_EXPECT_FALSE(test,
+			   arm64_pv_steal_check_pause(last_steal + 2200000000ULL,
+						      last_mono + 2210000000ULL,
+						      &last_steal, &last_mono,
+						      &accum, &inited, thresh));
+	KUNIT_EXPECT_TRUE(test,
+			  arm64_pv_steal_check_pause(last_steal + 2200000000ULL,
+						     last_mono + 2210000000ULL,
+						     &last_steal, &last_mono,
+						     &accum, &inited, thresh));
+	KUNIT_EXPECT_EQ(test, accum, 0ULL);
+
+	/* Back-to-back caller in same tick observes zero remaining delta */
+	KUNIT_EXPECT_FALSE(test,
+			   arm64_pv_steal_check_pause(last_steal, last_mono + 1000ULL,
+						      &last_steal, &last_mono,
+						      &accum, &inited, thresh));
+
+	/* Unpolled 15s VM freeze followed by 6s run triggers (>=2:1 steal:run) */
+	KUNIT_EXPECT_TRUE(test,
+			  arm64_pv_steal_check_pause(last_steal + 15ULL * NSEC_PER_SEC,
+						     last_mono + 21ULL * NSEC_PER_SEC,
+						     &last_steal, &last_mono,
+						     &accum, &inited, thresh));
+
+	/* 66s tickless userspace followed by 22s VM freeze triggers (>=2x thresh) */
+	KUNIT_EXPECT_TRUE(test,
+			  arm64_pv_steal_check_pause(last_steal + 22ULL * NSEC_PER_SEC,
+						     last_mono + 88ULL * NSEC_PER_SEC,
+						     &last_steal, &last_mono,
+						     &accum, &inited,
+						     10500000000ULL));
+
+	/* Live-migration steal counter rollback resets baseline cleanly */
+	KUNIT_EXPECT_FALSE(test,
+			   arm64_pv_steal_check_pause(1ULL * NSEC_PER_SEC,
+						      last_mono + NSEC_PER_SEC,
+						      &last_steal, &last_mono,
+						      &accum, &inited, thresh));
+	KUNIT_EXPECT_EQ(test, last_steal, 1ULL * NSEC_PER_SEC);
+	KUNIT_EXPECT_EQ(test, accum, 0ULL);
+}
+#endif
+
+#if IS_REACHABLE(CONFIG_WATCHDOG_CORE)
+struct mock_wdt_ctx {
+	int stop_calls;
+	int ret_code;
+};
+
+static int mock_wdt_start(struct watchdog_device *wdd)
+{
+	return 0;
+}
+
+static int mock_wdt_stop(struct watchdog_device *wdd)
+{
+	struct mock_wdt_ctx *ctx = watchdog_get_drvdata(wdd);
+
+	ctx->stop_calls++;
+	return ctx->ret_code;
+}
+
+static const struct watchdog_ops mock_wdt_ops = {
+	.owner = THIS_MODULE,
+	.start = mock_wdt_start,
+	.stop = mock_wdt_stop,
+};
+
+/* Patch 3: WDOG_STOP_ON_PANIC bit & module-parameter override policy */
+static void p3_watchdog_stop_on_panic_policy_test(struct kunit *test)
+{
+	struct watchdog_device wdd = { };
+
+	KUNIT_EXPECT_FALSE(test, test_bit(WDOG_STOP_ON_PANIC, &wdd.status));
+	watchdog_stop_on_panic(&wdd);
+	KUNIT_EXPECT_TRUE(test, test_bit(WDOG_STOP_ON_PANIC, &wdd.status));
+
+	/* -1 preserves driver opt-in */
+	watchdog_apply_stop_on_panic_policy(&wdd, -1);
+	KUNIT_EXPECT_TRUE(test, test_bit(WDOG_STOP_ON_PANIC, &wdd.status));
+
+	/* 0 forces policy off */
+	watchdog_apply_stop_on_panic_policy(&wdd, 0);
+	KUNIT_EXPECT_FALSE(test, test_bit(WDOG_STOP_ON_PANIC, &wdd.status));
+
+	/* 1 forces policy on for atomic-safe drivers */
+	watchdog_apply_stop_on_panic_policy(&wdd, 1);
+	KUNIT_EXPECT_TRUE(test, test_bit(WDOG_STOP_ON_PANIC, &wdd.status));
+
+	/* 1 must not enable non-atomic drivers */
+	clear_bit(WDOG_STOP_ON_PANIC, &wdd.status);
+	clear_bit(WDOG_ATOMIC_PANIC_STOP, &wdd.status);
+	watchdog_apply_stop_on_panic_policy(&wdd, 1);
+	KUNIT_EXPECT_FALSE(test, test_bit(WDOG_STOP_ON_PANIC, &wdd.status));
+}
+
+/* Patch 3: Atomic panic stop handler clears both RUNNING and ACTIVE on success */
+static void p3_watchdog_panic_handler_mock_test(struct kunit *test)
+{
+	struct mock_wdt_ctx ctx = { .stop_calls = 0, .ret_code = 0 };
+	struct watchdog_device wdd = { .ops = &mock_wdt_ops };
+
+	watchdog_set_drvdata(&wdd, &ctx);
+
+	/* Inactive hardware watchdog is not stopped */
+	KUNIT_EXPECT_EQ(test, watchdog_handle_panic_device(&wdd), 0);
+	KUNIT_EXPECT_EQ(test, ctx.stop_calls, 0);
+
+	/* Running hardware watchdog is stopped and bits cleared; nested panic is a no-op */
+	set_bit(WDOG_HW_RUNNING, &wdd.status);
+	set_bit(WDOG_ACTIVE, &wdd.status);
+	KUNIT_EXPECT_EQ(test, watchdog_handle_panic_device(&wdd), 0);
+	KUNIT_EXPECT_EQ(test, ctx.stop_calls, 1);
+	KUNIT_EXPECT_FALSE(test, watchdog_hw_running(&wdd));
+	KUNIT_EXPECT_FALSE(test, watchdog_active(&wdd));
+	KUNIT_EXPECT_EQ(test, watchdog_handle_panic_device(&wdd), 0);
+	KUNIT_EXPECT_EQ(test, ctx.stop_calls, 1);
+
+	/* Failed stop preserves WDOG_HW_RUNNING bit */
+	ctx.ret_code = -EIO;
+	set_bit(WDOG_HW_RUNNING, &wdd.status);
+	KUNIT_EXPECT_EQ(test, watchdog_handle_panic_device(&wdd), -EIO);
+	KUNIT_EXPECT_EQ(test, ctx.stop_calls, 2);
+	KUNIT_EXPECT_TRUE(test, watchdog_hw_running(&wdd));
+
+	/* Active window during watchdog_stop() still triggers panic stop */
+	ctx.ret_code = 0;
+	clear_bit(WDOG_HW_RUNNING, &wdd.status);
+	set_bit(WDOG_ACTIVE, &wdd.status);
+	KUNIT_EXPECT_EQ(test, watchdog_handle_panic_device(&wdd), 0);
+	KUNIT_EXPECT_EQ(test, ctx.stop_calls, 3);
+	KUNIT_EXPECT_FALSE(test, watchdog_active(&wdd));
+}
+#endif /* CONFIG_WATCHDOG_CORE */
+
+#ifdef CONFIG_SMP
+/* Patch 4: CPU hotplug AP stall state selector & step name lookup */
+static void p4_cpuhp_ap_stall_state_and_name_test(struct kunit *test)
+{
+	const char *name;
+
+	/* Active callback overrides post-decremented teardown st->state */
+	KUNIT_EXPECT_EQ(test,
+			cpuhp_ap_stall_state(false, CPUHP_AP_ONLINE_DYN,
+					     CPUHP_INVALID,
+					     CPUHP_AP_ONLINE_DYN - 1),
+			CPUHP_AP_ONLINE_DYN);
+
+	/* Idle multi-step fallback when no callback is currently active */
+	KUNIT_EXPECT_EQ(test,
+			cpuhp_ap_stall_state(false, CPUHP_INVALID,
+					     CPUHP_AP_ONLINE_DYN,
+					     CPUHP_TEARDOWN_CPU),
+			CPUHP_TEARDOWN_CPU);
+
+	/* Single-callback mode fallback when no callback is currently active */
+	KUNIT_EXPECT_EQ(test,
+			cpuhp_ap_stall_state(true, CPUHP_INVALID,
+					     CPUHP_AP_ONLINE_DYN,
+					     CPUHP_TEARDOWN_CPU),
+			CPUHP_AP_ONLINE_DYN);
+
+	name = cpuhp_ap_stall_step_name(CPUHP_TEARDOWN_CPU);
+	KUNIT_ASSERT_NOT_NULL(test, name);
+	KUNIT_EXPECT_NE(test, strcmp(name, "unnamed"), 0);
+
+	/* Out-of-bounds state safely falls back to "unnamed" */
+	KUNIT_EXPECT_STREQ(test,
+			   cpuhp_ap_stall_step_name((enum cpuhp_state)9999),
+			   "unnamed");
+}
+#endif /* CONFIG_SMP */
+
+#if IS_ENABLED(CONFIG_ARM_PMUV3)
+static void dummy_non_wdog_overflow(struct perf_event *event,
+				    struct perf_sample_data *data,
+				    struct pt_regs *regs)
+{
+}
+
+/* Patch 5: arm_pmuv3 watchdog cycle counter predicate rejects non-watchdog events */
+static void p5_arm_pmuv3_watchdog_event_filter_test(struct kunit *test)
+{
+	struct perf_event *ev;
+
+	ev = kunit_kzalloc(test, sizeof(*ev), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, ev);
+
+	/* Arbitrary pinned kernel CPU_CYCLES event (e.g. rcutorture) -> false */
+	ev->attach_state = 0;
+	ev->attr.pinned = 1;
+	ev->overflow_handler = dummy_non_wdog_overflow;
+	ev->attr.type = PERF_TYPE_HARDWARE;
+	ev->attr.config = PERF_COUNT_HW_CPU_CYCLES;
+	KUNIT_EXPECT_FALSE(test, armv8pmu_is_watchdog_cycle_event(ev));
+
+	/* Task-attached userspace pinned cycle event -> false */
+	ev->attach_state = PERF_ATTACH_TASK;
+	KUNIT_EXPECT_FALSE(test, armv8pmu_is_watchdog_cycle_event(ev));
+
+	/* NULL overflow handler -> false */
+	ev->attach_state = 0;
+	ev->overflow_handler = NULL;
+	KUNIT_EXPECT_FALSE(test, armv8pmu_is_watchdog_cycle_event(ev));
+}
+#endif /* CONFIG_ARM_PMUV3 */
+
+#ifdef CONFIG_LOCKUP_DETECTOR
+struct nohz_hb_kick_ctx {
+	unsigned int kcpu;
+	unsigned long b0;
+	unsigned long b1;
+};
+
+static void p6_nohz_hb_kick_ipi(void *data)
+{
+	struct nohz_hb_kick_ctx *ctx = data;
+
+	ctx->kcpu = smp_processor_id();
+	ctx->b0 = watchdog_nohz_heartbeat_read_beats(ctx->kcpu);
+	watchdog_nohz_heartbeat_kick();
+	ctx->b1 = watchdog_nohz_heartbeat_read_beats(ctx->kcpu);
+}
+
+/* Patch 6: nohz_full heartbeat FSM & live per-CPU register/kick/unregister */
+static void p6_s4_nohz_heartbeat_stall_and_api_test(struct kunit *test)
+{
+	unsigned long saved = 10;
+	unsigned long last_j = 1000;
+	unsigned long thresh = 5 * HZ;
+	bool warned = false;
+	struct nohz_hb_kick_ctx kick_ctx = { };
+	unsigned int cpu;
+	int ret;
+
+	KUNIT_EXPECT_FALSE(test,
+			   watchdog_nohz_hb_check_one(11, &saved, &last_j,
+						      &warned, 1000 + 2 * HZ,
+						      thresh));
+	KUNIT_EXPECT_EQ(test, saved, 11UL);
+	KUNIT_EXPECT_EQ(test, last_j, 1000UL + 2 * HZ);
+	KUNIT_EXPECT_FALSE(test, warned);
+
+	KUNIT_EXPECT_FALSE(test,
+			   watchdog_nohz_hb_check_one(11, &saved, &last_j,
+						      &warned, 1000 + 6 * HZ,
+						      thresh));
+	KUNIT_EXPECT_FALSE(test, warned);
+
+	KUNIT_EXPECT_TRUE(test,
+			  watchdog_nohz_hb_check_one(11, &saved, &last_j,
+						     &warned, 1000 + 7 * HZ,
+						     thresh));
+	KUNIT_EXPECT_TRUE(test, warned);
+
+	KUNIT_EXPECT_FALSE(test,
+			   watchdog_nohz_hb_check_one(11, &saved, &last_j,
+						      &warned, 1000 + 8 * HZ,
+						      thresh));
+
+	KUNIT_EXPECT_FALSE(test,
+			   watchdog_nohz_hb_check_one(12, &saved, &last_j,
+						      &warned, 1000 + 9 * HZ,
+						      thresh));
+	KUNIT_EXPECT_FALSE(test, warned);
+
+	/* Out-of-range CPU safety check */
+	KUNIT_EXPECT_EQ(test, watchdog_nohz_heartbeat_register(nr_cpu_ids + 4),
+			-EINVAL);
+	KUNIT_EXPECT_FALSE(test,
+			   watchdog_nohz_heartbeat_is_registered(nr_cpu_ids));
+
+	/*
+	 * Register with migration enabled (watchdog_nohz_heartbeat_register()
+	 * takes cpus_read_lock()) and run the kick on the exact target CPU via
+	 * smp_call_function_single() to avoid ABBA deadlock with CPU hotplug.
+	 */
+	cpu = raw_smp_processor_id();
+	ret = watchdog_nohz_heartbeat_register(cpu);
+	if (ret) {
+		if (ret == -EBUSY) {
+			kunit_skip(test,
+				   "CPU%u already has a live heartbeat monitor",
+				   cpu);
+			return;
+		}
+		KUNIT_FAIL(test,
+			   "watchdog_nohz_heartbeat_register(%u) failed: %d",
+			   cpu, ret);
+		return;
+	}
+
+	ret = smp_call_function_single(cpu, p6_nohz_hb_kick_ipi, &kick_ctx, 1);
+	if (ret == -ENXIO) {
+		watchdog_nohz_heartbeat_unregister(cpu);
+		kunit_skip(test, "CPU%u went offline during heartbeat kick",
+			   cpu);
+		return;
+	}
+	KUNIT_EXPECT_TRUE(test, watchdog_nohz_heartbeat_is_registered(cpu));
+	KUNIT_EXPECT_EQ(test, watchdog_nohz_heartbeat_register(cpu), -EBUSY);
+	KUNIT_EXPECT_EQ(test, ret, 0);
+	KUNIT_EXPECT_EQ(test, kick_ctx.kcpu, cpu);
+	KUNIT_EXPECT_EQ(test, kick_ctx.b1, kick_ctx.b0 + 1);
+
+	watchdog_nohz_heartbeat_unregister(cpu);
+	KUNIT_EXPECT_FALSE(test, watchdog_nohz_heartbeat_is_registered(cpu));
+}
+#endif /* CONFIG_LOCKUP_DETECTOR */
+
+static struct kunit_case watchdog_kunit_cases[] = {
+#ifdef CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER
+	KUNIT_CASE(p1_touch_budget_normal_advance_test),
+	KUNIT_CASE(p1_touch_budget_exhaustion_test),
+	KUNIT_CASE(p1_touch_budget_zero_unlimited_test),
+	KUNIT_CASE(p1_touch_budget_debugger_exempt_test),
+#endif
+#if defined(CONFIG_ARM64) && defined(CONFIG_PARAVIRT)
+	KUNIT_CASE(p2_arm64_pv_steal_thresh_calc_test),
+	KUNIT_CASE(p2_arm64_pv_steal_pause_detection_test),
+#endif
+#if IS_REACHABLE(CONFIG_WATCHDOG_CORE)
+	KUNIT_CASE(p3_watchdog_stop_on_panic_policy_test),
+	KUNIT_CASE(p3_watchdog_panic_handler_mock_test),
+#endif
+#ifdef CONFIG_SMP
+	KUNIT_CASE(p4_cpuhp_ap_stall_state_and_name_test),
+#endif
+#if IS_ENABLED(CONFIG_ARM_PMUV3)
+	KUNIT_CASE(p5_arm_pmuv3_watchdog_event_filter_test),
+#endif
+#ifdef CONFIG_LOCKUP_DETECTOR
+	KUNIT_CASE(p6_s4_nohz_heartbeat_stall_and_api_test),
+#endif
+	{}
+};
+
+static struct kunit_suite watchdog_kunit_suite = {
+	.name = "watchdog-hardlockup-debug",
+	.test_cases = watchdog_kunit_cases,
+};
+
+kunit_test_suite(watchdog_kunit_suite);
+
+MODULE_DESCRIPTION("KUnit tests for hardlockup debuggability extensions");
+MODULE_LICENSE("GPL");
diff --git a/lib/Kconfig.debug b/lib/Kconfig.debug
index ad803ac4bd3a..0fb7865496f0 100644
--- a/lib/Kconfig.debug
+++ b/lib/Kconfig.debug
@@ -2860,6 +2860,22 @@ config SYSCTL_KUNIT_TEST
 
 	  If unsure, say N.
 
+config WATCHDOG_KUNIT_TEST
+	tristate "KUnit test for hardlockup watchdog debuggability extensions" if !KUNIT_ALL_TESTS
+	depends on KUNIT
+	depends on LOCKUP_DETECTOR || WATCHDOG_CORE || SMP || ARM_PMUV3 || (ARM64 && PARAVIRT)
+	# Bound to =m when WATCHDOG_CORE=m so built-in tests never link against a modular core
+	depends on WATCHDOG_CORE || !WATCHDOG_CORE
+	default KUNIT_ALL_TESTS
+	help
+	  This builds the per-patch KUnit unit and white-box test suite
+	  covering hardlockup touch budget limits, arm64 PV_TIME_ST guest
+	  pause detection, WDOG_STOP_ON_PANIC policy, CPU hotplug AP stall
+	  diagnostics, arm_pmuv3 cycle counter reservation, and cross-CPU
+	  idle / nohz_full heartbeat monitoring.
+
+	  If unsure, say N.
+
 config ERRSEQ_KUNIT_TEST
 	tristate "KUnit test for errseq" if !KUNIT_ALL_TESTS
 	depends on KUNIT
-- 
2.39.5 (Apple Git-154)

