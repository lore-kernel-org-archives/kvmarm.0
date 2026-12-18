Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608261;
	b=zyWIyCX4+N4Eb6N1Hi+ZcbW83gLjK+SAX46th21i1G7NiU3xHZjwJUIigSICpG1Pn+zu
	 XhMQbYTdA+tpiuTchRpG59iK7ene1FpOZswkASgeNeYBBkyIsOvFu9sCKMPobRNI4jyId
	 glVj+SMejSN7CeC5itmlOqnFkwFltVTRuoyuTdFICh176paHuJDfUrU5s/OX95wE4/fbz
	 hqllLFTGcfAJbP9LYN/7JGLODmYeD464YVZjTkjtENNPe2U4zlP7Nw+MbxX29pY73vReC
	 Q2qlvrDCfUHUkTX86EhBlMeRH/5aQSZK2V1CZeYvRdLzCORLgd2bSc1kVZ4XS+DX56A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608261;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=ztjGIZi4VuhNBsaLGUzqy3LKECKmOApFUOk0WwFKS6E=;
	b=yQk8zPSzmY+Zi+tqajlPqx3wTKchF9qK7XrnGB6R2U+AV9Kjx71pxlNGHnSEUYlGzF3T
	 BIEeASg3432zWkGqp7r9LMhQ5KmKcPejom/fVwEr23ef2liQu6S1uWPvnQbGVoG45lbtU
	 ZRCLcq9u2vBFdWae6JeVcR3e9KbDYkQ9oDMmknhOLyR/wnkbGv5czTu4AC8NxNoncGkVu
	 w10dvhE4pB8yKSm7ALe6F8zNX1RYv9jUNRVZS2147UtCXhqKRVzrhxeNu4M+32wOz2clW
	 Hz2hIBPbwWDiQTQcefX/MrRbfoI7TsSwTJD2200B0/bWOboICa1Iq87cQClV7rRnYgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=BmflvciX;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D30A4606A338
	for <kvmarm@lists.linux.dev>; Fri, 18 Dec 2026 15:37:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D30A4606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=BmflvciX
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id A88671AC1;
	Fri, 18 Dec 2026 07:37:37 -0800 (PST)
Received: from e133894.arm.com (e133894.arm.com [10.2.80.62])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id C957E3F86F;
	Fri, 18 Dec 2026 07:37:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797608260; bh=kUsTkuTxfK9j6EDz9IBuY02w1geLlmV09EcwrpQkLxw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=BmflvciXr+if4lnhsLqyBjrWDIQz30FbKHO7kcgF+Vzs5VZc94zqOs59XOLgSgMyE
	 Y1BTcHM0jcLY+S3URA5tXbZUdJPkU6HQo4IH8kgul/RT4T+n9izmjc9JdwxGq4hZAO
	 KtHCH0akJkkPZnRMNcLuI3uBSc2gFjPldqAOo100=
From: Sascha Bischoff <sascha.bischoff@arm.com>
Date: Fri, 18 Dec 2026 15:36:55 +0000
Subject: [PATCH v2 05/10] KVM: arm64: gic-v5: Simplify validation of the
 guest IST format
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
Message-Id: <20261218-kvm-vgicv5-fixes-v2-5-99358ca7fa6b@arm.com>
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

