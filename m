Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.222
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796735363;
	b=b18gI5e4zvVLAy1CT+5CbPxmTk192A3vEQ2kGT9Meo37kui4ds0XXmWQZzuCS/2zsKd4
	 ndSls4F5Urvnx+LhpjDA4d0KyP3imamqlRz5uC4uW/Eu9ChRJAI6k3GhotZpHIvvVq74p
	 yhv6lQcEEAzBh8Gei4GqsUs66PrhwsBeo1K4ODW9+pU4YS9bHtsJs/OHYz8D5fFb3ngT0
	 GB+iJhmuugMshYQzO1bMABU9q4Xdl14uADkj6JAlkjXxij8ccPGzFy5tO7iEifmi1nM9X
	 8PXCayWgT5Wi4oUEFg1A/VFFgPCu3dlkaZG/pdp7GV4gQfFMAFCuojwnahlXxMGxHUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796735363;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=kxpluZPPIAOIoW9YEQWUf/CJf/twv7fU9a+3y1LMRm8=;
	b=Lpvaoa4kzD8kHAvpGv4HPD9/GqpoqJ7NEU4XDdZBe372hrO1wopEK1qIQsBZt6Kopyuo
	 P7gNLyQViK0gI3wlSeu2AewUPU8Xmpb4Hy627J9A+0CxU/NWoyvbno68fT7vwD2QE7cD2
	 MT1IAdNofkEIs/hAMScR5mqOfismeeZqViiRAclTw1UIEziTpqkkbHyCpiuoCD42NQVyu
	 qOGL3MPFy7GmNTSqdVGvHU6yGAco/jNGCxL3OygME5gmI7dx/A59KLQnCg+/E+UWceQwl
	 LrLeIqah9WkU59IJVi/AftVF6BSFdxtEyACK7ZiLY+kxQSmRsKLXUFGewCuwstcqHiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=LJJqIt6c;
	arc=none smtp.remote-ip=113.46.200.222
Received: from canpmsgout07.his.huawei.com (canpmsgout07.his.huawei.com [113.46.200.222])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3583C606A32D
	for <kvmarm@lists.linux.dev>; Tue,  8 Dec 2026 13:09:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3583C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=LJJqIt6c
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=kxpluZPPIAOIoW9YEQWUf/CJf/twv7fU9a+3y1LMRm8=;
	b=LJJqIt6c4u3BqtwQcQRS5aQKK7ME5EGqbpDPoiuHxOwFlp2s0keCk3yWVxZsk5n4BFtyR6aCl
	BjXNXefsSZCtpiUwgTDgIrG/B5Agd68DOpDJYZDhXXuIuU8we7dbyY5LfOhIzhDMmh2lhIanqIm
	E1dpxL4WS8T2hbWZ//i+TVw=
Received: from mail.maildlp.com (unknown [172.19.163.15])
	by canpmsgout07.his.huawei.com (SkyGuard) with ESMTPS id 4jkK573XDXzLlSL;
	Tue,  8 Dec 2026 21:07:39 +0800 (CST)
Received: from whupemo200006.china.huawei.com (unknown [7.152.185.252])
	by mail.maildlp.com (Postfix) with ESMTPS id 6FCC3405A1;
	Tue,  8 Dec 2026 21:09:13 +0800 (CST)
Received: from DESKTOP-8RFUVS3.china.huawei.com (10.174.178.219) by
 whupemo200006.china.huawei.com (7.152.185.252) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 8 Dec 2026 21:09:11 +0800
From: Zenghui Yu <yuzenghui@huawei.com>
To: <linux-arm-kernel@lists.infradead.org>, <kvmarm@lists.linux.dev>,
	<linux-kernel@vger.kernel.org>
CC: <maz@kernel.org>, <lpieralisi@kernel.org>, <tglx@kernel.org>,
	<radu@rendec.net>, <sascha.bischoff@arm.com>, <oupton@kernel.org>,
	<fuad.tabba@linux.dev>, <joey.gouly@arm.com>, <seiden@linux.ibm.com>,
	<suzuki.poulose@arm.com>, <wangzhigang17@huawei.com>, Zenghui Yu
	<yuzenghui@huawei.com>
Subject: [PATCH v3 1/2] irqchip/gic-v5: Move the ISTE/IST size helpers to the shared header
Date: Tue, 8 Dec 2026 21:09:03 +0800
Message-ID: <20261208130904.643-2-yuzenghui@huawei.com>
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
index 299e75bc9525..3489e285c90f 100644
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

