Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608259;
	b=m44aQLfzQOSqniSF1Kxxg/wWxDfoA9/3EYkSQR5hdPcTkgooYU47pmb9esRBrPJRJzfL
	 gDfMT2dogNHuxDXphYLXKh/1xNPhcHb59C00tep5LKLi33yFJUuTqABOuZ/JstParr2iK
	 Mvezvo85Azz3H0gaIqE3fhTeUOHnVC4dg/eduoWk0Qb8FqHOY3kmtLY0Tq6SAlfbPM4Ri
	 g9K/P3N2Y947FO/+CkPR4od0DVjHyNd4E9Tqr1iOy2el5upgIV+Fckdc2IX/GtECQPDwL
	 pHRxYBoVU0FtwJK6mW8dh8zQqS32CM7ULqY3kTYUdW9FadsLy82m5CYdqHPfakTYJuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608259;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=91sa+1C4zwlH4yKFYKfz20nRWRVoi75HaNH0dbGQW+g=;
	b=UHu833XrPkTNbeaWjzDDEbLrhcjwdU6fTA8cvscIsi/ENOMV0wDprBFnZUn8cthicPcT
	 spy3XYwE97hLOlnbeElLaW5Hb6PkSjx1VJaWANsiM7DsqFHxFoyhomUCeo/CrmYrvAOUN
	 nBsFw5NojvN8i3ZTTP246tKTk9QpBMzIFmscYsQURnZRUq6c/tKOrbKdL39uFDqWD15Ad
	 WEjUcHbc5wLAdJxlj08vxf6MypXAiTEwcKbA+TaBww2oIjs4k4n18bH6TXQF3YBz+jR8j
	 RCfEaPI+GhN+PIqJDIhbAb0/nyYwBnZsPolaTnFO+NLgLHTspN4DIARk/dp5XHzrWUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=KSpCUXxJ;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 08E57606A337
	for <kvmarm@lists.linux.dev>; Fri, 18 Dec 2026 15:37:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08E57606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=KSpCUXxJ
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id C224C1BA8;
	Fri, 18 Dec 2026 07:37:35 -0800 (PST)
Received: from e133894.arm.com (e133894.arm.com [10.2.80.62])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id E1ED33F9AB;
	Fri, 18 Dec 2026 07:37:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797608258; bh=coFMWYY6S9lLIfH9tBSWbK7v3F0afig8bhKnG9Yu08A=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=KSpCUXxJ5EG5yc+wl/PgH/AcqiLJ/5WMRLLYzzLF5tzw1Cz2SeGmzTd8DQJZse/Kg
	 k5yo+zShB2QlM9cC2t84vjwmGgxMs1B8jTn2H+RfvWke45f9Wg3MBAlXKR2ToyU2V5
	 7+vOOxPZbUQbIs+fPSOkehJv6tm/qmPyDGnS7+Ww=
From: Sascha Bischoff <sascha.bischoff@arm.com>
Date: Fri, 18 Dec 2026 15:36:54 +0000
Subject: [PATCH v2 04/10] KVM: arm64: gic-v5: Simplify SPI selection for
 the single virtual IRS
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
Message-Id: <20261218-kvm-vgicv5-fixes-v2-4-99358ca7fa6b@arm.com>
References: <20261218-kvm-vgicv5-fixes-v2-0-99358ca7fa6b@arm.com>
In-Reply-To: <20261218-kvm-vgicv5-fixes-v2-0-99358ca7fa6b@arm.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
Cc: Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, kvmarm@lists.linux.dev, 
 kvm@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Sascha Bischoff <sascha.bischoff@arm.com>
X-Mailer: b4 0.15.2

The virtual IRS owns every SPI and starts at ID zero. IDR5 and IDR6
therefore advertise the same count, and userspace cannot restore a
different count or a nonzero IDR7 base.

Use the local SPI count as the exclusive upper bound for SPI_SELR.
A zero count already rejects every unsigned ID. Return zero for IDR7
and validate the migration value against zero, since the base is fixed.

Signed-off-by: Sascha Bischoff <sascha.bischoff@arm.com>
---
 arch/arm64/kvm/vgic/vgic-irs-v5.c | 30 +++++++++---------------------
 include/kvm/arm_vgic.h            |  4 ----
 2 files changed, 9 insertions(+), 25 deletions(-)

diff --git a/arch/arm64/kvm/vgic/vgic-irs-v5.c b/arch/arm64/kvm/vgic/vgic-irs-v5.c
index 5c4d0a630c44a..2fee7132f8a23 100644
--- a/arch/arm64/kvm/vgic/vgic-irs-v5.c
+++ b/arch/arm64/kvm/vgic/vgic-irs-v5.c
@@ -81,8 +81,8 @@ static unsigned long vgic_v5_mmio_read_irs_misc(struct kvm_vcpu *vcpu,
 		value = FIELD_PREP(GICV5_IRS_IDR6_SPI_IRS_RANGE, irs->idr6.spi_irs_range);
 		break;
 	case GICV5_IRS_IDR7:
-		value = FIELD_PREP(GICV5_IRS_IDR7_SPI_BASE, irs->idr7.spi_base);
-		break;
+		/* The single virtual IRS owns all SPIs, starting at ID 0. */
+		return 0;
 	case GICV5_IRS_IIDR:
 		/* Revision, Variant, ProductID are implementation defined */
 		value = FIELD_PREP(GICV5_IRS_IIDR_PRODUCT_ID, PRODUCT_ID_KVM);
@@ -223,23 +223,12 @@ static void vgic_v5_mmio_write_irs_misc(struct kvm_vcpu *vcpu, gpa_t addr,
 
 static bool vgic_v5_is_spi_selr_valid(struct vgic_v5_irs *irs, u32 id)
 {
-	/* Invalid - we don't have any SPIs at all */
-	if (irs->idr5.spi_range == 0)
-		return false;
-
-	/* Invalid - we don't have any on this IRS */
-	if (irs->idr6.spi_irs_range == 0)
-		return false;
-
-	/* Invalid - ID is less than min */
-	if (id < irs->idr7.spi_base)
-		return false;
-
-	/* Invalid - ID is greater than max */
-	if (id >= (irs->idr7.spi_base + irs->idr6.spi_irs_range))
-		return false;
-
-	return true;
+	/*
+	 * The single virtual IRS owns every SPI starting at ID 0, so
+	 * the local SPI count is the exclusive upper bound. A zero
+	 * count rejects every SPI.
+	 */
+	return id < irs->idr6.spi_irs_range;
 }
 
 static unsigned long vgic_v5_mmio_read_irs_spi(struct kvm_vcpu *vcpu,
@@ -681,7 +670,7 @@ static int vgic_v5_mmio_uaccess_write_irs(struct kvm_vcpu *vcpu, gpa_t addr,
 			return -EINVAL;
 		break;
 	case GICV5_IRS_IDR7:
-		if (FIELD_GET(GICV5_IRS_IDR7_SPI_BASE, val) != irs_data->idr7.spi_base)
+		if (val & GICV5_IRS_IDR7_SPI_BASE)
 			return -EINVAL;
 		break;
 	case GICV5_IRS_IST_BASER:
@@ -1086,7 +1075,6 @@ int kvm_vgic_v5_irs_init(struct kvm *kvm, unsigned int nr_spis)
 	/* We have a single IRS, only. All SPIs reside here! */
 	irs->idr5.spi_range = nr_spis;
 	irs->idr6.spi_irs_range = nr_spis;
-	irs->idr7.spi_base = 0;
 
 	irs->cr1.sh = 0;
 	irs->cr1.oc = 0;
diff --git a/include/kvm/arm_vgic.h b/include/kvm/arm_vgic.h
index 4b2c41917b77c..71025d814c331 100644
--- a/include/kvm/arm_vgic.h
+++ b/include/kvm/arm_vgic.h
@@ -455,10 +455,6 @@ struct vgic_v5_irs {
 		u32 spi_irs_range;
 	} idr6;
 
-	struct {
-		u32 spi_base;
-	} idr7;
-
 	struct {
 		u8 sh;
 		u8 oc;

-- 
2.34.1

