Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796467140;
	b=IQGqan4VXYZaS/RDEI5A7UlEcAGIGMLPrd05X1vHybur+UoKPMnZJd9/0eVJqSyH5L2n
	 lKw6fjY3TKha4iytW0zrBjf+LBhfEPM9xo7Wl1e74I0eJZ+eCz/rZoDs+QPo+PDGm72Nb
	 +rfWhBYvmN3s+iCkDBifV+j5Fu+bqLerPtdC3F2268s0PHZ4zNd5ruSLu1GQFTVeNj9ma
	 oxYhUputsW39EeE6FEA2O5flkD4395EenUN1f9rnzK9Y8tej3sSIKZK2AOYtjLRWrHqbI
	 tuBoK1uoIYksLfqXMdJ3dNI02BT2c55d2SOKoOLeS2mXKpHV7eimq5gSUayvPMJqa+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796467140;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=MEpeC8NCJ9fVy+HaB1xzyZ5GvJ24sizxxJ2uyN4dqZc=;
	b=DNRvrttwnbzPcFSFV2JK2kEvy6AEJ8IO7oDTlxZJs+JzUrMGUNhGurVQv/SCvYpJU8O4
	 U3Cf3zNxgc8y60GsHdzk06VhiTTgucAmUUYkKyZqMcjroeIuzeEZJlFoDT9ExEzXWzKki
	 8UmOVfHuuoOrJJDiCNne3DzNkQgP2+BW7kkeqwBw0fquXX8RYmrAalqUvVQt/hsHYjLVO
	 vPFI2H63wKDc2RNqN6mmnK/U7CzpVMdsJiWpFuJkXi5JMZbKXw3AeNVspgW5Emv9tHRFc
	 xhV99AmFhs3LwZ/P8XH9tSsRDWSvRi11ffxtN5C+4dxbO5vCPAPfsJ0Ix3qxb6hBtpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=D4qMa7km;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0396C606A33B
	for <kvmarm@lists.linux.dev>; Sat,  5 Dec 2026 10:38:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0396C606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=D4qMa7km
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 687CC1655;
	Sat,  5 Dec 2026 02:38:55 -0800 (PST)
Received: from entos-yitian-01.Arm.com (unknown [10.168.196.233])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id B3F203F632;
	Sat,  5 Dec 2026 02:38:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796467138; bh=j8iFJNvZdv+8Jj/Q4SQE6+vNRW7a24r50SfAKmAiL/s=;
	h=From:To:Cc:Subject:Date:From;
	b=D4qMa7kmtOAubJjS3nlIURWqiJuJIFdd41FXL1qMEGe+h5s42fiQKcOxKidZyf3m5
	 8nXsk0i1GS9yRQ7RRCwK4rJ/CcIuSHqq1aO0/4wKsg5wbqBGIklRbdWnxPbAQb6H9z
	 h9q3kOqY5OH9EupAbiJnA5z2duwujbCNh46suD3M=
From: Jia He <justin.he@arm.com>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>
Cc: Jia He <justin.he@arm.com>,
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
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 0/3] KVM: arm64: nv: VNCR page mapping fixes
Date: Sat,  5 Dec 2026 10:38:41 +0000
Message-Id: <20261205103844.3405166-1-justin.he@arm.com>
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

Fix the VNCR fixmap offset on hosts with 16K or 64K pages and inject
the fault recorded by the stage-1 walker when an AF update fails.
Add a selftest for both fixes.

Changes since v4:
- Drop patch 4 (cacheable PFNMAP VNCR support) per Marc's feedback.
- Patch 3: check EL2/vGICv3 support via test_supports_el2(), save errno
  before calling vcpu_get_stat(), track SIGALRM with a flag and
  setitimer(), and report results with kselftest TAP helpers (Sashiko).
  Verified on Neoverse-N2 with 4K host pages (3/3 TAP pass, clean SKIP
  under NV=0).

v4:  https://lore.kernel.org/kvmarm/20261203105805.165749-1-justin.he@arm.com/T/#m136fd391ce4c11dd408083036e10be742279e493

Changes since v3:
- Rebase onto v7.4-rc4.
- Patch 1: use the cached HPA in __compute_hcr(), align the address
  passed to __set_fixmap(), and clarify the granule requirements (Marc).
- Patch 3: document the 16K and 64K test results and that the test runs
  with nested stage-2 disabled (Marc).

v3: https://lore.kernel.org/r/20261128011447.3588988-1-justin.he@arm.com

Changes since v2:
- New patch 1 (Sashiko).
- Patch 3: size the read-only memslot to whole host pages, and map the
  VNCR page at a VA whose bits [15:12] differ from those of its PA
  (Sashiko).

v2: https://lore.kernel.org/r/20261125024426.3464050-1-justin.he@arm.com

Changes since v1:
- New patches 2 and 3 (Sashiko).

v1: https://lore.kernel.org/r/20261124025336.4107575-1-justin.he@arm.com

Jia He (3):
  KVM: arm64: nv: Locate the VNCR page in the host page from its PA
  KVM: arm64: nv: Inject an SEA when the VNCR walk cannot set the AF
  KVM: arm64: selftests: Add a test for VNCR_EL2 translation faults

 arch/arm64/include/asm/kvm_nested.h               |  20 ++
 arch/arm64/kvm/hyp/vhe/switch.c                   |   7 +-
 arch/arm64/kvm/nested.c                           |  25 +--
 tools/testing/selftests/kvm/Makefile.kvm          |   1 +
 tools/testing/selftests/kvm/arm64/nv_vncr_abort.c | 260 ++++++++++++++++++++++
 5 files changed, 290 insertions(+), 23 deletions(-)
 create mode 100644 tools/testing/selftests/kvm/arm64/nv_vncr_abort.c

base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
-- 
2.34.1
