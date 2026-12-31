Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798702303;
	b=s5rc40JaII2dtZ/7nEA0tEhbz40uIochznn7FIP4VTp6ffKQ7IjH0UC67qf9jYz34BAJ
	 /9d+CnY22KqVuTqKs6u4yNQOFQ8gsZ2ijOV6Al9QU12nqNdTA2Dadd5XX5NEl9oN+TLKK
	 7i2qbY+26C/xBBTr4r9GBTd/Zb0QgoVlikV3LjS7zonMMoWs6CXc1Jl8R0YkhWj4kGuqK
	 FD7tEhEvri3fw/RdpabdBWhstC8phGtPfshQwgUqLimouYMYzq1cYDGQkubPvG6Qu0FHF
	 yomGydkz90PULV0PTBrXLEwKdMCYWaXIocOZun0Zp3X1uGiQ92Fn/6Fk1yyggRfXVxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798702303;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=b9EYajnO7D+e9pUra5VTxronDECezDPGTQr4Ub+BKVE=;
	b=nJo5xdEB5Y8+oFmBTG2dyW2Q6o2mBmcaYyjBqco3a5upbIZH3PaS4f6+98MSaJQOXU8H
	 J3hLkrGZ12/a736JRO4NGQmitb5RI+eMyf0k4gmpkl7Gmutt+PRSboxt6hZ/MTjyDHNdV
	 zmDDFVaNKgWsyI1oHdOFra9cRFrP+78gOqgI7Y3YxMikDBSAGobk1JtYhSbSiO55aXTnj
	 Gcdtm49ayTj0EwjazP1bjzivvJNHk0SQ/sAe9pGweseCxYONla/yNqZlGv0ieBFw/8q5f
	 ecZw7fsM153pfjfmQOkZ6FhQ+Jhw93+G7iN28mqVE2b0MsHzJI9KKS3FvQd217zgPUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 240B4606A699
	for <kvmarm@lists.linux.dev>; Thu, 31 Dec 2026 07:31:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 240B4606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8f2384e6587so3121658b3a.1
        for <kvmarm@lists.linux.dev>; Wed, 30 Dec 2026 23:31:42 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798702302; x=1799307102;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=b9EYajnO7D+e9pUra5VTxronDECezDPGTQr4Ub+BKVE=;
        b=obP6IX7EvOTEpGBOokTiab6yt+SRuHe9f6Wb+gTaTpJLmYUqbJXZSsocJi7Mfj8heP
         xQ3VJiLg6p4K0q5V+2+nUv3/vk2iEVjiRt1cZmgZd5tqvxmpKeYAAYiXHWCuMiRMCQew
         UMi5ixJZxOhCogylSSTwz08AtfnfFPoQNAWdlVaARYCjc0/1xuxuw5cc/RlhMhJNN1Lb
         3a8eUG7C+xUd54C2h7zS/SrggVEZG/yB3dr6qaxq7VXEMVqA+7mlU3oCfJeE+KQLEAEW
         uoxvSsc7LFwEjffliL0ND+7syVN9rxvidMm5vC68kKm3i/CIFwRlEa7BID3VFZOMGTQv
         EEZQ==
X-Forwarded-Encrypted: i=1; AL+hErFp7F75dv+bbqBjshTLqkz0DwA3jbHE8/5eeZ1ilXKGG6BrQ0QTbDhx7t8U1sfe0mz+pDrHDpY=@lists.linux.dev
X-Gm-Message-State: AB4q+uH3OhJeuz5iUBuzYCGUinX+atLhLcI1awh779lDf5FPXvHUWS8f
	M3Rz+YWu1ouj9R+oherrawAccbQDvv4YN9ovpH0sk7NutIk3XMLfrTZ3
X-Gm-Gg: AZFdTZfj3mFJK1h7AUzLcXaYPSvSPcL5Op9Y5/4mQ1Lj+O0JCEnJBT0s2xe7LcwjLJs
	KK9vHCoGuqx+rK1CHwvc1WBDOBOocrRn/g4eJK89UZHIYg2Ki0/ZP8333K2WcYlYuinXeTDIH0z
	Vg9hZucOo3gmrAaeyxISC5jL9vjoM/qP1gcVJ4OHXN05Ty7Kk3HCeEe2rkx0HjF8SDEtr4Aw2pD
	ybYidLOaqPxSDOoTfOflypRbWF6j80LviXAcYyoq04kOkZeZ/kj63Z4x+4Xq/f5rpp6g9dYilCx
	pVwmNnmtTzeA8DVduQxZFoXqsGozH5xEGnECg4SFx/AF5NxiJCKSQeXGYggsx6pWbArEbEfWl/M
	kE7apJfhwY+mReQT+lBliOUXPnWl4Xfeiad1K6EfLg5dKrZTw1HvkXVVRnmWIuDhoxuxMXrni1a
	VWY0TTlILYpDcquMP3d6VqU5uFxfZOXN5r1SitYcLJi+s1hvFKKSP/StvYQ8W7B0hfiybWi9rj0
	vgeNcszmu7vonrfY8NbaMX7VCtMcpmjVKY78jb1DbJDYygxCtscM9fZQjMeI9FU3TuqY8xWh0Ce
	C58ckpFr3jelX3e1aNCx15EwQWidoDqtY+4OFN4BWc1HlThmqfbtd4knyt6Ltq9heLtdDr9hRD6
	m
X-Received: by 2002:a17:90b:55ce:b0:3bb:fba6:90e5 with SMTP id 98e67ed59e1d1-3bbfba69261mr15855783a91.21.1798702301946;
        Wed, 30 Dec 2026 23:31:41 -0800 (PST)
Received: from localhost.localdomain ([134.195.101.30])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd176597dsm45676663a91.11.2026.12.30.23.31.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 23:31:41 -0800 (PST)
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
Subject: [PATCH v5 2/7] arm64: paravirt: implement kvm_check_and_clear_guest_paused() via PV_TIME_ST
Date: Thu, 31 Dec 2026 15:31:06 +0800
Message-Id: <20261231073111.22366-3-xiehongyu1@kylinos.cn>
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

On arm64 virtualized guests, arch/arm64 falls back to
asm-generic/kvm_para.h where kvm_check_and_clear_guest_paused() always
returns false. When a VM or vCPU experiences severe host CPU starvation
or VM-wide suspension, guest stall detectors can emit false-positive
softlockup, hardlockup, RCU CPU stall, or workqueue stall warnings upon
resume.

Provide standalone arch/arm64/include/uapi/asm/kvm_para.h and
arch/arm64/include/asm/kvm_para.h headers, and implement
kvm_check_and_clear_guest_paused() in arch/arm64/kernel/paravirt.c under
CONFIG_PARAVIRT when SMCCC PV_TIME_ST is active (pv_time_active):

- Initialize per-CPU stolen-time baselines before publishing reg->kaddr
  under raw_spin_lock_irqsave() during CPU online (and unpublish via RCU
  before teardown) so hotplug IRQs cannot observe lifetime steal time
  against a zero baseline, and sample (stolen_time, monotonic_ns) pairs
  consistently across mid-sample host preemptions.
- Cap the active pause threshold against the shortest enabled lockup,
  RCU CPU stall (rcu_jiffies_till_stall_check() / 2), and workqueue
  watchdog (wq_watchdog_thresh_secs() / 2) timeout with a 1s floor, and
  refresh baselines at 1 Hz during normal <=75% steal execution without
  erasing unconsumed >= thresh_ns pause bursts on tickless CPUs.
- Scope resets by pause blast radius: per-vCPU steal bursts touch only
  the affected CPU's softlockup, hardlockup, and bound-pool workqueue
  timestamps (without blinding global hung-task, unbound workqueue, or
  unrelated RCU stall detection), whereas VM-wide pauses across online
  CPUs reset global softlockup, workqueue, clocksource, hung-task, and
  RCU stall state (and RCU-blocking vCPUs experiencing >= half-RCU-stall
  host pauses reset the RCU stall timer).

Signed-off-by: Hongyu Xie <xiehongyu1@kylinos.cn>
---
 arch/arm64/include/asm/kvm_para.h      |  32 ++
 arch/arm64/include/asm/paravirt.h      |   9 +
 arch/arm64/include/uapi/asm/Kbuild     |   2 -
 arch/arm64/include/uapi/asm/kvm_para.h |  11 +
 arch/arm64/kernel/paravirt.c           | 509 ++++++++++++++++++++++++-
 include/linux/rcutiny.h                |   1 +
 include/linux/rcutree.h                |   2 +
 include/linux/workqueue.h              |   4 +
 kernel/rcu/tree_stall.h                |  12 +
 kernel/workqueue.c                     |  13 +
 10 files changed, 580 insertions(+), 15 deletions(-)
 create mode 100644 arch/arm64/include/asm/kvm_para.h
 create mode 100644 arch/arm64/include/uapi/asm/kvm_para.h

diff --git a/arch/arm64/include/asm/kvm_para.h b/arch/arm64/include/asm/kvm_para.h
new file mode 100644
index 000000000000..deeba755d013
--- /dev/null
+++ b/arch/arm64/include/asm/kvm_para.h
@@ -0,0 +1,32 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#ifndef _ASM_ARM64_KVM_PARA_H
+#define _ASM_ARM64_KVM_PARA_H
+
+#include <linux/types.h>
+#include <uapi/asm/kvm_para.h>
+
+#ifdef CONFIG_PARAVIRT
+bool kvm_check_and_clear_guest_paused(void);
+#else
+static inline bool kvm_check_and_clear_guest_paused(void)
+{
+	return false;
+}
+#endif
+
+static inline unsigned int kvm_arch_para_features(void)
+{
+	return 0;
+}
+
+static inline unsigned int kvm_arch_para_hints(void)
+{
+	return 0;
+}
+
+static inline bool kvm_para_available(void)
+{
+	return false;
+}
+
+#endif /* _ASM_ARM64_KVM_PARA_H */
diff --git a/arch/arm64/include/asm/paravirt.h b/arch/arm64/include/asm/paravirt.h
index cb037e742372..ea2b44ce5a0b 100644
--- a/arch/arm64/include/asm/paravirt.h
+++ b/arch/arm64/include/asm/paravirt.h
@@ -4,8 +4,17 @@
 
 #ifdef CONFIG_PARAVIRT
 
+#include <linux/types.h>
+
 int __init pv_time_init(void);
 
+#if IS_ENABLED(CONFIG_KUNIT)
+u64 arm64_pv_steal_thresh_ns(unsigned int thresh_sec);
+bool arm64_pv_steal_check_pause(u64 now_steal, u64 now_mono,
+				u64 *last_steal, u64 *last_mono,
+				u64 *accum_ns, bool *inited, u64 thresh_ns);
+#endif
+
 #else
 
 #define pv_time_init() do {} while (0)
diff --git a/arch/arm64/include/uapi/asm/Kbuild b/arch/arm64/include/uapi/asm/Kbuild
index c6d141d7b7d7..517761419999 100644
--- a/arch/arm64/include/uapi/asm/Kbuild
+++ b/arch/arm64/include/uapi/asm/Kbuild
@@ -1,4 +1,2 @@
 # SPDX-License-Identifier: GPL-2.0
 syscall-y += unistd_64.h
-
-generic-y += kvm_para.h
diff --git a/arch/arm64/include/uapi/asm/kvm_para.h b/arch/arm64/include/uapi/asm/kvm_para.h
new file mode 100644
index 000000000000..e6007867d3dc
--- /dev/null
+++ b/arch/arm64/include/uapi/asm/kvm_para.h
@@ -0,0 +1,11 @@
+/* SPDX-License-Identifier: GPL-2.0 WITH Linux-syscall-note */
+#ifndef _UAPI__ARM64_KVM_PARA_H
+#define _UAPI__ARM64_KVM_PARA_H
+
+/*
+ * arm64 currently defines no paravirtualization UAPI constants; keep this
+ * standalone header so <uapi/asm/kvm_para.h> never collides with the kernel
+ * private <asm-generic/kvm_para.h> under LINUXINCLUDE.
+ */
+
+#endif /* _UAPI__ARM64_KVM_PARA_H */
diff --git a/arch/arm64/kernel/paravirt.c b/arch/arm64/kernel/paravirt.c
index ef77fcab7f61..bb58c4886c23 100644
--- a/arch/arm64/kernel/paravirt.c
+++ b/arch/arm64/kernel/paravirt.c
@@ -9,17 +9,30 @@
 #define pr_fmt(fmt) "arm-pv: " fmt
 
 #include <linux/arm-smccc.h>
+#include <linux/clocksource.h>
 #include <linux/cpuhotplug.h>
+#include <linux/cpumask.h>
 #include <linux/export.h>
 #include <linux/io.h>
+#include <linux/irqflags.h>
+#include <linux/jiffies.h>
 #include <linux/jump_label.h>
+#include <linux/ktime.h>
+#include <linux/kvm_para.h>
+#include <linux/limits.h>
+#include <linux/nmi.h>
 #include <linux/printk.h>
 #include <linux/psci.h>
+#include <linux/rcupdate.h>
 #include <linux/reboot.h>
+#include <linux/sched.h>
+#include <linux/sched/cputime.h>
 #include <linux/slab.h>
-#include <linux/types.h>
+#include <linux/spinlock.h>
 #include <linux/static_call.h>
-#include <linux/sched/cputime.h>
+#include <linux/types.h>
+#include <linux/workqueue.h>
+#include <kunit/visibility.h>
 
 #include <asm/paravirt.h>
 #include <asm/pvclock-abi.h>
@@ -29,7 +42,26 @@ struct pv_time_stolen_time_region {
 	struct pvclock_vcpu_stolen_time __rcu *kaddr;
 };
 
-static DEFINE_PER_CPU(struct pv_time_stolen_time_region, stolen_time_region);
+struct pv_steal_state {
+	raw_spinlock_t lock;
+	u64 last_steal_ns;
+	u64 last_mono_ns;
+	u64 pause_accum_ns;
+	u64 win_steal_ns;
+	u64 win_mono_ns;
+	u64 post_pause_run_ns;
+	u64 recent_pause_ns;
+	unsigned long last_refresh_jiffies;
+	unsigned long recent_pause_jiffies;
+	bool recent_pause_valid;
+	bool rcu_pause_consumed;
+	bool inited;
+};
+
+static DEFINE_PER_CPU_ALIGNED(struct pv_time_stolen_time_region,
+			      stolen_time_region);
+static DEFINE_PER_CPU_ALIGNED(struct pv_steal_state, pv_steal_state);
+static bool pv_time_active __ro_after_init;
 
 static bool steal_acc __initdata = true;
 static int __init parse_no_stealacc(char *arg)
@@ -41,7 +73,7 @@ static int __init parse_no_stealacc(char *arg)
 early_param("no-steal-acc", parse_no_stealacc);
 
 /* return stolen time in ns by asking the hypervisor */
-static u64 para_steal_clock(int cpu)
+static u64 __para_steal_clock(int cpu)
 {
 	struct pvclock_vcpu_stolen_time *kaddr = NULL;
 	struct pv_time_stolen_time_region *reg;
@@ -63,6 +95,184 @@ static u64 para_steal_clock(int cpu)
 
 	ret = le64_to_cpu(READ_ONCE(kaddr->stolen_time));
 	rcu_read_unlock();
+
+	return ret;
+}
+
+static bool pv_steal_sample_cpu(int cpu, u64 *steal_out, u64 *mono_out)
+{
+	struct pv_time_stolen_time_region *reg;
+	struct pvclock_vcpu_stolen_time *kaddr;
+	u64 s1, s2 = 0, mono = 0;
+	int i;
+
+	reg = per_cpu_ptr(&stolen_time_region, cpu);
+	guard(rcu)();
+	kaddr = rcu_dereference(reg->kaddr);
+	if (!kaddr)
+		return false;
+
+	s1 = le64_to_cpu(READ_ONCE(kaddr->stolen_time));
+	for (i = 0; i < 3; i++) {
+		mono = ktime_get_mono_fast_ns();
+		s2 = le64_to_cpu(READ_ONCE(kaddr->stolen_time));
+		if (s1 == s2)
+			break;
+		s1 = s2;
+	}
+	if (s1 != s2)
+		mono = ktime_get_mono_fast_ns();
+
+	*steal_out = s2;
+	*mono_out = mono;
+	return true;
+}
+
+VISIBLE_IF_KUNIT u64 arm64_pv_steal_thresh_ns(unsigned int thresh_sec)
+{
+	/*
+	 * Match one watchdog sample_period (2 * watchdog_thresh / 5, 4s at
+	 * default 10s) with a 1s floor so any host pause lasting at least
+	 * one watchdog hrtimer period is caught within a single interval.
+	 */
+	return max_t(u64, (u64)thresh_sec * NSEC_PER_SEC * 2 / 5, NSEC_PER_SEC);
+}
+EXPORT_SYMBOL_IF_KUNIT(arm64_pv_steal_thresh_ns);
+
+static u64 pv_steal_rcu_thresh_ns(void)
+{
+	int rcu_j = rcu_jiffies_till_stall_check();
+
+	if (rcu_j <= 0)
+		return U64_MAX;
+	return max_t(u64, jiffies_to_nsecs(rcu_j) / 2, NSEC_PER_SEC);
+}
+
+static u64 pv_steal_current_thresh_ns(void)
+{
+	u64 thresh_ns = U64_MAX;
+	u64 rcu_ns = pv_steal_rcu_thresh_ns();
+	unsigned long wq_sec = wq_watchdog_thresh_secs();
+
+#ifdef CONFIG_LOCKUP_DETECTOR
+	{
+		int wthresh = READ_ONCE(watchdog_thresh);
+
+		if (wthresh > 0)
+			thresh_ns = min(thresh_ns,
+					arm64_pv_steal_thresh_ns(wthresh));
+	}
+#endif
+	thresh_ns = min(thresh_ns, rcu_ns);
+	if (wq_sec > 0) {
+		u64 wq_ns = (wq_sec > U64_MAX / NSEC_PER_SEC) ?
+			    U64_MAX : (u64)wq_sec * NSEC_PER_SEC;
+
+		thresh_ns = min(thresh_ns, max_t(u64, wq_ns / 2, NSEC_PER_SEC));
+	}
+	if (thresh_ns == U64_MAX)
+		thresh_ns = arm64_pv_steal_thresh_ns(10);
+
+	return thresh_ns;
+}
+
+static void pv_steal_maybe_refresh_baseline(int cpu)
+{
+	struct pv_steal_state *st;
+	unsigned long flags, now_jiffies;
+	u64 now_steal, now_mono, dt_mono, dt_steal, dt_run, thresh_ns;
+	u64 inc_mono, inc_steal, inc_run, stale_run_ns;
+
+	st = this_cpu_ptr(&pv_steal_state);
+	if (!READ_ONCE(st->inited))
+		return;
+
+	now_jiffies = jiffies;
+	if (time_before(now_jiffies, READ_ONCE(st->last_refresh_jiffies) + HZ))
+		return;
+
+	if (!pv_steal_sample_cpu(cpu, &now_steal, &now_mono))
+		return;
+
+	if (!raw_spin_trylock_irqsave(&st->lock, flags))
+		return;
+
+	if (!st->inited)
+		goto unlock;
+
+	WRITE_ONCE(st->last_refresh_jiffies, now_jiffies);
+
+	if (now_mono < st->last_mono_ns || now_steal < st->last_steal_ns) {
+		st->last_steal_ns = now_steal;
+		st->last_mono_ns = now_mono;
+		st->win_steal_ns = now_steal;
+		st->win_mono_ns = now_mono;
+		st->pause_accum_ns = 0;
+		st->post_pause_run_ns = 0;
+		goto unlock;
+	}
+
+	dt_mono = now_mono - st->last_mono_ns;
+	if (dt_mono < NSEC_PER_SEC)
+		goto unlock;
+
+	if (now_mono >= st->win_mono_ns && now_steal >= st->win_steal_ns) {
+		inc_mono = now_mono - st->win_mono_ns;
+		inc_steal = now_steal - st->win_steal_ns;
+	} else {
+		inc_mono = dt_mono;
+		inc_steal = now_steal - st->last_steal_ns;
+	}
+	st->win_steal_ns = now_steal;
+	st->win_mono_ns = now_mono;
+	inc_run = (inc_mono > inc_steal) ? (inc_mono - inc_steal) : 0;
+
+	dt_steal = now_steal - st->last_steal_ns;
+	dt_run = (dt_mono > dt_steal) ? (dt_mono - dt_steal) : 0;
+	thresh_ns = pv_steal_current_thresh_ns();
+
+	/*
+	 * Advance the baseline at most once per second during normal
+	 * non-burst execution (dt_steal < thresh_ns and <=75% steal) so
+	 * unpolled CPUs never accumulate moderate host overcommit into a
+	 * false pause while leaving any live >= thresh_ns pause intact.
+	 * If an old unpolled pause (e.g. during idle) goes unclaimed across
+	 * >= 4 * thresh_ns of clean post-pause CPU run time, expire it so
+	 * historical steal cannot permanently pin the baseline.
+	 */
+	if (dt_steal < thresh_ns &&
+	    dt_steal <= dt_mono - (dt_mono >> 2)) {
+		st->last_steal_ns = now_steal;
+		st->last_mono_ns = now_mono;
+		st->pause_accum_ns = (st->pause_accum_ns > dt_run) ?
+				     (st->pause_accum_ns - dt_run) : 0;
+		st->post_pause_run_ns = 0;
+	} else if (inc_steal < thresh_ns &&
+		   inc_steal <= inc_mono - (inc_mono >> 2)) {
+		stale_run_ns = (thresh_ns > U64_MAX / 4) ?
+			       U64_MAX :
+			       max_t(u64, thresh_ns * 4, 30ULL * NSEC_PER_SEC);
+		st->post_pause_run_ns += inc_run;
+		if (st->post_pause_run_ns >= stale_run_ns) {
+			st->last_steal_ns = now_steal;
+			st->last_mono_ns = now_mono;
+			st->pause_accum_ns = 0;
+			st->post_pause_run_ns = 0;
+		}
+	} else {
+		st->post_pause_run_ns = 0;
+	}
+
+unlock:
+	raw_spin_unlock_irqrestore(&st->lock, flags);
+}
+
+static u64 para_steal_clock(int cpu)
+{
+	u64 ret = __para_steal_clock(cpu);
+
+	if (cpu == raw_smp_processor_id())
+		pv_steal_maybe_refresh_baseline(cpu);
 	return ret;
 }
 
@@ -70,14 +280,25 @@ static int stolen_time_cpu_down_prepare(unsigned int cpu)
 {
 	struct pvclock_vcpu_stolen_time *kaddr = NULL;
 	struct pv_time_stolen_time_region *reg;
+	struct pv_steal_state *st;
+	unsigned long flags;
 
 	reg = this_cpu_ptr(&stolen_time_region);
-	if (!reg->kaddr)
-		return 0;
+	if (reg->kaddr) {
+		kaddr = rcu_replace_pointer(reg->kaddr, NULL, true);
+		synchronize_rcu();
+		memunmap(kaddr);
+	}
 
-	kaddr = rcu_replace_pointer(reg->kaddr, NULL, true);
-	synchronize_rcu();
-	memunmap(kaddr);
+	st = this_cpu_ptr(&pv_steal_state);
+	raw_spin_lock_irqsave(&st->lock, flags);
+	st->pause_accum_ns = 0;
+	st->post_pause_run_ns = 0;
+	st->recent_pause_ns = 0;
+	st->recent_pause_valid = false;
+	st->rcu_pause_consumed = false;
+	st->inited = false;
+	raw_spin_unlock_irqrestore(&st->lock, flags);
 
 	return 0;
 }
@@ -86,7 +307,10 @@ static int stolen_time_cpu_online(unsigned int cpu)
 {
 	struct pvclock_vcpu_stolen_time *kaddr = NULL;
 	struct pv_time_stolen_time_region *reg;
+	struct pv_steal_state *st;
 	struct arm_smccc_res res;
+	unsigned long flags;
+	u64 init_steal, init_mono;
 
 	reg = this_cpu_ptr(&stolen_time_region);
 
@@ -99,9 +323,7 @@ static int stolen_time_cpu_online(unsigned int cpu)
 			      sizeof(struct pvclock_vcpu_stolen_time),
 			      MEMREMAP_WB);
 
-	rcu_assign_pointer(reg->kaddr, kaddr);
-
-	if (!reg->kaddr) {
+	if (!kaddr) {
 		pr_warn("Failed to map stolen time data structure\n");
 		return -ENOMEM;
 	}
@@ -109,15 +331,43 @@ static int stolen_time_cpu_online(unsigned int cpu)
 	if (le32_to_cpu(kaddr->revision) != 0 ||
 	    le32_to_cpu(kaddr->attributes) != 0) {
 		pr_warn_once("Unexpected revision or attributes in stolen time data\n");
+		memunmap(kaddr);
 		return -ENXIO;
 	}
 
+	/*
+	 * Initialize per-CPU pause tracking before publishing reg->kaddr
+	 * with IRQs disabled so a hardirq cannot observe lifetime stolen_time
+	 * against a stale zero baseline.
+	 */
+	st = this_cpu_ptr(&pv_steal_state);
+	raw_spin_lock_irqsave(&st->lock, flags);
+	init_steal = le64_to_cpu(READ_ONCE(kaddr->stolen_time));
+	init_mono = ktime_get_mono_fast_ns();
+	st->last_steal_ns = init_steal;
+	st->last_mono_ns = init_mono;
+	st->win_steal_ns = init_steal;
+	st->win_mono_ns = init_mono;
+	st->pause_accum_ns = 0;
+	st->post_pause_run_ns = 0;
+	st->recent_pause_ns = 0;
+	st->last_refresh_jiffies = jiffies;
+	st->recent_pause_jiffies = 0;
+	st->recent_pause_valid = false;
+	st->rcu_pause_consumed = false;
+	st->inited = true;
+	rcu_assign_pointer(reg->kaddr, kaddr);
+	raw_spin_unlock_irqrestore(&st->lock, flags);
+
 	return 0;
 }
 
 static int __init pv_time_init_stolen_time(void)
 {
-	int ret;
+	int cpu, ret;
+
+	for_each_possible_cpu(cpu)
+		raw_spin_lock_init(&per_cpu(pv_steal_state, cpu).lock);
 
 	ret = cpuhp_setup_state(CPUHP_AP_ONLINE_DYN,
 				"hypervisor/arm/pvtime:online",
@@ -155,6 +405,7 @@ int __init pv_time_init(void)
 	if (ret)
 		return ret;
 
+	pv_time_active = true;
 	static_call_update(pv_steal_clock, para_steal_clock);
 
 	static_branch_inc(&paravirt_steal_enabled);
@@ -165,3 +416,235 @@ int __init pv_time_init(void)
 
 	return 0;
 }
+
+static bool __arm64_pv_steal_eval_pause(u64 now_steal, u64 now_mono,
+					u64 *last_steal, u64 *last_mono,
+					u64 *accum_ns, bool *inited,
+					u64 thresh_ns, u64 *pause_ns_out)
+{
+	u64 dt_steal, dt_mono, dt_run, accum;
+
+	if (pause_ns_out)
+		*pause_ns_out = 0;
+
+	if (!*inited || now_steal < *last_steal || now_mono < *last_mono) {
+		*last_steal = now_steal;
+		*last_mono = now_mono;
+		*accum_ns = 0;
+		*inited = true;
+		return false;
+	}
+
+	dt_steal = now_steal - *last_steal;
+	dt_mono = now_mono - *last_mono;
+	dt_run = (dt_mono > dt_steal) ? (dt_mono - dt_steal) : 0;
+	*last_steal = now_steal;
+	*last_mono = now_mono;
+
+	/*
+	 * Detect a host pause burst when:
+	 * 1) a single interval loses >= thresh_ns of steal time with less
+	 *    than 1.5 * thresh_ns of actual run time, >= 2:1 steal-to-run
+	 *    dominance, or >= 2 * thresh_ns stolen across a tickless window
+	 *    (while 1 Hz para_steal_clock() baseline refresh prevents steady
+	 *    <=75% overcommit from accumulating to thresh_ns); or
+	 * 2) consecutive >75%-steal intervals accumulate to thresh_ns
+	 *    (decayed by dt_run).
+	 */
+	if (dt_steal >= thresh_ns &&
+	    (dt_run < thresh_ns + (thresh_ns >> 1) ||
+	     dt_steal >= (dt_run << 1) ||
+	     dt_steal >= (thresh_ns << 1))) {
+		if (pause_ns_out)
+			*pause_ns_out = dt_steal;
+		*accum_ns = 0;
+		return true;
+	}
+
+	if (dt_steal > dt_mono - dt_mono / 4) {
+		accum = (*accum_ns > dt_run) ? (*accum_ns - dt_run) : 0;
+		accum += dt_steal;
+	} else {
+		accum = (*accum_ns > dt_run) ? (*accum_ns - dt_run) : 0;
+	}
+	if (accum >= thresh_ns) {
+		if (pause_ns_out)
+			*pause_ns_out = max(dt_steal, accum);
+		*accum_ns = 0;
+		return true;
+	}
+
+	*accum_ns = accum;
+	return false;
+}
+
+VISIBLE_IF_KUNIT bool arm64_pv_steal_check_pause(u64 now_steal, u64 now_mono,
+						 u64 *last_steal,
+						 u64 *last_mono,
+						 u64 *accum_ns,
+						 bool *inited, u64 thresh_ns)
+{
+	return __arm64_pv_steal_eval_pause(now_steal, now_mono, last_steal,
+					   last_mono, accum_ns, inited,
+					   thresh_ns, NULL);
+}
+EXPORT_SYMBOL_IF_KUNIT(arm64_pv_steal_check_pause);
+
+static bool pv_steal_eval_local(struct pv_steal_state *st, u64 now_steal,
+				u64 now_mono, u64 thresh_ns, u64 *pause_ns)
+{
+	return __arm64_pv_steal_eval_pause(now_steal, now_mono,
+					   &st->last_steal_ns,
+					   &st->last_mono_ns,
+					   &st->pause_accum_ns, &st->inited,
+					   thresh_ns, pause_ns);
+}
+
+static void pv_touch_hardlockup_cpu(int cpu, bool is_local)
+{
+#if defined(CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER)
+	watchdog_hardlockup_touch_cpu(cpu);
+#else
+	if (is_local)
+		arch_touch_nmi_watchdog();
+#endif
+}
+
+bool kvm_check_and_clear_guest_paused(void)
+{
+	u64 thresh_ns, rcu_thresh_ns;
+	unsigned long flags, now_j, window_j;
+	unsigned int online_cpus = 0, paused_cpus = 0;
+	bool rcu_blocker_paused = false;
+	int local_cpu, c;
+
+	if (!static_branch_unlikely(&paravirt_steal_enabled) || !pv_time_active)
+		return false;
+
+	thresh_ns = pv_steal_current_thresh_ns();
+	rcu_thresh_ns = pv_steal_rcu_thresh_ns();
+	window_j = max_t(unsigned long, nsecs_to_jiffies(thresh_ns) * 2, 2 * HZ);
+
+	local_irq_save(flags);
+	local_cpu = smp_processor_id();
+	now_j = jiffies;
+
+	for_each_online_cpu(c) {
+		struct pv_steal_state *st = per_cpu_ptr(&pv_steal_state, c);
+		bool is_local = (c == local_cpu);
+		bool cpu_paused = false;
+		bool have_sample;
+		u64 now_steal = 0, now_mono = 0, pause_ns = 0;
+
+		have_sample = pv_steal_sample_cpu(c, &now_steal, &now_mono);
+		if (!have_sample && is_local) {
+			local_irq_restore(flags);
+			return false;
+		}
+		if (have_sample)
+			online_cpus++;
+
+		raw_spin_lock(&st->lock);
+		if (have_sample && st->inited) {
+			if (is_local) {
+				cpu_paused = pv_steal_eval_local(st, now_steal,
+								 now_mono,
+								 thresh_ns,
+								 &pause_ns);
+				st->win_steal_ns = now_steal;
+				st->win_mono_ns = now_mono;
+				st->post_pause_run_ns = 0;
+				WRITE_ONCE(st->last_refresh_jiffies, now_j);
+			} else if (now_steal < st->last_steal_ns ||
+				   now_mono < st->last_mono_ns) {
+				st->last_steal_ns = now_steal;
+				st->last_mono_ns = now_mono;
+				st->win_steal_ns = now_steal;
+				st->win_mono_ns = now_mono;
+				st->pause_accum_ns = 0;
+				st->post_pause_run_ns = 0;
+			} else if (now_steal > st->last_steal_ns) {
+				u64 ls = st->last_steal_ns;
+				u64 lm = st->last_mono_ns;
+				u64 acc = st->pause_accum_ns;
+				bool ini = st->inited;
+
+				/*
+				 * Only consume a remote CPU's baseline when it
+				 * has re-entered the guest with a completed
+				 * pause burst so unpaused or still-preempted
+				 * remote vCPUs never have last_mono_ns skewed.
+				 */
+				if (__arm64_pv_steal_eval_pause(now_steal,
+								now_mono, &ls,
+								&lm, &acc, &ini,
+								thresh_ns,
+								&pause_ns)) {
+					cpu_paused = true;
+					st->last_steal_ns = ls;
+					st->last_mono_ns = lm;
+					st->win_steal_ns = now_steal;
+					st->win_mono_ns = now_mono;
+					st->pause_accum_ns = acc;
+					st->post_pause_run_ns = 0;
+					WRITE_ONCE(st->last_refresh_jiffies,
+						   now_j);
+				}
+			}
+
+			if (cpu_paused) {
+				st->recent_pause_jiffies = now_j;
+				st->recent_pause_ns = pause_ns;
+				st->recent_pause_valid = true;
+				st->rcu_pause_consumed = false;
+			}
+		}
+
+		if (have_sample && st->recent_pause_valid &&
+		    time_before_eq(now_j, st->recent_pause_jiffies + window_j)) {
+			paused_cpus++;
+			if (st->recent_pause_ns >= rcu_thresh_ns &&
+			    !st->rcu_pause_consumed &&
+			    rcu_cpu_owes_gp_qs(c)) {
+				rcu_blocker_paused = true;
+				st->rcu_pause_consumed = true;
+			}
+		}
+		raw_spin_unlock(&st->lock);
+
+		if (cpu_paused) {
+			if (is_local)
+				touch_softlockup_watchdog_sync();
+			wq_watchdog_touch_cpu(c);
+			pv_touch_hardlockup_cpu(c, is_local);
+		}
+	}
+
+	if (online_cpus > 0 && paused_cpus == online_cpus) {
+		for_each_online_cpu(c) {
+			struct pv_steal_state *st = per_cpu_ptr(&pv_steal_state,
+								c);
+
+			raw_spin_lock(&st->lock);
+			st->recent_pause_valid = false;
+			st->rcu_pause_consumed = false;
+			raw_spin_unlock(&st->lock);
+			wq_watchdog_touch(c);
+		}
+		touch_all_softlockup_watchdogs();
+		clocksource_touch_watchdog();
+		reset_hung_task_detector();
+		rcu_cpu_stall_reset();
+		local_irq_restore(flags);
+		return true;
+	}
+
+	if (rcu_blocker_paused) {
+		rcu_cpu_stall_reset();
+		local_irq_restore(flags);
+		return true;
+	}
+
+	local_irq_restore(flags);
+	return false;
+}
diff --git a/include/linux/rcutiny.h b/include/linux/rcutiny.h
index e56ded733b1b..3161c557ff45 100644
--- a/include/linux/rcutiny.h
+++ b/include/linux/rcutiny.h
@@ -113,6 +113,7 @@ static inline void rcu_request_urgent_qs_task(struct task_struct *t) { }
 static inline void rcu_virt_note_context_switch(void) { }
 static inline void rcu_cpu_stall_reset(void) { }
 static inline int rcu_jiffies_till_stall_check(void) { return 21 * HZ; }
+static inline bool rcu_cpu_owes_gp_qs(int cpu) { return false; }
 static inline void rcu_irq_exit_check_preempt(void) { }
 static inline void exit_rcu(void) { }
 static inline bool rcu_preempt_need_deferred_qs(struct task_struct *t)
diff --git a/include/linux/rcutree.h b/include/linux/rcutree.h
index e6ad4f2a475c..a7e3c463f6de 100644
--- a/include/linux/rcutree.h
+++ b/include/linux/rcutree.h
@@ -21,6 +21,8 @@ void rcu_softirq_qs(void);
 void rcu_note_context_switch(bool preempt);
 int rcu_needs_cpu(void);
 void rcu_cpu_stall_reset(void);
+int rcu_jiffies_till_stall_check(void);
+bool rcu_cpu_owes_gp_qs(int cpu);
 void rcu_request_urgent_qs_task(struct task_struct *t);
 
 /*
diff --git a/include/linux/workqueue.h b/include/linux/workqueue.h
index 1caacdb5bc8e..eab63c702c26 100644
--- a/include/linux/workqueue.h
+++ b/include/linux/workqueue.h
@@ -895,8 +895,12 @@ static inline int workqueue_sysfs_register(struct workqueue_struct *wq)
 
 #ifdef CONFIG_WQ_WATCHDOG
 void wq_watchdog_touch(int cpu);
+void wq_watchdog_touch_cpu(int cpu);
+unsigned long wq_watchdog_thresh_secs(void);
 #else	/* CONFIG_WQ_WATCHDOG */
 static inline void wq_watchdog_touch(int cpu) { }
+static inline void wq_watchdog_touch_cpu(int cpu) { }
+static inline unsigned long wq_watchdog_thresh_secs(void) { return 0; }
 #endif	/* CONFIG_WQ_WATCHDOG */
 
 #ifdef CONFIG_SMP
diff --git a/kernel/rcu/tree_stall.h b/kernel/rcu/tree_stall.h
index 9f66cc7b6840..86865b78aee0 100644
--- a/kernel/rcu/tree_stall.h
+++ b/kernel/rcu/tree_stall.h
@@ -201,6 +201,18 @@ void rcu_cpu_stall_reset(void)
 	WRITE_ONCE(rcu_state.jiffies_stall, ULONG_MAX);
 }
 
+bool rcu_cpu_owes_gp_qs(int cpu)
+{
+	struct rcu_data *rdp;
+	struct rcu_node *rnp;
+
+	if (!rcu_gp_in_progress() || (unsigned int)cpu >= nr_cpu_ids)
+		return false;
+	rdp = per_cpu_ptr(&rcu_data, cpu);
+	rnp = rdp->mynode;
+	return !!(READ_ONCE(rnp->qsmask) & rdp->grpmask);
+}
+
 //////////////////////////////////////////////////////////////////////////////
 //
 // Interaction with RCU grace periods
diff --git a/kernel/workqueue.c b/kernel/workqueue.c
index 5f46b6e7475c..8b5db792895c 100644
--- a/kernel/workqueue.c
+++ b/kernel/workqueue.c
@@ -8364,6 +8364,19 @@ notrace void wq_watchdog_touch(int cpu)
 		WRITE_ONCE(wq_watchdog_touched, jiffies);
 }
 
+notrace void wq_watchdog_touch_cpu(int cpu)
+{
+	if (cpu >= 0)
+		WRITE_ONCE(per_cpu(wq_watchdog_touched_cpu, cpu), jiffies);
+	else
+		WARN_ONCE(1, "%s should be called with valid CPU", __func__);
+}
+
+unsigned long wq_watchdog_thresh_secs(void)
+{
+	return READ_ONCE(wq_watchdog_thresh);
+}
+
 static void wq_watchdog_set_thresh(unsigned long thresh)
 {
 	wq_watchdog_thresh = 0;
-- 
2.39.5 (Apple Git-154)

