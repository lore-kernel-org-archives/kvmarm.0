Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798457081;
	b=zEEyGWGZDflzGl9AGZ330paxI7y2VQ8ImWTqOITABZyeQxtboBQuJoViFhE8u7RzzCHB
	 qnWFuiwGh21bpkv9ILoXrVGiQf81Lur6sAI3N+sEbYyhSwiopsmdhsYK1gu+lsH5YtMsT
	 Xl+SuPHh0g7JsQsPiVz5ftD6+it0eXm3MfSad+igGUwv1DW2wMkSAwEcj26OuOLfM5OuR
	 0gffOcPN7ny84ns72AFtv0hFZoeW9jvisS0/CusakQ1gb2DR8Slm/A2XQLKPHApPblwmq
	 M0f98OIZvEmiQgCbAECyL1IrIe5sSDYfaVycEQY6roJvuTnPA1MgBH/4ztSjFF8Zp2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798457081;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LtQWHmC64VMA5uuIWVV6ZB4p2ZqsiHqGJNWGv2nuh9U=;
	b=CPM+MqDv3CeLONVVXn31ZfLu1wcRs34RZ3qjXqHC2Wmp4En01zJxaUd1SlfHiVPdwQKG
	 i3E1e1nGUSsfrHZFelH2FgilHOWdRL6SXLrDWjo8RaNqVTnWA2Ti4JC2Rex82eB8Np9gc
	 XZ9xrUewPvk7GUet8V6uwy/kC2hY6woRKGV9uVoB+W9U59RGMbbka99tPbPZOzKmxPSQ/
	 T0zZ7xMgZe4oUUcD+OQviO2ZeIl6gdUnBbIGNryydQaypqD/nI0fyQKxhuuB8K6+UqFWD
	 BlfNv8RvHbWD/BH6tB4Mf8no2jefXCl7m/m5m7p3ZOZjDbNhGObEIvJ2G+IqUHFofLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C187E606A687
	for <kvmarm@lists.linux.dev>; Mon, 28 Dec 2026 11:24:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C187E606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b9c0600071so3312475a91.1
        for <kvmarm@lists.linux.dev>; Mon, 28 Dec 2026 03:24:40 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798457080; x=1799061880;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LtQWHmC64VMA5uuIWVV6ZB4p2ZqsiHqGJNWGv2nuh9U=;
        b=XhdyTplKqilhb92G0Pt2+cYPP6+TXNfwQs9uuQiiFa7XbzaUzqpIqkEiUWTh9spTZn
         54GPamVTXbWU38xXPcoFFNmPrUTmMVn+WJxS0YLtNYo9oXxjNJAij8EqxTgNvxmLgUQL
         7nmVdLhv/6ur9YSW/8hPC3V4GrqPgUY+EgwUSfZ5ZykmWwYp2IkhGScYvdiC6lB40TS1
         GbRug7Hus4RKKpYOSMgiChWv3CJ4Jol62KLKSgLDfFgdgZy7XCl91PszDJHev6vwU0vb
         LCkoyDcHo1bvSs7JR9azUt8R+mWvlLsNQn1tPAUVkWpCt09b9a9cox1nYmOQHv8EyWYJ
         aAHQ==
X-Forwarded-Encrypted: i=1; AL+hErF6r5TER2qSbzvSSKz4rtN+sQn0feDOMqmbMFRvOjoKfnbXQ0ciqssI1ZbQ83rb6Ee1k0wQ70o=@lists.linux.dev
X-Gm-Message-State: AB4q+uFX6rnwncwN7TP8RoX4Id68Y7nIiK4IXgBdYDx8Nzy6Gkr9RqQc
	h0m3fwgnREFgW3y/4W7msTvrpaAUE90XL0wtqLqwnx8iaLVWqrwIP/n0
X-Gm-Gg: AZFdTZedZL7TrzVviFIIWOY+g3sFpEm9elxm8ARx2rfNCJO1nSwq+HWGcMBCcmvKsdQ
	X8T42YNIYaLwc1hcpcxzNxeuA8Oy2c4lUDY8dw/c5A0WlRmPnpcrRtknL5pW18Dl70Zqs9WD5sB
	O5zbhjwyIXKqFDEjRrhbgD4VTZ2W9FClCy9n+oiG8ghJau28jbOvvq8tmLukK43/ntuIjbFxJuh
	J7C7xHPCWpVxA2osAIz8Z9T+Me2LGzFz2KPonXh8YvCvVciOk+363PJjP6LkLx0/um2HM9WrsCu
	8A3hNdnzZ3JJU/hjZcA2DRDAa1lc9yzBW+/0ej1FSbvy0wG3L0YlLoGwsHyPshqSo9evzD9Mpmf
	zKE4ytxDLm2YNv+KbMIV6cWbLhCRjZnEgvdLrL/4OY0Vv36O/RFaAdiKJ7+tAslxU8OQbK/S9bm
	8lNXW5toRg0Drxv2+6nO0vkaDPMVxK+yL6JaLUYNcZTNAiNYRkVePK1QhAASU3ZdZCRFTDeSOJJ
	0cdsSNfQ3LaaTi38647qiXV0oFK8wX9XL2QtnlXKQnUu10DlZpF2Ww3blYfg0i1QsI3ew+GjU5T
	rPdUqWI9U+9mO0jW2k42kAh8D2DCLwglwn9bZt7DpisulVmZljfe4MsXNrUqxvG31ixqtLXm3nQ
	wS+IfswZMyGUMOt7ZL6tG6w==
X-Received: by 2002:a17:90b:1a8b:b0:3b8:ba8a:f10b with SMTP id 98e67ed59e1d1-3bbbaf8de92mr15781095a91.1.1798457079241;
        Mon, 28 Dec 2026 03:24:39 -0800 (PST)
Received: from localhost.localdomain ([134.195.101.30])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc453f585dsm15611552a91.7.2026.12.28.03.24.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 03:24:38 -0800 (PST)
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
Subject: [PATCH v2 2/7] arm64: paravirt: implement kvm_check_and_clear_guest_paused() via PV_TIME_ST
Date: Mon, 28 Dec 2026 19:23:04 +0800
Message-Id: <20261228112309.71726-3-xiehongyu1@kylinos.cn>
X-Mailer: git-send-email 2.32.0
In-Reply-To: <20261228112309.71726-1-xiehongyu1@kylinos.cn>
References: <20261228055646.13626-1-xiehongyu1@kylinos.cn>
 <20261228112309.71726-1-xiehongyu1@kylinos.cn>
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
returns false. When a vCPU experiences severe host CPU starvation or
preemption steal bursts, guest stall detectors that consult
kvm_check_and_clear_guest_paused() can emit false-positive softlockup,
RCU CPU stall, or workqueue stall warnings upon resume.

Provide an arm64-specific asm/kvm_para.h (and uapi/asm/kvm_para.h to
avoid asm-generic wrapper include-order collisions) and implement
kvm_check_and_clear_guest_paused() in arch/arm64/kernel/paravirt.c
under CONFIG_PARAVIRT using paravirt_steal_clock(). Track per-CPU
stolen-time deltas initialized at CPU online under local_irq_save(),
requiring near-total starvation (>80% steal) against a threshold of
max(2 * watchdog_thresh / 5, 1s) so sustained moderate overcommit does
not mask genuine stalls. When a pause burst is detected, reset the
local softlockup, workqueue, clocksource, RCU CPU stall, hung-task, and
NMI touch state. On bare metal or without PV steal clock,
static_branch_unlikely(&paravirt_steal_enabled) short-circuits with zero
hot-path overhead. (Note that host-stopped pauses such as QMP stop or
SIGSTOP where PV_TIME_ST does not advance require separate hypervisor
pause-time signaling.)

Signed-off-by: Hongyu Xie <xiehongyu1@kylinos.cn>
---
 arch/arm64/include/asm/kvm_para.h      |  33 ++++++
 arch/arm64/include/asm/paravirt.h      |   9 ++
 arch/arm64/include/uapi/asm/Kbuild     |   2 -
 arch/arm64/include/uapi/asm/kvm_para.h |   2 +
 arch/arm64/kernel/paravirt.c           | 151 +++++++++++++++++++++++++
 5 files changed, 195 insertions(+), 2 deletions(-)
 create mode 100644 arch/arm64/include/asm/kvm_para.h
 create mode 100644 arch/arm64/include/uapi/asm/kvm_para.h

diff --git a/arch/arm64/include/asm/kvm_para.h b/arch/arm64/include/asm/kvm_para.h
new file mode 100644
index 000000000000..967928b1e300
--- /dev/null
+++ b/arch/arm64/include/asm/kvm_para.h
@@ -0,0 +1,33 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#ifndef _ASM_ARM64_KVM_PARA_H
+#define _ASM_ARM64_KVM_PARA_H
+#define _ASM_GENERIC_KVM_PARA_H
+
+#include <linux/types.h>
+#include <uapi/asm-generic/kvm_para.h>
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
index 000000000000..baacc4996d18
--- /dev/null
+++ b/arch/arm64/include/uapi/asm/kvm_para.h
@@ -0,0 +1,2 @@
+/* SPDX-License-Identifier: GPL-2.0 WITH Linux-syscall-note */
+#include <asm-generic/kvm_para.h>
diff --git a/arch/arm64/kernel/paravirt.c b/arch/arm64/kernel/paravirt.c
index ef77fcab7f61..3a55191f1273 100644
--- a/arch/arm64/kernel/paravirt.c
+++ b/arch/arm64/kernel/paravirt.c
@@ -9,10 +9,18 @@
 #define pr_fmt(fmt) "arm-pv: " fmt
 
 #include <linux/arm-smccc.h>
+#include <linux/clocksource.h>
 #include <linux/cpuhotplug.h>
+#include <linux/cpumask.h>
+#include <linux/irqflags.h>
+#include <linux/jiffies.h>
+#include <linux/ktime.h>
+#include <linux/rcupdate.h>
 #include <linux/export.h>
 #include <linux/io.h>
 #include <linux/jump_label.h>
+#include <linux/kvm_para.h>
+#include <linux/nmi.h>
 #include <linux/printk.h>
 #include <linux/psci.h>
 #include <linux/reboot.h>
@@ -20,6 +28,8 @@
 #include <linux/types.h>
 #include <linux/static_call.h>
 #include <linux/sched/cputime.h>
+#include <linux/workqueue.h>
+#include <kunit/visibility.h>
 
 #include <asm/paravirt.h>
 #include <asm/pvclock-abi.h>
@@ -30,6 +40,12 @@ struct pv_time_stolen_time_region {
 };
 
 static DEFINE_PER_CPU(struct pv_time_stolen_time_region, stolen_time_region);
+static DEFINE_PER_CPU(u64, pv_last_steal_ns);
+static DEFINE_PER_CPU(u64, pv_last_mono_ns);
+static DEFINE_PER_CPU(u64, pv_pause_accum_ns);
+static DEFINE_PER_CPU(unsigned long, pv_pause_jiffies);
+static DEFINE_PER_CPU(bool, pv_pause_jiffies_pending);
+static DEFINE_PER_CPU(bool, pv_steal_inited);
 
 static bool steal_acc __initdata = true;
 static int __init parse_no_stealacc(char *arg)
@@ -70,6 +86,13 @@ static int stolen_time_cpu_down_prepare(unsigned int cpu)
 {
 	struct pvclock_vcpu_stolen_time *kaddr = NULL;
 	struct pv_time_stolen_time_region *reg;
+	unsigned long flags;
+
+	local_irq_save(flags);
+	this_cpu_write(pv_pause_accum_ns, 0);
+	this_cpu_write(pv_pause_jiffies_pending, false);
+	this_cpu_write(pv_steal_inited, false);
+	local_irq_restore(flags);
 
 	reg = this_cpu_ptr(&stolen_time_region);
 	if (!reg->kaddr)
@@ -112,6 +135,19 @@ static int stolen_time_cpu_online(unsigned int cpu)
 		return -ENXIO;
 	}
 
+	{
+		unsigned long flags;
+
+		local_irq_save(flags);
+		this_cpu_write(pv_last_steal_ns,
+			       le64_to_cpu(READ_ONCE(kaddr->stolen_time)));
+		this_cpu_write(pv_last_mono_ns, ktime_get_mono_fast_ns());
+		this_cpu_write(pv_pause_accum_ns, 0);
+		this_cpu_write(pv_pause_jiffies_pending, false);
+		this_cpu_write(pv_steal_inited, true);
+		local_irq_restore(flags);
+	}
+
 	return 0;
 }
 
@@ -165,3 +201,118 @@ int __init pv_time_init(void)
 
 	return 0;
 }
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
+VISIBLE_IF_KUNIT bool arm64_pv_steal_check_pause(u64 now_steal, u64 now_mono,
+						 u64 *last_steal,
+						 u64 *last_mono,
+						 u64 *accum_ns,
+						 bool *inited, u64 thresh_ns)
+{
+	u64 dt_steal, dt_mono, dt_run, accum;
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
+	 * Only treat near-total starvation (>80% steal in the interval) as a
+	 * host pause burst so sustained ~50% host overcommit does not
+	 * accumulate indefinitely and mask genuine stalls. Use subtraction
+	 * rather than multiplication to avoid u64 overflow on large deltas.
+	 */
+	if (dt_steal > dt_mono - dt_mono / 5) {
+		accum = (*accum_ns > dt_run) ? (*accum_ns - dt_run) : 0;
+		accum += dt_steal;
+	} else {
+		accum = (*accum_ns > dt_run) ? (*accum_ns - dt_run) : 0;
+	}
+	if (accum >= thresh_ns) {
+		*accum_ns = 0;
+		return true;
+	}
+
+	*accum_ns = accum;
+	return false;
+}
+EXPORT_SYMBOL_IF_KUNIT(arm64_pv_steal_check_pause);
+
+bool kvm_check_and_clear_guest_paused(void)
+{
+	u64 now_steal, now_mono, thresh_ns;
+	unsigned int thresh_sec = 10;
+	unsigned long flags;
+	bool paused;
+	int cpu;
+
+	if (!static_branch_unlikely(&paravirt_steal_enabled))
+		return false;
+
+#ifdef CONFIG_LOCKUP_DETECTOR
+	{
+		int wthresh = READ_ONCE(watchdog_thresh);
+
+		if (wthresh > 0)
+			thresh_sec = wthresh;
+	}
+#endif
+	thresh_ns = arm64_pv_steal_thresh_ns(thresh_sec);
+
+	local_irq_save(flags);
+	cpu = smp_processor_id();
+	now_mono = ktime_get_mono_fast_ns();
+	now_steal = paravirt_steal_clock(cpu);
+	paused = arm64_pv_steal_check_pause(now_steal, now_mono,
+					    this_cpu_ptr(&pv_last_steal_ns),
+					    this_cpu_ptr(&pv_last_mono_ns),
+					    this_cpu_ptr(&pv_pause_accum_ns),
+					    this_cpu_ptr(&pv_steal_inited),
+					    thresh_ns);
+	if (paused) {
+		this_cpu_write(pv_pause_jiffies, READ_ONCE(jiffies));
+		this_cpu_write(pv_pause_jiffies_pending, true);
+	} else if (this_cpu_read(pv_pause_jiffies_pending) &&
+		   READ_ONCE(jiffies) != this_cpu_read(pv_pause_jiffies)) {
+		/*
+		 * On resume from a long pause, jiffies may still hold its
+		 * pre-pause value during the first check. Re-touch once after
+		 * tick_do_update_jiffies64() advances jiffies so jiffies-based
+		 * detectors such as wq_watchdog_touch() see the updated value.
+		 */
+		this_cpu_write(pv_pause_jiffies_pending, false);
+		paused = true;
+	}
+
+	if (paused) {
+		touch_softlockup_watchdog_sync();
+		wq_watchdog_touch(cpu);
+		clocksource_touch_watchdog();
+		rcu_cpu_stall_reset();
+		reset_hung_task_detector();
+		touch_nmi_watchdog();
+	}
+	local_irq_restore(flags);
+
+	return paused;
+}
+EXPORT_SYMBOL_GPL(kvm_check_and_clear_guest_paused);
-- 
2.32.0

