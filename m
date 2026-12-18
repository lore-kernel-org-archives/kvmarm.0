Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583490;
	b=4OBlcRQlbMo/j93qUCcApSlz9eiL1l8cizO4bHesRXcYBWykgRGOLHGaHmYjuOr56JyQ
	 ObsUnUVT6nUbOtMJWDYec5nItSmCcnZt61FMLV0tqWmD10d6oZbgbv+j0HRk2pO0dca9+
	 fduR7lXPZZ3RciGEW4t5dikTnawdVJhXR1IIGUi1lGcYGYI3K1HrCIjr91o9uP7BkVgz+
	 +0oq5TueNmVbBJQ6zrKmWiH/LpsTqUTwpshG8vDrooRMw1nRE7sI0xa9bIjZuTuWVaN+P
	 cp3eBQc8ZQ96/RbQOyx/26H7zRJAfZ8ODKHOW6EN5mai/MPAPtdIFa6fagYDg7eZs4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583490;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=2JmV/PrCvQyKA8r8ujtI3XAEc/5o7ZraZvkQ863hfw4=;
	b=osUc3TUq1SetsmjyTybYVjUo3fiCB+g0VMg2OK+CIIvSQGCbFWIyIhcId/1udcax1CM0
	 vfUtPyDklBoXHWj8qBEYroMSxjXfA8g3D2HkyqjUp8cd78cFM/3u9h46Q63dlNiE/Jl9P
	 ko8MZzZc6Q6QL4Pjtc6K/3taJW6Xvi9oT6xgMS3mzpgBc2U1vS9zDBjavx0HDc5bcTwWS
	 oWLQXCmNjH6ZKaNoEubLwEEPBVPrDUxSTIzc2icYRrf2e/kKdAJlUmq2m9BXZ1V5Smp8H
	 XtCwjDhdlxX75jMkFHsCD0dYSObijGdOH27uOELTFM4o7bbQutdv/G0rLqG1+D2C2AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EXQDXkcN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26540606A331
	for <kvmarm@lists.linux.dev>; Fri, 18 Dec 2026 08:44:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EXQDXkcN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F8AE1F000D9;
	Fri, 18 Dec 2026 08:44:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797583489;
	bh=2JmV/PrCvQyKA8r8ujtI3XAEc/5o7ZraZvkQ863hfw4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EXQDXkcNcpxv1sPHu1WDEVnTKi4D82NInXHbXI4TB9eTh74L/XPt9CxnsWcuoDI58
	 CHyPMaFXzAoxQc3H+0vu5fquoHPiNptX7v70a3kW+qOTZrmc1uemf+IfvaRH3DBb9T
	 C9/vatOgn/bo+zqHokAUpgtjdi6sMkmcUV7RvH2qjoNKhNphY/aJ/AEgnB8fPyrCiY
	 4vjoBmsf5VaWYs/R/JwnD0U1wHB5QqVJOmagz/vk4E0sKZTUBltfCxWNMiXBU/42Cy
	 qobRaF3qtlZzamqS/49sv21tmRm0NURaowqQZoxkenmvjS0ZQZPP986qBzb99hj4er
	 +QEAaWbfxfyZg==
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
Subject: [PATCH 10/11] KVM: arm64: nv: Invalidate perf events on nested transitions
Date: Fri, 18 Dec 2026 00:44:10 -0800
Message-ID: <20261218084411.1798759-11-oupton@kernel.org>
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

The handling of nested ERET / exception entry is insufficient as
counters can have perf events attached while disabled (i.e.
PMCNTENSET_EL0[n] = 0). If the guest enables the counters after the
nested transition the backing perf event uses stale EL filter values.

Fix it by computing the bitmask of counters that have perf events
attached where the EL1 and EL2 filter values differ and invalidating the
associated events.

Fixes: ae323e035801 ("KVM: arm64: nv: Reprogram PMU events affected by nested transition")
Signed-off-by: Oliver Upton <oupton@kernel.org>
---
 arch/arm64/kvm/pmu-emul.c | 16 ++++++----------
 1 file changed, 6 insertions(+), 10 deletions(-)

diff --git a/arch/arm64/kvm/pmu-emul.c b/arch/arm64/kvm/pmu-emul.c
index b0a407e84df5..1a84a8ccfc48 100644
--- a/arch/arm64/kvm/pmu-emul.c
+++ b/arch/arm64/kvm/pmu-emul.c
@@ -1384,14 +1384,12 @@ u64 kvm_vcpu_read_pmcr(struct kvm_vcpu *vcpu)
 
 void kvm_pmu_nested_transition(struct kvm_vcpu *vcpu)
 {
-	bool reprogrammed = false;
-	unsigned long mask;
+	unsigned long mask = kvm_pmu_implemented_counter_mask(vcpu);
 	int i;
 
 	if (!vcpu->arch.pmu.created)
 		return;
 
-	mask = __vcpu_sys_reg(vcpu, PMCNTENSET_EL0);
 	for_each_set_bit(i, &mask, 32) {
 		struct kvm_pmc *pmc = kvm_vcpu_idx_to_pmc(vcpu, i);
 
@@ -1400,13 +1398,11 @@ void kvm_pmu_nested_transition(struct kvm_vcpu *vcpu)
 		 * different at EL1 vs. EL2, as we're multiplexing the true EL1
 		 * event filter bit for nested.
 		 */
-		if (kvm_pmc_counts_at_el1(pmc) == kvm_pmc_counts_at_el2(pmc))
-			continue;
-
-		kvm_pmu_create_perf_event(pmc);
-		reprogrammed = true;
+		if (!pmc->perf_event ||
+		    kvm_pmc_counts_at_el1(pmc) == kvm_pmc_counts_at_el2(pmc))
+			__clear_bit(i, &mask);
 	}
 
-	if (reprogrammed)
-		kvm_vcpu_pmu_restore_guest(vcpu);
+	if (mask)
+		kvm_pmu_invalidate_event_mask(vcpu, mask);
 }
-- 
2.47.3

