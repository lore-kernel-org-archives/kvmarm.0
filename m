Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914467;
	b=VVHHZqauhhG0V4kGzvVGuHAvlFYSAowdwbiUplJ0i9uwB1idRFA6Vro/kyb9mJlsEqHv
	 DebT8HPMBqFT+yQFVt52dgZsDf4ovP2sYgGmSPE2kqW9b43hzteQNa0Mh6PFvRk8DrsNL
	 tMGg0lHWGFFIa6vpKtDyjbVRIn74DExyE7/wNSUAtVRorSRPcsgauqrHWk4JyrmdDZA8d
	 UawfD6V6txinhY/71cDB8WR2FDB6YfnsxFPkjPARijmGbzGC4kA4/7vyosf4yhsuEwNXy
	 4I+hjh0EyUSDF+OSuWQTUKLElMpBzNvYQADA7MntSp/FWn94p95ew5qVPXiXTRBJlJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914467;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rQpc4EFpLCX+6KR3RuqKif7mrGN2brJaDUCyxljoohs=;
	b=pkrWspq3vOJtIr03IpwH0+ZXauA0MoGNEDXD75+5arThBSFmgLSYoWbHIqj8QkRk6eB7
	 uyM5v32WlcV2VWsAyXm3k8URD0A92dHwDkUPMyJa+9jHJZiSIxB6KAiwq9NOobVvjTuEJ
	 RIQNg+f8U66fJWxZkNsbvx+D+0MAdJUlN1qRsKbdZ44CSt6g205uikVkzD54UG0iCmjgt
	 FH7cZJCSJqWAbHV9Vywg0/wGrZYR/J8zbEdFav9wCELyKCZYuc6Lpo4dtRt75jT04yHsY
	 MV8PKJvPUtSXxER/I/J8AIrM1tg1FDwemsbgakmsyn/5rDKXmoA0vjOb6pvwbb25HyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LKOWZ8zc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 753B5606A31A;
	Thu, 10 Dec 2026 14:54:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LKOWZ8zc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 769AB1F00936;
	Thu, 10 Dec 2026 14:54:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796914467;
	bh=rQpc4EFpLCX+6KR3RuqKif7mrGN2brJaDUCyxljoohs=;
	h=From:To:Cc:Subject:Date;
	b=LKOWZ8zcjO6hyEJr7TY5UKhWnkf9CvGssqpl0D9ziNCYZVsGFWiJ2VVl/KivUqVEJ
	 pYXtzi9J4mV+A3Wr6A+TCIrUZahqFiv5FgJvCZBr+awMz45ZyGZPeKpnTZmh7w+JQY
	 4uy1Yi6bYh0/4FrzT7cOcUHCEyZe8QLgXnh7GNvUJsuUhhBs8IJyOhscM2OU4si2Bm
	 wWchTdGL0lzCV9HlCj6tvGa0e/L1KKGJ9Y+OHwwlSNkqg4wNmIiYSNALAvLiXskQMg
	 uqffypbxcI2y3QB0ALMVQgrD8yO66vod27O6Mfiwefomnnzpb2t9SlhBh8H14D4nkY
	 6rkA/eOe/c49g==
From: Arnd Bergmann <arnd@kernel.org>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Will Deacon <will@kernel.org>
Cc: Arnd Bergmann <arnd@arndb.de>,
	apais@microsoft.com,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	hargar@linux.microsoft.com,
	Joey Gouly <joey.gouly@arm.com>,
	Marc Zyngier <maz@kernel.org>,
	Navneet Singh <navneetsingh@microsoft.com>,
	Oliver Upton <oupton@kernel.org>,
	rlmenge@gmail.com,
	Siddharth Chintamaneni <sidchintamaneni@gmail.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Yicong Yang <yangyicong@hisilicon.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Zhou Wang <wangzhou1@hisilicon.com>,
	kvmarm@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 0/4] arm64: st64bv0 support in iommu-sva
Date: Thu, 10 Dec 2026 15:54:02 +0100
Message-ID: <20261210145406.2786343-1-arnd@kernel.org>
X-Mailer: git-send-email 2.53.0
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

From: Arnd Bergmann <arnd@arndb.de>

This is an updated set of patches to enable ls64_accdata with the
st64bv0 instruction in Linux, based on additional review from
Catalin and more sashiko-bot replies.

There is still an open question on whether the signal delivery
should include the esr value as the status for all SIGILL and
SIGBUS traps, as far as I can tell this was left out intentionally
from the other ones

Changes since v3:

 - Change HWCAP again: only report ls64accdata if both kernel
   and hardware support it, make this consistent with signal
   delivery.
 - fix NULL pointer dereference when racing process exit
   against __switch_to
 - Only save/restore the host ACCDATA_EL1 in KVM if the guest is
   able to access the register
 - clarify various code comments

https://lore.kernel.org/all/20261203095703.655796-1-arnd@kernel.org/

Changes since v2:

 - split out kvm context save/restore change
 - turn off fine grained traps for ACCDATA_EL1
 - fix thread switch by moving ACCDATA_EL1 access to __switch_to
 - report invalid access consistently as SIGBUS when
   ls64_accdata is supported by CPU

https://lore.kernel.org/all/20261126155339.1349218-1-arnd@kernel.org/

Changes since v1:

 - fix SCTLR_USER_MASK and reset feature on fork/exec
 - add a testcase for the HWCAP
 - fix compilation with old assembler version
 - enable HCRX_EL2_EnAS0 when booting in EL2
 - restore ACCDATA_EL1 in cpu_resume
 - context-switch host ACCDATA when entering KVM guest

https://lore.kernel.org/all/20261117222224.1465328-1-arnd@kernel.org/

     Arnd

Arnd Bergmann (4):
  arm64: kvm: save and restore ACCDATA_EL1 if used by host
  arm64: dynamically enable st64bv0 for SVA
  arm64: add HWCAP3_LS64_ACCDATA
  kselftest/arm64: Add HWCAP test for FEAT_LS64_ACCDATA

 Documentation/arch/arm64/booting.rst       |  6 ++
 Documentation/arch/arm64/elf_hwcaps.rst    |  9 +++
 arch/arm64/Kconfig                         | 13 +++++
 arch/arm64/include/asm/cpufeature.h        |  6 ++
 arch/arm64/include/asm/el2_setup.h         | 12 ++++
 arch/arm64/include/asm/exception.h         |  1 +
 arch/arm64/include/asm/mmu_context.h       | 14 +++++
 arch/arm64/include/asm/processor.h         |  2 +-
 arch/arm64/include/asm/sysreg.h            |  2 -
 arch/arm64/include/uapi/asm/hwcap.h        |  1 +
 arch/arm64/kernel/cpufeature.c             |  1 +
 arch/arm64/kernel/cpuinfo.c                |  1 +
 arch/arm64/kernel/entry-common.c           | 11 ++++
 arch/arm64/kernel/process.c                | 42 ++++++++++++++
 arch/arm64/kernel/signal.c                 | 10 +++-
 arch/arm64/kernel/suspend.c                | 18 ++++++
 arch/arm64/kernel/traps.c                  | 64 ++++++++++++++++++++++
 arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h |  9 ++-
 arch/arm64/tools/sysreg                    |  5 ++
 tools/testing/selftests/arm64/abi/hwcap.c  | 54 ++++++++++++++++++
 20 files changed, 274 insertions(+), 7 deletions(-)

-- 
2.53.0

Cc: apais@microsoft.com
Cc: Catalin Marinas <catalin.marinas@arm.com>
Cc: Christian Borntraeger <borntraeger@linux.ibm.com>
Cc: Fuad Tabba <fuad.tabba@linux.dev>
Cc: hargar@linux.microsoft.com
Cc: Joey Gouly <joey.gouly@arm.com>
Cc: Marc Zyngier <maz@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>
Cc: Navneet Singh <navneetsingh@microsoft.com>
Cc: Oliver Upton <oupton@kernel.org>
Cc: rlmenge@gmail.com
Cc: Siddharth Chintamaneni <sidchintamaneni@gmail.com>
Cc: Steffen Eiden <seiden@linux.ibm.com>
Cc: Suzuki K Poulose <suzuki.poulose@arm.com>
Cc: Sven Schnelle <svens@linux.ibm.com>
Cc: Will Deacon <will@kernel.org>
Cc: Yicong Yang <yangyicong@hisilicon.com>
Cc: Zenghui Yu <yuzenghui@huawei.com>
Cc: Zhou Wang <wangzhou1@hisilicon.com>
Cc: kvmarm@lists.linux.dev
Cc: kvm@vger.kernel.org
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-kernel@vger.kernel.org
