Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338854;
	b=lq7LagC4NlasKHh7RE/e2+AxFcOZloQZKuajnugsY2FCTdPxVT/lVZ6KkEgt9/82YJqU
	 EhBEaCJrk/tUueKXkYmToLG37UVDREaD+mOj0Bo/anPqjAUQ/99SCwKWNzCh0T5UVnSuG
	 pRibVXgZA7azyQ0mBxhZ95jkX+OCMXbT9IpgiwHWwyiqSijTwkKflAktim0YjzJZKIdIE
	 yzIVp4sFCMIWF88TrM4eTENtXSc9QCganp7tVNd/xex8q090CDT95KjrG0DXFr24AOExm
	 0waLcxveR8tRrnWn4MXbghFWIZq3KRaY6rpRu12LMIm1GA2jHpC5kyOm1fNzOsCFS5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338854;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=dtlodQ8YvEALRO5ddPPSx6Ylqc2id5gizQVxpH/S7eo=;
	b=kLZ/70pdkK3BzjIoU6g62NUzi0ICseQJr8umxsjF3ptQT999E2rNDPVlXuTzGDqwKJy3
	 JomiIG2/tXQ737U6/Esr+T9DPkLEZPmz9S/PVjm1lIhAVQZ7hVHvoUiA3ok7OE1f2ZE5S
	 wV4EaHSIJg8oaqaI+PTwD/8PvRSVyiH7xubDfEJg3nnugKIsLBu/guWhgstfdoelggePe
	 CPfdQIZ3HuqlUOViHuzsmVYT2uqlPKJp3dABc5fhOCtUfl3Ts+gUVm/edtY9AUDWbBQii
	 zSZ8OjMim3F7UXpoM43jQpE0bMNrPjWzj+UhjdH3K45v+CEMOY7fUATkeYS5R/QmkYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=mUDlk01w;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8D71F606A31F
	for <kvmarm@lists.linux.dev>; Tue, 15 Dec 2026 12:47:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D71F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=mUDlk01w
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 37F2A143D;
	Tue, 15 Dec 2026 04:47:30 -0800 (PST)
Received: from entos-yitian-01.Arm.com (unknown [10.168.196.233])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 147B93F86F;
	Tue, 15 Dec 2026 04:47:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797338852; bh=FmheRshzs1s2neUjuDqxkn/b7QnQCdnfFyEu3UxdiEo=;
	h=From:To:Cc:Subject:Date:From;
	b=mUDlk01wE0qOH+sQaflGJv0BT1Zfpm4EuyN2//rIhAb+ITHzD+SMp6ug42cEZUVZo
	 Ro1Vbk70idT2S1mVe48aKzg95EJgwJIOlMqqK1M/h+lVee84eHA6CKOlz4MhaTbp0x
	 btiRsSxYRPMgOsQ8vMMaDOoEvlTGjfDjsfHOXuSA=
From: Jia He <justin.he@arm.com>
To: Marc Zyngier <maz@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>
Cc: nd@arm.com,
	Jia He <justin.he@arm.com>,
	Radu Rendec <radu@rendec.net>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Nianyao Tang <tangnianyao@huawei.com>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] irqchip/gic-v3-its: Work around GIC-700/700T/720AE VMAPP errata
Date: Tue, 15 Dec 2026 12:47:01 +0000
Message-Id: <20261215124701.3374208-1-justin.he@arm.com>
X-Mailer: git-send-email 2.34.1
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

GICv4.1 defines VMAPP {V=0} as self-synchronising, so the driver does
not follow it with a VSYNC. On GIC-700 (erratum 4850137), GIC-700T
(erratum 4860755) and GIC-720AE (erratum 4860751), the ITS advances
GITS_CREADR without waiting for the Distributor to complete the unmap.
As a result:

- the virtual pending table can still be read or written for some time
  after a VMAPP {V=0, Alloc=1};

- a VMAPP {V=0, Alloc=0} and a VMAPP {V=0, Alloc=1} issued on different
  ITSs can be reordered, leading to spurious VMAPP_NO_MAP errors.

The erratum requires a SYNC or VSYNC on the same ITS after the VMAPP.
Use a VSYNC: on affected parts, keep the vPE as the sync object for
the unmap, so that the driver follows it with a VSYNC as on GICv4.0.
The driver waits for the VSYNC before unmapping the vPE from the next
ITS, which also takes care of the reordering.

This VSYNC was removed by commit 80e9963fb3b5 ("irqchip/gic-v3-its:
Fix VSYNC referencing an unmapped VPE on GIC v4.1"), since the
architecture allows a VSYNC to a vPE that is not mapped to generate
an SError. The affected parts do not report an error in this case.

No fixed revision is currently documented. Match by product ID and
implementer, leaving the workaround enabled for all revisions of
these products.

The additional VSYNC is only issued when unmapping a vPE; it does
not add overhead to the normal interrupt delivery or vCPU load/put
paths.

Suggested-by: Marc Zyngier <maz@kernel.org>
Signed-off-by: Jia He <justin.he@arm.com>
---
 Documentation/arch/arm64/silicon-errata.rst |  6 ++++
 drivers/irqchip/irq-gic-v3-its.c            | 33 +++++++++++++++++++--
 2 files changed, 37 insertions(+), 2 deletions(-)

diff --git a/Documentation/arch/arm64/silicon-errata.rst b/Documentation/arch/arm64/silicon-errata.rst
index bffaa46c664b..e7a9cea22519 100644
--- a/Documentation/arch/arm64/silicon-errata.rst
+++ b/Documentation/arch/arm64/silicon-errata.rst
@@ -299,6 +299,12 @@ stable kernels.
 +----------------+-----------------+-----------------+-----------------------------+
 | ARM            | GIC-700         | #2941627        | ARM64_ERRATUM_2941627       |
 +----------------+-----------------+-----------------+-----------------------------+
+| ARM            | GIC-700         | #4850137        | N/A                         |
++----------------+-----------------+-----------------+-----------------------------+
+| ARM            | GIC-700T        | #4860755        | N/A                         |
++----------------+-----------------+-----------------+-----------------------------+
+| ARM            | GIC-720AE       | #4860751        | N/A                         |
++----------------+-----------------+-----------------+-----------------------------+
 | ARM            | SI L1           | #4311569        | ARM64_ERRATUM_4311569       |
 +----------------+-----------------+-----------------+-----------------------------+
 | ARM            | CMN-650         | #3642720        | N/A                         |
diff --git a/drivers/irqchip/irq-gic-v3-its.c b/drivers/irqchip/irq-gic-v3-its.c
index 86222ce8b901..e12c7df533b8 100644
--- a/drivers/irqchip/irq-gic-v3-its.c
+++ b/drivers/irqchip/irq-gic-v3-its.c
@@ -49,6 +49,7 @@
 #define ITS_FLAGS_WORKAROUND_CAVIUM_23144	(1ULL << 2)
 #define ITS_FLAGS_FORCE_NON_SHAREABLE		(1ULL << 3)
 #define ITS_FLAGS_WORKAROUND_HISILICON_162100801	(1ULL << 4)
+#define ITS_FLAGS_VMAPP_NEEDS_VSYNC		(1ULL << 5)
 
 #define RD_LOCAL_LPI_ENABLED                    BIT(0)
 #define RD_LOCAL_PENDTABLE_PREALLOCATED         BIT(1)
@@ -895,9 +896,11 @@ static struct its_vpe *its_build_vmapp_cmd(struct its_node *its,
 			its_encode_alloc(cmd, alloc);
 			/*
 			 * Unmapping a VPE is self-synchronizing on GICv4.1,
-			 * no need to issue a VSYNC.
+			 * no need to issue a VSYNC, except on parts that can
+			 * still write to the VPT after the unmap.
 			 */
-			vpe = NULL;
+			if (!(its->flags & ITS_FLAGS_VMAPP_NEEDS_VSYNC))
+				vpe = NULL;
 		}
 
 		goto out;
@@ -4892,6 +4895,14 @@ static bool its_set_non_coherent(void *data)
 	return true;
 }
 
+static bool its_enable_vmapp_vsync(void *data)
+{
+	struct its_node *its = data;
+
+	its->flags |= ITS_FLAGS_VMAPP_NEEDS_VSYNC;
+	return true;
+}
+
 static bool __maybe_unused its_enable_quirk_hip09_162100801(void *data)
 {
 	struct its_node *its = data;
@@ -4988,6 +4999,24 @@ static const struct gic_quirk its_quirks[] = {
 		.init   = its_enable_rk3588001,
 	},
 #endif
+	{
+		.desc	= "ITS: GIC-700 erratum 4850137",
+		.iidr	= 0x0400043b,
+		.mask	= 0xff000fff,
+		.init	= its_enable_vmapp_vsync,
+	},
+	{
+		.desc	= "ITS: GIC-700T erratum 4860755",
+		.iidr	= 0x0800043b,
+		.mask	= 0xff000fff,
+		.init	= its_enable_vmapp_vsync,
+	},
+	{
+		.desc	= "ITS: GIC-720AE erratum 4860751",
+		.iidr	= 0x0700043b,
+		.mask	= 0xff000fff,
+		.init	= its_enable_vmapp_vsync,
+	},
 	{
 		.desc   = "ITS: non-coherent attribute",
 		.property = "dma-noncoherent",

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.34.1

