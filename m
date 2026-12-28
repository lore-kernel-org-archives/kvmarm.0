Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798437426;
	b=Rtu3ptYn5lCiZOUUWfIaIxBvJZYHAWNv2jpng8aZENqINfuRahj91jgs9IuvlKSKb7Rz
	 CPBD4Z1TwMrG0QkEfH2s/hvjWCLfWQWnQ4TB8uWX0knXIzk9yAC69J7FGTjpyhoihcNwZ
	 SGFrqHNIMBAmFDFd3JmizJ4P5BY+67yjH7IiqpHVJE8Y4ohwVKdTI1UvfQPORtbhiatl7
	 W/iWw2EJ25/GSbMvlOvVwSlpOopbfGIXAUdaG5NLbsBVrJRSlowndlTPWb+cWIv1cFI0V
	 CSt54Y0E9xkV8RntqLlvTP+0d1A+lSYAo1UrYMTtkk749K2gqkS8SUpl51OXep4b46A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798437426;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5lxaXJ5/h0UIj9PIXA0IpHs4sZqpoqIe4glpTWRjFc4=;
	b=fWD3e7JmuYbkL40YVa3SJu5VCjQ+iNF08/uY1k8gduDFTdCRP+5Fo9fq1IDULRA6BdR6
	 4WWLSdORUJgx9gAvhsvL11kf4tUX+hLzmfi6GJ8Pkp4ixBGPlyQ1q5wZSGjmNV23jI5IP
	 zw+Aqe56CkZd/sv9rpaa7ywij1MwxSwQzcdqn358zV7AkJ0lmPG3X2N3SptGAAelSgtbg
	 jahJTw0vmAMJGOzSpX8aupWsu7hlAzixRRehr+1wBP0LI2bOj+zicB1df2nFcaRJuYwRt
	 PQkM0O0e99e9vDySnQljce62s6Npxb4LDPK/iySJX6hDQCMhbHMvECT25z42eOajd8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D96E606A31F
	for <kvmarm@lists.linux.dev>; Mon, 28 Dec 2026 05:57:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D96E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3bb70e0be6fso3071599a91.2
        for <kvmarm@lists.linux.dev>; Sun, 27 Dec 2026 21:57:05 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798437425; x=1799042225;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5lxaXJ5/h0UIj9PIXA0IpHs4sZqpoqIe4glpTWRjFc4=;
        b=wMXTdqERWOwFjLnpAjq/sr6lE3cdKIrFiI/ywiw5lIj7mu3i/mZcncOLVOosh4x+0z
         1voelJxhz9iAvcPN4Z1lMyjhX6SKpxf2EVrXYws0ho0ZVz/WA5sKUfEhHD6xfVROEmov
         HrialNdE2qlNltTbFUIBtcIFRZI/5VKK5NWldlmF7vExLgHdYmgiCfez08V1PkeC0oCW
         gcNWu7AYg8BSIu68XXeL8gEwFmwebDqK/2b+Mn3dpYdDvhNhUFD1jgMiIRZ1WBk1O0L4
         uP/R5OpHS+6OhFGqy2q+seVoP/6zCwsYRK6qoaVG0ixTiY7LAyLTlfoElYO4DfqjxpCp
         22tg==
X-Forwarded-Encrypted: i=1; AL+hErG4Ez2LBC19+r6awLuzi9l+Mo6uzNB/oBrnTHyMmNVOJRL/dG8lc7O31jot2uXf2TdUAe5LgSY=@lists.linux.dev
X-Gm-Message-State: AB4q+uEn4LOGus4Pt41b1Gr2eBpGy2k+eC1rlLi+qXHUJmsoYgflbFGl
	xaotu6pAwMX2Z6EiA0h6L+z4L+NaJzB3Q02xUiE6tXSM5YLqsa2f5lKe8T+Zu7UYOcC5eZhL
X-Gm-Gg: AZFdTZecgHYt9iXkHwcKZqQ3XX3N1jHeslW/fqTpPi8TJBEFEdorROWIFLiwizkXKYL
	dG9yJlhPl++oAA6J9aoIJ7HsKkyLyFgjCvemmwiSI4n0T9vcDRUmwWftisCBz+ss7LEWdZ3NERa
	+MdbRoFUMCyyoV3p6jkkg4O9LUfsdr3nhfd9mFmK9ij1ntNUx02tbf3XFxiyf8AtOi9SVBmGndJ
	HHFv4xVYcsXHukkK4yIFO2EojUVxinguOBWqTIUp8BcYAMKehWeXdoAmbXOlgTplL8c0MMgiy0C
	hUkadWe3reo1Hy3i8/6QdFH8OMaKRHM2Y/H42O8+ABV7E1vax8GhouCM2vR0ikJXIZuu9HJQKrK
	KcD3QfwJFpeU91y0Pxmqh79NTgBUUvvYxLuFbxo4ZMKVcdkoahQXO0A7XLtNJ8rkW+GXjNQ0/Jn
	TDRhdRwEygqtI4lO3j8uENZeTCfQsJPDfFwgysxZgTGWdugziKGOH/4AbAXc2l9ssUuQuNf3l3Z
	dZlcOY7Sw6CHQgCGLfbqI/+XdqnhIzFa98Dr8Eqj/sSdNad9lV0lucUXBxHXrQHtA/494eaeOMv
	wFKo6trNhYd678R+gEP2egsCZzu3IDfHipf8EpBq/FWRO5L0QvkJ6Qui0prP1HV8R2AbbUrAAsP
	/
X-Received: by 2002:a17:90b:442c:b0:3b0:968f:fdef with SMTP id 98e67ed59e1d1-3bbbb7dc4e1mr17103285a91.49.1798437424940;
        Sun, 27 Dec 2026 21:57:04 -0800 (PST)
Received: from localhost.localdomain ([134.195.101.30])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc0099250bsm22276555a91.2.2026.12.27.21.56.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 21:57:04 -0800 (PST)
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
Subject: [PATCH 1/7] watchdog: add touch budget limit to detect touch_nmi_watchdog() livelocks
Date: Mon, 28 Dec 2026 13:56:40 +0800
Message-Id: <20261228055646.13626-2-xiehongyu1@kylinos.cn>
X-Mailer: git-send-email 2.32.0
In-Reply-To: <20261228055646.13626-1-xiehongyu1@kylinos.cn>
References: <20261228055646.13626-1-xiehongyu1@kylinos.cn>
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

Currently, if kernel code loops with interrupts disabled while
repeatedly calling touch_nmi_watchdog(), watchdog_hardlockup_check()
unconditionally resets hrtimer_interrupts_saved and returns without
ever reporting a hardlockup. This creates a livelock blind spot
(Scenario S8) where the detector appears active yet remains blind to
stuck slow-path loops.

Introduce a per-CPU consecutive touch exemption counter
(watchdog_hardlockup_touch_consec) bounded by a new sysctl
/proc/sys/kernel/watchdog_touch_budget and boot parameter
watchdog_touch_budget= (default: 3, range 0..100). The counter resets
whenever real hrtimer_interrupts progress is observed. Setting the
budget to 0 preserves legacy unlimited exemptions, and active KGDB
debugger sessions remain automatically exempted. Once consecutive
exemptions without hrtimer progress exceed the budget, log exhaustion
and proceed directly to standard hardlockup reporting and stack dump.

Signed-off-by: Hongyu Xie <xiehongyu1@kylinos.cn>
---
 .../admin-guide/kernel-parameters.txt         |   7 ++
 Documentation/admin-guide/sysctl/kernel.rst   |  15 +++
 include/linux/nmi.h                           |   4 +
 kernel/watchdog.c                             | 117 +++++++++++++++++-
 4 files changed, 140 insertions(+), 3 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 674db46c694d..de5236193de1 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -8615,6 +8615,13 @@ Kernel parameters
 			disables both lockup detectors. Default is 10
 			seconds.
 
+	watchdog_touch_budget=
+			[KNL]
+			Maximum number of consecutive hard lockup check
+			intervals exempted by touch_nmi_watchdog() without
+			any hrtimer interrupt progress (0..100, default 3).
+			Setting 0 restores legacy unlimited exemptions.
+
 	workqueue.unbound_cpus=
 			[KNL,SMP] Specify to constrain one or some CPUs
 			to use in unbound workqueues.
diff --git a/Documentation/admin-guide/sysctl/kernel.rst b/Documentation/admin-guide/sysctl/kernel.rst
index 608055d7ccc4..dfa9b06c03de 100644
--- a/Documentation/admin-guide/sysctl/kernel.rst
+++ b/Documentation/admin-guide/sysctl/kernel.rst
@@ -1741,3 +1741,18 @@ is 10 seconds.
 
 The softlockup threshold is (``2 * watchdog_thresh``). Setting this
 tunable to zero will disable lockup detection altogether.
+
+
+watchdog_touch_budget
+=====================
+
+Maximum number of consecutive hardlockup watchdog check intervals that
+``touch_nmi_watchdog()`` may suppress without observing any hrtimer
+interrupt progress on the target CPU. This prevents buggy IRQ-disabled
+loops that repeatedly call ``touch_nmi_watchdog()`` from blinding the
+hardlockup detector indefinitely.
+
+The counter resets automatically whenever hrtimer interrupts advance.
+Valid values are 0 through 100 (default: 3). Setting this tunable to 0
+restores legacy unlimited exemptions. KGDB debugger sessions are
+exempted automatically.
diff --git a/include/linux/nmi.h b/include/linux/nmi.h
index af69712df5f4..805449f1fa79 100644
--- a/include/linux/nmi.h
+++ b/include/linux/nmi.h
@@ -99,6 +99,10 @@ static inline void arch_touch_nmi_watchdog(void) { }
 #if defined(CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER)
 void watchdog_hardlockup_touch_cpu(unsigned int cpu);
 void watchdog_hardlockup_check(unsigned int cpu, struct pt_regs *regs);
+#if IS_ENABLED(CONFIG_KUNIT)
+bool watchdog_touch_budget_allow(bool hrint_advanced, unsigned int *consec,
+				 unsigned int budget, bool in_debugger);
+#endif
 #endif
 
 #if defined(CONFIG_HARDLOCKUP_DETECTOR_PERF)
diff --git a/kernel/watchdog.c b/kernel/watchdog.c
index b75564260562..e665d567f775 100644
--- a/kernel/watchdog.c
+++ b/kernel/watchdog.c
@@ -17,7 +17,9 @@
 #include <linux/irq.h>
 #include <linux/irqdesc.h>
 #include <linux/kernel_stat.h>
+#include <linux/kgdb.h>
 #include <linux/kvm_para.h>
+#include <kunit/visibility.h>
 #include <linux/math64.h>
 #include <linux/mm.h>
 #include <linux/module.h>
@@ -142,11 +144,39 @@ __setup("nmi_watchdog=", hardlockup_panic_setup);
 
 #if defined(CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER)
 
+/*
+ * Maximum number of consecutive hardlockup watchdog checks exempted by
+ * touch_nmi_watchdog() without any intervening hrtimer progress.
+ * Setting to 0 restores legacy unlimited touch exemptions.
+ */
+static unsigned int __read_mostly sysctl_watchdog_touch_budget = 3;
+
+static int __init watchdog_touch_budget_setup(char *str)
+{
+	unsigned int val;
+
+	if (!kstrtouint(str, 0, &val) && val <= 100)
+		sysctl_watchdog_touch_budget = val;
+	return 1;
+}
+__setup("watchdog_touch_budget=", watchdog_touch_budget_setup);
+
+static inline bool watchdog_kgdb_active(void)
+{
+#ifdef CONFIG_KGDB
+	return atomic_read(&kgdb_active) != -1;
+#else
+	return false;
+#endif
+}
+
 static DEFINE_PER_CPU(atomic_t, hrtimer_interrupts);
 static DEFINE_PER_CPU(int, hrtimer_interrupts_saved);
 static DEFINE_PER_CPU(int, hrtimer_interrupts_missed);
 static DEFINE_PER_CPU(bool, watchdog_hardlockup_warned);
 static DEFINE_PER_CPU(bool, watchdog_hardlockup_touched);
+static DEFINE_PER_CPU(bool, watchdog_hardlockup_buddy_grace);
+static DEFINE_PER_CPU(unsigned int, watchdog_hardlockup_touch_consec);
 static unsigned long hard_lockup_nmi_warn;
 
 notrace void arch_touch_nmi_watchdog(void)
@@ -164,7 +194,20 @@ EXPORT_SYMBOL(arch_touch_nmi_watchdog);
 
 void watchdog_hardlockup_touch_cpu(unsigned int cpu)
 {
-	per_cpu(watchdog_hardlockup_touched, cpu) = true;
+	/*
+	 * Internal buddy-ring hotplug handoff grace touch: grant a baseline
+	 * reset on the next buddy check without consuming the target CPU's
+	 * touch_nmi_watchdog() livelock budget.
+	 */
+	WRITE_ONCE(per_cpu(watchdog_hardlockup_touch_consec, cpu), 0);
+	WRITE_ONCE(per_cpu(watchdog_hardlockup_buddy_grace, cpu), true);
+}
+
+static void watchdog_hardlockup_reset_touch_state(unsigned int cpu)
+{
+	WRITE_ONCE(per_cpu(watchdog_hardlockup_touched, cpu), false);
+	WRITE_ONCE(per_cpu(watchdog_hardlockup_buddy_grace, cpu), false);
+	WRITE_ONCE(per_cpu(watchdog_hardlockup_touch_consec, cpu), 0);
 }
 
 static void watchdog_hardlockup_update_reset(unsigned int cpu)
@@ -185,6 +228,7 @@ static bool is_hardlockup(unsigned int cpu)
 	int hrint = atomic_read(&per_cpu(hrtimer_interrupts, cpu));
 
 	if (per_cpu(hrtimer_interrupts_saved, cpu) != hrint) {
+		per_cpu(watchdog_hardlockup_touch_consec, cpu) = 0;
 		watchdog_hardlockup_update_reset(cpu);
 		return false;
 	}
@@ -196,6 +240,50 @@ static bool is_hardlockup(unsigned int cpu)
 	return true;
 }
 
+VISIBLE_IF_KUNIT bool watchdog_touch_budget_allow(bool hrint_advanced,
+						  unsigned int *consec,
+						  unsigned int budget,
+						  bool in_debugger)
+{
+	if (hrint_advanced) {
+		*consec = 0;
+		return true;
+	}
+
+	if (!budget || in_debugger)
+		return true;
+
+	if (++(*consec) <= budget)
+		return true;
+
+	return false;
+}
+EXPORT_SYMBOL_IF_KUNIT(watchdog_touch_budget_allow);
+
+static bool watchdog_hardlockup_consume_touch(unsigned int cpu)
+{
+	int hrint = atomic_read(&per_cpu(hrtimer_interrupts, cpu));
+	unsigned int budget = READ_ONCE(sysctl_watchdog_touch_budget);
+	unsigned int *consec = per_cpu_ptr(&watchdog_hardlockup_touch_consec, cpu);
+	bool advanced = (per_cpu(hrtimer_interrupts_saved, cpu) != hrint);
+
+	WRITE_ONCE(per_cpu(watchdog_hardlockup_touched, cpu), false);
+
+	if (watchdog_touch_budget_allow(advanced, consec, budget,
+					watchdog_kgdb_active())) {
+		watchdog_hardlockup_update_reset(cpu);
+		return true;
+	}
+
+	if (!per_cpu(watchdog_hardlockup_warned, cpu))
+		pr_emerg("CPU%u: Watchdog touch budget (%u) exhausted on cpu %u\n",
+			 smp_processor_id(), budget, cpu);
+
+	/* Force immediate lockup reporting on the following is_hardlockup() check. */
+	per_cpu(hrtimer_interrupts_missed, cpu) = watchdog_hardlockup_miss_thresh - 1;
+	return false;
+}
+
 static void watchdog_hardlockup_kick(void)
 {
 	int new_interrupts;
@@ -210,12 +298,19 @@ void watchdog_hardlockup_check(unsigned int cpu, struct pt_regs *regs)
 	unsigned int this_cpu;
 	unsigned long flags;
 
-	if (per_cpu(watchdog_hardlockup_touched, cpu)) {
+	if (READ_ONCE(per_cpu(watchdog_hardlockup_buddy_grace, cpu))) {
+		WRITE_ONCE(per_cpu(watchdog_hardlockup_buddy_grace, cpu), false);
+		WRITE_ONCE(per_cpu(watchdog_hardlockup_touched, cpu), false);
+		WRITE_ONCE(per_cpu(watchdog_hardlockup_touch_consec, cpu), 0);
 		watchdog_hardlockup_update_reset(cpu);
-		per_cpu(watchdog_hardlockup_touched, cpu) = false;
 		return;
 	}
 
+	if (READ_ONCE(per_cpu(watchdog_hardlockup_touched, cpu))) {
+		if (watchdog_hardlockup_consume_touch(cpu))
+			return;
+	}
+
 	hardlockup_all_cpu_backtrace = (hardlockup_si_mask & SYS_INFO_ALL_BT) ?
 					1 : sysctl_hardlockup_all_cpu_backtrace;
 	/*
@@ -299,6 +394,7 @@ void watchdog_hardlockup_check(unsigned int cpu, struct pt_regs *regs)
 #else /* CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER */
 
 static inline void watchdog_hardlockup_kick(void) { }
+static inline void watchdog_hardlockup_reset_touch_state(unsigned int cpu) { }
 
 #endif /* !CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER */
 
@@ -938,6 +1034,7 @@ static void watchdog_enable(unsigned int cpu)
 
 	/* Initialize timestamp */
 	update_touch_ts();
+	watchdog_hardlockup_reset_touch_state(cpu);
 	/* Enable the hardlockup detector */
 	if (watchdog_enabled & WATCHDOG_HARDLOCKUP_ENABLED)
 		watchdog_hardlockup_enable(cpu);
@@ -1216,6 +1313,9 @@ static int proc_watchdog_cpumask(const struct ctl_table *table, int write,
 }
 
 static const int sixty = 60;
+#if defined(CONFIG_HARDLOCKUP_DETECTOR) && defined(CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER)
+static const int one_hundred = 100;
+#endif
 
 static const struct ctl_table watchdog_sysctls[] = {
 	{
@@ -1282,6 +1382,17 @@ static const struct ctl_table watchdog_sysctls[] = {
 #endif /* CONFIG_SMP */
 #endif
 #ifdef CONFIG_HARDLOCKUP_DETECTOR
+#ifdef CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER
+	{
+		.procname	= "watchdog_touch_budget",
+		.data		= &sysctl_watchdog_touch_budget,
+		.maxlen		= sizeof(unsigned int),
+		.mode		= 0644,
+		.proc_handler	= proc_douintvec_minmax,
+		.extra1		= SYSCTL_ZERO,
+		.extra2		= (void *)&one_hundred,
+	},
+#endif
 	{
 		.procname	= "hardlockup_panic",
 		.data		= &hardlockup_panic,
-- 
2.32.0

