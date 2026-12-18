Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608266;
	b=45Z5h6LWAO7FAy69tbX+diYPzCXq2v91smHcljnbjQ9c+HVWXCOAWC0/Bk5/cC6y1kEo
	 Cy2u4K1JLU8de2LjGCXXKhE3AQHrRg7j+Cj3dzVSPxoD6MEHAFCTGQm7uRs5RWA2tvqzt
	 EVxgETl+e3s76w4zMY/42TAlzolIBRS9/qnMti8MkenDlxL4v3X0LZHj9s8siT7h2YdAq
	 k7ZThEBYu85ss1B/VUz8PsnLnPMd+BE9rO3PstyrLmRnYfVFZHFTtTDeiPYVfZMH3EbIT
	 hKa5BxhteqmNF6546VUmymzlWaQvrptQDYaUIEYWdj+KI2D5+lR/jpbgHMQ+ET3ACeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608266;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=WMfy+HCRRi0oEN5D8VGJQtpD/kYqIHtRtBcO3Rmvuv4=;
	b=J/9jMxei8k/mnN2i6B/rgy6B4d8yIgxcTTfw+Zc9loshQ21ZOnT+5k2AwDS2XzVSclAA
	 Q6D0z0QpChxzdJ/7ZTeuKmH0etuEa+49YYd3CZIFW4yBkVeIxIUQjRvj5T/ryDaJSBDPs
	 6GhW2zFiTLgNrVbWdIG5cCaTYasODEai8Ee/GuaYQ4TR60KYmJffC6Nkwh2kUre5vgaLO
	 cO29SuHZeI96AAl54dz8KPAftATlGC3pw1KQ4G29xwTpF1q4Br+oIYnLf/TIepIbF8Z//
	 zxmOGXP2UfhE2upS8Muuvo0Qm7oXtzXs+OCiDP7kHc/NhrkoBXaJowkpDX2dplzPbSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=kI+wdQeQ;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D907A606A337
	for <kvmarm@lists.linux.dev>; Fri, 18 Dec 2026 15:37:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D907A606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=kI+wdQeQ
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 99B321476;
	Fri, 18 Dec 2026 07:37:41 -0800 (PST)
Received: from e133894.arm.com (e133894.arm.com [10.2.80.62])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 97A603F86F;
	Fri, 18 Dec 2026 07:37:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797608264; bh=w3uORM9uukDHwhxsiGu/QTyGaC55oxbVvPtIDKwGxzk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=kI+wdQeQntta8N0iCWq8IQvHAZJwBKAnDlfY5RusMeQ0N8F29thf37qZxfRRj8W3g
	 JDHyjQUs8q6pHgdAuGvXKjB3qyHgRlizxSvjWlcGMHYT0OqxrJmypvkU0N+sHq4Ym6
	 eh37rZcLR0oyi7cdOwr6MNRLxXDCIMP4EMA2jQ4s=
From: Sascha Bischoff <sascha.bischoff@arm.com>
Date: Fri, 18 Dec 2026 15:36:57 +0000
Subject: [PATCH v2 07/10] KVM: arm64: gic-v5: Store encoded IRS register
 values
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
Message-Id: <20261218-kvm-vgicv5-fixes-v2-7-99358ca7fa6b@arm.com>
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

We unpack the virtual IRS register values on writes and build them
back up on reads. For a split IRS_IST_BASER write we also have to
rebuild the old value before we can merge in the half being written.

Keep the masked register values in their architectural encoding and
extract fields where the emulation needs them. This lets the BASER
handlers use the existing VGIC helpers for split accesses. It also
lets userspace restore compare the masked IST_BASER and IST_CFGR
values directly with the configuration of an allocated IST.

Keep deriving the PE count, IAFFID width and selector status from
the current VGIC state.

Signed-off-by: Sascha Bischoff <sascha.bischoff@arm.com>
---
 arch/arm64/kvm/vgic/vgic-irs-v5.c    | 341 +++++++++++------------------------
 arch/arm64/kvm/vgic/vgic-v5-tables.c |   7 +-
 include/kvm/arm_vgic.h               |  78 ++------
 3 files changed, 123 insertions(+), 303 deletions(-)

diff --git a/arch/arm64/kvm/vgic/vgic-irs-v5.c b/arch/arm64/kvm/vgic/vgic-irs-v5.c
index 3f8d1bd0e6848..b288d845d1e7d 100644
--- a/arch/arm64/kvm/vgic/vgic-irs-v5.c
+++ b/arch/arm64/kvm/vgic/vgic-irs-v5.c
@@ -16,6 +16,24 @@
 #include "vgic-mmio.h"
 #include "vgic-v5-tables.h"
 
+#define VIRS_V5_IDR0_MASK	(GICV5_IRS_IDR0_INT_DOM | GICV5_IRS_IDR0_PA_RANGE | \
+				 GICV5_IRS_IDR0_IRSID)
+#define VIRS_V5_IDR2_MASK	(GICV5_IRS_IDR2_IST_L2SZ | \
+				 GICV5_IRS_IDR2_MIN_LPI_ID_BITS | \
+				 GICV5_IRS_IDR2_LPI | GICV5_IRS_IDR2_ID_BITS)
+#define VIRS_V5_CR1_MASK	(GICV5_IRS_CR1_SH | GICV5_IRS_CR1_OC | \
+				 GICV5_IRS_CR1_IC | GICV5_IRS_CR1_IST_RA | \
+				 GICV5_IRS_CR1_IST_WA | GICV5_IRS_CR1_VMT_RA | \
+				 GICV5_IRS_CR1_VPET_RA | GICV5_IRS_CR1_VMD_RA | \
+				 GICV5_IRS_CR1_VMD_WA | GICV5_IRS_CR1_VPED_RA | \
+				 GICV5_IRS_CR1_VPED_WA)
+#define VIRS_V5_IST_CFGR_MASK	(GICV5_IRS_IST_CFGR_STRUCTURE | \
+				 GICV5_IRS_IST_CFGR_ISTSZ | \
+				 GICV5_IRS_IST_CFGR_L2SZ | \
+				 GICV5_IRS_IST_CFGR_LPI_ID_BITS)
+#define VIRS_V5_IST_BASER_MASK	(GICV5_IRS_IST_BASER_ADDR_MASK | \
+				 GICV5_IRS_IST_BASER_VALID)
+
 #define irs_caps kvm_vgic_global_state.vgic_v5_irs_caps
 
 static struct vgic_dist *vgic_v5_get_vgic(struct kvm_vcpu *vcpu)
@@ -39,47 +57,20 @@ static unsigned long vgic_v5_mmio_read_irs_misc(struct kvm_vcpu *vcpu,
 
 	switch (offset) {
 	case GICV5_IRS_IDR0:
-		value = FIELD_PREP(GICV5_IRS_IDR0_INT_DOM, irs->idr0.domain);
-		value |= FIELD_PREP(GICV5_IRS_IDR0_PA_RANGE, irs->idr0.pa_range);
-		if (irs->idr0.virt)
-			value |= GICV5_IRS_IDR0_VIRT;
-		if (irs->idr0.setlpi)
-			value |= GICV5_IRS_IDR0_SETLPI;
-		if (irs->idr0.mec)
-			value |= GICV5_IRS_IDR0_MEC;
-		if (irs->idr0.mpam)
-			value |= GICV5_IRS_IDR0_MPAM;
-		if (irs->idr0.swe)
-			value |= GICV5_IRS_IDR0_SWE;
-		value |= FIELD_PREP(GICV5_IRS_IDR0_IRSID, irs->idr0.irs_id);
-		break;
+		return irs->idr0;
 	case GICV5_IRS_IDR1:
 		value = FIELD_PREP(GICV5_IRS_IDR1_PE_CNT,
 				   atomic_read(&vcpu->kvm->online_vcpus));
-		/*
-		 * IRS_IDR1 encodes IAFFID_BITS as N - 1.
-		 */
+		/* IRS_IDR1 encodes IAFFID_BITS as N - 1. */
 		vpe_id_bits = vgic_v5_vmte_vpe_id_bits(vcpu);
 		value |= FIELD_PREP(GICV5_IRS_IDR1_IAFFID_BITS, vpe_id_bits - 1);
-		value |= FIELD_PREP(GICV5_IRS_IDR1_PRIORITY_BITS, irs->idr1.priority_bits);
-		break;
+		return value | irs->idr1;
 	case GICV5_IRS_IDR2:
-		value = FIELD_PREP(GICV5_IRS_IDR2_ISTMD_SZ, irs->idr2.istmd_sz);
-		if (irs->idr2.istmd)
-			value |= GICV5_IRS_IDR2_ISTMD;
-		value |= FIELD_PREP(GICV5_IRS_IDR2_IST_L2SZ, irs->idr2.ist_l2sz);
-		if (irs->idr2.ist_levels)
-			value |= GICV5_IRS_IDR2_IST_LEVELS;
-		value |= FIELD_PREP(GICV5_IRS_IDR2_MIN_LPI_ID_BITS, irs->idr2.min_lpi_id_bits);
-		value |= GICV5_IRS_IDR2_LPI;
-		value |= FIELD_PREP(GICV5_IRS_IDR2_ID_BITS, irs->idr2.id_bits);
-		break;
+		return irs->idr2;
 	case GICV5_IRS_IDR5:
-		value = FIELD_PREP(GICV5_IRS_IDR5_SPI_RANGE, irs->idr5.spi_range);
-		break;
+		return irs->idr5;
 	case GICV5_IRS_IDR6:
-		value = FIELD_PREP(GICV5_IRS_IDR6_SPI_IRS_RANGE, irs->idr6.spi_irs_range);
-		break;
+		return irs->idr6;
 	case GICV5_IRS_IDR7:
 		/* The single virtual IRS owns all SPIs, starting at ID 0. */
 		return 0;
@@ -108,46 +99,27 @@ static unsigned long vgic_v5_mmio_read_irs_misc(struct kvm_vcpu *vcpu,
 			value |= GICV5_IRS_CR0_IRSEN;
 		break;
 	case GICV5_IRS_CR1:
-		if (irs->cr1.vped_wa)
-			value |= GICV5_IRS_CR1_VPED_WA;
-		if (irs->cr1.vped_ra)
-			value |= GICV5_IRS_CR1_VPED_RA;
-		if (irs->cr1.vmd_wa)
-			value |= GICV5_IRS_CR1_VMD_WA;
-		if (irs->cr1.vmd_ra)
-			value |= GICV5_IRS_CR1_VMD_RA;
-		if (irs->cr1.vpet_ra)
-			value |= GICV5_IRS_CR1_VPET_RA;
-		if (irs->cr1.vmt_ra)
-			value |= GICV5_IRS_CR1_VMT_RA;
-		if (irs->cr1.ist_wa)
-			value |= GICV5_IRS_CR1_IST_WA;
-		if (irs->cr1.ist_ra)
-			value |= GICV5_IRS_CR1_IST_RA;
-		value |= FIELD_PREP(GICV5_IRS_CR1_IC, irs->cr1.ic);
-		value |= FIELD_PREP(GICV5_IRS_CR1_OC, irs->cr1.oc);
-		value |= FIELD_PREP(GICV5_IRS_CR1_SH, irs->cr1.sh);
-		break;
+		return READ_ONCE(irs->cr1);
 	case GICV5_IRS_SYNC_STATUSR:
 		value = GICV5_IRS_SYNC_STATUSR_IDLE;
 		break;
 	case GICV5_IRS_PE_SELR:
-		value = FIELD_PREP(GICV5_IRS_PE_SELR_IAFFID,
-				   READ_ONCE(irs->pe_selr.iaffid));
-		break;
-	case GICV5_IRS_PE_STATUSR:
+		return READ_ONCE(irs->pe_selr);
+	case GICV5_IRS_PE_STATUSR: {
+		u32 iaffid = FIELD_GET(GICV5_IRS_PE_SELR_IAFFID,
+				      READ_ONCE(irs->pe_selr));
+
 		/* We assume that the PE is Online if present. Always IDLE too */
 		value = GICV5_IRS_PE_STATUSR_IDLE;
 
 		/* Set ONLINE and V if IAFFID selects a present PE */
-		if (kvm_get_vcpu_by_id(vcpu->kvm,
-				       READ_ONCE(irs->pe_selr.iaffid))) {
-			value |= GICV5_IRS_PE_STATUSR_ONLINE;
-			value |= GICV5_IRS_PE_STATUSR_V;
-		}
+		if (kvm_get_vcpu_by_id(vcpu->kvm, iaffid))
+			value |= GICV5_IRS_PE_STATUSR_ONLINE | GICV5_IRS_PE_STATUSR_V;
 		break;
+	}
 	case GICV5_IRS_PE_CR0: {
-		u32 iaffid = READ_ONCE(irs->pe_selr.iaffid);
+		u32 iaffid = FIELD_GET(GICV5_IRS_PE_SELR_IAFFID,
+				      READ_ONCE(irs->pe_selr));
 
 		/*
 		 * Make sure that we are doing something reasonable first.
@@ -191,21 +163,10 @@ static void vgic_v5_mmio_write_irs_misc(struct kvm_vcpu *vcpu, gpa_t addr,
 		}
 		return;
 	case GICV5_IRS_CR1:
-		irs->cr1.sh = FIELD_GET(GICV5_IRS_CR1_SH, val);
-		irs->cr1.oc = FIELD_GET(GICV5_IRS_CR1_OC, val);
-		irs->cr1.ic = FIELD_GET(GICV5_IRS_CR1_IC, val);
-		irs->cr1.ist_ra = !!(val & GICV5_IRS_CR1_IST_RA);
-		irs->cr1.ist_wa = !!(val & GICV5_IRS_CR1_IST_WA);
-		irs->cr1.vmt_ra = !!(val & GICV5_IRS_CR1_VMT_RA);
-		irs->cr1.vpet_ra = !!(val & GICV5_IRS_CR1_VPET_RA);
-		irs->cr1.vmd_ra = !!(val & GICV5_IRS_CR1_VMD_RA);
-		irs->cr1.vmd_wa = !!(val & GICV5_IRS_CR1_VMD_WA);
-		irs->cr1.vped_ra = !!(val & GICV5_IRS_CR1_VPED_RA);
-		irs->cr1.vped_wa = !!(val & GICV5_IRS_CR1_VPED_WA);
+		WRITE_ONCE(irs->cr1, val & VIRS_V5_CR1_MASK);
 		return;
 	case GICV5_IRS_PE_SELR:
-		WRITE_ONCE(irs->pe_selr.iaffid,
-			   FIELD_GET(GICV5_IRS_PE_SELR_IAFFID, val));
+		WRITE_ONCE(irs->pe_selr, val & GICV5_IRS_PE_SELR_IAFFID);
 		return;
 	case GICV5_IRS_PE_CR0:
 		/*
@@ -228,7 +189,7 @@ static bool vgic_v5_is_spi_selr_valid(struct vgic_v5_irs *irs, u32 id)
 	 * the local SPI count is the exclusive upper bound. A zero
 	 * count rejects every SPI.
 	 */
-	return id < irs->idr6.spi_irs_range;
+	return id < FIELD_GET(GICV5_IRS_IDR6_SPI_IRS_RANGE, irs->idr6);
 }
 
 static unsigned long vgic_v5_mmio_read_irs_spi(struct kvm_vcpu *vcpu,
@@ -241,21 +202,22 @@ static unsigned long vgic_v5_mmio_read_irs_spi(struct kvm_vcpu *vcpu,
 
 	switch (offset) {
 	case GICV5_IRS_SPI_SELR:
-		/* Return whatever was last written */
-		value = FIELD_PREP(GICV5_IRS_SPI_SELR_ID, READ_ONCE(irs->spi_selr.id));
-		break;
-	case GICV5_IRS_SPI_STATUSR:
+		return READ_ONCE(irs->spi_selr);
+	case GICV5_IRS_SPI_STATUSR: {
+		u32 id = FIELD_GET(GICV5_IRS_SPI_SELR_ID, READ_ONCE(irs->spi_selr));
+
 		/* We assume that we can always claim to be idle */
 		value = GICV5_IRS_SPI_STATUSR_IDLE;
-		if (vgic_v5_is_spi_selr_valid(irs, READ_ONCE(irs->spi_selr.id)))
+		if (vgic_v5_is_spi_selr_valid(irs, id))
 			value |= GICV5_IRS_SPI_STATUSR_V;
 		break;
+	}
 	case GICV5_IRS_SPI_DOMAINR:
 		value = FIELD_PREP(GICV5_IRS_SPI_DOMAINR_DOMAIN,
 				   GICV5_IRS_SPI_DOMAINR_DOMAIN_NON_SECURE);
 		break;
 	case GICV5_IRS_SPI_CFGR: {
-		u32 id = READ_ONCE(irs->spi_selr.id);
+		u32 id = FIELD_GET(GICV5_IRS_SPI_SELR_ID, READ_ONCE(irs->spi_selr));
 
 		if (!vgic_v5_is_spi_selr_valid(irs, id)) {
 			/* Fault with IRS_SPI_SELR; return 0*/
@@ -295,11 +257,10 @@ static void vgic_v5_mmio_write_irs_spi(struct kvm_vcpu *vcpu, gpa_t addr,
 
 	switch (offset) {
 	case GICV5_IRS_SPI_SELR:
-		WRITE_ONCE(irs->spi_selr.id,
-			   FIELD_GET(GICV5_IRS_SPI_SELR_ID, val));
+		WRITE_ONCE(irs->spi_selr, val & GICV5_IRS_SPI_SELR_ID);
 		return;
 	case GICV5_IRS_SPI_CFGR: {
-		u32 id = READ_ONCE(irs->spi_selr.id);
+		u32 id = FIELD_GET(GICV5_IRS_SPI_SELR_ID, READ_ONCE(irs->spi_selr));
 
 		if (!vgic_v5_is_spi_selr_valid(irs, id))
 			return;
@@ -334,41 +295,19 @@ static void vgic_v5_mmio_write_irs_spi(struct kvm_vcpu *vcpu, gpa_t addr,
 
 static bool vgic_v5_ist_cfgr_valid(struct vgic_v5_irs *irs)
 {
-	unsigned int lpi_id_bits = irs->ist_cfgr.lpi_id_bits;
+	u32 cfgr = irs->ist_cfgr;
+	unsigned int lpi_id_bits;
+	u32 idr2 = irs->idr2;
 
-	if (lpi_id_bits < irs->idr2.min_lpi_id_bits ||
-	    lpi_id_bits > irs->idr2.id_bits)
+	lpi_id_bits = FIELD_GET(GICV5_IRS_IST_CFGR_LPI_ID_BITS, cfgr);
+	if (lpi_id_bits < FIELD_GET(GICV5_IRS_IDR2_MIN_LPI_ID_BITS, idr2) ||
+	    lpi_id_bits > FIELD_GET(GICV5_IRS_IDR2_ID_BITS, idr2))
 		return false;
 
 	/* IDR2 advertises only linear ISTs without metadata. */
-	return irs->ist_cfgr.istsz == GICV5_IRS_IST_CFGR_ISTSZ_4 &&
-	       !irs->ist_cfgr.structure;
-}
-
-static u64 vgic_v5_read_irs_ist_baser(struct vgic_v5_irs *irs)
-{
-	u64 value;
-
-	value = FIELD_PREP(GICV5_IRS_IST_BASER_ADDR_MASK,
-			   irs->ist_baser.addr >> GICV5_IRS_IST_BASER_ADDR_SHIFT);
-	if (irs->ist_baser.valid)
-		value |= GICV5_IRS_IST_BASER_VALID;
-
-	return value;
-}
-
-static bool vgic_v5_ist_cfgr_matches(const struct vgic_v5_irs *irs,
-				     unsigned long val)
-{
-	u8 lpi_id_bits = FIELD_GET(GICV5_IRS_IST_CFGR_LPI_ID_BITS, val);
-	u8 l2sz = FIELD_GET(GICV5_IRS_IST_CFGR_L2SZ, val);
-	u8 istsz = FIELD_GET(GICV5_IRS_IST_CFGR_ISTSZ, val);
-	bool structure = !!(val & GICV5_IRS_IST_CFGR_STRUCTURE);
-
-	return irs->ist_cfgr.lpi_id_bits == lpi_id_bits &&
-	       irs->ist_cfgr.l2sz == l2sz &&
-	       irs->ist_cfgr.istsz == istsz &&
-	       irs->ist_cfgr.structure == structure;
+	return FIELD_GET(GICV5_IRS_IST_CFGR_ISTSZ, cfgr) ==
+	       GICV5_IRS_IST_CFGR_ISTSZ_4 &&
+	       !(cfgr & GICV5_IRS_IST_CFGR_STRUCTURE);
 }
 
 static unsigned long vgic_v5_mmio_read_irs_ist(struct kvm_vcpu *vcpu,
@@ -376,66 +315,42 @@ static unsigned long vgic_v5_mmio_read_irs_ist(struct kvm_vcpu *vcpu,
 {
 	struct vgic_v5_irs *irs = vgic_v5_get_irs(vcpu);
 	const size_t offset = addr & (SZ_64K - 1);
-	u64 value = 0;
 
 	switch (offset) {
 	case GICV5_IRS_IST_STATUSR:
 		return GICV5_IRS_IST_STATUSR_IDLE;
 	case GICV5_IRS_IST_CFGR:
-		if (irs->ist_cfgr.structure)
-			value |= GICV5_IRS_IST_CFGR_STRUCTURE;
-		value |= FIELD_PREP(GICV5_IRS_IST_CFGR_ISTSZ, irs->ist_cfgr.istsz);
-		value |= FIELD_PREP(GICV5_IRS_IST_CFGR_L2SZ, irs->ist_cfgr.l2sz);
-		value |= FIELD_PREP(GICV5_IRS_IST_CFGR_LPI_ID_BITS, irs->ist_cfgr.lpi_id_bits);
-		break;
+		return irs->ist_cfgr;
 	case GICV5_IRS_IST_BASER:
 	case GICV5_IRS_IST_BASER + 4:
-		value = vgic_v5_read_irs_ist_baser(irs);
-		return extract_bytes(value, offset & 7, len);
+		return extract_bytes(irs->ist_baser, offset & 7, len);
 	default:
 		return 0;
 	}
-
-	return value;
-}
-
-static bool vgic_v5_ist_baser_matches(const struct vgic_v5_irs *irs,
-				      unsigned long val)
-{
-	u64 addr = FIELD_GET(GICV5_IRS_IST_BASER_ADDR_MASK, val)
-		   << GICV5_IRS_IST_BASER_ADDR_SHIFT;
-	bool valid = !!(val & GICV5_IRS_IST_BASER_VALID);
-
-	return irs->ist_baser.addr == addr && irs->ist_baser.valid == valid;
-}
-
-static void vgic_v5_update_irs_ist_baser(struct vgic_v5_irs *irs,
-					 unsigned long val)
-{
-	irs->ist_baser.valid = !!(val & GICV5_IRS_IST_BASER_VALID);
-	irs->ist_baser.addr = FIELD_GET(GICV5_IRS_IST_BASER_ADDR_MASK, val)
-		<< GICV5_IRS_IST_BASER_ADDR_SHIFT;
 }
 
 static int vgic_v5_write_irs_ist_baser(struct kvm_vcpu *vcpu, unsigned long val)
 {
 	struct vgic_v5_irs *irs = vgic_v5_get_irs(vcpu);
 	enum gicv5_vcpu_cmd cmd = LPI_VIST_MAKE_INVALID;
-	bool valid = !!(val & GICV5_IRS_IST_BASER_VALID);
+	bool was_valid = irs->ist_baser & GICV5_IRS_IST_BASER_VALID;
+	bool valid = val & GICV5_IRS_IST_BASER_VALID;
 	int rc;
 
+	val &= VIRS_V5_IST_BASER_MASK;
+
 	/* The address cannot be changed while the IST is valid. */
-	if (irs->ist_baser.valid && valid)
+	if (was_valid && valid)
 		return 0;
 
 	/* Valid -> Invalid */
-	if (irs->ist_baser.valid && !valid) {
+	if (was_valid && !valid) {
 		/* Make the LPI IST invalid and then ... */
 		rc = irq_set_vcpu_affinity(vgic_v5_vpe_db(vcpu), &cmd);
 		if (rc)
 			return rc;
 
-		vgic_v5_update_irs_ist_baser(irs, val);
+		irs->ist_baser = val;
 
 		/*
 		 * ... reflect that in the emulated BASER before freeing the
@@ -443,17 +358,19 @@ static int vgic_v5_write_irs_ist_baser(struct kvm_vcpu *vcpu, unsigned long val)
 		 * still matches the hardware state.
 		 */
 		return vgic_v5_lpi_ist_free(vcpu->kvm);
-	} else if (!irs->ist_baser.valid && valid) { /* Invalid -> Valid */
+	} else if (!was_valid && valid) { /* Invalid -> Valid */
 		if (!vgic_v5_ist_cfgr_valid(irs))
 			return -EINVAL;
 
-		rc = vgic_v5_lpi_ist_alloc(vcpu->kvm, irs->ist_cfgr.lpi_id_bits);
+		rc = vgic_v5_lpi_ist_alloc(vcpu->kvm,
+					   FIELD_GET(GICV5_IRS_IST_CFGR_LPI_ID_BITS,
+						     irs->ist_cfgr));
 		if (rc)
 			return rc;
 	}
 
 	/* Now that we've handled the edges, update the valid bit and addr */
-	vgic_v5_update_irs_ist_baser(irs, val);
+	irs->ist_baser = val;
 
 	return 0;
 }
@@ -467,13 +384,10 @@ static void vgic_v5_mmio_write_irs_ist(struct kvm_vcpu *vcpu, gpa_t addr,
 	switch (offset) {
 	case GICV5_IRS_IST_CFGR:
 		scoped_guard(mutex, &vcpu->kvm->arch.config_lock) {
-			if (irs->ist_baser.valid)
+			if (irs->ist_baser & GICV5_IRS_IST_BASER_VALID)
 				return;
 
-			irs->ist_cfgr.lpi_id_bits = FIELD_GET(GICV5_IRS_IST_CFGR_LPI_ID_BITS, val);
-			irs->ist_cfgr.l2sz = FIELD_GET(GICV5_IRS_IST_CFGR_L2SZ, val);
-			irs->ist_cfgr.istsz = FIELD_GET(GICV5_IRS_IST_CFGR_ISTSZ, val);
-			irs->ist_cfgr.structure = !!(val & GICV5_IRS_IST_CFGR_STRUCTURE);
+			irs->ist_cfgr = val & VIRS_V5_IST_CFGR_MASK;
 		}
 		return;
 	case GICV5_IRS_IST_BASER:
@@ -481,8 +395,7 @@ static void vgic_v5_mmio_write_irs_ist(struct kvm_vcpu *vcpu, gpa_t addr,
 		scoped_guard(mutex, &vcpu->kvm->arch.config_lock) {
 			u64 baser;
 
-			baser = update_64bit_reg(vgic_v5_read_irs_ist_baser(irs),
-						 offset & 4, len, val);
+			baser = update_64bit_reg(irs->ist_baser, offset & 4, len, val);
 			vgic_v5_write_irs_ist_baser(vcpu, baser);
 		}
 		return;
@@ -581,14 +494,7 @@ static int vgic_v5_mmio_uaccess_write_irs(struct kvm_vcpu *vcpu, gpa_t addr,
 		    vgic_v5_get_pa_range(vcpu->kvm))
 			return -EINVAL;
 
-		irs_data->idr0.domain = FIELD_GET(GICV5_IRS_IDR0_INT_DOM, val);
-		irs_data->idr0.pa_range = FIELD_GET(GICV5_IRS_IDR0_PA_RANGE, val);
-		irs_data->idr0.virt = !!(val & GICV5_IRS_IDR0_VIRT);
-		irs_data->idr0.setlpi = !!(val & GICV5_IRS_IDR0_SETLPI);
-		irs_data->idr0.mec = !!(val & GICV5_IRS_IDR0_MEC);
-		irs_data->idr0.mpam = !!(val & GICV5_IRS_IDR0_MPAM);
-		irs_data->idr0.swe = !!(val & GICV5_IRS_IDR0_SWE);
-		irs_data->idr0.irs_id = FIELD_GET(GICV5_IRS_IDR0_IRSID, val);
+		irs_data->idr0 = val & VIRS_V5_IDR0_MASK;
 		break;
 	case GICV5_IRS_IDR1: {
 		unsigned int iaffid_bits, priority_bits;
@@ -606,7 +512,7 @@ static int vgic_v5_mmio_uaccess_write_irs(struct kvm_vcpu *vcpu, gpa_t addr,
 		if (priority_bits > gicv5_global_data.irs_pri_bits - 1)
 			return -EINVAL;
 
-		irs_data->idr1.priority_bits = priority_bits;
+		irs_data->idr1 = val & GICV5_IRS_IDR1_PRIORITY_BITS;
 		break;
 	}
 	case GICV5_IRS_IDR2:
@@ -640,19 +546,14 @@ static int vgic_v5_mmio_uaccess_write_irs(struct kvm_vcpu *vcpu, gpa_t addr,
 		    FIELD_GET(GICV5_IRS_IDR2_ID_BITS, val))
 			return -EINVAL;
 
-		irs_data->idr2.istmd_sz = FIELD_GET(GICV5_IRS_IDR2_ISTMD_SZ, val);
-		irs_data->idr2.istmd = !!(val & GICV5_IRS_IDR2_ISTMD);
-		irs_data->idr2.ist_l2sz = FIELD_GET(GICV5_IRS_IDR2_IST_L2SZ, val);
-		irs_data->idr2.ist_levels = !!(val & GICV5_IRS_IDR2_IST_LEVELS);
-		irs_data->idr2.min_lpi_id_bits = FIELD_GET(GICV5_IRS_IDR2_MIN_LPI_ID_BITS, val);
-		irs_data->idr2.id_bits = FIELD_GET(GICV5_IRS_IDR2_ID_BITS, val);
+		irs_data->idr2 = val & VIRS_V5_IDR2_MASK;
 		break;
 	case GICV5_IRS_IDR5:
-		if (FIELD_GET(GICV5_IRS_IDR5_SPI_RANGE, val) != irs_data->idr5.spi_range)
+		if ((val & GICV5_IRS_IDR5_SPI_RANGE) != irs_data->idr5)
 			return -EINVAL;
 		break;
 	case GICV5_IRS_IDR6:
-		if (FIELD_GET(GICV5_IRS_IDR6_SPI_IRS_RANGE, val) != irs_data->idr6.spi_irs_range)
+		if ((val & GICV5_IRS_IDR6_SPI_IRS_RANGE) != irs_data->idr6)
 			return -EINVAL;
 		break;
 	case GICV5_IRS_IDR7:
@@ -660,31 +561,32 @@ static int vgic_v5_mmio_uaccess_write_irs(struct kvm_vcpu *vcpu, gpa_t addr,
 			return -EINVAL;
 		break;
 	case GICV5_IRS_IST_BASER:
+		val &= VIRS_V5_IST_BASER_MASK;
+
 		ret = vgic_v5_lpi_ist_exists(vcpu->kvm);
 		if (ret < 0)
 			return ret;
 
-		if (ret && !vgic_v5_ist_baser_matches(irs_data, val))
+		if (ret && irs_data->ist_baser != val)
 			return -EINVAL;
 
-		if (!irs_data->ist_baser.valid &&
+		if (!(irs_data->ist_baser & GICV5_IRS_IST_BASER_VALID) &&
 		    (val & GICV5_IRS_IST_BASER_VALID))
 			irs_data->lpi_ist_restore_pending = true;
 
-		vgic_v5_update_irs_ist_baser(irs_data, val);
+		irs_data->ist_baser = val;
 		break;
 	case GICV5_IRS_IST_CFGR:
+		val &= VIRS_V5_IST_CFGR_MASK;
+
 		ret = vgic_v5_lpi_ist_exists(vcpu->kvm);
 		if (ret < 0)
 			return ret;
 
-		if (ret && !vgic_v5_ist_cfgr_matches(irs_data, val))
+		if (ret && irs_data->ist_cfgr != val)
 			return -EINVAL;
 
-		irs_data->ist_cfgr.lpi_id_bits = FIELD_GET(GICV5_IRS_IST_CFGR_LPI_ID_BITS, val);
-		irs_data->ist_cfgr.l2sz = FIELD_GET(GICV5_IRS_IST_CFGR_L2SZ, val);
-		irs_data->ist_cfgr.istsz = FIELD_GET(GICV5_IRS_IST_CFGR_ISTSZ, val);
-		irs_data->ist_cfgr.structure = !!(val & GICV5_IRS_IST_CFGR_STRUCTURE);
+		irs_data->ist_cfgr = val;
 		break;
 	case GICV5_IRS_CR0:
 		vgic->enabled = !!(val & GICV5_IRS_CR0_IRSEN);
@@ -993,18 +895,10 @@ int kvm_vgic_v5_irs_init(struct kvm *kvm, unsigned int nr_spis)
 
 	/* Set sane initial state for the IRS MMIO registers */
 
-	irs->idr0.domain = GICV5_IRS_IDR0_INT_DOM_NON_SECURE;
-
-	irs->idr0.pa_range = vgic_v5_get_pa_range(kvm);
-
-	irs->idr0.virt = 0;
-	irs->idr0.setlpi = 0;
-	irs->idr0.mec = 0;
-	irs->idr0.mpam = 0;
-	irs->idr0.swe = 0;
-	irs->idr0.irs_id = 0;
-
-	irs->idr1.priority_bits = gicv5_global_data.irs_pri_bits - 1;
+	irs->idr0 = FIELD_PREP(GICV5_IRS_IDR0_INT_DOM, GICV5_IRS_IDR0_INT_DOM_NON_SECURE) |
+		    FIELD_PREP(GICV5_IRS_IDR0_PA_RANGE, vgic_v5_get_pa_range(kvm));
+	irs->idr1 = FIELD_PREP(GICV5_IRS_IDR1_PRIORITY_BITS,
+			       gicv5_global_data.irs_pri_bits - 1);
 
 	/*
 	 * Support 16-bits of ID space for the IRS. This should be sufficient
@@ -1020,42 +914,23 @@ int kvm_vgic_v5_irs_init(struct kvm *kvm, unsigned int nr_spis)
 		pr_warn_ratelimited("Host IRS supports fewer than 16 ID bits for ISTs (%u)\n",
 				    vgic_v5_irs_ist_id_bits(&irs_caps));
 
-	irs->idr2.id_bits = min(16, vgic_v5_irs_ist_id_bits(&irs_caps));
-	irs->idr2.min_lpi_id_bits = vgic_v5_irs_min_lpi_id_bits(&irs_caps);
-
-	/* Only allow the guest to create Linear ISTs - simplifies Save/Restore */
-	irs->idr2.ist_levels = 0;
-	irs->idr2.ist_l2sz = GICV5_IRS_IST_CFGR_L2SZ_4K;
-	irs->idr2.istmd = 0;
-	irs->idr2.istmd_sz = 0;
+	/* Only advertise linear ISTs without metadata. */
+	irs->idr2 = GICV5_IRS_IDR2_LPI |
+		    FIELD_PREP(GICV5_IRS_IDR2_ID_BITS,
+			       min(16, vgic_v5_irs_ist_id_bits(&irs_caps))) |
+		    FIELD_PREP(GICV5_IRS_IDR2_MIN_LPI_ID_BITS,
+			       vgic_v5_irs_min_lpi_id_bits(&irs_caps)) |
+		    FIELD_PREP(GICV5_IRS_IDR2_IST_L2SZ, GICV5_IRS_IST_CFGR_L2SZ_4K);
 
 	/* We have a single IRS, only. All SPIs reside here! */
-	irs->idr5.spi_range = nr_spis;
-	irs->idr6.spi_irs_range = nr_spis;
-
-	irs->cr1.sh = 0;
-	irs->cr1.oc = 0;
-	irs->cr1.ic = 0;
-	irs->cr1.ist_ra = 0;
-	irs->cr1.ist_wa = 0;
-	irs->cr1.vmt_ra = 0;
-	irs->cr1.vpet_ra = 0;
-	irs->cr1.vmd_ra = 0;
-	irs->cr1.vmd_wa = 0;
-	irs->cr1.vped_ra = 0;
-	irs->cr1.vped_wa = 0;
-
-	irs->spi_selr.id = -1;
-
-	irs->pe_selr.iaffid = -1;
-
-	irs->ist_cfgr.lpi_id_bits = 0;
-	irs->ist_cfgr.l2sz = 0;
-	irs->ist_cfgr.istsz = 0;
-	irs->ist_cfgr.structure = 0;
-
-	irs->ist_baser.valid = 0;
-	irs->ist_baser.addr = 0;
+	irs->idr5 = FIELD_PREP(GICV5_IRS_IDR5_SPI_RANGE, nr_spis);
+	irs->idr6 = FIELD_PREP(GICV5_IRS_IDR6_SPI_IRS_RANGE, nr_spis);
+
+	irs->cr1 = 0;
+	irs->spi_selr = GICV5_IRS_SPI_SELR_ID;
+	irs->pe_selr = GICV5_IRS_PE_SELR_IAFFID;
+	irs->ist_cfgr = 0;
+	irs->ist_baser = 0;
 	irs->lpi_ist_restore_pending = false;
 
 	return 0;
@@ -1068,13 +943,13 @@ int vgic_v5_irs_lpi_ist_id_bits(struct kvm *kvm, unsigned int *id_bits)
 	if (!irs)
 		return -ENXIO;
 
-	if (!irs->ist_baser.valid)
+	if (!(irs->ist_baser & GICV5_IRS_IST_BASER_VALID))
 		return 0;
 
 	if (!vgic_v5_ist_cfgr_valid(irs))
 		return -EINVAL;
 
-	*id_bits = irs->ist_cfgr.lpi_id_bits;
+	*id_bits = FIELD_GET(GICV5_IRS_IST_CFGR_LPI_ID_BITS, irs->ist_cfgr);
 
 	return 1;
 }
diff --git a/arch/arm64/kvm/vgic/vgic-v5-tables.c b/arch/arm64/kvm/vgic/vgic-v5-tables.c
index 8f72704209b0e..a5ee43ab0578a 100644
--- a/arch/arm64/kvm/vgic/vgic-v5-tables.c
+++ b/arch/arm64/kvm/vgic/vgic-v5-tables.c
@@ -1429,7 +1429,8 @@ static int vgic_v5_get_lpi_ist_desc(struct kvm *kvm,
 		return ret;
 
 	host_valid = ret;
-	guest_valid = kvm->arch.vgic.vgic_v5_irs_data->ist_baser.valid;
+	guest_valid = kvm->arch.vgic.vgic_v5_irs_data->ist_baser &
+		      GICV5_IRS_IST_BASER_VALID;
 	ist->base = ist->vmi->h_lpi_ist;
 
 	/* If there is no IST to save/restore, return without error. */
@@ -1572,8 +1573,8 @@ int vgic_v5_save_lpi_ist(struct kvm *kvm, struct kvm_vgic_v5_ist *ist_attr)
 	 * Userspace sized the buffer from the guest-visible configuration.
 	 * Refuse to walk a host IST with a different number of entries.
 	 */
-	if (ist.id_bits !=
-	    kvm->arch.vgic.vgic_v5_irs_data->ist_cfgr.lpi_id_bits)
+	if (ist.id_bits != FIELD_GET(GICV5_IRS_IST_CFGR_LPI_ID_BITS,
+				     kvm->arch.vgic.vgic_v5_irs_data->ist_cfgr))
 		return -EINVAL;
 
 	uaddr = (u32 __user *)(unsigned long)ist_attr->lpi_ist_addr;
diff --git a/include/kvm/arm_vgic.h b/include/kvm/arm_vgic.h
index 71025d814c331..e4084613b3e24 100644
--- a/include/kvm/arm_vgic.h
+++ b/include/kvm/arm_vgic.h
@@ -421,73 +421,17 @@ struct vgic_v5_irs {
 	struct vgic_io_device iodev;
 	struct kvm_device *dev;
 
-	/* IRS state - used for registers etc */
-	struct {
-		u8 domain;
-		u8 pa_range;
-		bool virt;
-		bool setlpi;
-		bool mec;
-		bool mpam;
-		bool swe;
-		u16 irs_id;
-	} idr0;
-
-	struct {
-		/* PE_CNT is populated from online_vcpus at runtime */
-		u8 priority_bits;
-	} idr1;
-
-	struct {
-		u8 id_bits;
-		u8 min_lpi_id_bits;
-		bool ist_levels;
-		u8 ist_l2sz;
-		bool istmd;
-		u8 istmd_sz;
-	} idr2;
-
-	struct {
-		u32 spi_range;
-	} idr5;
-
-	struct {
-		u32 spi_irs_range;
-	} idr6;
-
-	struct {
-		u8 sh;
-		u8 oc;
-		u8 ic;
-		bool ist_ra;
-		bool ist_wa;
-		bool vmt_ra;
-		bool vpet_ra;
-		bool vmd_ra;
-		bool vmd_wa;
-		bool vped_ra;
-		bool vped_wa;
-	} cr1;
-
-	struct {
-		u32 id;
-	} spi_selr;
-
-	struct {
-		u32 iaffid;
-	} pe_selr;
-
-	struct {
-		u8 lpi_id_bits;
-		u8 l2sz;
-		u8 istsz;
-		bool structure;
-	} ist_cfgr;
-
-	struct {
-		bool valid;
-		u64 addr;
-	} ist_baser;
+	/* Encoded IRS registers. IDR1 stores only PRIORITY_BITS. */
+	u32 idr0;
+	u32 idr1;
+	u32 idr2;
+	u32 idr5;
+	u32 idr6;
+	u32 cr1;
+	u32 spi_selr;
+	u32 pe_selr;
+	u32 ist_cfgr;
+	u64 ist_baser;
 
 	/* A valid userspace-restored BASER still needs its host LPI IST. */
 	bool lpi_ist_restore_pending;

-- 
2.34.1

