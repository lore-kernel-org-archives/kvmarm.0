Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796961722;
	b=zOC/zzyUB2/IDOqD3y0vqbqL34XX8vXpEjwV43nQSjkCkLUzdg16/hQKCadJ/RUySN2Y
	 +2XLmEkc/DVV/WdJj47gr4tVjaolHN6voNLK7lklZ+A5u951IVa2E+pgEeEUp84qNr/UD
	 XDbYw19rzC6Pc0LHLVo/Egk+kccDCc37NOBvIjkq/CfKaSj01fastykaUYdnYvjBYdIHS
	 eTGj6FKV69E61kbGimeRcI7d6F9unY7SwywgYMqVSbAc7VzleyVu2cq/NBsyEnmvw+f0G
	 noEKNH6i68XUGe0zxhjLY+7wf0YVXob8AXuhIk809alSlbhMzF3iRbUndr5jXnbA7sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796961722;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Received:From:
	 To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=VIroStplJiVdbqGxyiBP92hPaH6ouncJEag3b/Qr8Qs=;
	b=YccVc/JkEjq9SBosfrL2RDQVjE03xj8MkqAB0VmusoSBJGvF5Sw/2rn7VQiPOE/NOBk9
	 Inu+qkW2oC6nmIvz2RDdkerpbPbRJ/WHvt8YNn2uJvo7AChlpuOr8WNHRGVIayojYAEfo
	 CM+1b5wLOVsJo7aXjkxKraYNAZF77ypulKgW4kTjUXqW6mBxkXCTOjoY3c1zArjV1Lg/y
	 /UGmYvTjZfuOu02PLJWO00zFlVRXkeEM5NQFzwkUOyht6NpxkMKxB+qd2TlQb68QSb3OH
	 Ar06fAcKhjG0DOPiBbwb9adYEdO+Vmcmp1USSgCGgLW4tzhCeq/9457cIjl7IouQPbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b="4H5Vk/sm";
	arc=none smtp.remote-ip=113.46.200.226
Received: from canpmsgout11.his.huawei.com (canpmsgout11.his.huawei.com [113.46.200.226])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54EFC606A32D
	for <kvmarm@lists.linux.dev>; Fri, 11 Dec 2026 04:02:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54EFC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=4H5Vk/sm
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=VIroStplJiVdbqGxyiBP92hPaH6ouncJEag3b/Qr8Qs=;
	b=4H5Vk/smoh0jcxdsex4FCskjRT43k/nzX6R0KbnfeEeXdLE1L206yGypvpJExX3/4+bRwsZGM
	LCH/qVND2g2boZ9I+bV/qa7rnSfS6MIwdmXJkyrDEypWJJlzB6e9NN6GsCxog0/awXBU1p9TFgt
	Qqg95iJPS1L0S9MNRhoJVk0=
Received: from mail.maildlp.com (unknown [172.19.163.200])
	by canpmsgout11.his.huawei.com (SkyGuard) with ESMTPS id 4jlwpG3HwlzKm4B;
	Fri, 11 Dec 2026 12:00:22 +0800 (CST)
Received: from dggpemr500015.china.huawei.com (unknown [7.185.36.12])
	by mail.maildlp.com (Postfix) with ESMTPS id F31C44055B;
	Fri, 11 Dec 2026 12:01:52 +0800 (CST)
Received: from whupemq500014.china.huawei.com (7.152.184.187) by
 dggpemr500015.china.huawei.com (7.185.36.12) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 11 Dec 2026 12:01:52 +0800
Received: from DESKTOP-8RFUVS3.china.huawei.com (10.174.178.219) by
 whupemq500014.china.huawei.com (7.152.184.187) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 11 Dec 2026 12:01:51 +0800
From: Zenghui Yu <yuzenghui@huawei.com>
To: <linux-arm-kernel@lists.infradead.org>, <kvmarm@lists.linux.dev>,
	<linux-kernel@vger.kernel.org>
CC: <maz@kernel.org>, <lpieralisi@kernel.org>, <tglx@kernel.org>,
	<radu@rendec.net>, <sascha.bischoff@arm.com>, <oupton@kernel.org>,
	<fuad.tabba@linux.dev>, <joey.gouly@arm.com>, <seiden@linux.ibm.com>,
	<suzuki.poulose@arm.com>, <wangzhigang17@huawei.com>, Zenghui Yu
	<yuzenghui@huawei.com>
Subject: [PATCH v4 2/2] irqchip/gic-v5: Replace the dead linear IST ID cap with a build-time check
Date: Fri, 11 Dec 2026 12:01:41 +0800
Message-ID: <20261211040141.213-3-yuzenghui@huawei.com>
X-Mailer: git-send-email 2.23.0.windows.1
In-Reply-To: <20261211040141.213-1-yuzenghui@huawei.com>
References: <20261211040141.213-1-yuzenghui@huawei.com>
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
Content-Type: text/plain
X-ClientProxiedBy: kwepems500001.china.huawei.com (7.221.188.70) To
 whupemq500014.china.huawei.com (7.152.184.187)

gicv5_irs_init_ist_linear() has a cap intended to keep the linear IST
within the kmalloc() limit. It is broken in two ways:

(a) It adds @istsz instead of subtracting it when computing the ID bits;

(b) and it only updates its local lpi_id_bits, so the caller keeps using
    the original, uncapped value when publishing the LPI ID space
    (gicv5_init_lpis()).

The branch is dead code, though.

On 1-level-only HW, lpi_id_bits is at most max(LPI_ID_BITS_LINEAR,
MIN_LPI_ID_BITS). We currently choose LPI_ID_BITS_LINEAR as 12; and
MIN_LPI_ID_BITS is at most 14 as per the architecture. A table with 14 LPI
ID bits and 16-byte ISTEs is 256KB, while KMALLOC_MAX_SIZE is 4MB on arm64
with 4K pages and larger with 16K/64K pages.

On 2-level-capable HW, a linear table is used only when the whole ID space
fits in one L2 table. The table is then at most 64KB, which is far smaller
than KMALLOC_MAX_SIZE.

Rather than fixing the dead code, remove the cap and add a build-time
assertion: the maximum possible linear table, derived from
GICV5_LINEAR_IST_ID_BITS_MAX and the largest ISTE, must fit in
KMALLOC_MAX_SIZE. This catches a future increase of LPI_ID_BITS_LINEAR or a
page/MAX_ORDER configuration that would make the table too large.

Signed-off-by: Zenghui Yu <yuzenghui@huawei.com>
---
 drivers/irqchip/irq-gic-v5-irs.c   | 39 ++++++++++++++----------------
 include/linux/irqchip/arm-gic-v5.h |  1 +
 2 files changed, 19 insertions(+), 21 deletions(-)

diff --git a/drivers/irqchip/irq-gic-v5-irs.c b/drivers/irqchip/irq-gic-v5-irs.c
index ead76560ea08..4d4933b6566b 100644
--- a/drivers/irqchip/irq-gic-v5-irs.c
+++ b/drivers/irqchip/irq-gic-v5-irs.c
@@ -7,7 +7,6 @@
 
 #include <linux/acpi.h>
 #include <linux/kmemleak.h>
-#include <linux/log2.h>
 #include <linux/of.h>
 #include <linux/of_address.h>
 #include <linux/spinlock.h>
@@ -16,11 +15,23 @@
 #include <linux/irqchip/arm-gic-v5.h>
 
 /*
- * Hardcoded ID_BITS limit for systems supporting only a 1-level IST
- * table. Systems supporting only a 1-level IST table aren't expected
- * to require more than 2^12 LPIs. Tweak as required.
+ * On hardware that only supports a 1-level IST, gicv5_irs_init_ist() asks for
+ * at most max(LPI_ID_BITS_LINEAR, MIN_LPI_ID_BITS) LPI ID bits.
+ * LPI_ID_BITS_LINEAR represents the default number of LPI ID bits for such
+ * systems, which aren't expected to require too many LPIs. MIN_LPI_ID_BITS is
+ * at most 14 as per the architecture.
+ *
+ * On hardware with 2-level IST support, the driver opts into a linear table
+ * only when the whole ID space fits in one L2 table. The table is then at most
+ * 64KB, which is smaller than the size required in the linear table worst case
+ * scenario outlined above.
  */
 #define LPI_ID_BITS_LINEAR		12
+#define GICV5_LINEAR_IST_ID_BITS_MAX	MAX(LPI_ID_BITS_LINEAR, 14)
+
+static_assert(GICV5_LINEAR_IST_SIZE(GICV5_LINEAR_IST_ID_BITS_MAX,
+				    GICV5_IRS_IST_CFGR_ISTSZ_MAX) <= KMALLOC_MAX_SIZE,
+	      "GICv5 linear IST does not fit in KMALLOC_MAX_SIZE");
 
 static DEFINE_PER_CPU_READ_MOSTLY(struct gicv5_irs_chip_data *, per_cpu_irs_data);
 /* Synchronization requests must not overlap in an IRS Domain. */
@@ -81,20 +92,6 @@ static int __init gicv5_irs_init_ist_linear(struct gicv5_irs_chip_data *irs_data
 	n = max(5, lpi_id_bits + 1 + istsz);
 
 	l2istsz = BIT(n + 1);
-	/*
-	 * Check memory requirements. For a linear IST we cap the
-	 * number of ID bits to a value that should never exceed
-	 * kmalloc interface memory allocation limits, so this
-	 * check is really belt and braces.
-	 */
-	if (l2istsz > KMALLOC_MAX_SIZE) {
-		u8 lpi_id_cap = ilog2(KMALLOC_MAX_SIZE) - 2 + istsz;
-
-		pr_warn("Limiting LPI ID bits from %u to %u\n",
-			lpi_id_bits, lpi_id_cap);
-		lpi_id_bits = lpi_id_cap;
-		l2istsz = KMALLOC_MAX_SIZE;
-	}
 
 	ist = kzalloc(l2istsz, GFP_KERNEL);
 	if (!ist)
@@ -320,9 +317,9 @@ static int __init gicv5_irs_init_ist(struct gicv5_irs_chip_data *irs_data)
 	 * number of IDs.
 	 *
 	 * For 1-level tables, we should support a number of bits that
-	 * is >= min_lpi_id_bits but cap it to LPI_ID_BITS_LINEAR lest
-	 * the level 1-table gets too large and its memory allocation
-	 * may fail.
+	 * is >= min_lpi_id_bits but default to LPI_ID_BITS_LINEAR to keep
+	 * the table small. The worst case is checked at build time, see
+	 * GICV5_LINEAR_IST_ID_BITS_MAX.
 	 */
 	if (two_levels) {
 		lpi_id_bits = idr2_id_bits;
diff --git a/include/linux/irqchip/arm-gic-v5.h b/include/linux/irqchip/arm-gic-v5.h
index 734a106c23ab..d673ac5e7b23 100644
--- a/include/linux/irqchip/arm-gic-v5.h
+++ b/include/linux/irqchip/arm-gic-v5.h
@@ -251,6 +251,7 @@
 #define GICV5_IRS_IST_CFGR_ISTSZ_4	0b00
 #define GICV5_IRS_IST_CFGR_ISTSZ_8	0b01
 #define GICV5_IRS_IST_CFGR_ISTSZ_16	0b10
+#define GICV5_IRS_IST_CFGR_ISTSZ_MAX	GICV5_IRS_IST_CFGR_ISTSZ_16
 
 #define GICV5_ISTE_SIZE(istsz)		BIT((istsz) + 2)
 #define GICV5_LINEAR_IST_SIZE(id_bits, istsz)	\
-- 
2.33.0

