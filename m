Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798307675;
	b=KwpphtNEQ6T373bR6sAZ+yZkEeShHhFTVzcaT5zR6uDUwKCtbyhnYhRVZ1eV16+ktiqi
	 8kAmzVceYJ8+lJcZrcnbr+sfMFudOFyvxHc5Ij9KvUrijHfYGncQAWhm6BSzd/zulU3FH
	 Ze+PY1egk3JVpxu7uix3xkkmsty/5Fh2lFK4eg/UbGVt4tvdzrs4h5p/bb5N9C+BLWUgZ
	 4W3WjuZmDMcD4utvcDAaULNidqB0KJBGapKq5stFYHlarGEmp0imvFcN/Di3JTzifcNbV
	 o2Ig5c5InQ7y8vf3rk6RdKE6kcACSX57e6AdBrVlxKRuFD3qLUHZhXI9eealuNhXYnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798307675;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MKG5Q1qvw0/fCLBeiM3OtsKLfyKUBmG1mEQBxJI5eh0=;
	b=i7UJCdromurNzRoUfNxoPRxkSeeBPuH7YpM4XHrvG6tzxezY2mtrR9b2bF5/EXT1KXFs
	 e3rn61NkSVd0mV7DWhPp48iP6lLP1UIJ8aidKzEWlf0JIhTpWDhNxLVMciF+7/kuZ7OiU
	 V36Agx/NL2ElCeaK+bG+4oSAtKHSWirBIIrtHvoIW9jB2MxqbhFrz6BNrYrIeYBRUHpA9
	 heoThJ8YX9BjL5mL1kcIcqSZnF9Rja2qdDeMSoY1qK6J278C1K6VGnfkeEf3qYm4FJ6WG
	 LuP7hHlBi3OPfWpsNi+cH85zhcV+LAmXdrSErYjGf1xQ7ZR6xiN8XIktcQhtPfP6YVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U0Ta7OOH;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 582CB606A31A
	for <kvmarm@lists.linux.dev>; Sat, 26 Dec 2026 17:54:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 582CB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U0Ta7OOH
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38abd922fc3so6376648eec.0
        for <kvmarm@lists.linux.dev>; Sat, 26 Dec 2026 09:54:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798307674; x=1798912474; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MKG5Q1qvw0/fCLBeiM3OtsKLfyKUBmG1mEQBxJI5eh0=;
        b=U0Ta7OOHMdHHHyiW+XA4nfUrXvQeF9u2Xg1tcvQEgAak0dXLuCbtpgwAYK0BD3jFOn
         BF8W255gHw63TiIxs3Vugexxt4hLI8y0arhYcJ5+sEwOj/JBIhvbtBsS2e9T8NKSfdzO
         z/g6Ir9OV/pOcszhSRG5ey54NJByHNjGU4Y777HtxTLLrmAa2YJEeWcy6ECPvxpneqDw
         gJ2EpVxJAgBhjpahJDvtPIvfClX7nlP7Jvns7nFjpUgD/mvnDGKSnRuVSF9T4fm3Iuur
         Dd7PRjL9iYOHcX8sL7MVPxFndmf5KfAnRuM5UbjDGCIdYM0ULTkPfHy+PSO0O20wXbJ1
         7BhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798307674; x=1798912474;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MKG5Q1qvw0/fCLBeiM3OtsKLfyKUBmG1mEQBxJI5eh0=;
        b=tblucnVM/NxNv3uY3sBxT2/wxh9XczjhUft6waBuxiWfYkV+cRIgMVPQ2AYzs4Je7k
         68GfQ7GBXAqJc91s8CCBmN5tpheSxOjSdo3osAE/nlLJawa5YEH+AUYF1SAF+/6g09iG
         +zuCU72QPHiqj/gtkTH+vgrpHyrHm2s1RlxwkTNVRv7VTmYnixF0pT7H2Xf9F6wEC0FO
         CnGIwwSUs1f+QsFATXmOC1fRem0llWQp0Z1CZ52fiiqqtLCB676ELfgd3v4xAqOBQ5W/
         xgpxJUhtb706I4BQmFASS/vitlAoPQKRoS/oTpcuObu3nldmoDvk5dEuKTUSdZ4Ewfd4
         L84w==
X-Forwarded-Encrypted: i=1; AL+hErF6cJu0gBxpRW1jTn5Gd2rwAN+JZB25wNjYhVHEP/wyGk3o7CBy6K99TOrTlZvPy0KyWWZcniU=@lists.linux.dev
X-Gm-Message-State: AB4q+uHs4uw0u4vxPcYbr9eWNQpIyXat9+C0Awr+bXIRiWNI1Ci6fCv4
	FxxeQGiRW7pm8V9vOtjiPiQZMNf2f6xsI8w+M8YsuU2GQxvkCnnOF6bM
X-Gm-Gg: AZFdTZeA5eyHZq2N5xqg6khS6lhWBb2N0p51ltWdJHHgKGO/0pkUnBQSK91i1zhPsqj
	Fz4PPuHKELlWlBRe8TVailYGTQjEYyaPmwToyxIbm0snH/YXZ7Ow2/j9tM+yP4TPHB/fiFdm4h7
	MeFZwgOnJk71qy1mlPg6hk6+XPcK2OXEsFF3njSEgG1E0nCoiIZ56yotNRySnk7qdeCY8qjxWGC
	EFg92IlpfzMLA2kvUTivWtj01jDppX9vZYpzlrp7IRm33ZpeWUhmh2J+LoeTT+7KMDWaatEFyhN
	HMU67hQ3g9JVSC2OkMMcaDGE6khQUJKqPWlLK+L4MyyX+Sh6BvOlTtHZTelsrvl+bgt/JNlQ6FP
	iWI1b6LJFvOfTWYJFoyeioweSnYFl0x297YIY1OgZlKr6cH2N+LJWCjfidSpZ3Diz2zpD0/O7wQ
	qRg3URPvJJvlTy5W2xzGZqGuSx+S+944ppvwFeVTOxYTn/SqzLujT0ruVrOcIraHuv/eDuV1wD+
	br1TShgfgwUek2Wtrp0pCL5SMQwPzO9QIEDCPHTTHMydqKm1Uvkdx+q834+AwL2p50TFF0PhjJr
	mbqw3rkuftEdnemN7ayIDvkIKWBn+FXStiMTRgnF5GQs8/RHhDonz6VEPNfwVnc6KJMrOqT7R4r
	nPsGIVhKPP7ULVibEUHwxxHjskjW9ZOcFKzC0CBcHjkaWiZzU
X-Received: by 2002:a05:7300:f692:b0:38a:cc6b:bbbe with SMTP id 5a478bee46e88-38b2788a73emr22689040eec.18.1798307674388;
        Sat, 26 Dec 2026 09:54:34 -0800 (PST)
Received: from localhost.localdomain ([2405:201:301c:f8cd:550c:e6fd:8f14:e269])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d20786ef2sm25055411eec.7.2026.12.26.09.54.27
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 09:54:34 -0800 (PST)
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
Subject: [PATCH RFT 1/2] arm64: Add CPU part numbers for Apple M4 Pro, M4 Max and M5
Date: Sat, 26 Dec 2026 23:23:58 +0530
Message-ID: <d565eddfca839e4859a4af9fa8042a920ba2a2eb.1798307360.git.sinha.aryan03@gmail.com>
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

Add the part numbers and MIDR definitions of these CPUs, so that the CPU
workarounds can identify them.

The numbers are from cpuid.h of xnu, where M4 Pro is called Brava S, M4
Max is Brava C and M5 is Hidra. m1n1 is also having the same numbers.

Link: https://github.com/apple-oss-distributions/xnu/blob/xnu-12377.121.6/osfmk/arm/cpuid.h
Signed-off-by: Aryan Sinha <sinha.aryan03@gmail.com>
---
 arch/arm64/include/asm/cputype.h | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/arch/arm64/include/asm/cputype.h b/arch/arm64/include/asm/cputype.h
index 0cfa7b640..ce5ea439e 100644
--- a/arch/arm64/include/asm/cputype.h
+++ b/arch/arm64/include/asm/cputype.h
@@ -164,8 +164,14 @@
 #define APPLE_CPU_PART_M3_EVEREST_MAX	0x049
 #define APPLE_CPU_PART_M4_DONAN_ECORE	0x052
 #define APPLE_CPU_PART_M4_DONAN_PCORE	0x053
+#define APPLE_CPU_PART_M4_PRO_BRAVA_ECORE	0x054
+#define APPLE_CPU_PART_M4_PRO_BRAVA_PCORE	0x055
+#define APPLE_CPU_PART_M4_MAX_BRAVA_ECORE	0x058
+#define APPLE_CPU_PART_M4_MAX_BRAVA_PCORE	0x059
 #define APPLE_CPU_PART_A18_PRO_TAHITI_ECORE	0x060
 #define APPLE_CPU_PART_A18_PRO_TAHITI_PCORE	0x061
+#define APPLE_CPU_PART_M5_HIDRA_ECORE	0x062
+#define APPLE_CPU_PART_M5_HIDRA_PCORE	0x063
 #define APPLE_CPU_PART_M5_PRO_SOTRA_MCORE	0x064
 #define APPLE_CPU_PART_M5_PRO_SOTRA_PCORE	0x065
 
@@ -272,10 +278,20 @@
 #define MIDR_APPLE_M3_EVEREST_MAX MIDR_CPU_MODEL(ARM_CPU_IMP_APPLE, APPLE_CPU_PART_M3_EVEREST_MAX)
 #define MIDR_APPLE_M4_DONAN_ECORE MIDR_CPU_MODEL(ARM_CPU_IMP_APPLE, APPLE_CPU_PART_M4_DONAN_ECORE)
 #define MIDR_APPLE_M4_DONAN_PCORE MIDR_CPU_MODEL(ARM_CPU_IMP_APPLE, APPLE_CPU_PART_M4_DONAN_PCORE)
+#define MIDR_APPLE_M4_PRO_BRAVA_ECORE \
+	MIDR_CPU_MODEL(ARM_CPU_IMP_APPLE, APPLE_CPU_PART_M4_PRO_BRAVA_ECORE)
+#define MIDR_APPLE_M4_PRO_BRAVA_PCORE \
+	MIDR_CPU_MODEL(ARM_CPU_IMP_APPLE, APPLE_CPU_PART_M4_PRO_BRAVA_PCORE)
+#define MIDR_APPLE_M4_MAX_BRAVA_ECORE \
+	MIDR_CPU_MODEL(ARM_CPU_IMP_APPLE, APPLE_CPU_PART_M4_MAX_BRAVA_ECORE)
+#define MIDR_APPLE_M4_MAX_BRAVA_PCORE \
+	MIDR_CPU_MODEL(ARM_CPU_IMP_APPLE, APPLE_CPU_PART_M4_MAX_BRAVA_PCORE)
 #define MIDR_APPLE_A18_PRO_TAHITI_ECORE \
 	MIDR_CPU_MODEL(ARM_CPU_IMP_APPLE, APPLE_CPU_PART_A18_PRO_TAHITI_ECORE)
 #define MIDR_APPLE_A18_PRO_TAHITI_PCORE \
 	MIDR_CPU_MODEL(ARM_CPU_IMP_APPLE, APPLE_CPU_PART_A18_PRO_TAHITI_PCORE)
+#define MIDR_APPLE_M5_HIDRA_ECORE MIDR_CPU_MODEL(ARM_CPU_IMP_APPLE, APPLE_CPU_PART_M5_HIDRA_ECORE)
+#define MIDR_APPLE_M5_HIDRA_PCORE MIDR_CPU_MODEL(ARM_CPU_IMP_APPLE, APPLE_CPU_PART_M5_HIDRA_PCORE)
 #define MIDR_APPLE_M5_PRO_SOTRA_MCORE \
 	MIDR_CPU_MODEL(ARM_CPU_IMP_APPLE, APPLE_CPU_PART_M5_PRO_SOTRA_MCORE)
 #define MIDR_APPLE_M5_PRO_SOTRA_PCORE \
-- 
2.46.0

