Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583458;
	b=VpK9hVM/GgEOQ5c3xDUMGHHKzlBHPND3cQMFkbgVg+0osET43rfOqlrc8HDJ1TdY4qae
	 XYz//Vor+p5CRr2wLfdZmKahU2ap3jdzJaTmypQIC72BybVGVfZD5cCROJNTE3gHfISVI
	 9761TX6F/yUxxeu1npi5qn6EKAlLke3JiCgV2GmQT//spxs8Hgk0dcOQBezV0/y7z17qL
	 Ks+Jd5AK2vODSIVPTkpmVfziMTznEP5j4rKTxbYonVprduc1EwozLOLRNgA+sKndMMRW5
	 +kLb+AySo6cyIFOV3znq6Se0pc9imFMy7oUB7Fs9G/Ezb/Awr9KjsBA2HJutbA5itwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583458;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=XF0NTtWHckheSckCAYS6ibHHVU9MZJQt7ChZM0pYiig=;
	b=WsswgkkEkot7cZ/OAih+fj2miOE836Txj/adA1bPkFL/YYqkOHdZezUub3Ek+qanWuN0
	 gbLadMqr6gzorFJ3DMAIb8fdMYEFd6AZOZiIhSd1hZEdXm0b/qR/25KOTR6OjWwLiYkBc
	 LBzEHKI1ppydO/2qid7ko3avQ/nn70g9HIaD8GTR9XZ682a7tYn9CEeB1mh8+LkBbgIz+
	 UR/0A+UbN1wCWfywbRJnlYt9I8AFnKqF5vuoL7xB+dJ56DyWkW9hUwrV/mRsAkm8JRfCR
	 +Ffp+aNNwVst1DGJrgXXX8+nrpfznC42eIz9zQtg9LIatF/dac40DIQNjZNQJ8GCiLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IegSMOO0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1B6F60A261C
	for <kvmarm@lists.linux.dev>; Fri, 18 Dec 2026 08:44:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IegSMOO0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5EE4C1F00AFB;
	Fri, 18 Dec 2026 08:44:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797583458;
	bh=XF0NTtWHckheSckCAYS6ibHHVU9MZJQt7ChZM0pYiig=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IegSMOO0YagYh9zdAI4xd/L0HsjV4WAqBhCVx8COylZ+zxiYlq4VlNjL9CUoFc7u/
	 xRpzaKXHBA1SpniDxCS2HXXd686Z8humFHx2VdqjO1zGkNH0RgYkjH7ALM8pVV82wt
	 zmjOMBBGkYqpxArosAMBQj0D+6BjAn12U9v7BSqpOPfwKwhrlxM5Qa1Xywm1XteSdz
	 NmtnO29qPiT7HpPbwODkob69WUMU2/t1XLzx5rv6s47hMg49wyI+G/xrpQay3G1lzZ
	 AS29J7tQdRVSSGSZeuAgTzSpxE6+/+wUWy/Nxcz6U3Pa5LhQKzvn46aDlaPQRv3vsL
	 lsDHzDiybzv3A==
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
Subject: [PATCH 06/11] KVM: arm64: nv: Respect MDCR_EL2.HPME in kvm_pmu_counter_increment()
Date: Fri, 18 Dec 2026 00:44:06 -0800
Message-ID: <20261218084411.1798759-7-oupton@kernel.org>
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

Counters that fall in the hypervisor-owned range are enabled by
MDCR_EL2.HPME, not PMCR_EL0.E. Use the pre-existing helper to check the
right enable bit dependent on HPMN.

Fixes: fe827f916662 ("KVM: arm64: nv: Honor MDCR_EL2.HPME")
Signed-off-by: Oliver Upton <oupton@kernel.org>
---
 arch/arm64/kvm/pmu-emul.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/kvm/pmu-emul.c b/arch/arm64/kvm/pmu-emul.c
index 79a46aa717f7..3631b2d23f71 100644
--- a/arch/arm64/kvm/pmu-emul.c
+++ b/arch/arm64/kvm/pmu-emul.c
@@ -473,9 +473,6 @@ static void kvm_pmu_counter_increment(struct kvm_vcpu *vcpu,
 {
 	int i;
 
-	if (!(kvm_vcpu_read_pmcr(vcpu) & ARMV8_PMU_PMCR_E))
-		return;
-
 	/* Weed out disabled counters */
 	mask &= __vcpu_sys_reg(vcpu, PMCNTENSET_EL0);
 
@@ -483,6 +480,9 @@ static void kvm_pmu_counter_increment(struct kvm_vcpu *vcpu,
 		struct kvm_pmc *pmc = kvm_vcpu_idx_to_pmc(vcpu, i);
 		u64 type, reg;
 
+		if (!kvm_pmu_counter_is_enabled(pmc))
+			continue;
+
 		/* Filter on event type */
 		type = __vcpu_sys_reg(vcpu, counter_index_to_evtreg(i));
 		type &= kvm_pmu_event_mask(vcpu->kvm);
-- 
2.47.3

