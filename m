Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796291860;
	b=Bi9VZViih92UypMtojcEeaG0+Kl5CpVntzcn8HOz9X3hI/7rIgKUvqtEO6TtN+KxCk3s
	 GAIm8J4b9guXx1OuLyYViec/nZokLw70HHc1sYAUzbAB6yeGNRrD2L5EQ8isiXXEDWyD8
	 0ZaR3FyRdOwbggwOQeOcW585Xts6dhuwQGvc9Gj7C/FRuMbrjP3Nj0fC4QgoE+o3qSfOg
	 ACPDPZEDAozMPYzx8P+dh8Had3ER4ChH8OJ4r8uOMi34uhOMp1WqYybRdMZpP6vBkX96l
	 AxepNjrliZc6x70T+i6ivqjrHj2bJxZ+KnYqYBvEbZNwsOJ5yFpBTYKxVQbLbWVC1vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796291860;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=XE1YC+eY7Jz0jA3eGCk2CpNcrDIfnFDBSTzOisOVH3Q=;
	b=c6nmDee43Yyt60/UbI/qz3W9ME3jf+GS8k0YZJ0Smzs5ruGlPQY170l6j9PZKU5oOcbT
	 3WxCMwVSW+4S8pOGGDLLOM/DEPOcMfEq95uDfTKR675QbLs9M/Idb7Dg2O4UcmglI9DiQ
	 rOthVRMxLWaHLVvmVSMqg6QKEBi++5MzwIFs3xNAcYdf3iWpPrVOx+cmOOQ0YRg2y8If/
	 qwjg05gukIKgEV7H4XNro0HzSwP9xDPXkBeCm0xvQBj5Vhz4eVrAfJtSY35ieqRRupB+t
	 mvjdBe+Dv/ZfmpCVu5BBI1Jcw79hjmC/8mTrSxoffFJYOipj7JInrOjxIiS/oeYhgEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="E77N/lBw";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40546606A32D;
	Thu,  3 Dec 2026 09:57:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E77N/lBw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FEF71F00898;
	Thu,  3 Dec 2026 09:57:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796291859;
	bh=XE1YC+eY7Jz0jA3eGCk2CpNcrDIfnFDBSTzOisOVH3Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=E77N/lBwURxerTIqZr2XhJgceyDVYTR/i1gyvWFg+m7hnpRO29vjTmjAGK3XvHGV/
	 r5ZMNcvqy9IaQhnAE5pf87WGZT06L56c5ksfGm5d3tTHxxKC4KnJNJvO5Z2i8mVUAV
	 8IraEJHlKmN02DDCOvnizC9Kjm+f0VCvHJlmFH2vea+OKQ7VMYFkxO9CMTOKzNLJCp
	 aemf7ueQSsz0BvpB0YZfankFes/D40bAWXlHe57dAG5kHgD4eU1ZlLw/+ePqO5zs5E
	 gThL/+9qoc/nMVmR2O1hSCT3EjQHL4Zuror4Ip/fMGmKP42ZD+cD7FMYwW1XvlbQhD
	 eNfEExEtR8W9g==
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
	Sven Schnelle <sven@linux.ibm.com>,
	Yicong Yang <yangyicong@hisilicon.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Zhou Wang <wangzhou1@hisilicon.com>,
	kvmarm@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 4/4] kselftest/arm64: Add HWCAP test for FEAT_LS64_ACCDATA
Date: Thu,  3 Dec 2026 10:57:03 +0100
Message-ID: <20261203095703.655796-5-arnd@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203095703.655796-1-arnd@kernel.org>
References: <20261203095703.655796-1-arnd@kernel.org>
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
 tools/testing/selftests/arm64/abi/hwcap.c | 50 +++++++++++++++++++++++
 1 file changed, 50 insertions(+)

diff --git a/tools/testing/selftests/arm64/abi/hwcap.c b/tools/testing/selftests/arm64/abi/hwcap.c
index 19fca95f7c22..4c89a897837d 100644
--- a/tools/testing/selftests/arm64/abi/hwcap.c
+++ b/tools/testing/selftests/arm64/abi/hwcap.c
@@ -693,6 +693,48 @@ static void ls64_sigill(void)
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
+	 * must have created a PASID that can be used as ACCDATA.
+	 *
+	 * For testing the ABI, check only that st64bv0 on a user
+	 * address gives the expected SIGBUS error when the instruction
+	 * is not enabled for this thread. If it was enabled, the
+	 * error status would be reported in 'st' instead of a signal,
+	 * but that can only be tested if a PASID is set for this thread.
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
@@ -1300,6 +1342,14 @@ static const struct hwcap_data {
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

