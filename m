Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583457;
	b=5mCHoQOdQ4utI1rLPX/xbXAquwvUKe+ATywKkgcNnu+237y6qV+1SVR5Wvrw+Z1TwQZB
	 A6gF2Q82Og6256hv/fNIB1ewzsD3PnMX62F87av8CMUkKCMYQM4JqxYgKaZL0AcKm1BGo
	 Vry/6npwinWg4RI8MsHJESLg2QthcUoP+yWOVdUYwbZbWneUl7JTcxJ2UBW0jXCC7j8Du
	 O/TieZ3oJUNZ8cM+JZ7qoVVxhsfUdCySb+SpfeRSTtOhSAqVdqsdUUBwW+aiWCjO5CLSK
	 oYGOjrR3zi7ic8S5eunSasPLMxawn72c7CRNFyRtrha5r0lKFVwTyLBY3ZzQEz+w45w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583457;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=obZ7CIsHtCT2CpOdTCcF6QtL6Ug5quht1+LU/yVU83c=;
	b=KgQjSFj2dbLVXBFLtzXpYPBYcitqB9c9ps32V9DckZpfYsEdHWrNd+HrAbIYgG93jMDe
	 tNAw4BdGou0i4b30F40Dqc9bRldXqMa/TwdhS3PcO1FT116/PYRnKCe8PywvQV8QOGpoO
	 +3pLnbpNFUgPsylnzlMNiW3lOIs0QH7YlhKtQsMWsQyZQvc7P0ZkDNrQuPbPKYymwmKrZ
	 EZ0Y/qWL03/PTfauq8+WNbCd+mo5aF0fiYVDVTeKXJ7IdRQhYSgcJTqC+jMSdYVJFbOjB
	 9CqN8HJuMo1gENOUiw2JGFETyPa5I0X4u+7K6vSRv3dkmYK7mjwNw+OgW0Pi/sq7AQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JDUgV4av;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFAD060A2614
	for <kvmarm@lists.linux.dev>; Fri, 18 Dec 2026 08:44:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JDUgV4av
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 713E01F00AFC;
	Fri, 18 Dec 2026 08:44:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797583457;
	bh=obZ7CIsHtCT2CpOdTCcF6QtL6Ug5quht1+LU/yVU83c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JDUgV4av5gWWJ8fdUlBgBZf6yhIDb6UX3O7f3h9Nb+wob1K6K9HgpuIp9TZBH7Z3u
	 zqTCSmzLE9O4SJieR/i5FxIAzldnAgEPBJnfUoW6f6ClvSdyjC3rEnC89rjkhesAsM
	 f/s6inPrbiurFReoQl8nZZMZsWEW8a4HYh44Fk85ujk2BJ9f1QuwGOqyuhYhRyt+Ub
	 rpOIbq0Qg6/xNvHQMerMvUf7OHeRH7Oc7F8EKkw6rK9wMKGzj7DZiIXiPSzcFisxlP
	 vU7pTJt2rgznNhp2B+nkRHCmvqBunZ6Sypqz0VdcRJ3T5I41/uHZW2NMGom9wV9hlj
	 WFFRPchrisFHw==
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
Subject: [PATCH 02/11] KVM: arm64: Mask EL2-reserved bits on guest bitmap reads
Date: Fri, 18 Dec 2026 00:44:02 -0800
Message-ID: <20261218084411.1798759-3-oupton@kernel.org>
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

MDCR_EL2.HPMN reserves event counters for EL2. Their bits in the PMU
counter-enable, interrupt-enable, and overflow-status registers must
read as zero at lower exception levels. The guest access handlers
already mask writes, but return the raw bitmap on reads, exposing
EL2-reserved state to the nested guest.

Apply the accessible counter mask to reads in all three handlers,
covering both SET and CLR aliases. Leave the stored state and userspace
migration accesses unchanged so EL2-reserved bits remain preserved.

Fixes: 9a1c58cfefb0 ("KVM: arm64: nv: Adjust range of accessible PMCs according to HPMN")
Closes: https://sashiko.dev/#/patchset/20260914-hybrid-v10-0-92788053a691@rsg.ci.i.u-tokyo.ac.jp?part=6
Signed-off-by: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
Signed-off-by: Oliver Upton <oupton@kernel.org>
---
 arch/arm64/kvm/sys_regs.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/kvm/sys_regs.c b/arch/arm64/kvm/sys_regs.c
index 068555da19e7..b215a998ea42 100644
--- a/arch/arm64/kvm/sys_regs.c
+++ b/arch/arm64/kvm/sys_regs.c
@@ -1371,7 +1371,7 @@ static bool access_pmcnten(struct kvm_vcpu *vcpu, struct sys_reg_params *p,
 
 		kvm_pmu_reprogram_counter_mask(vcpu, val);
 	} else {
-		p->regval = __vcpu_sys_reg(vcpu, PMCNTENSET_EL0);
+		p->regval = __vcpu_sys_reg(vcpu, PMCNTENSET_EL0) & mask;
 	}
 
 	return true;
@@ -1395,7 +1395,7 @@ static bool access_pminten(struct kvm_vcpu *vcpu, struct sys_reg_params *p,
 			/* accessing PMINTENCLR_EL1 */
 			__vcpu_rmw_sys_reg(vcpu, PMINTENSET_EL1, &=, ~val);
 	} else {
-		p->regval = __vcpu_sys_reg(vcpu, PMINTENSET_EL1);
+		p->regval = __vcpu_sys_reg(vcpu, PMINTENSET_EL1) & mask;
 	}
 
 	return true;
@@ -1475,7 +1475,7 @@ static bool access_pmovs(struct kvm_vcpu *vcpu, struct sys_reg_params *p,
 			/* accessing PMOVSCLR_EL0 */
 			__vcpu_rmw_sys_reg(vcpu, PMOVSSET_EL0, &=, ~(p->regval & mask));
 	} else {
-		p->regval = __vcpu_sys_reg(vcpu, PMOVSSET_EL0);
+		p->regval = __vcpu_sys_reg(vcpu, PMOVSSET_EL0) & mask;
 	}
 
 	return true;
-- 
2.47.3

