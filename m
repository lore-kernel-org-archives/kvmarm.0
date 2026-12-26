Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798307684;
	b=oO1RVw3taKvYw8iOk0/awX19rAj+SX4HAZpFDnxVh/wdToGgZYgLOCr9Ra5weOK7322h
	 7ECmmI8eBwbHzqrIfOm9o0ogrnBkwGqM7A4ifg0XhIqROzhr4hTp7Q/2pv8MlUTjz/qOl
	 z4Y8E7sMPi5/fKBt8DMR8PLXLPUy6MGtw17L7GmB/xjmMsWW7lqAbLrRRYG1p0oD5gpDR
	 a6e1DxKaZxgv0nTAEEweSKTeRxWVp68FfPOW8zGnuCS0Lnt2H+cLy/zfXTwEvyBLztQ3R
	 lO6v3Io0706aFGeEUVliQiWRDsvEfbjz49i4ridZI9BV3s7xDYHpZ/xeF7qPDg3km4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798307684;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NkViYoew7X3VJSkf9gqjbj4Wrtro11JuMk3vRlTq9Ec=;
	b=cZXG98T+lnH808QY/Tk2pbq31ybmAtB6YDBT11OZhpHqMeMgGxxM5RRJr4Kxm5WWXmBr
	 qjLC2/kNxnYjrf5cZQoyjYiRtP40xF33v5eq+soAKB/nltMcJn4GCSz4RN3fDDq5Rvb4+
	 CtA3nRsXJMEsBAyifryQ/SV0+LCPDjVqWBLWlwcEZZOs441Oj1Uz2Tk31Mhr80WYyl1Vh
	 eyQS3C1BU2WZLmVMb8G3/w6PBGRTsnKOdBeyLbtQt5Jv+j8uxIEKf+qmvZhgJuGrOivDc
	 4B7tKZ+v9J6Nk6ryI7cEJOls9ZN4oh10WBQhfTZtOo3a9c3dGK1iiFt1umk+Fqfrikw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sed5qQt7;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D93AB606A320
	for <kvmarm@lists.linux.dev>; Sat, 26 Dec 2026 17:54:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D93AB606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sed5qQt7
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38acbc73b74so4129761eec.0
        for <kvmarm@lists.linux.dev>; Sat, 26 Dec 2026 09:54:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798307683; x=1798912483; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NkViYoew7X3VJSkf9gqjbj4Wrtro11JuMk3vRlTq9Ec=;
        b=Sed5qQt7lH6ebCJCX16y817GtsEceQfpp5pbF6jQeU9qtNi+9SZh5SPOzwpggFE8ah
         y2SeTdJWg4HolEi90aV0sgbSSfXc3FySPa5fb+Rr1OWvX8Ee5Ve3/7JfejW/lEysnefx
         WXMAhEBKw5mUu8sTqaOgdbBj7Voc9+/kPKh0+M8LVwI1SVKBgV0K3CtmgYiUQp0ikE0r
         d0gyuvdBAmDtuyEGBj8ly304jEqF5rArPTdGjrq+RPAF2xamBLJ5JhmPl9woJxNSlRXk
         WTpcNt4YUxCv6Kxjw0ud24FyMphSWfmKwOPEEpssfFN7m71tP6ud9h2LCGiZOtsGmVOJ
         MReg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798307683; x=1798912483;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NkViYoew7X3VJSkf9gqjbj4Wrtro11JuMk3vRlTq9Ec=;
        b=IFOgmXuNwef62PmvA0xfeoSky67zsRdNvDPU5In85IaN0D465/ImdfZBNQll30iTHo
         xD41UlVT1p97uVAmKDkytyHGF0Sz7YrXRW6Q+QJwelASza4mZdqNQ9YrhkJq+0r4c55u
         s8ddPlBqhIQDBJ43tVt+7NhvREJwlKKXv2gzs3PwiRW1vC1bsXEOtoouc7pqpwnbnKJ8
         2GN9SnIUkLB8oSdxq1d1ZKoayfuvEbfmqlRZCJWpvm2oTJEleGCo0ny6hcqgBw4VSxlF
         5AZSxjhnfrjQEEe1RPnYmsO2CAiEhwiHavudCd3q/Y095nsX0b7HIc06HPOyy1uqzHTH
         q2zw==
X-Forwarded-Encrypted: i=1; AL+hErG8aPizUDPlQitTOTYlPmgNyY5h7EL6NFiZ8zA3QUtHUccvZDc04WaMbMuMG1X9Fk4wQSs+wEA=@lists.linux.dev
X-Gm-Message-State: AB4q+uHkVIfnky8skdDQVj+6PrZtV8FX8mAZJ9y0ScdgpPHtKjpCv66u
	f/dX1RnGlcX7+2INaI7ICCEuySLDpmkQSbZpPZaudAuEoz/6ucW2Rsul
X-Gm-Gg: AZFdTZeS7JdyRWBAdIX/9234nAvymJlXugDeKrMgUc6Y2RB5/rNVTyI4wXHsshfKLDC
	zaj2GKO2Cik89lK9zodWMwSSPreAa+tFNDMeDrwrMgOgt/iP+T7REgALf1p9aKmtz2RHwwtdeLQ
	nKKWJ+Wnc3YQKaA6s40Stwqu35MavDoVHeIhH+MUWudSQiDvhK3o9OmopHtQqjHPugAbBg1lzUH
	eU6iOmeR7rD/t/GdAB1wnbOwObREZDJZjNWaesjzu5DXoe1pb2xqklSrx1vhr7IH0iPrpRrpDTF
	8fsmQBWy5w1/FuED5pguHhGkVoDR28fqOyEWxvgHb0CHEmuYzKKlCrFv3oKw5s8vRYWUoGhINWz
	AiRZVaw0o0Cm5JcJI2MIRjHgxhG7epBlyqmkqradmelN9DQQwwabZNX7/4iMDuJSLZVpg2y3fJt
	ut5D3kxP17WNl7lGLGRwxEMq0uMbgqd7RyqebX8/DTnNR8gAIk6WuADlwMZedpi+rxnyJxdxiFH
	Lc5iHZ65Aki/TQjyAIN38k4ZdcP77BVwRDlUEWQDxHTLf8VdAiaVzCZ/KETsZptpRm9JeQ1IKg1
	Cr8UwTDF/aeqJ+QOD6xZEH7uMGvVlHrPxGCPF+QrvqvpTRocEdsLOlUllOM9cHeO34rdi8XdLUs
	HTm4XyNgXM28LLW/PXVY+z3Z+yp+C48HfCM6MP6My701puObn
X-Received: by 2002:a05:7300:115f:20b0:36c:a3ae:936e with SMTP id 5a478bee46e88-38ad4a4aeedmr16472467eec.5.1798307682885;
        Sat, 26 Dec 2026 09:54:42 -0800 (PST)
Received: from localhost.localdomain ([2405:201:301c:f8cd:550c:e6fd:8f14:e269])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d20786ef2sm25055411eec.7.2026.12.26.09.54.36
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 09:54:42 -0800 (PST)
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
Subject: [PATCH RFT 2/2] arm64: Apply Apple Silicon CPU workarounds to M4 Pro, M4 Max and M5
Date: Sat, 26 Dec 2026 23:23:59 +0530
Message-ID: <aff8135f718bcc6a27932ce5ecdf94f79d8dea1a.1798307360.git.sinha.aryan03@gmail.com>
X-Mailer: git-send-email 2.46.0
In-Reply-To: <cover.1798307360.git.sinha.aryan03@gmail.com>
References: <cover.1798307360.git.sinha.aryan03@gmail.com>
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

Device trees of these Macs got merged for 7.5, but the CPUs are missing
in the lists which KVM depends on.

Apple CPUs do not advertise the GICv3 CPU interface in the ID registers,
so without the list entry vgic_ich_vtr() gives 0. KVM then uses only one
list register and traps all the common registers. The broken SEIS
workaround is also not applied, and guests do not get a PMU.

Add them to apple_cpus and has_vgic_v3, same as it is done for the other
Apple CPUs.

Signed-off-by: Aryan Sinha <sinha.aryan03@gmail.com>
---
 arch/arm64/kernel/cpu_errata.c | 6 ++++++
 arch/arm64/kernel/cpufeature.c | 6 ++++++
 2 files changed, 12 insertions(+)

diff --git a/arch/arm64/kernel/cpu_errata.c b/arch/arm64/kernel/cpu_errata.c
index 0ded97d7c..c1837dc40 100644
--- a/arch/arm64/kernel/cpu_errata.c
+++ b/arch/arm64/kernel/cpu_errata.c
@@ -325,8 +325,14 @@ static const struct midr_range apple_cpus[] = {
 	MIDR_ALL_VERSIONS(MIDR_APPLE_M3_EVEREST_MAX),
 	MIDR_ALL_VERSIONS(MIDR_APPLE_M4_DONAN_ECORE),
 	MIDR_ALL_VERSIONS(MIDR_APPLE_M4_DONAN_PCORE),
+	MIDR_ALL_VERSIONS(MIDR_APPLE_M4_PRO_BRAVA_ECORE),
+	MIDR_ALL_VERSIONS(MIDR_APPLE_M4_PRO_BRAVA_PCORE),
+	MIDR_ALL_VERSIONS(MIDR_APPLE_M4_MAX_BRAVA_ECORE),
+	MIDR_ALL_VERSIONS(MIDR_APPLE_M4_MAX_BRAVA_PCORE),
 	MIDR_ALL_VERSIONS(MIDR_APPLE_A18_PRO_TAHITI_ECORE),
 	MIDR_ALL_VERSIONS(MIDR_APPLE_A18_PRO_TAHITI_PCORE),
+	MIDR_ALL_VERSIONS(MIDR_APPLE_M5_HIDRA_ECORE),
+	MIDR_ALL_VERSIONS(MIDR_APPLE_M5_HIDRA_PCORE),
 	MIDR_ALL_VERSIONS(MIDR_APPLE_M5_PRO_SOTRA_MCORE),
 	MIDR_ALL_VERSIONS(MIDR_APPLE_M5_PRO_SOTRA_PCORE),
 	{},
diff --git a/arch/arm64/kernel/cpufeature.c b/arch/arm64/kernel/cpufeature.c
index 866385b49..acadf08d8 100644
--- a/arch/arm64/kernel/cpufeature.c
+++ b/arch/arm64/kernel/cpufeature.c
@@ -2213,8 +2213,14 @@ static bool can_trap_icv_dir_el1(const struct arm64_cpu_capabilities *entry,
 		MIDR_ALL_VERSIONS(MIDR_APPLE_M3_EVEREST_MAX),
 		MIDR_ALL_VERSIONS(MIDR_APPLE_M4_DONAN_ECORE),
 		MIDR_ALL_VERSIONS(MIDR_APPLE_M4_DONAN_PCORE),
+		MIDR_ALL_VERSIONS(MIDR_APPLE_M4_PRO_BRAVA_ECORE),
+		MIDR_ALL_VERSIONS(MIDR_APPLE_M4_PRO_BRAVA_PCORE),
+		MIDR_ALL_VERSIONS(MIDR_APPLE_M4_MAX_BRAVA_ECORE),
+		MIDR_ALL_VERSIONS(MIDR_APPLE_M4_MAX_BRAVA_PCORE),
 		MIDR_ALL_VERSIONS(MIDR_APPLE_A18_PRO_TAHITI_ECORE),
 		MIDR_ALL_VERSIONS(MIDR_APPLE_A18_PRO_TAHITI_PCORE),
+		MIDR_ALL_VERSIONS(MIDR_APPLE_M5_HIDRA_ECORE),
+		MIDR_ALL_VERSIONS(MIDR_APPLE_M5_HIDRA_PCORE),
 		MIDR_ALL_VERSIONS(MIDR_APPLE_M5_PRO_SOTRA_MCORE),
 		MIDR_ALL_VERSIONS(MIDR_APPLE_M5_PRO_SOTRA_PCORE),
 		{},
-- 
2.46.0

