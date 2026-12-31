Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798702323;
	b=pS9lEAXj2LSHMVw4C4GHzxkcAs7PlezkePTNNEZCIV+w23hNoYFHdFSdQaYu1yZQwrEo
	 e2iEyHNRodC5jP9qEc0rslr5l8zBEAXRph6dIuajAPxnWCsNAFe68ZMZ80UHoPaAgKbbn
	 fU4W3tr1ZukieF+b7nYbFa9VMz2+cxsI5DpNV5rgSin6pdV7RH4b5L9DGGKKFx/aXbyvm
	 B7LcMFG37xNyjVHCPYXS0B8Vjxm6GCBFL9q21eikC1aTxQsJfGswyDfat5OGtjJWfbilG
	 s/feo7S8ytfxovBy+WjSiq4/8+445O/R/sMeFTt34vpucEGghIyLGCclFNKBs/1M0zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798702323;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=c9diZhIzwcVaMvTQez/jEdlUWFb+P+gCOtd+VeeklcI=;
	b=HOiJZPBc0FnumRiuCM5fKF0OHpK7ZLJoc6+pJ8oueXDr5kG52NC7UO4Z2bYn6Yzvc8au
	 h+898zS4BIcq/+uw2kZz0rjRV0ny+veRk2IwAvGOwqDS4PvkXMs+tZsjxs08g4wZYORL0
	 GEYqiD4gG59cj4mKRVT5I1E0iy9iq6D48wal5kC4xa0RCFDjpm15bRCRxstHUp7EvH8OB
	 E8a7ptf9BViTN13TQ6dlsMXpKtrQ34LqBs7y9SZ6PRU4n2vfPHDnpQ+yDjNjiS3zW4SmG
	 105Fu9GnXRIZR90SZM7alQEv46eCIM2qrWHLFBfyRVEwiW3tGbP5WzdZXhq4Tb35pbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80A75606A687
	for <kvmarm@lists.linux.dev>; Thu, 31 Dec 2026 07:32:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80A75606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3bb81a06d39so3726974a91.2
        for <kvmarm@lists.linux.dev>; Wed, 30 Dec 2026 23:32:02 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798702322; x=1799307122;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c9diZhIzwcVaMvTQez/jEdlUWFb+P+gCOtd+VeeklcI=;
        b=y6UcosQcsceylomWygOHl1GEQI4UjLl/sjVmqXgGiJwAHYVjAHFcJ771WFJiw8irqJ
         37sFxv5vkuORcngrWdBL1L7SOa2Onjfsynw3X/Bm5XKvdtJbwo5rcO73LAaRDZ8PHzMI
         9zsJngoNLk2qSTVgoNEuFv5J0GCOwk86f3NerQzdpdoaOq3nr4N5idUVspLbMVLfdPfY
         z4sWEcLt0bt1Jvz7fa3k5II24Dff9FlMHBb9UnGLfAF8N1ydwXtsfGd7jkONv7nzR/zh
         vMuSO87mgeyQ/ftHISouCJadmT2Vsj+0Fx4SwmVR3+n8xp856uEADuyXTRKAXQ/5lPq7
         cDiA==
X-Forwarded-Encrypted: i=1; AL+hErEjP4C6Fqu1qXd5v9SMx1US6YD7TJQca4eun+sZjsQchBlyLRbqRmT266LYTPRdesUpu4/SGXs=@lists.linux.dev
X-Gm-Message-State: AB4q+uGyJyACPVDvwbSPQAoyGjKgvJB1ScS7pkP9EkuISm3oMcUEajoL
	NNXXgT3nETd8F8lD3WaeyKLnwqFFeOBS8qoM04jFVfl4wRTx28P6b4LB
X-Gm-Gg: AZFdTZdsKehZPltt8b1rdg9vcWnn3Q8X1IfRqtzDFoLgQKQLtFYHQoI2mqLHcV2v6sD
	kKSTz045astaSFvI+GawHxa5cy/bczL8TLRg/vNm69Lb/Isy6/QQy65NF5bQBF5JCizDiAjt+bu
	pCEiZRjUWSSOmAbsu1amwPt+NRSwtJFA7ZjEMdiD1UIgWJIMOEKkEekd/bNh4k/deCNuQm+rfj8
	tX13jSGHfauKO7kBN9LqARfMKyX90qJ4AxfSSUnYGp7itXXf6M+NtlX74toHKBBCErgbPSVakjJ
	YOqDAOAmA7Ho9Y7xdR/ketDNQM8IYftSz/gHeEjmDqKNAJJ4vScEMfNwoxapVJfqKZF5XyApAct
	VXUniqkBt/IfB8y1rC7znGYxxL77G4Q77vZNmLMLS7cnUVWaMpFrllBqb0FRGy4IdaTXqtWzo7y
	XN99rVyKbZvgqe/SYOdS6OPWgJ2USWabh3zQwPEI7E2vUcbYQNIMjFlnUC8blfBoExffTLxH3UB
	qF1VyAEjNaj4mzhccsk0jOWJ3UmnGQ1/X9059arJc6w046Pp1nsVlPRwlCJrF8evnY49Qn4cogV
	hYKzMyJBOuqwsqZcHgUygrVkIRq9VBoLzCWodDemjH2mSLo/bjfC99qSdleAHpSup07QClAecjb
	dpWsJiyS2FLx2wOsQ1dYH3A==
X-Received: by 2002:a17:90b:39a7:b0:3ab:413:49b6 with SMTP id 98e67ed59e1d1-3bbbb7c8e04mr23360347a91.41.1798702321309;
        Wed, 30 Dec 2026 23:32:01 -0800 (PST)
Received: from localhost.localdomain ([134.195.101.30])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd176597dsm45676663a91.11.2026.12.30.23.31.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 23:32:01 -0800 (PST)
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
Subject: [PATCH v5 4/7] cpu/hotplug: add AP state transition stall timeout and backtrace diagnostics
Date: Thu, 31 Dec 2026 15:31:08 +0800
Message-Id: <20261231073111.22366-5-xiehongyu1@kylinos.cn>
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

During CPU hotplug bringup or teardown, the lockup detector on the
target AP is offline or not yet active. Because wait_for_ap_thread()
waits indefinitely with wait_for_completion(), an AP wedged in a
CPUHP_AP_* callback causes a silent hang on the control CPU without
identifying the stuck state or capturing the AP's stack.

Add a configurable core parameter cpuhp_ap_timeout (default 15 seconds,
0 disables) and poll completion in wait_for_ap_thread() using
wait_for_completion_timeout() with overflow-safe clamping. Upon
timeout, log the exact CPU number, state ID, step name, direction, and
elapsed seconds. Select st->thread vs idle_thread_get(cpu) according to
whether the caller is waiting on the per-CPU cpuhp thread or the AP
idle task (independently of cpu_online(cpu)), while still invoking
trigger_single_cpu_backtrace(cpu) when cpu_online(cpu) is true, capping
each diagnostic path to 3 attempts while preserving state machine
integrity until the AP completes.

Signed-off-by: Hongyu Xie <xiehongyu1@kylinos.cn>
---
 .../admin-guide/kernel-parameters.txt         |   8 ++
 include/linux/cpuhotplug.h                    |   7 +
 kernel/cpu.c                                  | 136 +++++++++++++++---
 3 files changed, 135 insertions(+), 16 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 662097fa8b1f..9c4afd981d28 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -1050,6 +1050,14 @@ Kernel parameters
 				  keep the firmware configuration (default)
 			An unrecognized value is ignored with a warning.
 
+	cpuhp_ap_timeout=
+			[KNL,SMP]
+			Format: <uint>
+			Timeout interval in seconds for waiting on a target
+			AP thread to complete a CPU hotplug state transition
+			before logging the stuck cpuhp step and triggering a
+			single-CPU backtrace (default: 15, 0 disables).
+
 	cpuidle.off=1	[CPU_IDLE]
 			disable the cpuidle sub-system
 
diff --git a/include/linux/cpuhotplug.h b/include/linux/cpuhotplug.h
index 1b6dba159bb2..3906a79ae967 100644
--- a/include/linux/cpuhotplug.h
+++ b/include/linux/cpuhotplug.h
@@ -496,6 +496,13 @@ static inline int cpuhp_state_remove_instance_nocalls(enum cpuhp_state state,
 
 #ifdef CONFIG_SMP
 void cpuhp_online_idle(enum cpuhp_state state);
+#if IS_ENABLED(CONFIG_KUNIT)
+enum cpuhp_state cpuhp_ap_stall_state(bool single,
+				      enum cpuhp_state active_state,
+				      enum cpuhp_state cb_state,
+				      enum cpuhp_state cur_state);
+const char *cpuhp_ap_stall_step_name(enum cpuhp_state state);
+#endif
 #else
 static inline void cpuhp_online_idle(enum cpuhp_state state) { }
 #endif
diff --git a/kernel/cpu.c b/kernel/cpu.c
index cb08b1784f54..0a297c0fa590 100644
--- a/kernel/cpu.c
+++ b/kernel/cpu.c
@@ -8,6 +8,7 @@
 #include <linux/init.h>
 #include <linux/notifier.h>
 #include <linux/sched/signal.h>
+#include <linux/sched/debug.h>
 #include <linux/sched/hotplug.h>
 #include <linux/sched/isolation.h>
 #include <linux/sched/task.h>
@@ -27,6 +28,8 @@
 #include <linux/lockdep.h>
 #include <linux/tick.h>
 #include <linux/irq.h>
+#include <kunit/visibility.h>
+#include <linux/moduleparam.h>
 #include <linux/nmi.h>
 #include <linux/smpboot.h>
 #include <linux/relay.h>
@@ -58,6 +61,7 @@
  *		single entry callback for install/remove
  * @last:	For multi-instance rollback, remember how far we got
  * @cb_state:	The state for a single callback (install/uninstall)
+ * @active_state: Currently executing callback state, or CPUHP_INVALID
  * @result:	Result of the operation
  * @ap_sync_state:	State for AP synchronization
  * @done_up:	Signal completion to the issuer of the task for cpu-up
@@ -76,6 +80,7 @@ struct cpuhp_cpu_state {
 	struct hlist_node	*node;
 	struct hlist_node	*last;
 	enum cpuhp_state	cb_state;
+	enum cpuhp_state	active_state;
 	int			result;
 	atomic_t		ap_sync_state;
 	struct completion	done_up;
@@ -85,6 +90,9 @@ struct cpuhp_cpu_state {
 
 static DEFINE_PER_CPU(struct cpuhp_cpu_state, cpuhp_state) = {
 	.fail = CPUHP_INVALID,
+#ifdef CONFIG_SMP
+	.active_state = CPUHP_INVALID,
+#endif
 };
 
 #ifdef CONFIG_SMP
@@ -154,6 +162,19 @@ static bool cpuhp_step_empty(bool bringup, struct cpuhp_step *step)
 	return bringup ? !step->startup.single : !step->teardown.single;
 }
 
+#ifdef CONFIG_SMP
+static inline void cpuhp_set_active_state(struct cpuhp_cpu_state *st,
+					  enum cpuhp_state state)
+{
+	WRITE_ONCE(st->active_state, state);
+}
+#else
+static inline void cpuhp_set_active_state(struct cpuhp_cpu_state *st,
+					  enum cpuhp_state state)
+{
+}
+#endif
+
 /**
  * cpuhp_invoke_callback - Invoke the callbacks for a given state
  * @cpu:	The cpu for which the callback should be invoked
@@ -186,6 +207,8 @@ static int cpuhp_invoke_callback(unsigned int cpu, enum cpuhp_state state,
 		return 0;
 	}
 
+	cpuhp_set_active_state(st, state);
+
 	if (!step->multi_instance) {
 		WARN_ON_ONCE(lastp && *lastp);
 		cb = bringup ? step->startup.single : step->teardown.single;
@@ -193,7 +216,7 @@ static int cpuhp_invoke_callback(unsigned int cpu, enum cpuhp_state state,
 		trace_cpuhp_enter(cpu, st->target, state, cb);
 		ret = cb(cpu);
 		trace_cpuhp_exit(cpu, st->state, state, ret);
-		return ret;
+		goto out;
 	}
 	cbm = bringup ? step->startup.multi : step->teardown.multi;
 
@@ -203,7 +226,7 @@ static int cpuhp_invoke_callback(unsigned int cpu, enum cpuhp_state state,
 		trace_cpuhp_multi_enter(cpu, st->target, state, cbm, node);
 		ret = cbm(cpu, node);
 		trace_cpuhp_exit(cpu, st->state, state, ret);
-		return ret;
+		goto out;
 	}
 
 	/* State transition. Invoke on all instances */
@@ -220,18 +243,19 @@ static int cpuhp_invoke_callback(unsigned int cpu, enum cpuhp_state state,
 				goto err;
 
 			*lastp = node;
-			return ret;
+			goto out;
 		}
 		cnt++;
 	}
 	if (lastp)
 		*lastp = NULL;
-	return 0;
+	ret = 0;
+	goto out;
 err:
 	/* Rollback the instances if one failed */
 	cbm = !bringup ? step->startup.multi : step->teardown.multi;
 	if (!cbm)
-		return ret;
+		goto out;
 
 	hlist_for_each(node, &step->list) {
 		if (!cnt--)
@@ -245,6 +269,8 @@ static int cpuhp_invoke_callback(unsigned int cpu, enum cpuhp_state state,
 		 */
 		WARN_ON_ONCE(rollback_ret);
 	}
+out:
+	cpuhp_set_active_state(st, CPUHP_INVALID);
 	return ret;
 }
 
@@ -266,10 +292,88 @@ static bool cpuhp_is_ap_state(enum cpuhp_state state)
 	return state > CPUHP_BRINGUP_CPU && state != CPUHP_TEARDOWN_CPU;
 }
 
-static inline void wait_for_ap_thread(struct cpuhp_cpu_state *st, bool bringup)
+static unsigned int cpuhp_ap_timeout = 15;
+core_param(cpuhp_ap_timeout, cpuhp_ap_timeout, uint, 0644);
+
+VISIBLE_IF_KUNIT enum cpuhp_state
+cpuhp_ap_stall_state(bool single, enum cpuhp_state active_state,
+		     enum cpuhp_state cb_state, enum cpuhp_state cur_state)
+{
+	if (active_state != CPUHP_INVALID)
+		return active_state;
+	return single ? cb_state : cur_state;
+}
+EXPORT_SYMBOL_IF_KUNIT(cpuhp_ap_stall_state);
+
+VISIBLE_IF_KUNIT const char *cpuhp_ap_stall_step_name(enum cpuhp_state state)
+{
+	struct cpuhp_step *step;
+
+	if (state < CPUHP_OFFLINE || state > CPUHP_ONLINE)
+		return "unnamed";
+	step = cpuhp_get_step(state);
+	return (step && step->name) ? step->name : "unnamed";
+}
+EXPORT_SYMBOL_IF_KUNIT(cpuhp_ap_stall_step_name);
+
+static void wait_for_ap_thread(unsigned int cpu, struct cpuhp_cpu_state *st,
+			       bool bringup, bool ap_thread)
 {
 	struct completion *done = bringup ? &st->done_up : &st->done_down;
-	wait_for_completion(done);
+	unsigned int bt_count = 0, task_dump_count = 0;
+	ktime_t start = ktime_get();
+
+	for (;;) {
+		unsigned long timeout_sec = READ_ONCE(cpuhp_ap_timeout);
+		enum cpuhp_state state;
+		u64 elapsed;
+
+		if (!timeout_sec) {
+			wait_for_completion(done);
+			return;
+		}
+
+		timeout_sec = min_t(unsigned long, timeout_sec,
+				    MAX_JIFFY_OFFSET / HZ);
+		if (wait_for_completion_timeout(done,
+						secs_to_jiffies(timeout_sec)))
+			return;
+
+		elapsed = ktime_divns(ktime_sub(ktime_get(), start),
+				      NSEC_PER_SEC);
+		state = cpuhp_ap_stall_state(READ_ONCE(st->single),
+					     READ_ONCE(st->active_state),
+					     READ_ONCE(st->cb_state),
+					     /* AP updates st->state with plain writes */
+					     data_race(READ_ONCE(st->state)));
+
+		pr_emerg("cpuhp: CPU%u stuck in state %d (%s) during %s%s for %llus\n",
+			 cpu, state, cpuhp_ap_stall_step_name(state),
+			 bringup ? "bringup" : "teardown",
+			 READ_ONCE(st->rollback) ? " (rollback)" : "", elapsed);
+		if (task_dump_count < 3) {
+			struct task_struct *task;
+
+			task_dump_count++;
+			if (ap_thread) {
+				task = READ_ONCE(st->thread);
+			} else {
+				task = idle_thread_get(cpu);
+				if (IS_ERR_OR_NULL(task))
+					task = READ_ONCE(st->thread);
+			}
+			if (task)
+				sched_show_task(task);
+		}
+		if (cpu_online(cpu) && bt_count < 3) {
+			bt_count++;
+			trigger_single_cpu_backtrace(cpu);
+		}
+		if (task_dump_count >= 3 && (!cpu_online(cpu) || bt_count >= 3)) {
+			wait_for_completion(done);
+			return;
+		}
+	}
 }
 
 static inline void complete_ap_thread(struct cpuhp_cpu_state *st, bool bringup)
@@ -763,7 +867,7 @@ cpuhp_reset_state(int cpu, struct cpuhp_cpu_state *st,
 }
 
 /* Regular hotplug invocation of the AP hotplug thread */
-static void __cpuhp_kick_ap(struct cpuhp_cpu_state *st)
+static void __cpuhp_kick_ap(unsigned int cpu, struct cpuhp_cpu_state *st)
 {
 	if (!st->single && st->state == st->target)
 		return;
@@ -776,7 +880,7 @@ static void __cpuhp_kick_ap(struct cpuhp_cpu_state *st)
 	smp_mb();
 	st->should_run = true;
 	wake_up_process(st->thread);
-	wait_for_ap_thread(st, st->bringup);
+	wait_for_ap_thread(cpu, st, st->bringup, true);
 }
 
 static int cpuhp_kick_ap(int cpu, struct cpuhp_cpu_state *st,
@@ -786,10 +890,10 @@ static int cpuhp_kick_ap(int cpu, struct cpuhp_cpu_state *st,
 	int ret;
 
 	prev_state = cpuhp_set_state(cpu, st, target);
-	__cpuhp_kick_ap(st);
+	__cpuhp_kick_ap(cpu, st);
 	if ((ret = st->result)) {
 		cpuhp_reset_state(cpu, st, prev_state);
-		__cpuhp_kick_ap(st);
+		__cpuhp_kick_ap(cpu, st);
 	}
 
 	return ret;
@@ -800,7 +904,7 @@ static int bringup_wait_for_ap_online(unsigned int cpu)
 	struct cpuhp_cpu_state *st = per_cpu_ptr(&cpuhp_state, cpu);
 
 	/* Wait for the CPU to reach CPUHP_AP_ONLINE_IDLE */
-	wait_for_ap_thread(st, true);
+	wait_for_ap_thread(cpu, st, true, false);
 	if (WARN_ON_ONCE((!cpu_online(cpu))))
 		return -ECANCELED;
 
@@ -1159,7 +1263,7 @@ cpuhp_invoke_ap_callback(int cpu, enum cpuhp_state state, bool bringup,
 	st->cb_state = state;
 	st->single = true;
 
-	__cpuhp_kick_ap(st);
+	__cpuhp_kick_ap(cpu, st);
 
 	/*
 	 * If we failed and did a partial, do a rollback.
@@ -1168,7 +1272,7 @@ cpuhp_invoke_ap_callback(int cpu, enum cpuhp_state state, bool bringup,
 		st->rollback = true;
 		st->bringup = !bringup;
 
-		__cpuhp_kick_ap(st);
+		__cpuhp_kick_ap(cpu, st);
 	}
 
 	/*
@@ -1330,7 +1434,7 @@ static int takedown_cpu(unsigned int cpu)
 	 *
 	 * Wait for the stop thread to go away.
 	 */
-	wait_for_ap_thread(st, false);
+	wait_for_ap_thread(cpu, st, false, false);
 	BUG_ON(st->state != CPUHP_AP_IDLE_DEAD);
 
 	/* Interrupts are moved away from the dying cpu, reenable alloc/free */
@@ -1457,7 +1561,7 @@ static int __ref _cpu_down(unsigned int cpu, int tasks_frozen,
 	if (ret && st->state < prev_state) {
 		if (st->state == CPUHP_TEARDOWN_CPU) {
 			cpuhp_reset_state(cpu, st, prev_state);
-			__cpuhp_kick_ap(st);
+			__cpuhp_kick_ap(cpu, st);
 		} else {
 			WARN(1, "DEAD callback error for CPU%d", cpu);
 		}
-- 
2.39.5 (Apple Git-154)

