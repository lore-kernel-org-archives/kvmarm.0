Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997333;
	b=yMeO7vJAosRjgqcJEkJ1XOAMiG2w54v9RrUWn0mf8hH4PSPix9yFFj9HRG+NECDFkqt2
	 s2VUJO7PVkvHOU543mSDvBNfgxLZirH2VyLaI09fi91BHKire0NwcmFoLx+10Lgb5pD3d
	 Kht9zDWcMJs2VWS9m7gTxjE0C28f1wtZJrpWS9pk2fg1BhlGQp43OwTKHcQKI+OBBb1qW
	 EuxrNpWyP16CTpSVyNFwNY86UPKd5GyT0vclN+FC5uHG8BcGQWJWdSFJlGPKFA380m9wl
	 p3jGLgIoNOOr1sQvYqGr3Y4Y7W2MnkR/kstu6/l8E2pDjmNVm/PwBxm64NV9mcQ5eJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997333;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-SA-Exim-Connect-IP:
	 X-SA-Exim-Rcpt-To:X-SA-Exim-Mail-From:X-SA-Exim-Scanned;
	bh=da9m5UCZWDTlMQIaHWUe++yNDrSYy6agWDiLtnLFOYY=;
	b=NxgRO4fCmvLIYa+XzXveudk7p2AYyNz4DD38jVhk93QqkuEvOXdymOMUPN+h1xhSq/SP
	 dCGfTQ8QErzwqEM62D29EEFe6bsuEe9e/xHaOXtChhn5WfQlUFNk5aw0roAuk7BNDUV1Z
	 6iojLYfbvGL4/GJKamKV6fJHzW6+HNu/jCAN62BpSDpfPO6121iB/hgYlYHt/AXTTuXqY
	 huwfHCCP3sJak5h78YpUxx+lHGoUqu2cuDEP5n0qszcdbKg0Y3QGVQybdb3O2xhsfweDy
	 +J+ZLHhf88GmMVSan9cAToG1CjA8YoX3jqmFQtLBWqiCj1HtI2NYkNCv8OsxMSUzkyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dzwOnWSM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4314B606A31A;
	Fri, 11 Dec 2026 13:55:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dzwOnWSM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD9281F0093B;
	Fri, 11 Dec 2026 13:55:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796997332;
	bh=da9m5UCZWDTlMQIaHWUe++yNDrSYy6agWDiLtnLFOYY=;
	h=From:To:Cc:Subject:Date;
	b=dzwOnWSMZjh6UEGY6U/hoQIrAjTpNwjlVIKyits1bpD5YT8QcnEBzJTbWPjdUKsVJ
	 otxLkkTo1aQEQ1YZqg+Co18LvRrIf+kzk5DgJSh8efqfCNk2S9EWpQOKY/ELa7Jmhz
	 n7u4bvLfaNb/2pDXnNEHp+No6Sq1kI7DgT3dq6OqdNkkjl2j8N82kQ8dqQ/94YyeK1
	 A/gQTuFAIeBlZWP5TNe6butKGSSGwtAfVHfBl/4ywd0Q5UlCvBKviBwD6wm9pdhLBT
	 KHf2BTanJ5YyPgJjLfDTpU+JlazrPCWhZel27kbcS5dq/JdXga8z5NkNLwZQ+F6/0k
	 W6sT/gSnGfZww==
Received: from sofa.misterjones.org ([185.219.108.64] helo=valley-girl.lan)
	by disco-boy.misterjones.org with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <maz@kernel.org>)
	id 1xc15u-0000000A8qv-1rlK;
	Fri, 11 Dec 2026 13:55:30 +0000
From: Marc Zyngier <maz@kernel.org>
To: Paolo Bonzini <pbonzini@redhat.com>
Cc: Aashish Sharma <aashish@aashishsharma.net>,
	Ben Avison <bavison@riscosopen.org>,
	Dan Carpenter <dan@pereq.eu>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	James Clark <james.clark@linaro.org>,
	Jia He <justin.he@arm.com>,
	Kajetan Puchalski <kajetan.puchalski@arm.com>,
	Leonardo Bras <leo.bras@arm.com>,
	Leo Yan <leo.yan@arm.com>,
	Mark Brown <broonie@kernel.org>,
	Raffaele Tranfaglia <raffaele.tranfaglia@gmail.com>,
	Wei-Lin Chang <weilin.chang@arm.com>,
	Yuan Yao <yaoyuan@linux.alibaba.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Oliver Upton <oupton@kernel.org>,
	Zenghui Yu <yuzenghui@huawei.com>,
	kvmarm@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [GIT PULL] KVM/arm64 fixes for 7.4, take #4
Date: Fri, 11 Dec 2026 13:55:14 +0000
Message-ID: <20261211135514.2777344-1-maz@kernel.org>
X-Mailer: git-send-email 2.47.3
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
X-SA-Exim-Connect-IP: 185.219.108.64
X-SA-Exim-Rcpt-To: pbonzini@redhat.com, aashish@aashishsharma.net, bavison@riscosopen.org, dan@pereq.eu, fuad.tabba@linux.dev, james.clark@linaro.org, justin.he@arm.com, kajetan.puchalski@arm.com, leo.bras@arm.com, leo.yan@arm.com, broonie@kernel.org, raffaele.tranfaglia@gmail.com, weilin.chang@arm.com, yaoyuan@linux.alibaba.com, seiden@linux.ibm.com, joey.gouly@arm.com, suzuki.poulose@arm.com, oupton@kernel.org, yuzenghui@huawei.com, kvmarm@lists.linux.dev, kvm@vger.kernel.org, linux-arm-kernel@lists.infradead.org
X-SA-Exim-Mail-From: maz@kernel.org
X-SA-Exim-Scanned: No (on disco-boy.misterjones.org); SAEximRunCond expanded to false

Paolo,

This is my last set of fixes for 7.4, fixing a whole gamut of crap all
over the place, including some annoying regressions that have plagued
this merge window.

The most critical stuff is the prefault and event injection part,
which took us some time to get (sort of) right. And even then, I'm not
really pleased with it.

The remaining of the changes have a pretty large blast radius, with
the NV MMU stuff taking the lion share. The diffstat looks scary, but
most of it is in the selftests...

I intend to let my Inbox silently explode until the new year, at which
point I will delete everything and rely on people to resend whatever
they think is that important. Oliver should be with you shortly to
deliver the 7.5 pull request.

Happy holiday!

Please pull,

	M.

The following changes since commit 3385a832525527801012f5993d1f6a7a3d23092c:

  Merge branch kvm-arm64/mmu-fixes-7.4-2 into kvmarm-master/fixes (2026-11-19 11:16:29 +0000)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/kvmarm/kvmarm.git tags/kvmarm-fixes-7.4-4

for you to fetch changes up to 7cf596e390fba9539a7473e2e2caaf35a1c1cfcc:

  Merge branch kvm-arm64/vcpu-load-fixes-7.4-1 into kvmarm-master/fixes (2026-12-11 13:39:53 +0000)

----------------------------------------------------------------
KVM/arm64 fixes for 7.4, take #4

* MMU fixes

  - Fix handling of THP mappings when using only two levels of
    translation

  - Give a sensible meaning to a TTL-based invalidation that is not
    possible by construction (unsupported page size)

  - Fix freeing of split_page_cache

  - Correctly manage the offset inside the mapping for the VNCR page
    using the PA bits rather than the VA bits

  - Inject an SEA when the VNCR walk fails to update the access
    flag

  - Fix S1 walk to always report a level-0 translation fault when the
    walk never tried to fetch anything

  - Fix S2 walk to correctly indicate completion of the translation
    even if it failed, as there is no need to retry anything

  - Fix a bunch of emulation issues when a PIE/POE is hidden from the
    guest while the HW supports it

  - Fallback to SW walk on vcpu migration or when recycling a S2 MMU

  - Handle VMID rollover when reloading a S2 MMU

  - Correctly report level-0 translation faults when the walk
    parameters are invalid, rather than the start level

* PMU fixes:

  - Fix pKVM handling of PMU registers, which were getting wiped on
    each switch instead of letting EL1 in charge.

  - Address PMU selftest being migrated on systems with stupidly
    asymmetric PMUs.

* VCPU load fixes:

  - Fix a whole lot of vcpu_load() regressions involving both
    pre-faulting and event injection

* Misc fixes:

   - Correctly flush pending MMIO state when committing a L2->L1
     exception entry

   - Let AArch32 guest correctly observe fabricated cache topology

   - Treat SCTLR2_EL2 as a R/W trap, and not something that requires
     additional treatment related to HCR_EL2.TVM

   - Allow more than 256 vgic RD regions, as expected from the API

   - Make HACR_EL2 a non-VNCR register (it never was...)

----------------------------------------------------------------
Aashish Sharma (1):
      KVM: arm64: Do not free split_page_cache in kvm_arch_flush_shadow_all()

Ben Avison (1):
      KVM: arm64: Give AArch32 guests' CLIDR reads the vCPU's CLIDR_EL1

Dan Carpenter (6):
      KVM: arm64: nv: Reset MMIO state when committing a nested exception
      KVM: arm64: nv: Fix AT emulation for TCR2_EL1
      KVM: arm64: Load no-access permissions when S1PIE or S1POE is hidden
      KVM: arm64: nv: Update the shadow MMU's VMID for AT emulation
      KVM: arm64: nv: Check ->last_vcpu_ran in __kvm_at_s1e01_fast()
      KVM: arm64: nv: Check for pending unmaps in AT fast path

Fuad Tabba (5):
      KVM: arm64: Fix THP block mapping when the PMD level is folded
      KVM: arm64: selftests: Test a THP whose first fault is on a tail page
      KVM: arm64: Don't copy the PMU registers between the host and hyp vCPU
      KVM: arm64: selftests: Test PMU counter overflow in vpmu_counter_access
      KVM: arm64: nv: Return 1 for every stage-2 walk fault the guest causes

James Clark (1):
      KVM: arm64: selftests: Pin vpmu_counter_access to one CPU

Jia He (6):
      KVM: arm64: nv: Locate the VNCR page in the host page from its PA
      KVM: arm64: nv: Inject an SEA when the VNCR walk cannot set the AF
      KVM: arm64: selftests: Add a test for VNCR_EL2 translation faults
      KVM: arm64: Initialise vCPU state before vcpu_load() in KVM_SET_VCPU_EVENTS
      KVM: arm64: Initialise vCPU state before KVM_PRE_FAULT_MEMORY
      KVM: selftests: arm64: Test pre-first-run KVM_PRE_FAULT_MEMORY and KVM_SET_VCPU_EVENTS

Kajetan Puchalski (1):
      KVM: arm64: Mark HACR_EL2 as non-VNCR

Marc Zyngier (8):
      KVM: arm64: nv: Upgrade sub-page TTL hint to maximum size
      KVM: arm64: Fix fault reporting when the walk configuration is invalid
      KVM: arm64: Revert "KVM: arm64: Load the vcpu in KVM_SET_VCPU_EVENTS"
      Merge branch kvm-arm64/mmu-fixes-7.4-3 into kvmarm-master/fixes
      Merge branch kvm-arm64/at-nv-fixes-7.4-1 into kvmarm-master/fixes
      Merge branch kvm-arm64/misc-7.4-3 into kvmarm-master/fixes
      Merge branch kvm-arm64/pmu-fixes-7.4-1 into kvmarm-master/fixes
      Merge branch kvm-arm64/vcpu-load-fixes-7.4-1 into kvmarm-master/fixes

Mark Brown (1):
      KVM: arm64: Handle trapped reads of SCTLR2_EL2

Raffaele Tranfaglia (2):
      KVM: arm64: vgic-v3: Don't truncate the redistributor region index
      KVM: arm64: selftests: Test redistributor region indices above 255

 Documentation/virt/kvm/api.rst                     |  18 +-
 arch/arm64/include/asm/kvm_host.h                  |   7 +-
 arch/arm64/include/asm/kvm_mmu.h                   |   1 -
 arch/arm64/include/asm/kvm_nested.h                |  20 +
 arch/arm64/kvm/arm.c                               |  26 +-
 arch/arm64/kvm/at.c                                |  71 +++-
 arch/arm64/kvm/emulate-nested.c                    |   2 +-
 arch/arm64/kvm/guest.c                             |  48 ++-
 arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h         |  36 +-
 arch/arm64/kvm/hyp/nvhe/hyp-main.c                 |  12 +-
 arch/arm64/kvm/hyp/vhe/switch.c                    |   7 +-
 arch/arm64/kvm/hyp/vhe/sysreg-sr.c                 |  12 +-
 arch/arm64/kvm/mmu.c                               |  14 +-
 arch/arm64/kvm/nested.c                            |  45 +--
 arch/arm64/kvm/sys_regs.c                          |   6 +-
 arch/arm64/kvm/vgic/vgic-kvm-device.c              |   2 +-
 tools/testing/selftests/kvm/Makefile.kvm           |   1 +
 .../selftests/kvm/arm64/nv_pre_fault_memory_test.c | 424 ++++++++++++++++++---
 tools/testing/selftests/kvm/arm64/nv_vncr_abort.c  | 260 +++++++++++++
 .../selftests/kvm/arm64/stage2_block_transitions.c |  56 ++-
 tools/testing/selftests/kvm/arm64/vgic_init.c      |  13 +
 .../selftests/kvm/arm64/vpmu_counter_access.c      | 217 ++++++++++-
 22 files changed, 1152 insertions(+), 146 deletions(-)
 create mode 100644 tools/testing/selftests/kvm/arm64/nv_vncr_abort.c
