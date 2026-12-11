Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797013362;
	b=Na/7YlmAJlGTWS2U8zbK2sdRmxjloKR78nseGOTo6ZWAu3eLuLsrQEiIKD2e2BVeyg6I
	 CVhkSqRbvMLpHIyhOU6SlLHMKtd0lNvw2XEGEe7/yisKjX32D3SdMxxF434z7koCIpi8c
	 EoaqOjMWIN9kNAvOCtpzwK0AibRrag3ccxf0gnjmjGNyAHBmgRITVRwJcgxTgdrbrVFco
	 ykKzcND1voLchyriPKgABhiPib+ecesCAfybi4eh7McUa/9Cvq82vqt/UvH0/7Jfst8tU
	 KxOBvzb+laFCk41iuCFkQE6JUAfPZt53T4myQwWjFSJUjcgW9AaPDK9ACGBD95Y8iLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013362;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=ZENbOQJMLSRlrpO444p6HoYx2O5oMQKTPZDhpQqb52Q=;
	b=h3fGZVphR7u+YAI7vkh5Xtanw+l49hLwxZMcS8AZYD7FySVBtha+03VbAKc8os9Cs+gg
	 RsZbgGo+IpuvlURocki3l7QRRs2+CFCZvjT6OOXK7Zap2QR7NN6of7JQggRf9WQbtt4oG
	 pQv76VmPJlYFdjPb0XLh7HwObodghLsz/JzCOq3lvbeMCH9JPzv7JViQWfl2+8/hZmq2E
	 wEFHhdtjkmuwRxSFEWehpME7igWBgsiYTm+RXOoqdgUTHCcY8LuaUTElclU5OQWymanky
	 4p5fTQsyU/6+HRap6bfAwjtJxNEDNefR4U+1UYiI2ly/gZrP/VD2cZvjDqytlhm1AHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oUv8AeGS;
	arc=none smtp.remote-ip=209.85.210.72
Received: from mail-ot1-f72.google.com (mail-ot1-f72.google.com [209.85.210.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 178EE606A325
	for <kvmarm@lists.linux.dev>; Fri, 11 Dec 2026 18:22:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 178EE606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oUv8AeGS
Received: by mail-ot1-f72.google.com with SMTP id 46e09a7af769-8643f333126so1072604a34.1
        for <kvmarm@lists.linux.dev>; Fri, 11 Dec 2026 10:22:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797013360; x=1797618160; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZENbOQJMLSRlrpO444p6HoYx2O5oMQKTPZDhpQqb52Q=;
        b=oUv8AeGSuuJvXJWP1YCh+f7TxMXsQjiLeYnzfMXP9ORvwCXfXxpvZDzGtjcX3atXGL
         p7/RO+KHn6/GhiUT55vWfEcVoql7KspBBgXCESv6QSnKvSYXTgf4I1i72/m5jxQdXDwE
         l/4G6i5ylY5m2mM2buvmV3Hyou76jWiOUrbzQlMp/icHWkek1L88IBsGRW1eMu9MjZbt
         gWnet9zxH/e8Y6+cvpKfF5rVDB9MhAQt4NDtsgnvaL2xO83I/9PmWT++HgLEBHaxaeyk
         m4Cb0+mx5wrFcVY6zFU0WUmd1uisr4DlDULb/w7rx6D2eukU0IzZHO69Rzl2M1WgcG78
         Ulwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013360; x=1797618160;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZENbOQJMLSRlrpO444p6HoYx2O5oMQKTPZDhpQqb52Q=;
        b=0b0+XEPffRpmedvKoySFOoyQWp1uR1odS5yP10Z6NGgE3Jp12uBZz+72t4R7sA+EnG
         Yg4hyihrWNbuuvMIahZy5UPbrwdhFI9zleCnmQWORUdoSQ2NBN5rSd5aQFX0HIARtW5I
         v5wwM3G51amDYQ3D3Y4hohVyljruHe4ve2FPuS99WZfowO+o++J5TOcuBFaHZlLrzXC4
         +BYF+vys/ysGAmduSsigSuq8+uaRUJrJ+GZ83Mz8gODtKe/YO/6y8Atpu1+3KmwVLFDm
         GgDP6XgFvpI0V2ZUKFbvq8w7NlIbIl+fWWpZgG/WimMsomrhRYYv41ZMygr5hDPYF0L7
         KGyQ==
X-Forwarded-Encrypted: i=1; AL+hErF55rQaAilHp2hCJTu13NQOZr4986ykPmvKxZ1T487yXMi3XuoFpoi+GO6QGqhSs6QbADGTMD4=@lists.linux.dev
X-Gm-Message-State: APuU4Z+FYqK6fXtxGuSW4TA2kRs7ndHw/l3LdctFwjRFLV1h3Oq+3xhY
	2kV5a9I8C4aEIiJms21YIpJBThQVlw37+ekCrU2rs5rcy0UFNA8Dyxr1R9XYJrOIhdISKKixiJi
	ENXV0vvb1iFKDZ6d6LU11MlfGTA==
X-Received: from ilki12.prod.google.com ([2002:a05:6e02:ecc:b0:53b:f4ad:c50b])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:1b94:b0:4f5:1cd4:d2be with SMTP id 5614622812f47-57fc5c97c65mr3949880b6e.0.1797013359826;
 Fri, 11 Dec 2026 10:22:39 -0800 (PST)
Date: Fri, 11 Dec 2026 18:22:07 +0000
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211182238.2460233-1-coltonlewis@google.com>
Subject: [PATCH v11 00/31] ARM64 PMU Partitioning
From: Colton Lewis <coltonlewis@google.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Russell King <linux@armlinux.org.uk>, Jonathan Corbet <corbet@lwn.net>, 
	Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, James Clark <james.clark@linaro.org>, 
	Alexandru Elisei <alexandru.elisei@arm.com>, Mingwei Zhang <mizhang@google.com>, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Colton Lewis <coltonlewis@google.com>
Content-Type: text/plain; charset="UTF-8"

This series creates a new PMU scheme on ARM, a partitioned PMU that
allows reserving a subset of counters for more direct guest access,
significantly reducing overhead. More details, including performance
benchmarks, can be read in the v1 cover letter linked below.

PMU partitioning is controlled via the KVM API using
`KVM_ARM_VCPU_PMU_V3_ENABLE_PARTITION` and
`KVM_ARM_VCPU_PMU_V3_SET_NR_COUNTERS` vCPU device attributes. When
partitioning is enabled for a VM, userspace must explicitly configure a
guest event counter count strictly less than the maximum general-purpose
counters implemented by the PMU (leaving at least one general-purpose
counter for the host) prior to calling `KVM_ARM_VCPU_PMU_V3_INIT`. The
number of general-purpose counters implemented by each host PMU is
exposed in sysfs at
`/sys/bus/event_source/devices/<pmu>/caps/num_counters`. A QEMU patch
demonstrating how to use the uAPI was sent separately alongside v10 [3].

An overview of what this series accomplishes was presented at KVM
Forum 2025. Slides [1] and video [2] are linked below.

I recognize it may be a while before maintainers have time for this, so
no rush and thanks for all your hard work.

v11:

* Rebase on top of v7.4-rc5 (0810bd27d7bbc).

* Drop atomic __vcpu_rmw_sys_reg() (v10 13/33) and accumulate guest
  overflow flags from IRQ/pseudo-NMI context in an atomic64_t on
  struct kvm_pmu, draining them into PMOVSSET_EL0 outside interrupt
  context (Oliver Upton).

* Drop the local mdcr variable refactor in kvm_arm_setup_mdcr_el2()
  (v10 15/33), as local_daif_save() already serializes updates to
  vcpu->arch.mdcr_el2 (Oliver Upton).

* Clean up kvm_arm_setup_mdcr_el2() and kvm_nested_setup_mdcr_el2():
  replace the guest counter bound branch with KVM_BUG_ON(), publish
  per-CPU host PMU enablement state from armv8pmu_start()/stop() into
  KVM instead of decoding hardware MDCR_EL2/PMCR_EL0, cache HAS_PMUV3P5
  in kvm_init_host_debug_data() to avoid per-load read_pmuver() traps
  under nested virt, and add comments explaining nested HPMN and
  hyp-context PMUSERENR_EL0 trapping (Oliver Upton).

* Clean up kvm_pmu_apply_single_event_filter(): turn the out-of-range
  counter check into KVM_BUG_ON(), expose and reuse
  kvm_pmc_counts_at_el{0,1,2}() (including MDCR_EL2_HCCD on the cycle
  counter), and drop unlikely() on is_hyp_ctxt() (Oliver Upton).

* Drop redundant hdfg{r,w}tr_masks.res0 and hdfg{r,w}tr2_masks.res1
  masking in arch/arm64/kvm/config.c (Oliver Upton).

* Replace vEL1/vEL0 with EL1/EL0 in commit messages (Oliver Upton).

* Collect Tested-by from James Clark across the series.

Tool-assisted development note (generated-content.rst):
The v11 review revisions and cover letter text were drafted and verified
with AI coding assistance (Gemini) and pre-reviewed with Sashiko AI
Review. All patches were built (arm64, CONFIG_ARM_PMU=n, 32-bit arm) and
tested across 3-level nested runs on bare-metal Neoverse V2 and
AmpereOne hosts.

v10:
https://lore.kernel.org/kvmarm/20261119185215.632334-1-coltonlewis@google.com/

v9:
https://lore.kernel.org/kvmarm/20260924172928.2110956-1-coltonlewis@google.com/

v8:
https://lore.kernel.org/kvmarm/20260612192909.1153907-1-coltonlewis@google.com/

v7:
https://lore.kernel.org/kvmarm/20260504211813.1804997-1-coltonlewis@google.com/

v6:
https://lore.kernel.org/kvmarm/20260209221414.2169465-1-coltonlewis@google.com/

v5:
https://lore.kernel.org/kvmarm/20251209205121.1871534-1-coltonlewis@google.com/

v4:
https://lore.kernel.org/kvmarm/20250714225917.1396543-1-coltonlewis@google.com/

v3:
https://lore.kernel.org/kvm/20250626200459.1153955-1-coltonlewis@google.com/

v2:
https://lore.kernel.org/kvm/20250620221326.1261128-1-coltonlewis@google.com/

v1:
https://lore.kernel.org/kvm/20250602192702.2125115-1-coltonlewis@google.com/

[1] https://gitlab.com/qemu-project/kvm-forum/-/raw/main/_attachments/2025/Optimizing__itvHkhc.pdf
[2] https://www.youtube.com/watch?v=YRzZ8jMIA6M&list=PLW3ep1uCIRfxwmllXTOA2txfDWN6vUOHp&index=9
[3] https://lore.kernel.org/kvmarm/20261119185251.638036-1-coltonlewis@google.com/

Colton Lewis (30):
  arm64: cpufeature: Add cpucap for HPMN0
  KVM: arm64: Reorganize PMU functions
  KVM: arm64: Use nr_pmu_counters in kvm_pmu_implemented_counter_mask()
  KVM: arm64: Ignore HPMN for userspace PMU register access
  perf: arm_pmuv3: Generalize counter bitmasks
  perf: arm_pmuv3: Move counter allocation mask to per-CPU struct
    pmu_hw_events
  perf: arm_pmuv3: Check cntr_mask before using pmccntr
  perf: arm_pmuv3: Allocate counter indices from high to low
  perf: arm_pmuv3: Expose number of general-purpose counters in sysfs
  KVM: arm64: Add initial scaffolding for Partitioned PMU
  KVM: arm64: Set up FGT for Partitioned PMU
  KVM: arm64: Add Partitioned PMU register trap handlers
  KVM: arm64: Set up MDCR_EL2 to handle a Partitioned PMU
  KVM: arm64: Context swap Partitioned PMU guest registers
  KVM: arm64: Enforce PMU event filter at vcpu_load()
  perf: Add perf_pmu_resched_update()
  perf/core: Prioritize kernel-owned pinned events when scheduling
    groups
  KVM: arm64: Allow kvm_vcpu_pmu_resync_el0() to resync filters in
    process context
  KVM: arm64: Apply dynamic guest counter reservations
  KVM: arm64: Implement lazy PMU context swaps
  perf: arm_pmuv3: Handle IRQs for Partitioned PMU guest counters
  KVM: arm64: Detect overflows for the Partitioned PMU
  KVM: arm64: Multiplex PMCR_EL0.E and MDCR_EL2.HPME for sub-partitioned
    L1
  KVM: arm64: Emulate mismatched LP and HLP overflow widths for
    sub-partitioned L1
  KVM: arm64: Emulate trapped PMSWINC_EL0 writes for Partitioned PMU
  KVM: arm64: Forward FGT traps for PMXEVTYPER_EL0 and PMXEVCNTR_EL0
  KVM: arm64: Support zero event counters on Partitioned PMU without
    HPMN0
  KVM: arm64: Add vCPU device attr to partition the PMU
  KVM: selftests: Add find_bit to KVM library
  KVM: arm64: selftests: Add test case for Partitioned PMU

Marc Zyngier (1):
  KVM: arm64: Reorganize PMU includes

 Documentation/virt/kvm/devices/vcpu.rst       |   57 +-
 arch/arm/include/asm/arm_pmuv3.h              |   13 +
 arch/arm64/include/asm/arm_pmuv3.h            |    7 +-
 arch/arm64/include/asm/kvm_host.h             |   20 +-
 arch/arm64/include/asm/kvm_types.h            |    6 +-
 arch/arm64/include/uapi/asm/kvm.h             |    2 +
 arch/arm64/kernel/cpufeature.c                |   11 +-
 arch/arm64/kvm/Makefile                       |    2 +-
 arch/arm64/kvm/arm.c                          |    4 +-
 arch/arm64/kvm/config.c                       |   76 +-
 arch/arm64/kvm/debug.c                        |   62 +-
 arch/arm64/kvm/emulate-nested.c               |   25 +-
 arch/arm64/kvm/nested.c                       |   57 +-
 arch/arm64/kvm/pmu-direct.c                   | 1296 +++++++++++++++++
 arch/arm64/kvm/pmu-emul.c                     |  827 +----------
 arch/arm64/kvm/pmu.c                          |  883 ++++++++++-
 arch/arm64/kvm/sys_regs.c                     |  202 ++-
 arch/arm64/tools/cpucaps                      |    1 +
 arch/arm64/tools/sysreg                       |    6 +-
 drivers/perf/arm_pmu.c                        |   18 +-
 drivers/perf/arm_pmuv3.c                      |  123 +-
 include/kvm/arm_pmu.h                         |  131 ++
 include/linux/perf/arm_pmu.h                  |    2 +
 include/linux/perf/arm_pmuv3.h                |   14 +-
 include/linux/perf_event.h                    |    3 +
 kernel/events/core.c                          |   79 +-
 tools/include/perf/arm_pmuv3.h                |   12 +-
 tools/testing/selftests/kvm/Makefile.kvm      |    1 +
 .../selftests/kvm/arm64/vpmu_counter_access.c |  217 ++-
 tools/testing/selftests/kvm/lib/find_bit.c    |    2 +
 30 files changed, 3165 insertions(+), 994 deletions(-)
 create mode 100644 arch/arm64/kvm/pmu-direct.c
 create mode 100644 tools/testing/selftests/kvm/lib/find_bit.c


base-commit: 0810bd27d7bbccb4f579f1fbb1afc98687c4c7c3
-- 
2.56.1.987.g2ec0ab4260-goog

