Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798309385;
	b=1xRRhHcFqf6tJo7vnv+owqIgUGs2++buvVsKysJhKgvvXGLrxx+eHrnzGdLcGooMQ4Mr
	 Jc7dGZV2NzAQ9UeVKDTDPUs5HN6DyAeUVj8slvPZqfNteS09fcdkD04DDaZ+jUNltorI4
	 BM9KHK5bebpKCTw1pTOuIht1Kwh/TkmZt/X9b872iupaPCbzmKgEj4P8ceZYTfeU5ZncZ
	 tBDpG6kNnd9GpK3m8tiEVSyuS4RFYFbcR2RVjqziBC2J5U6P2cQiZvmcLdfkpAtVCUIEu
	 e57oYBYO42WKdGbG7dDeYJHNhAVPEyyKZT0IZKQ7b67046XNZI/DPv5hvXx3fZmNdNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798309385;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Q/neG4+Qifs9hPf1+keVulFUF7pk3UokQnwwRhmi/ZE=;
	b=UlXwKbba0rdP+v52imBGjdPyrSkftDpfmbBWy/1yhSPS/fvO+m1j+VRZH5Kb3yku0BNk
	 41pga2SVTFOJoq2Jb5ZJavNiwaQknmwdgbfIZNvcjDlLF0N48Hsz/JcExaQsCXWoWCftW
	 AxdjwTdR/ZOhjC7wJmhIjXYOmUFvYjN+MZ6s5kqOQX7PzoECYQDSlQaG7+CuOp5t+XpPt
	 nk5e8eleGJ5ylWNXdeCFHM3KlzeBmbrGAhHmpj/EDAIIqzcJSXDcDf0Eu3ChZnuAZu6hb
	 KI0ZtK3V1AwEcQYazQZSFNGCuKnL61ZFHi4RQr8XSVlYfhd3077lXlFzOgN+/d9rPfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zypAziM7;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77989606A31F
	for <kvmarm@lists.linux.dev>; Sat, 26 Dec 2026 18:23:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77989606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zypAziM7
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1a3c08d6928so4510673c88.0
        for <kvmarm@lists.linux.dev>; Sat, 26 Dec 2026 10:23:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798309383; x=1798914183; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q/neG4+Qifs9hPf1+keVulFUF7pk3UokQnwwRhmi/ZE=;
        b=zypAziM70tG2Q6mKOQeptGaajFbNklbT3TZVFLj2c5+CAJeIBQNJB6okIYZn8hyJJc
         oEWY8abqO8YV+etwMJu+Kum5nIBms+/cGukv+ra1bmeSYTh5vgG2po8Ode/AHRwD3Pf5
         /pcg2aPgWkTKGdqNsXKb6EB5q5lYirjbSjUPgu7SUDxo02KxeibJSQUQHdpjW74UNuyI
         FN2k3St67Q/UdHN93B8KHcFTbKljcZlvOKfW3iS0w9HHRmh6vy3B46GAYteHM/1n5ZGK
         Aci+4UBOlOAO37pyBsbyrqntLGZhNucZWdStR+0W/sJ5o/CXbrCJkr9H9s6xsgdGLeMR
         LI3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798309383; x=1798914183;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q/neG4+Qifs9hPf1+keVulFUF7pk3UokQnwwRhmi/ZE=;
        b=OTzVg414/pUwNNc6lGpoCiqO3cPKb9YiGcWIYcc5kLEqs6lMXA0xBztoC3UKeDpDdl
         Wc6GRcSX5vphVovjyPItHV6bkiTMUgYAFrJ6dt91h+tqMFmHXh+kj84KwSmyg23F/8bZ
         v0U2nRUNTmVMnxvyt4khgb6L3UhiFhhGSrL+xkLDSDVscvUAeAy8miGw0E2xgWBYGvbX
         rNEqqcFkGf6NFyRA48Vl0KjsVrOjpzMcxqTKU2I/sEUiQ0hCuvmzCRQsVfrBlF/M9n1m
         2jvmrZZkGS2aChQQCVBWaMuiKm7XYpkarhQGmdcc+uT5pmui58jJbRm1ENIuDSqrzJW1
         aMpA==
X-Forwarded-Encrypted: i=1; AL+hErF17cXC01gwqPofufCd0eEjP7j//IuR+nFUY/6FSA6FKbLN8t0igWThafRADhwDGfnYK/ng+s8=@lists.linux.dev
X-Gm-Message-State: AB4q+uGu81GYE35wvP1NtR77pmMMviU8JAFiGLQ+kSl7j4sDumu6Zd80
	gFWV9tjeT/Bdmlcm1tH7M+0fFRjQEBjg4ZgnBhh60/XtugwOyLzpV3aC
X-Gm-Gg: AZFdTZedsoeuCB/usQRU6lujnbuF5GQHqTHGap3/j9YVhmeuUV9fRkycnh2nXBpBust
	g8RfOB5j/pHdASGE97tfyqjWO0lSicz3vVVws7R7X/5uafELLOD8uz3pAqfsXZCqJaZSr+ZulPt
	6wIX0lDUJje4R3JCXmYISl9zyrMiE1tq1fuu32YPzKRn1axukjFAu1DLca/pEiTBFphHoPStNLA
	gmHGksqPo4brs7QDNlVFtcYS4i1hBWG0o+f55wVb0AFGKg1Q1h8ZvRZ17qq3fRgFkF6ZgmuZyVy
	ZcFKHIi6P4xRyIwV45E6cDKXFoC5GmmFtF455EuKtsA58gqXyT1BBL/DdH/qLHLrRNoBBwVnr8T
	qValt0I04ESgEFG0bimMphsU8qqHmMAhVeV5fvMBFvtF/mw8Ig4diIEPOZ0+8yZIu55CKebxiIc
	ZVHPIWQ4tyXNrckwuFk3a5zrhIraDQ5B05yewpMBaboPDTGdE59njAxA0ZmVGg8gv7a1B5PsbY4
	JtZ3u/Wva02baiuV/TtD036ieLTysLdT+2pI3AKsb1UPWrHFpnVKGGdONbfkuysO1IspCVtKK2l
	tlNDx/QWJJnR4O2D+fLLRwiuom5sWFk8wH73F0IMF0AvjtNnCaJ4COtWYgKi2RNYM9CJY8hZ3UB
	+m9UqNjStDcIRquPmUK+d5OHjkjXipr486Da1bXahFzuDGQx5UA==
X-Received: by 2002:a05:701a:6999:10b0:1c3:8010:ee2e with SMTP id a92af1059eb24-1c9b5de3a9fmr12376820c88.11.1798309383459;
        Sat, 26 Dec 2026 10:23:03 -0800 (PST)
Received: from localhost.localdomain ([2405:201:301c:f8cd:550c:e6fd:8f14:e269])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm79050730c88.11.2026.12.26.10.22.57
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 10:23:03 -0800 (PST)
From: Aryan Sinha <sinha.aryan03@gmail.com>
To: catalin.marinas@arm.com,
	will@kernel.org,
	maz@kernel.org,
	oupton@kernel.org
Cc: fuad.tabba@linux.dev,
	joey.gouly@arm.com,
	seiden@linux.ibm.com,
	suzuki.poulose@arm.com,
	yuzenghui@huawei.com,
	sven@kernel.org,
	j@jannau.net,
	neal@gompa.dev,
	michael.reeves077@gmail.com,
	myrialsarvay@gmail.com,
	yureka@cyberchaos.dev,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	asahi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Aryan Sinha <sinha.aryan03@gmail.com>
Subject: [PATCH RFT] arm64: Add Apple M5 Max and M6 CPU IDs for KVM
Date: Sat, 26 Dec 2026 23:52:23 +0530
Message-ID: <20261226182253.20231-1-sinha.aryan03@gmail.com>
X-Mailer: git-send-email 2.46.0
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

M5 Max and M6 (T8152, Komodo) are not in the kernel yet, so KVM
cannot apply the workarounds which it needs on Apple CPUs. These are the
PMUv3 traps, the broken SEIS and the TDIR detection.

Add the part numbers and use them in both the lists, same as it is done
for M5. The M5 Max numbers are from cpuid.h of xnu, where it is called
Sotra C, and the M6 numbers are m6 mini.

Link: https://github.com/apple-oss-distributions/xnu/blob/xnu-12377.121.6/osfmk/arm/cpuid.h
Signed-off-by: Aryan Sinha <sinha.aryan03@gmail.com>
---

Notes:
    This is on top of my series "arm64: KVM support for Apple M4 Pro, M4 Max
    and M5" [1], as it is touching the same lines.
    
    In that series I left out M5 Max because its device tree is not there. But
    M5 Pro is already in the lists without a device tree, so I am adding M5 Max
    and M6 also in the same way.
    
    I do not have this hardware, so this is NOT tested and it needs a
    Tested-by.
    
    M6 is having three types of cores, but only two part numbers are known. If
    someone has this machine, please check the MIDR of all the cores.
    
    [1] https://lore.kernel.org/r/cover.1798307360.git.sinha.aryan03@gmail.com

 arch/arm64/include/asm/cputype.h | 10 ++++++++++
 arch/arm64/kernel/cpu_errata.c   |  4 ++++
 arch/arm64/kernel/cpufeature.c   |  4 ++++
 3 files changed, 18 insertions(+)

diff --git a/arch/arm64/include/asm/cputype.h b/arch/arm64/include/asm/cputype.h
index ce5ea439e..2536f8817 100644
--- a/arch/arm64/include/asm/cputype.h
+++ b/arch/arm64/include/asm/cputype.h
@@ -174,6 +174,10 @@
 #define APPLE_CPU_PART_M5_HIDRA_PCORE	0x063
 #define APPLE_CPU_PART_M5_PRO_SOTRA_MCORE	0x064
 #define APPLE_CPU_PART_M5_PRO_SOTRA_PCORE	0x065
+#define APPLE_CPU_PART_M5_MAX_SOTRA_MCORE	0x068
+#define APPLE_CPU_PART_M5_MAX_SOTRA_PCORE	0x069
+#define APPLE_CPU_PART_M6_KOMODO_ECORE	0x072
+#define APPLE_CPU_PART_M6_KOMODO_PCORE	0x073
 
 #define AMPERE_CPU_PART_AMPERE1		0xAC3
 #define AMPERE_CPU_PART_AMPERE1A	0xAC4
@@ -296,6 +300,12 @@
 	MIDR_CPU_MODEL(ARM_CPU_IMP_APPLE, APPLE_CPU_PART_M5_PRO_SOTRA_MCORE)
 #define MIDR_APPLE_M5_PRO_SOTRA_PCORE \
 	MIDR_CPU_MODEL(ARM_CPU_IMP_APPLE, APPLE_CPU_PART_M5_PRO_SOTRA_PCORE)
+#define MIDR_APPLE_M5_MAX_SOTRA_MCORE \
+	MIDR_CPU_MODEL(ARM_CPU_IMP_APPLE, APPLE_CPU_PART_M5_MAX_SOTRA_MCORE)
+#define MIDR_APPLE_M5_MAX_SOTRA_PCORE \
+	MIDR_CPU_MODEL(ARM_CPU_IMP_APPLE, APPLE_CPU_PART_M5_MAX_SOTRA_PCORE)
+#define MIDR_APPLE_M6_KOMODO_ECORE MIDR_CPU_MODEL(ARM_CPU_IMP_APPLE, APPLE_CPU_PART_M6_KOMODO_ECORE)
+#define MIDR_APPLE_M6_KOMODO_PCORE MIDR_CPU_MODEL(ARM_CPU_IMP_APPLE, APPLE_CPU_PART_M6_KOMODO_PCORE)
 #define MIDR_AMPERE1 MIDR_CPU_MODEL(ARM_CPU_IMP_AMPERE, AMPERE_CPU_PART_AMPERE1)
 #define MIDR_AMPERE1A MIDR_CPU_MODEL(ARM_CPU_IMP_AMPERE, AMPERE_CPU_PART_AMPERE1A)
 #define MIDR_MICROSOFT_AZURE_COBALT_100 MIDR_CPU_MODEL(ARM_CPU_IMP_MICROSOFT, MICROSOFT_CPU_PART_AZURE_COBALT_100)
diff --git a/arch/arm64/kernel/cpu_errata.c b/arch/arm64/kernel/cpu_errata.c
index c1837dc40..924d7b46c 100644
--- a/arch/arm64/kernel/cpu_errata.c
+++ b/arch/arm64/kernel/cpu_errata.c
@@ -335,6 +335,10 @@ static const struct midr_range apple_cpus[] = {
 	MIDR_ALL_VERSIONS(MIDR_APPLE_M5_HIDRA_PCORE),
 	MIDR_ALL_VERSIONS(MIDR_APPLE_M5_PRO_SOTRA_MCORE),
 	MIDR_ALL_VERSIONS(MIDR_APPLE_M5_PRO_SOTRA_PCORE),
+	MIDR_ALL_VERSIONS(MIDR_APPLE_M5_MAX_SOTRA_MCORE),
+	MIDR_ALL_VERSIONS(MIDR_APPLE_M5_MAX_SOTRA_PCORE),
+	MIDR_ALL_VERSIONS(MIDR_APPLE_M6_KOMODO_ECORE),
+	MIDR_ALL_VERSIONS(MIDR_APPLE_M6_KOMODO_PCORE),
 	{},
 };
 
diff --git a/arch/arm64/kernel/cpufeature.c b/arch/arm64/kernel/cpufeature.c
index acadf08d8..51a0a4492 100644
--- a/arch/arm64/kernel/cpufeature.c
+++ b/arch/arm64/kernel/cpufeature.c
@@ -2223,6 +2223,10 @@ static bool can_trap_icv_dir_el1(const struct arm64_cpu_capabilities *entry,
 		MIDR_ALL_VERSIONS(MIDR_APPLE_M5_HIDRA_PCORE),
 		MIDR_ALL_VERSIONS(MIDR_APPLE_M5_PRO_SOTRA_MCORE),
 		MIDR_ALL_VERSIONS(MIDR_APPLE_M5_PRO_SOTRA_PCORE),
+		MIDR_ALL_VERSIONS(MIDR_APPLE_M5_MAX_SOTRA_MCORE),
+		MIDR_ALL_VERSIONS(MIDR_APPLE_M5_MAX_SOTRA_PCORE),
+		MIDR_ALL_VERSIONS(MIDR_APPLE_M6_KOMODO_ECORE),
+		MIDR_ALL_VERSIONS(MIDR_APPLE_M6_KOMODO_PCORE),
 		{},
 	};
 	struct arm_smccc_res res = {};

base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
prerequisite-patch-id: 4c540a39077633f4805a7563adbaf00fd8a30048
prerequisite-patch-id: 3abac7e7a5083363dff0e436f3a304c046f16f2a
-- 
2.46.0

