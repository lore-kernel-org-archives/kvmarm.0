Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796735363;
	b=erpAWl6qq1GNbu6LlI8rc1M68MLVYE8P8utb9qkNmlcIOn1kZWsmyt+L88RrLNi8v/Zf
	 FxMKiP3CWq8xNisngpRSGAku8zYb9rNzN+cGREwk4p6kD8MxmOKfPmEiNqpIQWiyRktMy
	 vclBuuyzLdxOVwiSdUQQHW1ZMGHxn9XI2Xv0XfEY/gpu/wu6hTI9Epk/9DCvp71klLAYe
	 6mLZVhg2nlMdhoQkPitfb7nRLdJy+4eWcnVS3XF5ZnQvcsdE9eLRLP7VdxJVSDEg1d7Pd
	 TqUft7cFwcSV5wNkPD9nt5cIwf7xPEWRjHR09BFDJvaoVG5BuHcmnHHuv8Kspl+mKQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796735363;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=BOYSCPimiC0LrpQ4vGN+1QJ2iqYRP0jcm/eutzsTFBg=;
	b=dO8MEDdz8TEI0QmnQk8j57k11WHyewv5338oEJK9CxGWcGlQA0RiDcKpBjQ74mhTyE5T
	 zs+5AVHtA7OicQ5v22PprMnrEUcuw6Wc/MlsnpK4PE3b3ONnvdKoazTqCIqRrnAJQ/z1H
	 9nSreSv4afgSFwcm/DB9N4gDjNpTvu9l+ZkhRhHVnwkIiSwTHh1ZJKkxwAbuNDmGt+cgI
	 3ae9vsnYP9OLqVwLnwn9nwP+EeoUhQShWdboUpIlcf3KqfIA12DPUBEDnrup5TP83QEVu
	 OfpzofjPl4uU1AWxJeXcdci3mWTfXAjcAtWttic7FPD/58Dea7RuGaBzssay2eJVI9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=XZN4NXfN;
	arc=none smtp.remote-ip=113.46.200.220
Received: from canpmsgout05.his.huawei.com (canpmsgout05.his.huawei.com [113.46.200.220])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BA80606A32F
	for <kvmarm@lists.linux.dev>; Tue,  8 Dec 2026 13:09:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BA80606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=XZN4NXfN
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=BOYSCPimiC0LrpQ4vGN+1QJ2iqYRP0jcm/eutzsTFBg=;
	b=XZN4NXfNQNz7SEjTAFAEmZTMbjstS8YAfxWNTONpP/45MQRK4vndaFY2AN3mJpdMaapVPzdwd
	OKiZO+lor4V7drU0ef46SxU4evWBw2XI04zsa7cXRiEHF9Q6/EKT/VJvF2KS4k6v8kQFGl51dOS
	fjNZa7ThRPFZyI+c8vxeOYA=
Received: from mail.maildlp.com (unknown [172.19.163.0])
	by canpmsgout05.his.huawei.com (SkyGuard) with ESMTPS id 4jkK6D0QRgz12LD2;
	Tue,  8 Dec 2026 21:08:36 +0800 (CST)
Received: from whupemo200006.china.huawei.com (unknown [7.152.185.252])
	by mail.maildlp.com (Postfix) with ESMTPS id 8BF0640561;
	Tue,  8 Dec 2026 21:09:16 +0800 (CST)
Received: from DESKTOP-8RFUVS3.china.huawei.com (10.174.178.219) by
 whupemo200006.china.huawei.com (7.152.185.252) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 8 Dec 2026 21:09:14 +0800
From: Zenghui Yu <yuzenghui@huawei.com>
To: <linux-arm-kernel@lists.infradead.org>, <kvmarm@lists.linux.dev>,
	<linux-kernel@vger.kernel.org>
CC: <maz@kernel.org>, <lpieralisi@kernel.org>, <tglx@kernel.org>,
	<radu@rendec.net>, <sascha.bischoff@arm.com>, <oupton@kernel.org>,
	<fuad.tabba@linux.dev>, <joey.gouly@arm.com>, <seiden@linux.ibm.com>,
	<suzuki.poulose@arm.com>, <wangzhigang17@huawei.com>, Zenghui Yu
	<yuzenghui@huawei.com>
Subject: [PATCH v3 2/2] irqchip/gic-v5: Replace the dead linear IST ID cap with a build-time check
Date: Tue, 8 Dec 2026 21:09:04 +0800
Message-ID: <20261208130904.643-3-yuzenghui@huawei.com>
X-Mailer: git-send-email 2.23.0.windows.1
In-Reply-To: <20261208130904.643-1-yuzenghui@huawei.com>
References: <20261208130904.643-1-yuzenghui@huawei.com>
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
X-ClientProxiedBy: kwepems100001.china.huawei.com (7.221.188.238) To
 whupemo200006.china.huawei.com (7.152.185.252)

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
 drivers/irqchip/irq-gic-v5-irs.c   | 38 +++++++++++++-----------------
 include/linux/irqchip/arm-gic-v5.h |  1 +
 2 files changed, 18 insertions(+), 21 deletions(-)

diff --git a/drivers/irqchip/irq-gic-v5-irs.c b/drivers/irqchip/irq-gic-v5-irs.c
index 9d60f474aa4f..dec5a9abc5ad 100644
--- a/drivers/irqchip/irq-gic-v5-irs.c
+++ b/drivers/irqchip/irq-gic-v5-irs.c
@@ -7,7 +7,6 @@
 
 #include <linux/acpi.h>
 #include <linux/kmemleak.h>
-#include <linux/log2.h>
 #include <linux/of.h>
 #include <linux/of_address.h>
 
@@ -15,11 +14,22 @@
 #include <linux/irqchip/arm-gic-v5.h>
 
 /*
- * Hardcoded ID_BITS limit for systems supporting only a 1-level IST
- * table. Systems supporting only a 1-level IST table aren't expected
- * to require more than 2^12 LPIs. Tweak as required.
+ * On hardware that only supports a 1-level IST, gicv5_irs_init_ist() asks for
+ * at most max(LPI_ID_BITS_LINEAR, MIN_LPI_ID_BITS) LPI ID bits.
+ * LPI_ID_BITS_LINEAR is the hardcoded LPI_ID_BITS limit for such systems, which
+ * aren't expected to require more than 2^12 LPIs. MIN_LPI_ID_BITS is at most 14
+ * as per the architecture, so currently the table is at most 256KB (with
+ * 16-byte ISTEs).
+ *
+ * On hardware with 2-level IST support, it uses a linear table only when the
+ * whole ID space fits in one L2 table. The table is then at most 64KB.
  */
 #define LPI_ID_BITS_LINEAR		12
+#define GICV5_LINEAR_IST_ID_BITS_MAX	MAX(LPI_ID_BITS_LINEAR, 14)
+
+static_assert(GICV5_LINEAR_IST_SIZE(GICV5_LINEAR_IST_ID_BITS_MAX,
+				    GICV5_IRS_IST_CFGR_ISTSZ_MAX) <= KMALLOC_MAX_SIZE,
+	      "GICv5 linear IST does not fit in KMALLOC_MAX_SIZE");
 
 static DEFINE_PER_CPU_READ_MOSTLY(struct gicv5_irs_chip_data *, per_cpu_irs_data);
 static LIST_HEAD(irs_nodes);
@@ -78,20 +88,6 @@ static int __init gicv5_irs_init_ist_linear(struct gicv5_irs_chip_data *irs_data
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
@@ -317,9 +313,9 @@ static int __init gicv5_irs_init_ist(struct gicv5_irs_chip_data *irs_data)
 	 * number of IDs.
 	 *
 	 * For 1-level tables, we should support a number of bits that
-	 * is >= min_lpi_id_bits but cap it to LPI_ID_BITS_LINEAR lest
-	 * the level 1-table gets too large and its memory allocation
-	 * may fail.
+	 * is >= min_lpi_id_bits but default to LPI_ID_BITS_LINEAR to keep
+	 * the table small. The worst case is checked at build time, see
+	 * GICV5_IRS_LINEAR_MAX_ID_BITS.
 	 */
 	if (two_levels) {
 		lpi_id_bits = idr2_id_bits;
diff --git a/include/linux/irqchip/arm-gic-v5.h b/include/linux/irqchip/arm-gic-v5.h
index 3489e285c90f..d35eb4d89fd9 100644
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

