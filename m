Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798423807;
	b=kxEFgzmB/9iqa/MpvWb6ZX16ODsTL05famtDciqUVoW5UXOqXDTbkhWWRDLUqa9ACP8l
	 GlOSec2RunwXN4oTa5si8lnMscN+V3QNXVF5RR05CiY9aCG3hAusguzpyzwsrqKAV2E+g
	 QYB8P4j9Su7ebwaphkbHB+g78KVWJCmtO6m1IgyDGrUc2WxIJiO04oDEVCmDtIq8YmDmJ
	 lW/OKnhXYqO7fsRrJlET+xrw69CiFZGhvtxME2DYhVcl0hkqEP9G0h3w4ZL+nGKjrjTnX
	 lJyVr6GEQUW4MdL2mfTTwW5UbbuceRZxNt53Jl47yJhXVS9fW6nJDG+NPA01E8sZAlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798423807;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=OelJvGZBAig/fcFufPmp62PDnOw1eFtpF13Ge7Wfm9k=;
	b=PtOh+jWmsuV57QX2EJtW6XFRD6m3CPpIE+a7aJvYACP/e0fl17GxUpQ1+EaWysF2Ltc9
	 7bnjyeV+EKTcX3eh62Vd/+jHOM9XHu/oTcPl85GG1MFcSrWQubfeom3maxMBjwh+bZphy
	 nVDwadwySjI/iOW41EZQiBNoEC4QOuZvMzwIlAyonq+ExMa6AuEDX+Y0BJyvutELdSYqq
	 tT4TX/zl0Ch0hx/ukjUOH63i+DncplSZKv/HfSmSHiH+V/gbfXri2Zn2elTJDCRwFIvIX
	 jny6uF5DTGeUtH5UlsutL59tPmP3p3lsnaI9ONSXbqbJmWJB52sub7veISv4UAeCT6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=t3WxXIpX;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5F48D606A31F
	for <kvmarm@lists.linux.dev>; Mon, 28 Dec 2026 02:10:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F48D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=t3WxXIpX
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 9905C497;
	Sun, 27 Dec 2026 18:10:01 -0800 (PST)
Received: from entos-yitian-01.Arm.com (unknown [10.168.197.87])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 383843F85F;
	Sun, 27 Dec 2026 18:09:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798423804; bh=wUtk8S1M1nvzd9m2ldiDjgqDz6EnD4WSisCO2w5y1Ow=;
	h=From:To:Cc:Subject:Date:From;
	b=t3WxXIpXcbRYAdSoPtr45t/9aNMoeYd6VhYbcK46y6YCT2Nm2/B15GhdTK3EFRESC
	 bnzXK63DUDinGTyM6qa7vZEw1rbttsfW/EqyrXQ/DdfR4M/MGDn4uhFmpL0vgOsETs
	 TKf00jM0jJstVbgabD/gJ2TXXsvDDNhd96ZcSqZQ=
From: Jia He <justin.he@arm.com>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>
Cc: nd@arm.com,
	WeiLin.Chang@arm.com,
	Jia He <justin.he@arm.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Shuah Khan <shuah@kernel.org>,
	kvmarm@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 0/2] KVM: arm64: nv: Fix ICH_ELRSR_EL2 and add MI status selftest
Date: Mon, 28 Dec 2026 02:09:43 +0000
Message-Id: <20261228020945.1175235-1-justin.he@arm.com>
X-Mailer: git-send-email 2.34.1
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

KVM reports every invalid list register in ICH_ELRSR_EL2, including
LRs with HW=0 and EOI=1. Those LRs still have a pending EOI in
ICH_EISR_EL2. An L1 that picks a free LR from ELRSR before reading
EISR drops that EOI.

ICH_ELRSR_EL2 is set only when State==00 and (HW==1 or EOI==0)
(Arm IHI 0069H.c 12.5.6). ICH_MISR_EL2.U counts LRs with State!=00,
so the empty mask cannot be reused for underflow.

The second patch tests ELRSR, EISR and MISR from EL2.

Changes since v2:
- Iterate over HW=0 (EOI) and HW=1 ([32, 47] and [544, 559] pINTID
  ranges) independently using 0b00..0b11 state literals (Marc).
- Reuse the per-LR encodings for the mixed-state test.
- Cover State=0b11 and HW=1 invalid LRs at the MISR.U boundary.
- Use local_irq_disable() and public vGIC/vCPU setup helpers.

v2: https://lore.kernel.org/r/20261224080832.2582690-1-justin.he@arm.com/
v1: https://lore.kernel.org/r/20261223102653.63935-1-justin.he@arm.com/

Testing:
Same vgic_v3_nested_mi binary on v7.4-rc7 with emulated VHE and NV2:
- Unpatched: ICH_ELRSR_EL2, 0xf != 0xe.
- ELRSR fixed, U still taken from elrsr: ICH_MISR_EL2, 0x1 != 0x3.
- Patched: hello_el2 and vgic_v3_nested_mi pass.

Jia He (2):
  KVM: arm64: nv: Exclude LRs with a pending EOI from ICH_ELRSR_EL2
  KVM: selftests: arm64: Test nested GICv3 ELRSR/EISR/MISR emulation

 arch/arm64/kvm/vgic/vgic-v3-nested.c          |  15 +-
 tools/testing/selftests/kvm/Makefile.kvm      |   1 +
 .../selftests/kvm/arm64/vgic_v3_nested_mi.c   | 251 ++++++++++++++++++
 3 files changed, 264 insertions(+), 3 deletions(-)
 create mode 100644 tools/testing/selftests/kvm/arm64/vgic_v3_nested_mi.c


base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.34.1

