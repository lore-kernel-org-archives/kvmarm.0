Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796961722;
	b=LVds2PczG+7A/tMNZslX9ErfkYIwxAxMpoHJeJrXe9lQTJLUdks4K2VoMAwRR1nc27zy
	 TdnBXCdC8ehMBsxIP/E3h+X9HJe+pG2x45+X9v1TTdLoUCRD4c4Kb7mceqqYfB5585ojb
	 NmU7JTLJfLAWZuFaHDAPknriHUFo2KB3wKEESJhsvvIsdW/BMdDm8DNgNgVWkdfelRBrQ
	 y4Z3o3wfY8IhwUI4sZi2bRwARMztGFFtPh9LCCFSy7TBfhddl8+SjhW3htGg+4o6JBaWQ
	 YZsan7rQoayXzju67fALzVNvKI5GJzV52o64BPvQ9D8/MdoVf5IV9EpaoHV0aB+jtkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796961722;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Received:From:
	 To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=BVksKicf4qYWhHDPzNU/hepQfa6O9FuQQBZ4L2bjs1E=;
	b=TQYWp8IAg9iqk8wKsIm41OH8relyuUSt/oZCGno/wQNEcch37CWLpwYnmMlLpPMWe04a
	 BJl4j1SMl6YXKtUZIVZ0ETm6OqV6a7ZmcVq4blaVAaTPLpf6+8Nf5SavSW1YgQxWgxnfd
	 GqtuHI4bXo6dCheNdv8p/Sw8u2qJrNHrEYBk5pLS8XdoPTMBNhhFY8OrVd6QaDCFSzFrh
	 NdvO1exu0+4i6j9HKUhXkYKO0+vWJW9BacBa54hgK7Xat37Fne7eJ5TzPUUmvyS3KIF3Z
	 cXggVdfeaxt8QLgKqAJqdhYdTDvueXRHs8aaOoaooxnCFWgxK6Zga7JKCtzPLlSyIhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=kKJivBUX;
	arc=none smtp.remote-ip=113.46.200.227
Received: from canpmsgout12.his.huawei.com (canpmsgout12.his.huawei.com [113.46.200.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 177AA606A31A
	for <kvmarm@lists.linux.dev>; Fri, 11 Dec 2026 04:01:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 177AA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=kKJivBUX
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=BVksKicf4qYWhHDPzNU/hepQfa6O9FuQQBZ4L2bjs1E=;
	b=kKJivBUXRe6eszqhNsHRMjMpgDu5M3vweF2sce4yrJ7HBSV7Vjg9EwagFHlgiI3e0G1tw+xSG
	U2+f/lFwXbBwtDzy4yuSMqz3DSwHxiBJm2I+gw6WLQEfwIrtUS5t1et9W+RHoBpzlMCklzS/uZ7
	9otLss36LcqiVv/i3wYzBFU=
Received: from mail.maildlp.com (unknown [172.19.163.214])
	by canpmsgout12.his.huawei.com (SkyGuard) with ESMTPS id 4jlwqD6DRFznTbX;
	Fri, 11 Dec 2026 12:01:12 +0800 (CST)
Received: from dggpemr500015.china.huawei.com (unknown [7.185.36.12])
	by mail.maildlp.com (Postfix) with ESMTPS id BF9A44057C;
	Fri, 11 Dec 2026 12:01:52 +0800 (CST)
Received: from whupemq500014.china.huawei.com (7.152.184.187) by
 dggpemr500015.china.huawei.com (7.185.36.12) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 11 Dec 2026 12:01:52 +0800
Received: from DESKTOP-8RFUVS3.china.huawei.com (10.174.178.219) by
 whupemq500014.china.huawei.com (7.152.184.187) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 11 Dec 2026 12:01:45 +0800
From: Zenghui Yu <yuzenghui@huawei.com>
To: <linux-arm-kernel@lists.infradead.org>, <kvmarm@lists.linux.dev>,
	<linux-kernel@vger.kernel.org>
CC: <maz@kernel.org>, <lpieralisi@kernel.org>, <tglx@kernel.org>,
	<radu@rendec.net>, <sascha.bischoff@arm.com>, <oupton@kernel.org>,
	<fuad.tabba@linux.dev>, <joey.gouly@arm.com>, <seiden@linux.ibm.com>,
	<suzuki.poulose@arm.com>, <wangzhigang17@huawei.com>, Zenghui Yu
	<yuzenghui@huawei.com>
Subject: [PATCH v4 0/2] irqchip/gic-v5: Replace the dead linear IST ID cap with a build-time check
Date: Fri, 11 Dec 2026 12:01:39 +0800
Message-ID: <20261211040141.213-1-yuzenghui@huawei.com>
X-Mailer: git-send-email 2.23.0.windows.1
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

The linear IST size cap in gicv5_irs_init_ist_linear() is dead code: the
table is at most 256KB, well below KMALLOC_MAX_SIZE. Remove the cap and
enforce the maximum possible size at build time instead. Patch #1 moves the
ISTE/IST size helpers to the shared header so the driver can use them.

* From v3 [1]:
  - fix a comment typo
  - make the comment generic
  - (hopefully) this is the final version

[1] https://lore.kernel.org/20261208130904.643-1-yuzenghui@huawei.com

Zenghui Yu (2):
  irqchip/gic-v5: Move the ISTE/IST size helpers to the shared header
  irqchip/gic-v5: Replace the dead linear IST ID cap with a build-time
    check

 arch/arm64/kvm/vgic/vgic-v5-tables.c |  4 ---
 drivers/irqchip/irq-gic-v5-irs.c     | 39 +++++++++++++---------------
 include/linux/irqchip/arm-gic-v5.h   |  5 ++++
 3 files changed, 23 insertions(+), 25 deletions(-)

-- 
2.33.0

