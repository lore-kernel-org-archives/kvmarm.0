Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797507561;
	b=pUXmEpeI5w4jIzb9wX1XDsT28mijAtBOTshnS7KMtiAHi0VCVngD6AZwJzU4dclrdIfC
	 TnvC38ZjaR2CFI7u3Zc0wQWd0dAdVTAMvWdaqMcGgXhH/lS5zzvnMqOXdD4pIchn3zPko
	 eJmPvFGTfxK4QLKgnCc/Uzed9eXgdDFbZF3E0fu3gz+r8qjaxrD3UF4ehB7Jh6sHK2jxK
	 QvbjxHaeIaNb9NNR3aKSRA6gdhUNFvq6HZnWOG9km6zGxv9auZEkwSlQr0tRqR+I58LtJ
	 1WnqyUjvl2qycrZacdSMwOdYawjV5S2voRUrdsylYta/wswS2E8Q7VwfSFeQVcFFtiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507561;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=ztjGIZi4VuhNBsaLGUzqy3LKECKmOApFUOk0WwFKS6E=;
	b=v3PvvMtLjmBDJDZi8PWfO17KDHrhqJglM+13cVxqA77tlNYt9yL1zr5LdCIaDTHWbfzl
	 lnxuTB936SVoqvYug9NAfPdPahsxwVHm1NU4wTJa//7nT8/NXTtsEYJO31SpIUC5nllgB
	 2D+9OYHvmnKixsZghXGaJ9v6URQe+URnJWs0WLnLEXz1GkmePcXNBoQ0hDVnocLFy6P/L
	 vrOqRSMrTuOPs1RKXVL4qSaaxwXNxgoCtUUpGCYw0Cu405q5oswMGVI86zBNWkCiMUGeZ
	 v7IZKHGScoe38JbiG1RRbJ4O5QBoaET8g/LJK6BC173sm5McGYVHTE1jaofS5GqSF/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=AjBzIp4h;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EEE22606A681
	for <kvmarm@lists.linux.dev>; Thu, 17 Dec 2026 11:39:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEE22606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=AjBzIp4h
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id BB4ED1AC1;
	Thu, 17 Dec 2026 03:39:15 -0800 (PST)
Received: from e133894.arm.com (e133894.arm.com [10.2.80.62])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 124D73F86F;
	Thu, 17 Dec 2026 03:39:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797507558; bh=kUsTkuTxfK9j6EDz9IBuY02w1geLlmV09EcwrpQkLxw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=AjBzIp4h7+YvX1d8SAlZSvd75bXM5+j/D7KPEz9l8eAgmJ5xV71KMgyXF98eM0JFZ
	 odOIWQJmY2oVepFp7UN5MiK/tJETAoIl/0rzhp+6Mmgw2Q2rUDua6yO1fkvIPwO0cZ
	 FlVIgDRtBWN+OMomkguXvQWykoXpr7v/v2grFmb8=
From: Sascha Bischoff <sascha.bischoff@arm.com>
Date: Thu, 17 Dec 2026 11:38:32 +0000
Subject: [PATCH 05/10] KVM: arm64: gic-v5: Simplify validation of the guest
 IST format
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
Message-Id: <20261217-kvm-vgicv5-fixes-v1-5-4e187e919e8f@arm.com>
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

The virtual IRS advertises linear ISTs without metadata. Userspace
restore also rejects IDR2 values that advertise two levels or
metadata.

Check that IST_CFGR selects a linear table with 4-byte entries.
Keep checking the LPI ID width against the limits advertised in
IDR2.

Signed-off-by: Sascha Bischoff <sascha.bischoff@arm.com>
---
 arch/arm64/kvm/vgic/vgic-irs-v5.c | 26 ++++++--------------------
 1 file changed, 6 insertions(+), 20 deletions(-)

diff --git a/arch/arm64/kvm/vgic/vgic-irs-v5.c b/arch/arm64/kvm/vgic/vgic-irs-v5.c
index 2fee7132f8a23..8860b9987c75e 100644
--- a/arch/arm64/kvm/vgic/vgic-irs-v5.c
+++ b/arch/arm64/kvm/vgic/vgic-irs-v5.c
@@ -334,29 +334,15 @@ static void vgic_v5_mmio_write_irs_spi(struct kvm_vcpu *vcpu, gpa_t addr,
 
 static bool vgic_v5_ist_cfgr_valid(struct vgic_v5_irs *irs)
 {
-	unsigned int expected_istsz;
+	unsigned int lpi_id_bits = irs->ist_cfgr.lpi_id_bits;
 
-	if (irs->ist_cfgr.lpi_id_bits < irs->idr2.min_lpi_id_bits ||
-	    irs->ist_cfgr.lpi_id_bits > irs->idr2.id_bits)
+	if (lpi_id_bits < irs->idr2.min_lpi_id_bits ||
+	    lpi_id_bits > irs->idr2.id_bits)
 		return false;
 
-	if (!irs->idr2.istmd)
-		expected_istsz = GICV5_IRS_IST_CFGR_ISTSZ_4;
-	else if (irs->ist_cfgr.lpi_id_bits >= irs->idr2.istmd_sz)
-		expected_istsz = GICV5_IRS_IST_CFGR_ISTSZ_16;
-	else
-		expected_istsz = GICV5_IRS_IST_CFGR_ISTSZ_8;
-
-	if (irs->ist_cfgr.istsz != expected_istsz)
-		return false;
-
-	if (irs->ist_cfgr.structure && !irs->idr2.ist_levels)
-		return false;
-
-	if (!irs->ist_cfgr.structure)
-		return true;
-
-	return irs->ist_cfgr.l2sz == irs->idr2.ist_l2sz;
+	/* IDR2 advertises only linear ISTs without metadata. */
+	return irs->ist_cfgr.istsz == GICV5_IRS_IST_CFGR_ISTSZ_4 &&
+	       !irs->ist_cfgr.structure;
 }
 
 static u64 vgic_v5_read_irs_ist_baser(struct vgic_v5_irs *irs)

-- 
2.34.1

