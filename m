Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798702286;
	b=zSKp4JiEO9h9I8pXAxE9Mx8zdgmJFJ5FAfsIFTi8INyjI5AA6+YN0qvpRz8r+5cYs0TZ
	 xYdHiBcYj3lU1dO85qOOdC5k/u7wgu3AZXn7lHgWjVwTdS/gfMVxhIbTAaOaJtgeP/mEU
	 MSdH3xdVDH/oPwaxhnAHFgy9wU2JMW5I+5LvStnhv7hzDxFixXDEEnFcJjnJixMHT5Oi5
	 oRmpOft9e+OuwsvkC5k6VbsapfPfBvvJsVRC9WIDWhjwaOAIyD0aAv80+kW3Sf0fOOZFp
	 CzwhwI6IfmXmvAlA7yjNw2DoiYWX1oyddLbn8YXDT/BunBgxudXEhf4mTc12uYnbNUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798702286;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=EieZCqlB4QVDAlTB7HmYDCppEQqEIgQQop8Y05M9bIY=;
	b=q6i9MIP43OkWsSIn5k2xp7f5zhp9Qmj2BRrlfnd0mVa0qIbdMWJw1CyUG5ZsHUzQf387
	 ume1xwIaNhoGpZ7DkddtdgpTqYqvIPcUjsATR8cLnWJkXBVjKeW5IUiPltR0klu7d9BLb
	 h9K6gEF3P4Kzlsg+9tGC6BhVXEet0B++UvIXuIt6vRWX1KBFsz+jaeF5sDZfYZIe0+bTn
	 yh5h9dBvpMNum3bxImf+6MFr45Jft8YzjsaUnPjukMRsfEHWlFkYE0fHNygwT5pw3Hl6p
	 fQg/8aFEVOnH8FE7dXx6kC8QYobxbLIBkorZIHZ/LC/K2nz8Fcu1viylU+lp2AJ4CKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEE80606A689
	for <kvmarm@lists.linux.dev>; Thu, 31 Dec 2026 07:31:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEE80606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-cd69954c755so6022341a12.3
        for <kvmarm@lists.linux.dev>; Wed, 30 Dec 2026 23:31:24 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798702284; x=1799307084;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EieZCqlB4QVDAlTB7HmYDCppEQqEIgQQop8Y05M9bIY=;
        b=isl6BqHYUBRyKzqJXH5BQJdgj1a/dIm7+RYiDE1xH6H+JZ0EsJ5TeDTzAf+M6yBBkk
         WU66JwhPpGAS4QzUdWkGgEkh1PsMGEVf1JnTjf//QwtqkA34uFVcTc59W8ur7u0HROy9
         kvDs64qOLDmjuEvzyzC7h0silzRva4Dvk05VBl8VZhqVA/UkbM9D15eTJ4tsTR6xBoj5
         RSJZo2j/IwPqn7v4t2g1PJ9y57qRJl7+ALHVds/4wrgTvzLapSsndLFgE/uRFpsPHq8K
         9SLgR/geU4rFW8ji7RFSRz2uZtwLKX0iBVEUl5eLJhQwBeSCJKDqzW3+evCa+ogDrwvm
         Q9rQ==
X-Forwarded-Encrypted: i=1; AL+hErEq+vqZwbzkWV+DSCuRP0ozDu2Gx7S4/ZCrp3GAvX+WztVzF+Z1DeGuaeetJfWmiGA3vHKRNoY=@lists.linux.dev
X-Gm-Message-State: AB4q+uHca/o2lK3Zp5pM8QX2pWK8xxEW4ylbV4JRSN/DRguUEE65J7RJ
	fRYqysoLHR1Mvmf+HGrmtSYRCqNZwqTTu+g9Yn/iF/ZY7ONj7rVtdFEF
X-Gm-Gg: AZFdTZeq2RFGuZDVe5kaUrx5pVpl5tG61TJdNiktBGa6/Z60Mlg0u5SCXPjULIJ+uw+
	DbPo8cBQcOt0Pd3js++faZt5aCZwc3XrJnQv0TT8O7ZbH8m91Yvz8IGz+1elwvx410wlu+2XYi1
	sjnQFwSAh0XBScWpOy808gVSJyW8XTG1LkT91WKWC7V/75C21d92PVcdv8QiYmdCXWmliVwksw4
	VYJqCSrede8UqLYJ4iU/niEsnfL9Xf/ueT8UIQBY7qkK/iYOzpntxsMwboLdwdxpkMKUp2lkopQ
	E2qkUSEkJmG0Oy/rCUH0ovj47FCaVMDnL0DWlqzjSXcWselyk81e4ZdDN8pBN4djAlvjIbcRrNU
	25OvwMSlHngTcgpmPJeEKYRmNT6eTIkMSVvXDqnvIbp/hyPIBlHyCoW5/AJJDaPEAcsEWUP+95c
	pN9ffWaM3gMwR/pjueGqtzp2nsUAFKoNPiuX0ES5TTdvU32N+qZqpQAd0lsbGVOYwc1JGT8Fdsf
	HVGnk0vHUe07aEX06O5gDo4aqLgKgsaCw11G+ThGSxH+muOTryx6x3yUPKwzJO6D/RZWfQmjL+M
	Pb87uJ1HoJLn2+lCf6fWj0t5ftDeH3hV62idxcWJ+bbstB/P+lfvpJvU7ZUF5WPh4hf4uuOwCjl
	Spg==
X-Received: by 2002:a17:90a:c10f:b0:3bb:f26d:4b56 with SMTP id 98e67ed59e1d1-3bbf26d4c06mr19443641a91.13.1798702283604;
        Wed, 30 Dec 2026 23:31:23 -0800 (PST)
Received: from localhost.localdomain ([134.195.101.30])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd176597dsm45676663a91.11.2026.12.30.23.31.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 23:31:23 -0800 (PST)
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
Subject: [PATCH v5 0/7] arm64/watchdog: close hardlockup detection and debuggability blind spots
Date: Thu, 31 Dec 2026 15:31:04 +0800
Message-Id: <20261231073111.22366-1-xiehongyu1@kylinos.cn>
X-Mailer: git-send-email 2.32.0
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

This v5 series hardens all 7 patches based on multi-round per-patch
blind review, module/Kconfig build-matrix verification, and QEMU
regression testing:

- Patch 1 (watchdog touch budget): default watchdog_touch_budget to 0
  (opt-in to preserve legacy touch_nmi_watchdog() semantics), scale
  exemptions by watchdog_hardlockup_miss_thresh across buddy and perf
  detectors, serialize buddy per-CPU state updates, and gate buddy
  checks around CPU hotplug teardown.
- Patch 2 (arm64 paravirt PV_TIME_ST): initialize per-CPU stolen-time
  baselines before publishing reg->kaddr under raw_spin_lock_irqsave()
  (unpublishing via RCU before teardown), sample (stolen_time,
  monotonic_ns) consistently, cap the pause threshold against lockup,
  RCU CPU stall (rcu_jiffies_till_stall_check() / 2), and workqueue
  watchdog (wq_watchdog_thresh_secs() / 2) timeouts, and drop stray
  static_key redeclarations.
- Patch 3 (WDOG_STOP_ON_PANIC / sbsa_gwdt): add WDOG_ATOMIC_PANIC_STOP
  so only lockless, atomic-safe ops->stop() callbacks execute from the
  INT_MAX atomic panic notifier, publish WDOG_HW_RUNNING before
  ops->start() (clearing on error), and document
  crash_kexec_post_notifiers.
- Patch 4 (cpu/hotplug AP stall): select st->thread vs
  idle_thread_get(cpu) strictly by caller context independently of
  cpu_online(cpu) while gating trigger_single_cpu_backtrace() on
  cpu_online(cpu).
- Patch 5 (arm_pmuv3 cycle counter reservation): make
  reserve_cycle_for_watchdog read-only (0444), document
  arm_pmuv3.reserve_cycle_for_watchdog= in kernel-parameters.txt, add
  memory-barrier pairing comments for cpu_irq/cpu_irq_ops release/
  acquire ordering, and tighten per-PMU NMI and chained-counter checks.
- Patch 6 (cross-CPU idle diagnostics & nohz_full heartbeat): report
  factual remote idle_cpu= and tick_stopped= state without heuristic
  labels, and prefer HK_TYPE_KERNEL_NOISE / HK_TYPE_DOMAIN housekeeping
  CPUs with an unpinned 1 Hz timer and unbound system_dfl_long_wq.
- Patch 7 (KUnit & LKDTM tests): keep upstreamable LKDTM fault-injection
  triggers (HARDLOCKUP_TOUCH, HARDLOCKUP_DAIF, HARDLOCKUP_WFI,
  HARDLOCKUP_ALLCPU, CPUHP_AP_STALL, NOHZ_HB_STALL) and 11 KUnit test
  cases verified both built-in and as loadable modules.

Verified on arm64 across 4 configurations (CONFIG_KUNIT=y buddy,
CONFIG_HARDLOCKUP_DETECTOR_PERF=y, CONFIG_KUNIT=n, and CONFIG_MODULES=y
with CONFIG_LKDTM=m + CONFIG_WATCHDOG_KUNIT_TEST=m + modpost: 0 errors),
QEMU KUnit 11/11 PASS plus runtime fault-injection scenarios, and
scripts/checkpatch.pl --strict (0 errors, 0 code warnings).

Hongyu Xie (7):
  watchdog: add touch budget limit to detect touch_nmi_watchdog()
    livelocks
  arm64: paravirt: implement kvm_check_and_clear_guest_paused() via
    PV_TIME_ST
  watchdog: add WDOG_STOP_ON_PANIC support and wire up sbsa_gwdt
  cpu/hotplug: add AP state transition stall timeout and backtrace
    diagnostics
  perf: arm_pmuv3: reserve cycle counter for kernel hardlockup watchdog
  watchdog: add cross-CPU idle diagnostics and nohz_full heartbeat
    monitor
  lkdtm/bugs & watchdog: add KUnit white-box and arm64 hardlockup
    fault-injection tests

 .../admin-guide/kernel-parameters.txt         |  55 ++
 Documentation/admin-guide/sysctl/kernel.rst   |  33 +
 .../watchdog/watchdog-parameters.rst          |  11 +
 arch/arm64/include/asm/kvm_para.h             |  32 +
 arch/arm64/include/asm/paravirt.h             |   9 +
 arch/arm64/include/uapi/asm/Kbuild            |   2 -
 arch/arm64/include/uapi/asm/kvm_para.h        |  11 +
 arch/arm64/kernel/paravirt.c                  | 509 ++++++++++-
 drivers/misc/lkdtm/bugs.c                     | 173 ++++
 drivers/perf/arm_pmu.c                        |  48 +-
 drivers/perf/arm_pmu_acpi.c                   |   1 +
 drivers/perf/arm_pmuv3.c                      | 122 ++-
 drivers/watchdog/sbsa_gwdt.c                  |  12 +-
 drivers/watchdog/watchdog_core.c              | 106 ++-
 drivers/watchdog/watchdog_dev.c               |  14 +-
 include/linux/cpuhotplug.h                    |   7 +
 include/linux/nmi.h                           |  53 ++
 include/linux/perf/arm_pmu.h                  |   2 +
 include/linux/perf/arm_pmuv3.h                |   5 +
 include/linux/rcutiny.h                       |   1 +
 include/linux/rcutree.h                       |   2 +
 include/linux/watchdog.h                      |  30 +
 include/linux/workqueue.h                     |   4 +
 kernel/Makefile                               |   1 +
 kernel/cpu.c                                  | 136 ++-
 kernel/rcu/tree_stall.h                       |  12 +
 kernel/watchdog.c                             | 820 +++++++++++++++++-
 kernel/watchdog_kunit.c                       | 536 ++++++++++++
 kernel/watchdog_perf.c                        | 166 +++-
 kernel/workqueue.c                            |  13 +
 lib/Kconfig.debug                             |  16 +
 31 files changed, 2849 insertions(+), 93 deletions(-)
 create mode 100644 arch/arm64/include/asm/kvm_para.h
 create mode 100644 arch/arm64/include/uapi/asm/kvm_para.h
 create mode 100644 kernel/watchdog_kunit.c


base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.39.5 (Apple Git-154)

