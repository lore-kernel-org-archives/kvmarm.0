Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796961721;
	b=wV5aZPB+5iClVG9izSfaCRlqGOtg9tKI5bbxbX6Ejd2I3cVSGKR4mK0svXg0FObLR6Ba
	 eWDZEQ5Tp7o+PU24q+mQaDVGart5fckRNPArsfBKo+pmKkK47B/lsxCp2jPvLlTr4cVI8
	 3+x2pJeCvi11emN7L1V5DquSF1MzYJAg2GrnXKDtJHc5oEtIX4rMcjnZSNxUSEKD6Gbxb
	 aFmt4tIAqB5cb7qf8L9yFqFqHvnbvuNyVeOW9OfHVefwLlcsivzC0uQBvnfLoy0bhVQdD
	 bzLjj2H9Tv6n1pGj1eEZJRdwisIaiiLzDmSb+yq/nTShRXUuvwpD4NXST30x/2Zbx7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796961721;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Received:From:
	 To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=lJW9yOcVSrUjsNu27TEBU2k027h5Nk9uulhx4jYly7o=;
	b=aZ5wAVF0Jw8juRoEAIasdNYL/aA2f+2tlBgYRHty09OK3zYAuVXQ6W5nGmEFKyckCAvP
	 TN3PDnjqKBmp4KYvM4GwfK2x1fm4XW5WuMmQch7td4DGFkz886lKTEprKYI5YojbtjD0I
	 1G5UfLP5Ub213HPYZB/e3TuHCtVtGdZw+xbbW+Q+RJk6k6gU0pewBwIC2vwDt+8lnvlhr
	 5VliaBK6TuEZ0dCYQ649NKkrsa9q6cW5om88BcYRoNighKcAw+h580lqVPVy8GtcVroUp
	 jryIAAh8R1MVTzAu3obVnTHmOyv6+iqDW0K/Mmn9scAgXFBNRJrIX+tldg5xVKV/o7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=kjt3T+Kn;
	arc=none smtp.remote-ip=113.46.200.225
Received: from canpmsgout10.his.huawei.com (canpmsgout10.his.huawei.com [113.46.200.225])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C60B1606A327
	for <kvmarm@lists.linux.dev>; Fri, 11 Dec 2026 04:02:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C60B1606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=kjt3T+Kn
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=lJW9yOcVSrUjsNu27TEBU2k027h5Nk9uulhx4jYly7o=;
	b=kjt3T+KnUPuPPUinYEjxDx2PmcKvaoS66U5BoNcE8I2BHiIXRtGHjpHU5jeZTGnJvbSKGMQsL
	KYmrqdadAq3BaFRtow7zS0yUhLHw/SHB5eKFyAVCcLvi8ttOrxaN6I4/NVnEsP/cqT15077VT20
	SBFiEiWzy2epQbrQSgRRt7s=
Received: from mail.maildlp.com (unknown [172.19.163.200])
	by canpmsgout10.his.huawei.com (SkyGuard) with ESMTPS id 4jlwpH3Bhlz1K9Bp;
	Fri, 11 Dec 2026 12:00:23 +0800 (CST)
Received: from dggpemr500015.china.huawei.com (unknown [7.185.36.12])
	by mail.maildlp.com (Postfix) with ESMTPS id 899454055B;
	Fri, 11 Dec 2026 12:01:52 +0800 (CST)
Received: from whupemq500014.china.huawei.com (7.152.184.187) by
 dggpemr500015.china.huawei.com (7.185.36.12) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 11 Dec 2026 12:01:52 +0800
Received: from DESKTOP-8RFUVS3.china.huawei.com (10.174.178.219) by
 whupemq500014.china.huawei.com (7.152.184.187) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 11 Dec 2026 12:01:48 +0800
From: Zenghui Yu <yuzenghui@huawei.com>
To: <linux-arm-kernel@lists.infradead.org>, <kvmarm@lists.linux.dev>,
	<linux-kernel@vger.kernel.org>
CC: <maz@kernel.org>, <lpieralisi@kernel.org>, <tglx@kernel.org>,
	<radu@rendec.net>, <sascha.bischoff@arm.com>, <oupton@kernel.org>,
	<fuad.tabba@linux.dev>, <joey.gouly@arm.com>, <seiden@linux.ibm.com>,
	<suzuki.poulose@arm.com>, <wangzhigang17@huawei.com>, Zenghui Yu
	<yuzenghui@huawei.com>
Subject: [PATCH v4 1/2] irqchip/gic-v5: Move the ISTE/IST size helpers to the shared header
Date: Fri, 11 Dec 2026 12:01:40 +0800
Message-ID: <20261211040141.213-2-yuzenghui@huawei.com>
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

Move GICV5_ISTE_SIZE() and GICV5_LINEAR_IST_SIZE() from KVM to arm-gic-v5.h
so that they can be shared by both the host and KVM code.

Signed-off-by: Zenghui Yu <yuzenghui@huawei.com>
---
 arch/arm64/kvm/vgic/vgic-v5-tables.c | 4 ----
 include/linux/irqchip/arm-gic-v5.h   | 4 ++++
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/kvm/vgic/vgic-v5-tables.c b/arch/arm64/kvm/vgic/vgic-v5-tables.c
index 8f72704209b0..e82ee8d7f556 100644
--- a/arch/arm64/kvm/vgic/vgic-v5-tables.c
+++ b/arch/arm64/kvm/vgic/vgic-v5-tables.c
@@ -75,10 +75,6 @@ static DEFINE_XARRAY(vm_info);
 #define GICV5_ISTL2E_PRIORITY		GENMASK(15, 11)
 #define GICV5_ISTL2E_IAFFID		GENMASK(31, 16)
 
-#define GICV5_ISTE_SIZE(istsz)		BIT((istsz) + 2)
-#define GICV5_LINEAR_IST_SIZE(id_bits, istsz)	\
-	(BIT(id_bits) * GICV5_ISTE_SIZE(istsz))
-
 /*
  * The LPI and SPI configuration is stored in the 2nd and 3rd 64-bit chunks of
  * the VMTE (0-based). We call this a section here in an attempt to simplify the
diff --git a/include/linux/irqchip/arm-gic-v5.h b/include/linux/irqchip/arm-gic-v5.h
index 34e22e7d4a4c..734a106c23ab 100644
--- a/include/linux/irqchip/arm-gic-v5.h
+++ b/include/linux/irqchip/arm-gic-v5.h
@@ -252,6 +252,10 @@
 #define GICV5_IRS_IST_CFGR_ISTSZ_8	0b01
 #define GICV5_IRS_IST_CFGR_ISTSZ_16	0b10
 
+#define GICV5_ISTE_SIZE(istsz)		BIT((istsz) + 2)
+#define GICV5_LINEAR_IST_SIZE(id_bits, istsz)	\
+	(BIT(id_bits) * GICV5_ISTE_SIZE(istsz))
+
 #define GICV5_IRS_IST_CFGR_L2SZ_4K	0b00
 #define GICV5_IRS_IST_CFGR_L2SZ_16K	0b01
 #define GICV5_IRS_IST_CFGR_L2SZ_64K	0b10
-- 
2.33.0

