Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797013365;
	b=czZ3QXJpAI497YAaLpOW/jp5/b2IQoUQFTt3sjNl8mFzozO9228KEAgfKcjS54eN7E7o
	 K8URxS8o31pIklL6Mbf+c0U2htz6Kj87GqD1sBiDdBXe6g14bpYOMkBhYRqixqOizg/f3
	 fjuFjYiaCHZMVOLfyhf9HQ9kPc0nCqPuk9BmEd9kNT1Oj7GVeeE26u94uEEY/vuDC7Fl9
	 Bc+wWthYW/4t1WS+r5fpgf/MoqsstxYaC51UNx7+REWxWu28aVKfDhxHxvaF4mdRC34O8
	 MJ2sLpnN1Z26RGNGzypZeivxeTNZombm0u3s6Mc6MwhDVEb0CK4ElIk0xs2svUXdk1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013365;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=GAK3I4Z7FeqNDsBaVoSeOzMjngrH/xZOVT20jAWXyp8=;
	b=UgoMNmokp1j+95a4gNOM0lDfRHDouFuKFUiBMtApIzejhUslKX/zJqpAW0OSI/fNoS3z
	 pHd/3Hq+WCBazV0456TWYZrMX+A90nsIpsobYCAbX8OkieVxlQfIDu3PhI6IXMxgNvjxV
	 n/9lyRM/MokQjm+7Ga/xxANJAg6u/AWicvgP7Cge//cIRgDQKoGMeFGo56vZRiARlUKSx
	 UVyv85j1wUZAgMAhAEzYEi56JJP4zlJkMlCHCA8Ik7BUI3HiWijNtit2TGyQ7d8oNxKA5
	 5JR9xf8PBuSF3iXnVqFhSSoS9wQ5h4S5keg7+xrMhqWTsmanY36qUT9BvBtAb69lAhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CC6QSDKC;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BAE160A2608
	for <kvmarm@lists.linux.dev>; Fri, 11 Dec 2026 18:22:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BAE160A2608
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CC6QSDKC
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-57eb946e261so1310637b6e.0
        for <kvmarm@lists.linux.dev>; Fri, 11 Dec 2026 10:22:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797013363; x=1797618163; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GAK3I4Z7FeqNDsBaVoSeOzMjngrH/xZOVT20jAWXyp8=;
        b=CC6QSDKC+gGGa4WDAAX9bpG/39FRUFcpf9WE+xt09F6KzkPnrci7OT41/mc4Q9w1Tx
         4HKlUHxo7Rt2dF8iJ2cDoFMNXNlWxIBad3gXvUYyz1MPtF32JX5FVZ1u+Di33VEsnPSP
         FBEnorssFbGr6wcIPe/cLB2PnI/a7qhPxRe1H8RMxggVZoVXT+MVdqP+H3PJ6xoGFUfY
         F34ZWTxYMjcq5BS8yiNCCOhc9wJ7UrOiPhvxC30iKaZpji7qJy8Z/Nk8N7MqWHxvF3e2
         IIBlGjmR2OWGl08uxQIg9dxYoF0WiNmSqADUeQ5E+r/tyDc417TF8El7Pm73miSiGzvP
         fB+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013363; x=1797618163;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GAK3I4Z7FeqNDsBaVoSeOzMjngrH/xZOVT20jAWXyp8=;
        b=a6TzGDcIuzPK2kkg+IEizSXHGAuKRULoz33QTYOqAwXhbvn2XWUmGLLSKSRTf2dC87
         T+yNYVpAESmzYqwnXmEts0bfbnT7IN7C3JdawERbWyqMi2Nhgli5VMuaLzZaPRbCYyk1
         W2A3xVizKeSbp0t/LMrBVHSy1lyu/MUSG0jhUim+/7j//Y6hkuGqBhMkSuT9Sk5P5XuZ
         2CDBJdSM6X1MKp7rTIpit/6e6XBsY8Q75ya1spxIDvZbxz9L7RMWqb18jJnH2/qrdhXr
         /QOU5BemZ/v6R727NHkv0yMBRwmCizYej8LEl/xDPvm46H3QCgEKGG2O4+hbrKAhXdqY
         hkwQ==
X-Forwarded-Encrypted: i=1; AL+hErEE/Mq6P1m6Y3QUfWdAn9D4SSb7FIToM7QnDNWIDdjH90TYyG+GH5/0BTGdl8zNvNBl02+1IaM=@lists.linux.dev
X-Gm-Message-State: APuU4Z+YR7yAt69NMq3aFPqtpsx+3iWQVU//8W7vAgoe5jkPUe+kknN/
	WMJOZ6VLMTFpJmoBZ7LgtFKTIgb4UGJZSTtjB1wNDpKtrYjNfXLbxcV+zJGk8xI4uJNQQmS+U+W
	j8/x1iMYsM1ysAPYCtrrXa/U/PQ==
X-Received: from jabfl29.prod.google.com ([2002:a05:6638:63dd:b0:622:e8c5:cc68])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:2381:b0:4d6:9283:1df2 with SMTP id 5614622812f47-57fc63ab9b7mr3813668b6e.61.1797013363220;
 Fri, 11 Dec 2026 10:22:43 -0800 (PST)
Date: Fri, 11 Dec 2026 18:22:11 +0000
In-Reply-To: <20261211182238.2460233-1-coltonlewis@google.com>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261211182238.2460233-1-coltonlewis@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211182238.2460233-5-coltonlewis@google.com>
Subject: [PATCH v11 04/31] KVM: arm64: Use nr_pmu_counters in kvm_pmu_implemented_counter_mask()
From: Colton Lewis <coltonlewis@google.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Russell King <linux@armlinux.org.uk>, Jonathan Corbet <corbet@lwn.net>, 
	Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, James Clark <james.clark@linaro.org>, 
	Alexandru Elisei <alexandru.elisei@arm.com>, Mingwei Zhang <mizhang@google.com>, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Colton Lewis <coltonlewis@google.com>
Content-Type: text/plain; charset="UTF-8"

kvm_pmu_implemented_counter_mask() returns the bitmask of all counters
implemented by the VM (0..N-1 and PMCCNTR_EL0). Previously it extracted
N from kvm_vcpu_read_pmcr(vcpu), which commit 600f6fa5c90c ("KVM: arm64:
Let kvm_vcpu_read_pmcr() return an EL-dependent value for PMCR_EL0.N")
changed to substitute MDCR_EL2.HPMN for PMCR_EL0.N whenever
vcpu_has_nv(vcpu) && !vcpu_is_el2(vcpu).

As a result, when kvm_vcpu_reload_pmu() services KVM_REQ_RELOAD_PMU
while the vCPU is at EL1 or EL0 (for example, when entering a nested
guest after an L1 MDCR_EL2 update), kvm_pmu_implemented_counter_mask()
omits HPMN..N-1 and kvm_vcpu_reload_pmu() wipes L1's hypervisor counter
bits in PMOVSSET_EL0, PMINTENSET_EL1, and PMCNTENSET_EL0.

Fix this in three parts:
- Read vcpu->kvm->arch.nr_pmu_counters directly in
  kvm_pmu_implemented_counter_mask() so the VM-wide implemented mask is
  independent of the vCPU's current exception level.
- Use kvm_pmu_accessible_counter_mask(vcpu) & ~BIT(ARMV8_PMU_CYCLE_IDX)
  for PMCR_EL0.P event counter resets instead of open-coding the
  subtraction of kvm_pmu_hyp_counter_mask(vcpu) below EL2.
- Mask trapped reads in access_pmcnten(), access_pminten(), and
  access_pmovs() with kvm_pmu_accessible_counter_mask(vcpu) (matching
  existing write masking) so retained hypervisor counter bits in
  HPMN..N-1 read as zero at EL1 and EL0.

Fixes: 600f6fa5c90c ("KVM: arm64: Let kvm_vcpu_read_pmcr() return an EL-dependent value for PMCR_EL0.N")
Fixes: 9a1c58cfefb0 ("KVM: arm64: nv: Adjust range of accessible PMCs according to HPMN")
Tested-by: James Clark <james.clark@linaro.org>
Signed-off-by: Colton Lewis <coltonlewis@google.com>
---
 arch/arm64/kvm/pmu-emul.c | 5 +----
 arch/arm64/kvm/pmu.c      | 2 +-
 arch/arm64/kvm/sys_regs.c | 6 +++---
 3 files changed, 5 insertions(+), 8 deletions(-)

diff --git a/arch/arm64/kvm/pmu-emul.c b/arch/arm64/kvm/pmu-emul.c
index 22cc2e5cd2335..2dad35ec2917c 100644
--- a/arch/arm64/kvm/pmu-emul.c
+++ b/arch/arm64/kvm/pmu-emul.c
@@ -431,12 +431,9 @@ void kvm_pmu_handle_pmcr(struct kvm_vcpu *vcpu, u64 val)
 		kvm_pmu_set_counter_value(vcpu, ARMV8_PMU_CYCLE_IDX, 0);
 
 	if (val & ARMV8_PMU_PMCR_P) {
-		unsigned long mask = kvm_pmu_implemented_counter_mask(vcpu) &
+		unsigned long mask = kvm_pmu_accessible_counter_mask(vcpu) &
 				     ~BIT(ARMV8_PMU_CYCLE_IDX);
 
-		if (!vcpu_is_el2(vcpu))
-			mask &= ~kvm_pmu_hyp_counter_mask(vcpu);
-
 		for_each_set_bit(i, &mask, 32)
 			kvm_pmu_set_pmc_value(kvm_vcpu_idx_to_pmc(vcpu, i), 0, true);
 	}
diff --git a/arch/arm64/kvm/pmu.c b/arch/arm64/kvm/pmu.c
index bcb7389733d73..29e65a314a8a5 100644
--- a/arch/arm64/kvm/pmu.c
+++ b/arch/arm64/kvm/pmu.c
@@ -852,7 +852,7 @@ u8 kvm_arm_pmu_get_pmuver_limit(void)
 
 u64 kvm_pmu_implemented_counter_mask(struct kvm_vcpu *vcpu)
 {
-	u64 val = FIELD_GET(ARMV8_PMU_PMCR_N, kvm_vcpu_read_pmcr(vcpu));
+	u64 val = vcpu->kvm->arch.nr_pmu_counters;
 
 	if (val == 0)
 		return BIT(ARMV8_PMU_CYCLE_IDX);
diff --git a/arch/arm64/kvm/sys_regs.c b/arch/arm64/kvm/sys_regs.c
index 1c67f0e2bc7a7..aeef98d97570a 100644
--- a/arch/arm64/kvm/sys_regs.c
+++ b/arch/arm64/kvm/sys_regs.c
@@ -1359,7 +1359,7 @@ static bool access_pmcnten(struct kvm_vcpu *vcpu, struct sys_reg_params *p,
 
 		kvm_pmu_reprogram_counter_mask(vcpu, val);
 	} else {
-		p->regval = __vcpu_sys_reg(vcpu, PMCNTENSET_EL0);
+		p->regval = __vcpu_sys_reg(vcpu, PMCNTENSET_EL0) & mask;
 	}
 
 	return true;
@@ -1383,7 +1383,7 @@ static bool access_pminten(struct kvm_vcpu *vcpu, struct sys_reg_params *p,
 			/* accessing PMINTENCLR_EL1 */
 			__vcpu_rmw_sys_reg(vcpu, PMINTENSET_EL1, &=, ~val);
 	} else {
-		p->regval = __vcpu_sys_reg(vcpu, PMINTENSET_EL1);
+		p->regval = __vcpu_sys_reg(vcpu, PMINTENSET_EL1) & mask;
 	}
 
 	return true;
@@ -1463,7 +1463,7 @@ static bool access_pmovs(struct kvm_vcpu *vcpu, struct sys_reg_params *p,
 			/* accessing PMOVSCLR_EL0 */
 			__vcpu_rmw_sys_reg(vcpu, PMOVSSET_EL0, &=, ~(p->regval & mask));
 	} else {
-		p->regval = __vcpu_sys_reg(vcpu, PMOVSSET_EL0);
+		p->regval = __vcpu_sys_reg(vcpu, PMOVSSET_EL0) & mask;
 	}
 
 	return true;
-- 
2.56.1.987.g2ec0ab4260-goog

