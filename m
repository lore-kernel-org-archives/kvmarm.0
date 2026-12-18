Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583459;
	b=4BnAnz7cIFExIG17d6/SBEiSQppseRpfSUsfTzwdWf+lUlPojq1fhus927QWQJn9mw9m
	 p2vxOXvr98r9lVXNEONKxbqL61zNcILZcwT8gv55R6QBh4MwzUeLWto9e/90VOaYp2TEY
	 075ZdQypRHtx3VOqwOilDPBHNL79n8tAuKkXrrwmtAiI0TZ8w2sXyd3VXbLSPzzfxiddb
	 FfIjw6DX2iNgfiOGfPzUHXKJt2ZkY+d5pS6vBIFKqcWgXzQ6jcPBffDjUN/iTJSqRz1jg
	 ZJoLw+lDVVL3tmgVu7tVUwKduiEKeMwJtDLfv2zg415irJtkNH9OL09HrdorY82m8yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583459;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=i3qVGX55kBi0klGw5fTQ71jZNjQfZMM6KZKdLIUTXl4=;
	b=ri/kR0bt+pf90pA8Hw3Qgg/59eCcncMdgENe5ioBWc/r8FzFhuuVEay/JO5AFfoHecg0
	 bIahb/KJNhQxarQpXpDmgszumWkvRnD87HQAnPfnR9U2yhFfEcKMVIb7kyKx0yrqzb543
	 P/YbVYdyORlY75/dCHZBzX1+t77zDMYxxOpp11akMZ6/4q/eQPMc4rwbeFZrUZs5RmRU8
	 qc8CVAX7SYEXC+/wBWR6oYP9jmGwE/Zfr+15qIogzIt50wa+Mydtsdd6j8Phgp+yBc4iQ
	 oQU6kZITER7QFRH1CBcFc5ZVPWYUQATTD2k2bVrsI9j7qsBj2/aPcN4Tg6g5S7HTpAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z5grVoua;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5038460A262C
	for <kvmarm@lists.linux.dev>; Fri, 18 Dec 2026 08:44:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z5grVoua
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E3EE1F000DD;
	Fri, 18 Dec 2026 08:44:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797583459;
	bh=i3qVGX55kBi0klGw5fTQ71jZNjQfZMM6KZKdLIUTXl4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Z5grVoua7DSZTNMu6QDQnlT5in90LgfZfnJZqFo7c4SY8/jdjzlcoi/ieI2UWCQcp
	 d8vHCqblGDDRh7DV/9uHcZ5o6uPzd45XZyxmYbH6mxQbyHPB2qVM2C+JO2j9DO3uKf
	 1q+4MjLMOLxN+wgqthlcFReRC7YUykPRz6egWkeL2q9VhxftfZvaVy+xEQdq+kcWTn
	 71K6Lqdf10KyG0D707cJbzYFfoLpwXTWpc3efJq28ItKI6k8boXV6tidzVMAyLRsEE
	 e4razCLcUnWrnORfvRdmsvL7UJZFN420ntq5DswRqxNmhcmk6B7LEXBfi9lYllLISm
	 OpRFXsBTBHJPg==
From: Oliver Upton <oupton@kernel.org>
To: kvmarm@lists.linux.dev
Cc: Marc Zyngier <maz@kernel.org>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Wei-Lin Chang <weilin.chang@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Oliver Upton <oupton@kernel.org>
Subject: [PATCH 09/11] KVM: arm64: nv: Invalidate perf events for PMU fields in MDCR_EL2
Date: Fri, 18 Dec 2026 00:44:09 -0800
Message-ID: <20261218084411.1798759-10-oupton@kernel.org>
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

There are many fields in MDCR_EL2 which change the configuration of the
PMU, requiring the reprogramming the backing perf events. Invalidate the
backing perf events and request a reload of the PMU prior to returning
to the guest.

MDCR_EL2.HPME is excluded as enable/disable is already correctly handled
for KVM_REQ_RELOAD_PMU.

Fixes: a7484c80e5ca ("KVM: arm64: Allow userspace to request KVM_ARM_VCPU_EL2*")
Signed-off-by: Oliver Upton <oupton@kernel.org>
---
 arch/arm64/kvm/sys_regs.c | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/kvm/sys_regs.c b/arch/arm64/kvm/sys_regs.c
index e8fa577961b5..69e1f3997490 100644
--- a/arch/arm64/kvm/sys_regs.c
+++ b/arch/arm64/kvm/sys_regs.c
@@ -3131,6 +3131,7 @@ static bool access_mdcr(struct kvm_vcpu *vcpu,
 			const struct sys_reg_desc *r)
 {
 	u64 hpmn, val, old = __vcpu_sys_reg(vcpu, MDCR_EL2);
+	u64 mask;
 
 	if (!p->is_write) {
 		p->regval = old;
@@ -3150,15 +3151,23 @@ static bool access_mdcr(struct kvm_vcpu *vcpu,
 		u64p_replace_bits(&val, hpmn, MDCR_EL2_HPMN);
 	}
 
+	/* Read back after assignment to get the RESx sanitised view */
 	__vcpu_assign_sys_reg(vcpu, MDCR_EL2, val);
+	val = __vcpu_sys_reg(vcpu, MDCR_EL2);
 
-	/*
-	 * Request a reload of the PMU to enable/disable the counters
-	 * affected by HPME.
-	 */
+	/* Changes to the enable bit can be handled by KVM_REQ_RELOAD_PMU alone */
 	if ((old ^ val) & MDCR_EL2_HPME)
 		kvm_make_request(KVM_REQ_RELOAD_PMU, vcpu);
 
+	/*
+	 * Everything else changes the context of the counters and requires
+	 * reprogramming the backing perf events.
+	 */
+	mask = MDCR_EL2_HPMN | MDCR_EL2_HLP | MDCR_EL2_HPMD | MDCR_EL2_HCCD;
+	if ((old ^ val) & mask)
+		kvm_pmu_invalidate_event_mask(vcpu, kvm_pmu_implemented_counter_mask(vcpu));
+
+
 	return true;
 }
 
-- 
2.47.3

