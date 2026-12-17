Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797507553;
	b=wK4dWRRxc/K2oIicTS9SS0qVdr+9EaXmTUQ8z79veVgjcM9tqM5240N/VNbYFcVlYHZ6
	 GcSlk5wU+h2SjLDgsF1jkDyd2p7SM+9QuZk86IDnQatlNMdgej5Wsf5MOnSFqEL0scZv9
	 7gPuYt5I38lvHVd7GqkvJP2d3W6iXtQCpogDgQt8+zB5lfAj3m56gz8EKPYtXrw3HIzI8
	 OnQNk3SjjmX8763NQLx6AWyecTAvNis3vBAZ4HVejxHtlxZOOntlvP6EPTBloRlD1h5y5
	 /YggqNeXOyvIWGFWPp62iUZLCD4E5x2Ca2yPjL0uHsIKRrfvun8PgJ0tkOuQGC+qgCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507553;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=aT3t1k9GEuY6ZWxBp1Zn6yt0U3ZexSyxc/82HmQ3XwM=;
	b=S/3zYtSs23teLTtEEaBhsxbiDU1ziUfR3z3+husswzE3kail/PN+dOVWXlQNH0wfBYHJ
	 3kVmND0sWwUwHSkFedN8F8KbxGJ+ypqF801C7PMk04l6uSi2ctWaZnu/Aa+dpW9KtNY8F
	 3o2coAEptsahdIP717bSkd5u/l/4jTCVr1zN8QuQ5O/thQ68mPREnypb0HlfHcRCCvTs3
	 0+qxer1a5M1UjZigeCoDkCfBW2909gG2r+YfSzF3/x5Ach3YqSlH+g5WdV+JGKc5AIU98
	 iTH0yPJ2qWGxcS3W4sQTrFhc9Snytsy5aUXoS45/tFRCDcin8uUeZmOkYeAuVoMKmMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=l6dw8I2d;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2C262606A331
	for <kvmarm@lists.linux.dev>; Thu, 17 Dec 2026 11:39:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C262606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=l6dw8I2d
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id D57131575;
	Thu, 17 Dec 2026 03:39:08 -0800 (PST)
Received: from e133894.arm.com (e133894.arm.com [10.2.80.62])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 307993F86F;
	Thu, 17 Dec 2026 03:39:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797507551; bh=mYooRFjU25POsIeUqv5TMlZCCRVRZqpDy1bHnRWjtOE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=l6dw8I2dhk3Yfb3OAcIIHuSfCoj8oJoqEltQFmYRONnx7M9Y4lNBt1oKznCTdv+jD
	 dVdF2QmOK3enZaCezyMeWpVQxfAmkloxHqhUr/vgrN5f2p2oNdva7c1xMd0JLIOtj8
	 g3vbV89wtcbOlPWMQp/YjpwKVGgeZp182dx+9F1M=
From: Sascha Bischoff <sascha.bischoff@arm.com>
Date: Thu, 17 Dec 2026 11:38:28 +0000
Subject: [PATCH 01/10] KVM: arm64: gic-v5: Add a shared PA range helper
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-kvm-vgicv5-fixes-v1-1-4e187e919e8f@arm.com>
References: <20261217-kvm-vgicv5-fixes-v1-0-4e187e919e8f@arm.com>
In-Reply-To: <20261217-kvm-vgicv5-fixes-v1-0-4e187e919e8f@arm.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
Cc: Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, kvmarm@lists.linux.dev, 
 kvm@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Sascha Bischoff <sascha.bischoff@arm.com>
X-Mailer: b4 0.15.2

The virtual IRS and ITS need to express KVM's address limit in their
PA_RANGE fields. kvm_get_pa_bits() gives us a width in bits, and the
register fields use the architectural PARange encoding.

Add vgic_v5_get_pa_range() in the common GICv5 code. Start with the
52-bit encoding and step down until the encoded width fits within
KVM's limit. Both emulations can use this conversion when setting
their default range and validating values restored by userspace.

Suggested-by: Oliver Upton <oupton@kernel.org>
Signed-off-by: Sascha Bischoff <sascha.bischoff@arm.com>
Link: https://lore.kernel.org/r/auu-lARR4dQk2D3g@kernel.org
---
 arch/arm64/kvm/vgic/vgic-v5.c | 18 ++++++++++++++++++
 arch/arm64/kvm/vgic/vgic.h    |  1 +
 2 files changed, 19 insertions(+)

diff --git a/arch/arm64/kvm/vgic/vgic-v5.c b/arch/arm64/kvm/vgic/vgic-v5.c
index 91810fbd99afa..605b910e130b7 100644
--- a/arch/arm64/kvm/vgic/vgic-v5.c
+++ b/arch/arm64/kvm/vgic/vgic-v5.c
@@ -20,6 +20,24 @@
 static int vgic_v5_irs_assign_vmt(bool two_level, u8 vm_id_bits, phys_addr_t vmt_base);
 static int vgic_v5_irs_clear_vmt(void);
 
+/*
+ * kvm_get_pa_bits() returns a bit count, but the IRS and ITS PA_RANGE fields
+ * use the architectural PARange encoding (e.g. 48 bits is encoded as 5).
+ * Round down so we don't advertise a range beyond KVM's limit, and use the
+ * same limit when validating values restored by userspace.
+ */
+u8 vgic_v5_get_pa_range(struct kvm *kvm)
+{
+	u8 parange = ID_AA64MMFR0_EL1_PARANGE_52;
+	u32 pa_bits = kvm_get_pa_bits(kvm);
+
+	while (parange &&
+	       id_aa64mmfr0_parange_to_phys_shift(parange) > pa_bits)
+		parange--;
+
+	return parange;
+}
+
 /*
  * Not all PPIs are guaranteed to be implemented for GICv5. Deterermine which
  * ones are, and generate a mask.
diff --git a/arch/arm64/kvm/vgic/vgic.h b/arch/arm64/kvm/vgic/vgic.h
index 71c481ddd98d6..6100687a8e561 100644
--- a/arch/arm64/kvm/vgic/vgic.h
+++ b/arch/arm64/kvm/vgic/vgic.h
@@ -383,6 +383,7 @@ void vgic_debug_init(struct kvm *kvm);
 void vgic_debug_destroy(struct kvm *kvm);
 
 int vgic_v5_probe(const struct gic_kvm_info *info);
+u8 vgic_v5_get_pa_range(struct kvm *kvm);
 void vgic_v5_reset(struct kvm_vcpu *vcpu);
 int vgic_v5_init(struct kvm *kvm);
 int kvm_vgic_v5_irs_init(struct kvm *kvm, unsigned int nr_spis);

-- 
2.34.1

