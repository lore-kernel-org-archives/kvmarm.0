Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583458;
	b=S6ey4ofQdsNyB0U7T9KVyQtAPPv4rJMkjYw0S1F3kIKFxEWCkZDAiQ5GH/+qsbQzy733
	 C+bwm4mEU4/B6xHpTrHecIbmnriarncbFK9Kqrd2/Qka8/F6DdO/KEoPHwS4vva6ViadO
	 58qTFIldQkzrcwo1EQFU71RuWJmz5nZX9r3/qYB3Hl9JhHwne4iP5DNaGpTIan4k/+f7q
	 eTyMWDCJ35W+2lVHPsgrehvoQpkJ7u3R5sQ/qTpMiy5mg7rhLliLdAZp5Kiz90JStECg9
	 tySN4TTbjwTVn2taWVas2NUXeWqae12ip4ba/AQeszuJE0ojVSR3qMei2arQOWdT2iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583458;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=6Wjh9ONrolYnup6qLi0RPbIPhoBugMZ9Usk9JxRcOSU=;
	b=4qYS//oqKdoKj48SC+AAm3OfdeiAkRdsuyzX5uYiUtl+mqCXn1wQ3MNS3ZTZK3SyTp3G
	 5DOr/nGn5BQFtY1QKohwWuu83KcEaaTnL3B1GrWd+tPjWSW2MNjBxyblMsjH/R2AlAZqj
	 Ne4CHZTAUWxKkA4SJvgjIhGQYa4UQ/ybTovOybHt2RaG/fNXGQevEQC/UmDweHpAPm0uF
	 7qOgn0IB2MSxxphAYylABvF7ET3AgbbkNxvY46MPrs8U+P7QqjXaF8X8/upIEL8KnhbCi
	 l1RS9EN05HTiagBUVmADvNmosMHyE9pBfUJag+29vSUnwR5vYn4iYbtEehI2SyWMGqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GAfys4MS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 492A860A260F
	for <kvmarm@lists.linux.dev>; Fri, 18 Dec 2026 08:44:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GAfys4MS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E496F1F000DC;
	Fri, 18 Dec 2026 08:44:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797583458;
	bh=6Wjh9ONrolYnup6qLi0RPbIPhoBugMZ9Usk9JxRcOSU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GAfys4MSzxePOWyB3RUSm4/wOVdAcd/SavmtHnUke2fqPahhlRUwFOqUioEwpZByn
	 2lYWnMaLEVwCbmmY6fXcpSAi8LM59tp/f5rXbrU954r+jl1fYFxTf0QPxmxO5kR/XO
	 wK+Bo5hl+OMP572F2XDTDi4yy+F6XwSWSo6i38K4KdzxGwrQmuQ/YNAsr3vpGPLZfB
	 PBn+QMdvyjbmTRzMRkq6RU4je/70UEnP8ViCpPUg/hOVEnW8f5VVpl8F083p3AOoTm
	 5ColgNfl7MfseDQrkH2DRyOeMsdeKIVfZf1ULtxNL4hy+8e64SajCvZBB7tR80lEm3
	 oGrObY7gs6TqA==
From: Oliver Upton <oupton@kernel.org>
To: kvmarm@lists.linux.dev
Cc: Marc Zyngier <maz@kernel.org>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Wei-Lin Chang <weilin.chang@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>,
	Oliver Upton <oupton@kernel.org>
Subject: [PATCH 04/11] KVM: arm64: PMU: Preserve EL2 bitmap state during migration
Date: Fri, 18 Dec 2026 00:44:04 -0800
Message-ID: <20261218084411.1798759-5-oupton@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261218084411.1798759-1-oupton@kernel.org>
References: <20261218084411.1798759-1-oupton@kernel.org>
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

From: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>

KVM_GET_ONE_REG and KVM_SET_ONE_REG transfer raw vCPU state for
migration. Masking PMU bitmap registers with counters accessible at the
current EL drops EL2-reserved bits when the vCPU is stopped in EL1 or
EL0.

Use the implemented counter mask for these userspace accesses so the
complete bitmap state survives migration. Guest register accesses
continue to use the accessible counter mask.

Fixes: 9a1c58cfefb0 ("KVM: arm64: nv: Adjust range of accessible PMCs according to HPMN")
Closes: https://sashiko.dev/#/patchset/20260720-hybrid-v9-0-2b713ca1b5dc@rsg.ci.i.u-tokyo.ac.jp?part=5
Signed-off-by: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
Signed-off-by: Oliver Upton <oupton@kernel.org>
---
 arch/arm64/kvm/sys_regs.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/kvm/sys_regs.c b/arch/arm64/kvm/sys_regs.c
index b215a998ea42..e8fa577961b5 100644
--- a/arch/arm64/kvm/sys_regs.c
+++ b/arch/arm64/kvm/sys_regs.c
@@ -1335,7 +1335,7 @@ static bool access_pmu_evtyper(struct kvm_vcpu *vcpu, struct sys_reg_params *p,
 
 static int set_pmreg(struct kvm_vcpu *vcpu, const struct sys_reg_desc *r, u64 val)
 {
-	u64 mask = kvm_pmu_accessible_counter_mask(vcpu);
+	u64 mask = kvm_pmu_implemented_counter_mask(vcpu);
 
 	__vcpu_assign_sys_reg(vcpu, r->reg, val & mask);
 	kvm_make_request(KVM_REQ_RELOAD_PMU, vcpu);
@@ -1345,7 +1345,7 @@ static int set_pmreg(struct kvm_vcpu *vcpu, const struct sys_reg_desc *r, u64 va
 
 static int get_pmreg(struct kvm_vcpu *vcpu, const struct sys_reg_desc *r, u64 *val)
 {
-	u64 mask = kvm_pmu_accessible_counter_mask(vcpu);
+	u64 mask = kvm_pmu_implemented_counter_mask(vcpu);
 
 	*val = __vcpu_sys_reg(vcpu, r->reg) & mask;
 	return 0;
-- 
2.47.3

