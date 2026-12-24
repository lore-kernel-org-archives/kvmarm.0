Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798099729;
	b=K+Uc9xzcwyCMXe00xoGIhbfC65+t1b77UtN2gK8DMUmqTkQ2/8s49YpkGYyAMEQ9Hpki
	 o8TZdAlCAZSjOmzk1xzY0lzsTuAbVoe08MiEeK6O8i56fNaSjicTTWQOuNGrAIZY3CC8M
	 0PirDq319xnwhVgjEza0HZ8+pqlW5ohgboJQB+hMX7ESw/thEBwPDKOHG+8vpZPzLFIvP
	 pXIhYMvU71ZD4JPEjcEvzqzXyqJPVwhBD6v3PA4txWKjGj8/SH6ObdsqtbCTNEXnzg4MM
	 xMg1ulu7AvPIPqgwgzAQd8KRPlSrVMSrfmmNklAuveWb8iSdf01WXihfXAvEz3Nuu4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798099729;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=5L7X5MtRH1481dTPgcURVIrI0qHsMXCWyb0Yk/hsN64=;
	b=RjNj6JrhhgBYnV6FeF5gAGfstLRhAFCwlozGz+Ck+TQhUK+HDZu0QhOGiK/E63Xct2AN
	 tyV+hkVqX3pkFFHzw9pRCFHydTC2Bfzp+TrS2eL9MnFZKlL2/oap+Fjboz7Dr0WAff0nl
	 cUlzDS/485GOVSdlRZIbrQxbekgwGYMewlhbrRpBwNJDNWbOR94dmQQWP0H7kby9tCCz/
	 K8XJ8zjKEm1PcXDbRhRNAmVB+gtHzq4wKQ/ZNwowAGYirQPRgj2gDJBPlCQ94kpaoTqEc
	 0p0e4C0yx10TgX2r+GSlRkzv+oTT+ugd+nW+VMz4pmYJt8e4sRnDN6rMCH+TMh9b8uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=QxNFH+fD;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 79143606A31A
	for <kvmarm@lists.linux.dev>; Thu, 24 Dec 2026 08:08:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79143606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=QxNFH+fD
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 8892A143D;
	Thu, 24 Dec 2026 00:08:44 -0800 (PST)
Received: from entos-yitian-01.Arm.com (unknown [10.168.197.87])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 8DE473F85F;
	Thu, 24 Dec 2026 00:08:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798099727; bh=HfdJrd+GReLhNCsYhXr0ISWBhwxe5malXY8xVyDjKMM=;
	h=From:To:Cc:Subject:Date:From;
	b=QxNFH+fDxX+NMFoOET5zC6d7ne3oE9uh7lc4m3v8SqbIdN9v7ipyCquMPdww4eOla
	 AAHeNMYPGUw9sEVS0pljDBHzhRqyHJq/7M2Y2yL97ebs8ukCz1JWsOWx1Np4kjb9AU
	 yohbxptIFG7f1uw2NzCNBvwhYkT+GClL9AS5Cdmc=
From: Jia He <justin.he@arm.com>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>
Cc: nd@arm.com,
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
Subject: [PATCH v2 0/2] KVM: arm64: nv: Fix ICH_ELRSR_EL2 and add MI status selftest
Date: Thu, 24 Dec 2026 08:08:30 +0000
Message-Id: <20261224080832.2582690-1-justin.he@arm.com>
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

Changes since v1:
- State the ELRSR condition from IHI 0069H.c (Marc).
- Track invalid LRs separately for MISR.U (Marc).
- Add vgic_v3_nested_mi (Marc).

v1: https://lore.kernel.org/all/20261223102653.63935-1-justin.he@arm.com/

Testing:
Same vgic_v3_nested_mi binary on v7.4-rc7, VHE+NV2:
- Unpatched: ICH_ELRSR_EL2, 0xf != 0xe.
- ELRSR fixed, U still taken from elrsr: ICH_MISR_EL2, 0x1 != 0x3.
- Patched: hello_el2 and vgic_v3_nested_mi pass.

Jia He (2):
  KVM: arm64: nv: Exclude LRs with a pending EOI from ICH_ELRSR_EL2
  KVM: selftests: arm64: Test nested GICv3 ELRSR/EISR/MISR emulation

 arch/arm64/kvm/vgic/vgic-v3-nested.c          |  15 +-
 tools/testing/selftests/kvm/Makefile.kvm      |   1 +
 .../selftests/kvm/arm64/vgic_v3_nested_mi.c   | 252 ++++++++++++++++++
 3 files changed, 265 insertions(+), 3 deletions(-)
 create mode 100644 tools/testing/selftests/kvm/arm64/vgic_v3_nested_mi.c


base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.34.1

