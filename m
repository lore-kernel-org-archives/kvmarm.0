Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583458;
	b=cO75mCinRUJms8uEih8Z1B0BhQqoHqkJ/vjJDpMYwpSVVXjmKBQJL1QOISpCCSXH56AA
	 bdttVca6xXc89AXWn87Dw90Sm1y6Y8Mcy18cXqFdWKx7azqjgxW+wQQ280R3EqQJWXZQ9
	 w5176vtsqBQuT4YUoY4BJX9ELqjQLAGiUYp77nXKMGpeMGjBfBt8LQLW5PwA+bcwKayUL
	 uocQrFA5pEBVEdN+gK6WQ2pjWEorld2McX1QW22/32xOuNWo0Y6m7bmqAqccD0CpGtjBJ
	 8dRSSnyB/2+EQpQK23kn+fLwOIgD+oWhDqKXOF+5UwbFWBxWti4cC9jSa8jLGH+bLqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583458;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=pePG0T65wQ/pCh8gi7b+qqcw1rVzFUEwu2Ba3vr2VSY=;
	b=puuqekvT89kJ7hTXdJFbEI2vDyWUymeiO6naJXWKUacwpuLblX+zzr8eODaMKyO7vlXj
	 NWEj+t2MTsTQ28dpdWldYtecCSzH9TXFh2XUx2WKFwPZwIAEc5pANNVx+wtlet6PE4sQ1
	 N0yd/G+xCgf0wUkWpn8UWua1UQZiPFFV1W+VN1g4iwXqcKEhzv4ctxxj7Bqnw+j09Ct5h
	 9BD+2fC3OUKf2Oo09OPUIc8U0Pz+EzspE/xeNW86f2BzxcFc5WVcrU/QslvZ7kDqToMgv
	 pvdDxpeIh/oNfxUEb0vcTqqBnovoQBxL6cI0RByLZwDbxrGuu4iOSCtZ74X0oxG8g2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lwz+H2p6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D04F060A2619
	for <kvmarm@lists.linux.dev>; Fri, 18 Dec 2026 08:44:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lwz+H2p6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 94B531F00AEB;
	Fri, 18 Dec 2026 08:44:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797583458;
	bh=pePG0T65wQ/pCh8gi7b+qqcw1rVzFUEwu2Ba3vr2VSY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Lwz+H2p6orxqQmcaegOuX/xaIKA6u9/bax6TbZn2Gq0JVSAaTOFRysuQocEiNjjYk
	 O3POz1zl7bzCJLwIolTlHDhJelkUW8pf3glaY2wC18R68frH4TjN/sJvAWsfIY6NAp
	 RSofJdks8iRu8L1GgHspkS8NhumOI9i8D2mNdNM6ex1ADm3urVtXjiEGfvEeL4NFNt
	 tS0Ly+qPNwrNbS2azed/FNZUOJJL9PCxUVRoJgteGuUcEX5HiWbWEahahpx0PnAeXc
	 ptRnUSO+BJtkls3aYiEcTfEZibaNEb68xm/R0y2/tIkspWUBnOgFKvEcjteN0GjMaP
	 3nD7ZCKCk3nJg==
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
Subject: [PATCH 07/11] KVM: arm64: Invalidate the backing perf event for PMCR_EL0.DP change
Date: Fri, 18 Dec 2026 00:44:07 -0800
Message-ID: <20261218084411.1798759-8-oupton@kernel.org>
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

PMCR_EL0.DP can optionally prohibit the cycle counter from counting at
EL2, meaning that the backing perf event must be reconfigured. Of
course, this falls outside the scope of KVM_REQ_RELOAD_PMU which is
concerned solely with changes to the PMU's enable state.

Still, tearing down and reprogramming the perf event for every change is
expensive. Add a special cased helper for invalidating the backing perf
events and use it to reprogram the cycle counter when DP changes. Taking
a mask may look like overkill but can be used for handling other fields
with a wider blast radius.

Fixes: a7484c80e5ca ("KVM: arm64: Allow userspace to request KVM_ARM_VCPU_EL2*")
Signed-off-by: Oliver Upton <oupton@kernel.org>
---
 arch/arm64/kvm/pmu-emul.c | 28 +++++++++++++++++++++++++++-
 include/kvm/arm_pmu.h     |  2 ++
 2 files changed, 29 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/kvm/pmu-emul.c b/arch/arm64/kvm/pmu-emul.c
index 3631b2d23f71..87162baf6171 100644
--- a/arch/arm64/kvm/pmu-emul.c
+++ b/arch/arm64/kvm/pmu-emul.c
@@ -581,6 +581,7 @@ void kvm_pmu_software_increment(struct kvm_vcpu *vcpu, u64 val)
  */
 void kvm_pmu_handle_pmcr(struct kvm_vcpu *vcpu, u64 val)
 {
+	u64 old = __vcpu_sys_reg(vcpu, PMCR_EL0);
 	int i;
 
 	/* Fixup PMCR_EL0 to reconcile the PMU version and the LP bit */
@@ -588,12 +589,16 @@ void kvm_pmu_handle_pmcr(struct kvm_vcpu *vcpu, u64 val)
 		val &= ~ARMV8_PMU_PMCR_LP;
 
 	/* Request a reload of the PMU to enable/disable affected counters */
-	if ((__vcpu_sys_reg(vcpu, PMCR_EL0) ^ val) & ARMV8_PMU_PMCR_E)
+	if ((old ^ val) & ARMV8_PMU_PMCR_E)
 		kvm_make_request(KVM_REQ_RELOAD_PMU, vcpu);
 
 	/* The reset bits don't indicate any state, and shouldn't be saved. */
 	__vcpu_assign_sys_reg(vcpu, PMCR_EL0, (val & ~(ARMV8_PMU_PMCR_C | ARMV8_PMU_PMCR_P)));
 
+	/* Changing the event filtering / overflow requires reprogramming events */
+	if ((old ^ val) & ARMV8_PMU_PMCR_DP)
+		kvm_pmu_invalidate_event_mask(vcpu, BIT(ARMV8_PMU_CYCLE_IDX));
+
 	if (val & ARMV8_PMU_PMCR_C)
 		kvm_pmu_set_counter_value(vcpu, ARMV8_PMU_CYCLE_IDX, 0);
 
@@ -924,6 +929,27 @@ void kvm_vcpu_reload_pmu(struct kvm_vcpu *vcpu)
 	kvm_pmu_reprogram_counter_mask(vcpu, mask);
 }
 
+/*
+ * Invalidates the backing perf events and requests a reload of the PMU to
+ * reprogram them prior to re-entering the guest.
+ */
+void kvm_pmu_invalidate_event_mask(struct kvm_vcpu *vcpu, u64 mask)
+{
+	int i;
+
+	if (!kvm_vcpu_has_pmu(vcpu))
+		return;
+
+	for (i = 0; i < KVM_ARMV8_PMU_MAX_COUNTERS; i++) {
+		if (!(mask & BIT(i)))
+			continue;
+
+		kvm_pmu_stop_counter(kvm_vcpu_idx_to_pmc(vcpu, i));
+	}
+
+	kvm_make_request(KVM_REQ_RELOAD_PMU, vcpu);
+}
+
 int kvm_arm_pmu_v3_enable(struct kvm_vcpu *vcpu)
 {
 	if (!vcpu->arch.pmu.created)
diff --git a/include/kvm/arm_pmu.h b/include/kvm/arm_pmu.h
index 6b4a118d17ca..73ac88035ffb 100644
--- a/include/kvm/arm_pmu.h
+++ b/include/kvm/arm_pmu.h
@@ -59,6 +59,7 @@ void kvm_pmu_handle_pmcr(struct kvm_vcpu *vcpu, u64 val);
 void kvm_pmu_set_counter_event_type(struct kvm_vcpu *vcpu, u64 data,
 				    u64 select_idx);
 void kvm_vcpu_reload_pmu(struct kvm_vcpu *vcpu);
+void kvm_pmu_invalidate_event_mask(struct kvm_vcpu *vcpu, u64 mask);
 int kvm_arm_pmu_v3_set_attr(struct kvm_vcpu *vcpu,
 			    struct kvm_device_attr *attr);
 int kvm_arm_pmu_v3_get_attr(struct kvm_vcpu *vcpu,
@@ -168,6 +169,7 @@ static inline void kvm_pmu_update_vcpu_events(struct kvm_vcpu *vcpu) {}
 static inline void kvm_vcpu_pmu_restore_guest(struct kvm_vcpu *vcpu) {}
 static inline void kvm_vcpu_pmu_restore_host(struct kvm_vcpu *vcpu) {}
 static inline void kvm_vcpu_reload_pmu(struct kvm_vcpu *vcpu) {}
+static inline void kvm_pmu_invalidate_event_mask(struct kvm_vcpu *vcpu, u64 mask) {}
 static inline u8 kvm_arm_pmu_get_pmuver_limit(void)
 {
 	return 0;
-- 
2.47.3

