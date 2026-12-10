Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914490;
	b=cyk3+bgtO26jfr+irNAYUJJB9vRJ1dq+OyvUpNNdTzgyQVTlB5g3m28Q/yH9Zt4JyrUr
	 VJpdse4FvpvVurBwumJTDJ1WZfOrzUaMUK6Ld79nn5XsZ/lbrHQG9ZyNS4AifZoQwAfjl
	 htQAyHAX8uv45p7QT+YmSfJ7NGu3kxRJWiUKjmYI2JJKpxZQe7aym7nBT5o+omv8o3mfb
	 hpHMdW9LbuNJMzE3MOyYmjgDzWsY7BzKtRIhnEBNapOPpdgCeFrFLaSqguXn7FuFo4lEP
	 NITCNUCVHYl+izp/ELIJuk1mIq4uNm4lvEUzCWecw8dZRlbS99IU4mtQYKeqwYQonSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914490;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=vbfgov/S9/wCpyCWrw+ssPNoFWCGGbmbiWreTiYcmkk=;
	b=TfYEbHJIs3MUHf+R6bYjgrZVHRtAOvelJDYqdcLVClj1NN3Wh/L3pQgrt33EdySXQPtO
	 fJJZPOoKnI2cNB5uAoKHI2CchdoUUM2QEfPJP2J9rsLBnlmrbUXGVP0I5BqIIdtmgugWh
	 Dvs2DTMHr8NRrTg3eSwViZkCfqqeSRmZyBwn9UpBgGpY/9wWzFmz1wdFyo95ez9kWjIeB
	 NWW5HOd37z602k2+LQaKg+oP2yxXqZUWY0Ec8LJi3CdaXbS5icBQiDqqi/NZiAcE/CwtE
	 T7b5+JX19FZ3xGDATOpCmZH7+ijrll3ROtvhpkWWCoFsyJDO+AQWDMvZ3ml6W2qu1dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AhhTOuBP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C1F1606A335;
	Thu, 10 Dec 2026 14:54:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AhhTOuBP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C49F1F00A06;
	Thu, 10 Dec 2026 14:54:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796914489;
	bh=vbfgov/S9/wCpyCWrw+ssPNoFWCGGbmbiWreTiYcmkk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AhhTOuBPB+UA99xvd3HDaQIIzwgM87pdIGVXYPqgQFbmurVPwi5O/86+2wCVlOt0N
	 9XXffN6Y1fCz2VKU06pu5+nWSXx9Ov2VkByAb17yhqj2GWhU3EWDFUCm4drj6jrcW0
	 Jl+QdNddrNcuBrUz8USn0oMZ3Ky+HLW5NkUnmLdeJbEZ0ASZRkHL/A+Nl2cc24+jTP
	 yoFs6YvATQ+rT+05zforZ0YGUhZ6Xcfa73Lm3e2UTxwIVXAiVahvus+c2TKItidI0d
	 LJLrI6ncdYZYEdL7ND2TC6dwEC22eeF9j3P7cm84F3OMbO6ssRtJCuHby5L53QW+3E
	 W5w5NyJe964Vw==
From: Arnd Bergmann <arnd@kernel.org>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Will Deacon <will@kernel.org>
Cc: Arnd Bergmann <arnd@arndb.de>,
	apais@microsoft.com,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	hargar@linux.microsoft.com,
	Joey Gouly <joey.gouly@arm.com>,
	Marc Zyngier <maz@kernel.org>,
	Navneet Singh <navneetsingh@microsoft.com>,
	Oliver Upton <oupton@kernel.org>,
	rlmenge@gmail.com,
	Siddharth Chintamaneni <sidchintamaneni@gmail.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Yicong Yang <yangyicong@hisilicon.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Zhou Wang <wangzhou1@hisilicon.com>,
	kvmarm@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 4/4] kselftest/arm64: Add HWCAP test for FEAT_LS64_ACCDATA
Date: Thu, 10 Dec 2026 15:54:06 +0100
Message-ID: <20261210145406.2786343-5-arnd@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210145406.2786343-1-arnd@kernel.org>
References: <20261210145406.2786343-1-arnd@kernel.org>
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

From: Arnd Bergmann <arnd@arndb.de>

Add tests for FEAT_LS64_ACCDATA, similar to FEAT_LS64 test added in
57a96356bb69 ("kselftest/arm64: Add HWCAP test for FEAT_LS64").

st64bv0 only works on very specific devices and returns a bus error on
anything else, but an illegal instruction on machines without the feature.

Based on an earlier patch by Yicong Yang.

Cc: Yicong Yang <yangyicong@hisilicon.com>
Link: https://lore.kernel.org/all/20241202135504.14252-4-yangyicong@huawei.com/
Signed-off-by: Arnd Bergmann <arnd@arndb.de>
---
 tools/testing/selftests/arm64/abi/hwcap.c | 54 +++++++++++++++++++++++
 1 file changed, 54 insertions(+)

diff --git a/tools/testing/selftests/arm64/abi/hwcap.c b/tools/testing/selftests/arm64/abi/hwcap.c
index 19fca95f7c22..22fcb68d514a 100644
--- a/tools/testing/selftests/arm64/abi/hwcap.c
+++ b/tools/testing/selftests/arm64/abi/hwcap.c
@@ -693,6 +693,52 @@ static void ls64_sigill(void)
 	/* ST64B x0, [x8] */
 	asm volatile(".inst 0xf83f9100" : : "r" (xt_1), "r" (xn)
 		     : "x1", "x2", "x3", "x4", "x5", "x6", "x7");
+	sigaction(SIGBUS, &old, NULL);
+}
+
+static void ls64_accdata_sigill(void)
+{
+	struct sigaction ign, old;
+	char dst[64] __aligned(64);
+
+	/*
+	 * Like LS64, LS64_ACCDATA requires both the feature to be
+	 * available in hardware, and the address to be on a device
+	 * capable of the transaction.
+	 * In addition, the device driver that has mapped the device
+	 * must have created a PASID that can be used as ACCDATA
+	 * for shared virtual addressing.
+	 *
+	 * For testing the ABI, check only that st64bv0 on a user
+	 * gives SIGILL without the hwcap, but ignore the expected
+	 * SIGBUS that happens when the HWCAP is enabled but PASID
+	 * is not.
+	 *
+	 * With PASID enabled, the error status would be reported in
+	 * 'st' instead of SIGBUS, but that can only be tested if a
+	 * PASID is set for this thread.
+	 */
+	ign.sa_sigaction = ignore_signal;
+	ign.sa_flags = SA_SIGINFO | SA_RESTART;
+	sigemptyset(&ign.sa_mask);
+	sigaction(SIGBUS, &ign, &old);
+
+	register void *xn asm ("x8") = dst;
+	register u64 xt_1 asm ("x0") = 1;
+	register u64 xt_2 asm ("x1") = 2;
+	register u64 xt_3 asm ("x2") = 3;
+	register u64 xt_4 asm ("x3") = 4;
+	register u64 xt_5 asm ("x4") = 5;
+	register u64 xt_6 asm ("x5") = 6;
+	register u64 xt_7 asm ("x6") = 7;
+	register u64 xt_8 asm ("x7") = 8;
+	register u64 st asm ("x9");
+
+	/* ST64BV0 x9, x0, [x8] */
+	asm volatile(".inst 0xf829a100" : "=r" (st) :
+			"r" (xt_1), "r" (xt_2), "r" (xt_3), "r" (xt_4),
+			"r" (xt_5), "r" (xt_6), "r" (xt_7), "r" (xt_8),
+			"r" (xn));
 
 	sigaction(SIGBUS, &old, NULL);
 }
@@ -1300,6 +1346,14 @@ static const struct hwcap_data {
 		.sigill_fn = ls64_sigill,
 		.sigill_reliable = true,
 	},
+	{
+		.name = "LS64_ACCDATA",
+		.at_hwcap = AT_HWCAP3,
+		.hwcap_bit = HWCAP3_LS64_ACCDATA,
+		.cpuinfo = "ls64accdata",
+		.sigill_fn = ls64_accdata_sigill,
+		.sigill_reliable = true,
+	},
 };
 
 typedef void (*sighandler_fn)(int, siginfo_t *, void *);
-- 
2.53.0

