Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583458;
	b=D3+Yx4fcSY5+bkXFyUknyQrPnzsREgAsPYR6n1PTFI020+SFQGXp94gX0EHOSajZMRxj
	 cB1OGO/l7qQNdAky/9CRleZfmCpF0u7mxitEAF9ZjmS3ZaR9zDdcONE2jGn7kXjgyv6s8
	 hPAHBS5bCZVvkOuoLTGSKr/qzsDtdT1HzDPgMzT84s8452qaJwwz49Sqb/3X73gaZuYZt
	 xDHVB+hEyRXi6WYQKxk+9fZaulu41q6wPLnf8+wNk4vgwPIQshtOq6cKksBP7I8vufVs5
	 xF68sdCfQeXWYHgVTrXViOxuTHWSzLdisffCnDQS5eoHoEa+E2V2Ft9GsvaC96lhi4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583458;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=On5EAiEmW1VpYaBoleE3W8ixhJsG3QU4mjE6NU8nRZ0=;
	b=1WTvOn5CZ5BW3EUEJGI2aB3zqvumt84FJyl7AhWavSD1dxzuzKFaxmFnbNWCWYGimbTl
	 tYXtxU9PkYoP3qEu7HMU7XJ0c7bBW3TbXjEmlfJ3+oIo5S5ZS9znwJH6YGAFFV+mLaR5h
	 /qrHIwHP0JROUCvHlnEBXS9tgaDnIz5Lcn0DtLDjRkChrbI1SrFUKNgOlfeYsj4Z1Frxq
	 DweF8IM1v3GYKAgi+rsEQvwPJzsKQs76cuwEg+YS11+VsM4CwLXzTn/3jJv7Jy2IIMe+x
	 3hSfP3bzOhD1udLsCoG66S3qt1TE41YKgYfp1ko5Cg9RhQrj1sVKZsIUnZQG3lILOaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dx1MhBCz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C43660A2619
	for <kvmarm@lists.linux.dev>; Fri, 18 Dec 2026 08:44:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dx1MhBCz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 28F071F00AFC;
	Fri, 18 Dec 2026 08:44:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797583458;
	bh=On5EAiEmW1VpYaBoleE3W8ixhJsG3QU4mjE6NU8nRZ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Dx1MhBCzxAvjUfvHrHccJf23xU+4CazHTEWkCLO3TfYcayPFmjrRcuVjIPtC12Szr
	 LU+/A7A+uT/N1qnOSDFxK4oTU6xhsMbWnXKQ+N5eP+bfc/ih1Sq0K6XeHrgk++tiBh
	 /r/ZFMoS80f3LKDxI3+pjUlVxGdQzRvlh1i+Dmw9tj1dTz2/qCo8OP/Mc6uUULxlBf
	 axvU2zE/pec1pgSjvtVNU5XHKoxLRhbv2yH02dgg3GTy8sKSZWX/yC4H9+RKWlLQj/
	 FWiObcZvH9+VMssGvQDj/2XBS13FfXHx8/iuMN+pygNE2lsTW1vhhwWQT95EzyMD/S
	 ngdsH90aBTP8A==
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
Subject: [PATCH 05/11] KVM: arm64: nv: Fix cycle counter filtering at EL2
Date: Fri, 18 Dec 2026 00:44:05 -0800
Message-ID: <20261218084411.1798759-6-oupton@kernel.org>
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

The cycle counter can annoyingly be disabled by HPMD (when
PMCR_EL0.DP=1) or by HCCD outright. Of course, neither of these cases
are correctly handled in kvm_pmc_counts_at_el2().

Align the helper with the architecture and test the correct disable bits
for the cycle counter. Open-code the test for FEAT_PMUv3p1 as PMCR_EL0
does not participate in RESx enforcement yet.

Fixes: 8a34979030f6 ("KVM: arm64: nv: Apply EL2 event filtering when in hyp context")
Signed-off-by: Oliver Upton <oupton@kernel.org>
---
 arch/arm64/kvm/pmu-emul.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/kvm/pmu-emul.c b/arch/arm64/kvm/pmu-emul.c
index 1cb1e662a99f..79a46aa717f7 100644
--- a/arch/arm64/kvm/pmu-emul.c
+++ b/arch/arm64/kvm/pmu-emul.c
@@ -645,11 +645,23 @@ static bool kvm_pmc_counts_at_el2(struct kvm_pmc *pmc)
 {
 	struct kvm_vcpu *vcpu = kvm_pmc_to_vcpu(pmc);
 	u64 mdcr = __vcpu_sys_reg(vcpu, MDCR_EL2);
+	u64 pmcr = kvm_vcpu_read_pmcr(vcpu);
 
-	if (!kvm_pmu_counter_is_hyp(vcpu, pmc->idx) && (mdcr & MDCR_EL2_HPMD))
+	if (!(kvm_pmc_read_evtreg(pmc) & ARMV8_PMU_INCLUDE_EL2))
 		return false;
 
-	return kvm_pmc_read_evtreg(pmc) & ARMV8_PMU_INCLUDE_EL2;
+	if (kvm_pmu_counter_is_hyp(vcpu, pmc->idx))
+		return true;
+
+	if (pmc->idx != ARMV8_PMU_CYCLE_IDX)
+		return !(mdcr & MDCR_EL2_HPMD);
+
+	if (mdcr & MDCR_EL2_HCCD)
+		return false;
+
+	return !(kvm_has_feat(vcpu->kvm, ID_AA64DFR0_EL1, PMUVer, V3P1) &&
+		 (pmcr & ARMV8_PMU_PMCR_DP) &&
+		 (mdcr & MDCR_EL2_HPMD));
 }
 
 static int kvm_map_pmu_event(struct kvm *kvm, unsigned int eventsel)
-- 
2.47.3

