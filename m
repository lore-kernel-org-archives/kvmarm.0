Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526046;
	b=mvzZprdAYF0P92ZWNGZhrw4hAgCRd7XQ9yL5Xa3/Ajb7m52vfJrWDN5yzxzs3I5Vf98B
	 5hHYwjZHJLHTqowbsf3qcbvdsISoEftXRrrfOuQ5MWw84F4BqfWozPt7S4LT+w+Nf+nYJ
	 YBl9NCnK57c6WJP6DF48D8TIdwNSQAUOCeTUvKR1k58+G56YxzgWr7bp935Qcm+uohFe2
	 lsIiOydOGnPlp5a3rPK4Pe1t6g8nEGDsjprkS+k0qxwMtejP/e7DbKiTFgeNmvJ+Gi9Wv
	 KnertMflbo+30SMOI7cq58BwTYoj5XC3+y6maIE8PQZ1GCXCswKdLnYe8gODM+GqRjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526046;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=NLAn/AdqCuGKFWyCytojUkayiQB4eWkhTrMi4Dm3J4E=;
	b=stFmfACbb/YFQ0UraAZMil5wPc9/n8lWHzqdfW3dzrwKjIDPPc1knyqc9QRYjvaFgmsg
	 n9qed+iqYORyOVYpM2YTDZRpnwkL0mRXeQWCewPKu8YM6nqVokSwDVONNhsoEh3amVQAU
	 n/KSMysrGPt+Lwv+JXyGAgB07odEWQ/b6PH8Gc7ewU3wnYxIxmVCMgck6MLFdjX1GxAN+
	 1gIhtnml1OjyFGmwUp6TRxlxb5juupELEvsFpyd5S+XRdYroMWtiNd3E8WBmMzYX1Vbse
	 KPS6AyhRZC330y9oZj+OmkiEff9cqMBOecWLcScFUeCuN2Vvyy8lE7Sv0HjYfjb8lJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=UvRT7RAh;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6CB98606A329
	for <kvmarm@lists.linux.dev>; Thu, 17 Dec 2026 16:47:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CB98606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=UvRT7RAh
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 0D400143D;
	Thu, 17 Dec 2026 08:47:23 -0800 (PST)
Received: from gentoo-vm (kajpuc01-mac-mini.manchester.arm.com [10.33.9.44])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id DE3F63F628;
	Thu, 17 Dec 2026 08:47:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797526045; bh=jlfnD78rDU/i/4Vsc1yDR9Jf25ynVJYnMxsmnBRnYrc=;
	h=From:To:Cc:Subject:Date:From;
	b=UvRT7RAh2Dqc/laX1YJ04WZYA5U0+orEDFRL22Zad4IuBpDr9I7f+kYusAI5Kf1TF
	 Y+rbkidbohofwR/n3mr5R2B0IQWcO1cLKhogJQ4LrsCuD30KCKFgCi0Zq1gVLNkik4
	 CPVMQ6/zTficMrDddImFAwsOke0wMeH2OOz6ro6Q=
From: Kajetan Puchalski <kajetan.puchalski@arm.com>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>
Cc: Kajetan Puchalski <kajetan.puchalski@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev
Subject: [PATCH] KVM: arm64: nv: Sanitize CPTR_EL2
Date: Thu, 17 Dec 2026 16:46:15 +0000
Message-ID: <20261217164615.1019886-2-kajetan.puchalski@arm.com>
X-Mailer: git-send-email 2.56.1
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

Accesses to CPTR_EL2 are not RES0/RES1 sanitised, meaning that e.g. a
guest writing to a field which should be RES0 due to a particular
feature not being exposed by the host can observe the write taking
effect as if the feature was exposed. Specifically, on a system with
FEAT_AMUv1 implemented on the host but not exposed by KVM, the guest can
still use CPTR_EL2.TAM and receive vEL2 traps of AMU register accesses
instead of receiving injected undefined register exceptions.

Move CPTR_EL2 to sanitised regs, apply the correct RES0 and RES1 masks
depending on the VHE layout, and apply the masks in the
vcpu_write_sys_reg fast path to ensure correct guest behaviour.

Fixes: e19d533126ac ("KVM: arm64: nv: Add trap description for CPTR_EL2")
Signed-off-by: Kajetan Puchalski <kajetan.puchalski@arm.com>
---
 arch/arm64/include/asm/kvm_host.h |  2 +-
 arch/arm64/kvm/config.c           | 20 ++++++++++++++++++++
 arch/arm64/kvm/nested.c           |  4 ++++
 arch/arm64/kvm/sys_regs.c         |  1 +
 4 files changed, 26 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/include/asm/kvm_host.h b/arch/arm64/include/asm/kvm_host.h
index 0614c3b3a40d..c7cab3f48149 100644
--- a/arch/arm64/include/asm/kvm_host.h
+++ b/arch/arm64/include/asm/kvm_host.h
@@ -599,7 +599,6 @@ enum vcpu_sysreg {
 
 	/* EL2 registers */
 	ACTLR_EL2,	/* Auxiliary Control Register (EL2) */
-	CPTR_EL2,	/* Architectural Feature Trap Register (EL2) */
 	HACR_EL2,	/* Hypervisor Auxiliary Control Register */
 	TTBR0_EL2,	/* Translation Table Base Register 0 (EL2) */
 	TTBR1_EL2,	/* Translation Table Base Register 1 (EL2) */
@@ -626,6 +625,7 @@ enum vcpu_sysreg {
 
 	/* Anything from this can be RES0/RES1 sanitised */
 	MARKER(__SANITISED_REG_START__),
+	CPTR_EL2,	/* Architectural Feature Trap Register (EL2) */
 	SCTLR_EL2,	/* System Control Register (EL2) */
 	TCR_EL2,	/* Translation Control Register (EL2) */
 	TCR2_EL2,	/* Extended Translation Control Register (EL2) */
diff --git a/arch/arm64/kvm/config.c b/arch/arm64/kvm/config.c
index 6f668148ccc1..a5b9060517f8 100644
--- a/arch/arm64/kvm/config.c
+++ b/arch/arm64/kvm/config.c
@@ -1820,6 +1820,26 @@ struct resx get_reg_fixed_bits(struct kvm *kvm, enum vcpu_sysreg reg)
 	case ICH_HFGITR_EL2:
 		resx = compute_reg_resx_bits(kvm, &ich_hfgitr_desc, 0, 0);
 		break;
+	case CPTR_EL2:
+		if (kvm_has_feat(kvm, FEAT_E2H0)) {
+			resx = (struct resx) {
+				.res0 = CPTR_NVHE_EL2_RES0 | CPTR_EL2_TAM |
+					CPTR_EL2_TTA,
+				.res1 = CPTR_NVHE_EL2_RES1 | CPTR_EL2_TSM,
+			};
+			if (!kvm_has_feat(kvm, FEAT_SVE))
+				resx.res1 |= CPTR_EL2_TZ;
+		} else {
+			resx = (struct resx) {
+				.res0 = CPTR_VHE_EL2_RES0 | CPTR_EL2_TAM |
+					CPACR_EL1_TTA | CPACR_EL1_SMEN,
+			};
+			if (!kvm_has_feat(kvm, FEAT_SVE))
+				resx.res0 |= CPACR_EL1_ZEN;
+			if (!kvm_has_feat(kvm, FEAT_S1POE))
+				resx.res0 |= CPACR_EL1_E0POE;
+		}
+		break;
 	default:
 		WARN_ON_ONCE(1);
 		resx = (typeof(resx)){};
diff --git a/arch/arm64/kvm/nested.c b/arch/arm64/kvm/nested.c
index 78d5b18dbd2d..ba1ac7fe011c 100644
--- a/arch/arm64/kvm/nested.c
+++ b/arch/arm64/kvm/nested.c
@@ -2135,6 +2135,10 @@ int kvm_init_nv_sysregs(struct kvm_vcpu *vcpu)
 	resx = get_reg_fixed_bits(kvm, MDCR_EL2);
 	set_sysreg_masks(kvm, MDCR_EL2, resx);
 
+	/* CPTR_EL2 */
+	resx = get_reg_fixed_bits(kvm, CPTR_EL2);
+	set_sysreg_masks(kvm, CPTR_EL2, resx);
+
 	/* CNTHCTL_EL2 */
 	resx.res0 = GENMASK(63, 20);
 	resx.res1 = 0;
diff --git a/arch/arm64/kvm/sys_regs.c b/arch/arm64/kvm/sys_regs.c
index 5555e17a7710..910a4c0d6f00 100644
--- a/arch/arm64/kvm/sys_regs.c
+++ b/arch/arm64/kvm/sys_regs.c
@@ -394,6 +394,7 @@ void vcpu_write_sys_reg(struct kvm_vcpu *vcpu, u64 val, enum vcpu_sysreg reg)
 			write_sysreg_el1(val, SYS_CNTKCTL);
 			break;
 		case CPTR_EL2:
+			val = kvm_vcpu_apply_reg_masks(vcpu, CPTR_EL2, val);
 			write_sysreg_el1(val, SYS_CPACR);
 			break;
 		default:
-- 
2.56.1

