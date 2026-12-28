Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798437453;
	b=dKpZyEU3OiOTvVESny+d3pNBITIQhP+IePzqocDOy4aJJwTYg7awIPDFtrkqTiN3s+7s
	 WcneB6mpX/IFMtKYTsjJwv+JmXUYJ0Hg9JXv1kWspTtz4PB0dmipUL4I0sbelsMHjqRWg
	 3+w+hGOJRFcIudumaElE0B5h4+KUvbmgaru51u+ewujEDq0v8QWWImW/vBqNL+sqlIQWL
	 KN65IkrNgRQQuHzsI1RriqU2wnH05Mqq0raihl7kg7URprgPTC5V2QuKQfXDrYcBuI3yp
	 aj5UzydATpG+EN9brlEGTkobjQwev+2PkQcji/CpAkwRYmhTUfuW5grlOc5BeYpsOYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798437453;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SfDma8xEYKWHDi9waRBax6G0sJA+d3akVL2FA9GBsAE=;
	b=LvV8a0PvNisN+Dmr2MfyEJjSorqViHM3dDV9vCPRVWNRt/aGe9dTkE/QDLYD6cfmNosM
	 ai96Zr9ygpkBHMYOH0ZwS5hMVAlfjcx8bInuSd8lu9BbEFPg3L+VtHE5YvDynT/AgBi1L
	 /dCdKVUz7E7BnQoL5UpxzmY3UXOlQ1ALW2kvAYjOkM/Rrca1TvhcS/boK4/TPN0S/rC/r
	 P6qpy95+EW1qOVkhuwQMdQB+tBhg5gTReiXwgrRpP40BdKq1/F+cvKH2xo6vnnhiE4GRB
	 Q4yqm0VoyPdyBzqbNROv7arpj2oqdXe/j5qQOszPSAk1wjhFXtYdWzappAOvb/C84mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 040D4606A685
	for <kvmarm@lists.linux.dev>; Mon, 28 Dec 2026 05:57:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 040D4606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f775b08c86so28034285ad.0
        for <kvmarm@lists.linux.dev>; Sun, 27 Dec 2026 21:57:32 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798437452; x=1799042252;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SfDma8xEYKWHDi9waRBax6G0sJA+d3akVL2FA9GBsAE=;
        b=yYMd1qrwLOwxkWrhGSdMiIPwcCEF6Xm0G8HhAst0UkOWBWa0St9d1sj3wqxNrAnuV+
         BIXa6TmD2cjpa7sR/jw/oa6wT0FQNyKh/CVc6JhzL1yWdXf4pFTYzF2lTu7Zn43uM33X
         IPqnOTn40chXCt/Rtiu+Y+0J3Yj9CWeKWy7OVypQHrXqfqeY+GC/kDhw2TVSJmtOXHqw
         RnetV92NxhO/7cMfye2HihDxGd9kzXVxffmtfpi52oOflKwcGBFKUY+3tX4dA1azDk89
         X8dEV3rUrfKuwMvghKH0omRoooPVnK0ke2Ag5dg7lJ9blETYmg7GC1Gp5n6UtyqL3EQa
         47Lw==
X-Forwarded-Encrypted: i=1; AL+hErHD1gpTu/K5ondCO7eYmORNuJyrzOwjolnpN7vRLEb2wLsXvvlDDH8Xzk+5YTyA69XqgJWBb/Y=@lists.linux.dev
X-Gm-Message-State: AB4q+uGO8xCCcTmjhLOiZ7MPEp13gp/eqUNdAwCdpemcD8x/z2CcFb7R
	l3hwv8HZ1Juv/eE8llenoWtTAPaZgoT1x0ceXq7TEXnBnAk616d0Fxzv
X-Gm-Gg: AZFdTZfJMLN5AHJpzTHO/4VZ9mEpCN1eyifpwJBENSGfrqn8W3o26eGYcOaE2N8pdJc
	CQaqpliqnnmzIw1u2NElqYMHM5ip/HpWCz0JSWBASnpnttE+D4z5gEAjyW/g4zDieJ32ZSSzcow
	AiT2DxYwF2Jn+Faq4wOK1/FlUkUTN7lSb1bC7V4K+9SfuM1j3mvcKxD7SzDNQZSqDSJMYPoNv68
	rM+mho0p9BOrHdARmwEKrMHBzTI+35C98yIaCznGdy7tziXeQm8qxFMlDiM+mAvOszq85fkEOeQ
	Hro5ufKGgzg2gTcRLG6UOP2wtcTVie8xNmduC+bjONavfs0gU7nBLFZRgvr0peMdT/CG1njfNRj
	B6skvCCQ5AWo+ZYdpkm5TfqU6aKjg4DUIV5M+RZ1pLIssZYSTgaIN43C0XIttA+lfflPXEBdOvR
	UYAUw1B+AXsSH2TXBcVouxzewvLLlCMms5vNzz+LVXW9xjeDj1WjVadcXRjU0yAjTKgbOpyf/zs
	HBCeAvKDdZw+KDwaTva7WhJGHH0l66Sx5cq+BagNUpP8uYibBp43Xcv4DXmtb3+ds90TeQRjI/p
	j1kTIj7+4e1oYBBNOcN3F/OGyojmkUBRJD8fXBLJ5bjrrBf4k31qPNvwC0z75KFGlQmm4IyOeg7
	Gp6r80xj/KZgVRG67+LQ+sA==
X-Received: by 2002:a17:90a:da8c:b0:3bc:5223:e97e with SMTP id 98e67ed59e1d1-3bc5223eb62mr4537467a91.43.1798437452033;
        Sun, 27 Dec 2026 21:57:32 -0800 (PST)
Received: from localhost.localdomain ([134.195.101.30])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc0099250bsm22276555a91.2.2026.12.27.21.57.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 21:57:31 -0800 (PST)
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
Subject: [PATCH 4/7] cpu/hotplug: add AP state transition stall timeout and backtrace diagnostics
Date: Mon, 28 Dec 2026 13:56:43 +0800
Message-Id: <20261228055646.13626-5-xiehongyu1@kylinos.cn>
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

During CPU hotplug bringup or teardown, the lockup detector on the
target AP is offline or not yet active (Scenario S6). Because
wait_for_ap_thread() waits indefinitely with wait_for_completion(), an
AP wedged in a CPUHP_AP_* callback causes a silent hang on the control
CPU without identifying the stuck state or capturing the AP's stack.

Add a configurable core parameter cpuhp_ap_timeout (default 15 seconds,
0 disables) and poll completion in wait_for_ap_thread() using
wait_for_completion_timeout(). Upon timeout, log the exact CPU number,
state ID, step name, direction, and elapsed seconds, and invoke
trigger_single_cpu_backtrace(cpu) while preserving state machine
integrity until the AP completes.

Signed-off-by: Hongyu Xie <xiehongyu1@kylinos.cn>
---
 .../admin-guide/kernel-parameters.txt         |   8 ++
 include/linux/cpuhotplug.h                    |   7 ++
 kernel/cpu.c                                  | 102 +++++++++++++++---
 3 files changed, 101 insertions(+), 16 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 4c0307d46942..a32aaaf75b5a 100644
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
index cb08b1784f54..22aa3bd8cefb 100644
--- a/kernel/cpu.c
+++ b/kernel/cpu.c
@@ -27,6 +27,8 @@
 #include <linux/lockdep.h>
 #include <linux/tick.h>
 #include <linux/irq.h>
+#include <kunit/visibility.h>
+#include <linux/moduleparam.h>
 #include <linux/nmi.h>
 #include <linux/smpboot.h>
 #include <linux/relay.h>
@@ -58,6 +60,7 @@
  *		single entry callback for install/remove
  * @last:	For multi-instance rollback, remember how far we got
  * @cb_state:	The state for a single callback (install/uninstall)
+ * @active_state: Currently executing callback state, or CPUHP_INVALID
  * @result:	Result of the operation
  * @ap_sync_state:	State for AP synchronization
  * @done_up:	Signal completion to the issuer of the task for cpu-up
@@ -76,6 +79,7 @@ struct cpuhp_cpu_state {
 	struct hlist_node	*node;
 	struct hlist_node	*last;
 	enum cpuhp_state	cb_state;
+	enum cpuhp_state	active_state;
 	int			result;
 	atomic_t		ap_sync_state;
 	struct completion	done_up;
@@ -85,6 +89,9 @@ struct cpuhp_cpu_state {
 
 static DEFINE_PER_CPU(struct cpuhp_cpu_state, cpuhp_state) = {
 	.fail = CPUHP_INVALID,
+#ifdef CONFIG_SMP
+	.active_state = CPUHP_INVALID,
+#endif
 };
 
 #ifdef CONFIG_SMP
@@ -154,6 +161,19 @@ static bool cpuhp_step_empty(bool bringup, struct cpuhp_step *step)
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
@@ -186,6 +206,8 @@ static int cpuhp_invoke_callback(unsigned int cpu, enum cpuhp_state state,
 		return 0;
 	}
 
+	cpuhp_set_active_state(st, state);
+
 	if (!step->multi_instance) {
 		WARN_ON_ONCE(lastp && *lastp);
 		cb = bringup ? step->startup.single : step->teardown.single;
@@ -193,7 +215,7 @@ static int cpuhp_invoke_callback(unsigned int cpu, enum cpuhp_state state,
 		trace_cpuhp_enter(cpu, st->target, state, cb);
 		ret = cb(cpu);
 		trace_cpuhp_exit(cpu, st->state, state, ret);
-		return ret;
+		goto out;
 	}
 	cbm = bringup ? step->startup.multi : step->teardown.multi;
 
@@ -203,7 +225,7 @@ static int cpuhp_invoke_callback(unsigned int cpu, enum cpuhp_state state,
 		trace_cpuhp_multi_enter(cpu, st->target, state, cbm, node);
 		ret = cbm(cpu, node);
 		trace_cpuhp_exit(cpu, st->state, state, ret);
-		return ret;
+		goto out;
 	}
 
 	/* State transition. Invoke on all instances */
@@ -220,18 +242,19 @@ static int cpuhp_invoke_callback(unsigned int cpu, enum cpuhp_state state,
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
@@ -245,6 +268,8 @@ static int cpuhp_invoke_callback(unsigned int cpu, enum cpuhp_state state,
 		 */
 		WARN_ON_ONCE(rollback_ret);
 	}
+out:
+	cpuhp_set_active_state(st, CPUHP_INVALID);
 	return ret;
 }
 
@@ -266,10 +291,55 @@ static bool cpuhp_is_ap_state(enum cpuhp_state state)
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
+static inline void wait_for_ap_thread(unsigned int cpu,
+				      struct cpuhp_cpu_state *st, bool bringup)
 {
 	struct completion *done = bringup ? &st->done_up : &st->done_down;
-	wait_for_completion(done);
+	unsigned int timeout_sec = READ_ONCE(cpuhp_ap_timeout);
+	unsigned int elapsed = 0;
+
+	if (!timeout_sec) {
+		wait_for_completion(done);
+		return;
+	}
+
+	while (!wait_for_completion_timeout(done, secs_to_jiffies(timeout_sec))) {
+		enum cpuhp_state state =
+			cpuhp_ap_stall_state(READ_ONCE(st->single),
+					     READ_ONCE(st->active_state),
+					     READ_ONCE(st->cb_state),
+					     READ_ONCE(st->state));
+
+		elapsed += timeout_sec;
+		pr_emerg("cpuhp: CPU%u stuck in state %d (%s) during %s for %us\n",
+			 cpu, state, cpuhp_ap_stall_step_name(state),
+			 bringup ? "bringup" : "teardown", elapsed);
+		trigger_single_cpu_backtrace(cpu);
+	}
 }
 
 static inline void complete_ap_thread(struct cpuhp_cpu_state *st, bool bringup)
@@ -763,7 +833,7 @@ cpuhp_reset_state(int cpu, struct cpuhp_cpu_state *st,
 }
 
 /* Regular hotplug invocation of the AP hotplug thread */
-static void __cpuhp_kick_ap(struct cpuhp_cpu_state *st)
+static void __cpuhp_kick_ap(unsigned int cpu, struct cpuhp_cpu_state *st)
 {
 	if (!st->single && st->state == st->target)
 		return;
@@ -776,7 +846,7 @@ static void __cpuhp_kick_ap(struct cpuhp_cpu_state *st)
 	smp_mb();
 	st->should_run = true;
 	wake_up_process(st->thread);
-	wait_for_ap_thread(st, st->bringup);
+	wait_for_ap_thread(cpu, st, st->bringup);
 }
 
 static int cpuhp_kick_ap(int cpu, struct cpuhp_cpu_state *st,
@@ -786,10 +856,10 @@ static int cpuhp_kick_ap(int cpu, struct cpuhp_cpu_state *st,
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
@@ -800,7 +870,7 @@ static int bringup_wait_for_ap_online(unsigned int cpu)
 	struct cpuhp_cpu_state *st = per_cpu_ptr(&cpuhp_state, cpu);
 
 	/* Wait for the CPU to reach CPUHP_AP_ONLINE_IDLE */
-	wait_for_ap_thread(st, true);
+	wait_for_ap_thread(cpu, st, true);
 	if (WARN_ON_ONCE((!cpu_online(cpu))))
 		return -ECANCELED;
 
@@ -1159,7 +1229,7 @@ cpuhp_invoke_ap_callback(int cpu, enum cpuhp_state state, bool bringup,
 	st->cb_state = state;
 	st->single = true;
 
-	__cpuhp_kick_ap(st);
+	__cpuhp_kick_ap(cpu, st);
 
 	/*
 	 * If we failed and did a partial, do a rollback.
@@ -1168,7 +1238,7 @@ cpuhp_invoke_ap_callback(int cpu, enum cpuhp_state state, bool bringup,
 		st->rollback = true;
 		st->bringup = !bringup;
 
-		__cpuhp_kick_ap(st);
+		__cpuhp_kick_ap(cpu, st);
 	}
 
 	/*
@@ -1330,7 +1400,7 @@ static int takedown_cpu(unsigned int cpu)
 	 *
 	 * Wait for the stop thread to go away.
 	 */
-	wait_for_ap_thread(st, false);
+	wait_for_ap_thread(cpu, st, false);
 	BUG_ON(st->state != CPUHP_AP_IDLE_DEAD);
 
 	/* Interrupts are moved away from the dying cpu, reenable alloc/free */
@@ -1457,7 +1527,7 @@ static int __ref _cpu_down(unsigned int cpu, int tasks_frozen,
 	if (ret && st->state < prev_state) {
 		if (st->state == CPUHP_TEARDOWN_CPU) {
 			cpuhp_reset_state(cpu, st, prev_state);
-			__cpuhp_kick_ap(st);
+			__cpuhp_kick_ap(cpu, st);
 		} else {
 			WARN(1, "DEAD callback error for CPU%d", cpu);
 		}
-- 
2.32.0

