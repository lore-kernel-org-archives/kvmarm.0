Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798307666;
	b=ATxYZmkRtFMXXElRNe8gPMlM4sRkTohzAr0wEMSx4AIV4FR+z1LS3unXKAXG21G4tMri
	 RRUB4PH8c6pKor2HpQGzE8Y+67ujd/H60UaJ1EhmUJpn2g/UBl19aN2OdeF7SqhP0mQUy
	 srkTNjm4XSUK0x6snxuveFYQHfG8uZqGH4ZLkhOqMDPS+hETigdF6zgVFbv6ePU6AGRxB
	 zTWFfJqiFz73dAKZ8BzD2Ng93aIMldJn60D5HmU2+K0GF1RtEfezCjEcDoXoKhiTV8g9I
	 Pgo51sZ1Z6cJELoip1CS9UNIf+UpsSIlMDwDpzgtsGFWAU39sxTnIkZqntBrK1t4dZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798307666;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/pdupuoKo0t5ox6b8eQaMOLtW7OSLbHrVVimXMKZFGs=;
	b=f2xx7hLoDv9XlVHUZnxGWGICy4m1QfmviskeBt7GUdQXqJKOCVcA+VeVdKXty4VnCsky
	 6xGZytBg5Ls6BW0jVWJBa4T1maMMSvcmx4P1XhV1TotTp0ptYoyjGaEaEchPvDQaGEf21
	 9Bh0+eRRfkpksqh8kYRzlMVMc34FNGi0NLVU67gl8ERW9fTU7N/Fs+S99vkErbOPznhBa
	 gZfYXVvxRoHTuJuYCZhnb1Ml2P4y5O9htf/ts2q4G0AgvCH7Fwcljuw9wqptBqDXVqpOi
	 hISoVr6tDMzLOYhdY9C3sNwPw6eKuEwGoSu5qeJnv1RTv6Dif1y1GE7J/DzqyTA6AGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AUwoJKrI;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24996606A31A
	for <kvmarm@lists.linux.dev>; Sat, 26 Dec 2026 17:54:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24996606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AUwoJKrI
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38a3a7cb097so7995056eec.0
        for <kvmarm@lists.linux.dev>; Sat, 26 Dec 2026 09:54:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798307665; x=1798912465; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/pdupuoKo0t5ox6b8eQaMOLtW7OSLbHrVVimXMKZFGs=;
        b=AUwoJKrIPu+u0DxYWxgD6eieJ0nj7+n+8MQkcKeMkjTT50vZ1Pcb3x3/MKsfuEmtJa
         kaSHuzE937acfbLktNJ3JjI1WmcZ5b7HGOnUJ0BirI566l0EwfblLHX0S8WxxLhzXMop
         9XFTceb0GX/cB32ODt5+DgeELRFa3cITehRuWpXp0TN+ppRVUsF4PmRCyVEbVE52DKDN
         l3Bkeunnc2o1Cai2txAKhEXE8pNarnXNp4bGCxx8I5YH5weGnJaryqA8/Cl6sc7Y+eOl
         05G1qL8YnMNaOPTQ0/ukhqoFUBl4d/6Wb4L5uplrzgW8i96W79taQAJ8uqO+olmc1l/F
         EN3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798307665; x=1798912465;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/pdupuoKo0t5ox6b8eQaMOLtW7OSLbHrVVimXMKZFGs=;
        b=eS6SJm3CpSd44d6YfdxtvETEkTuvgJ+vInsRY6T0vE2U+k+hOgzyeU2QRN5IBSd+MJ
         J0eGQsZw0AckGSK092jf5sGPrZM1KGlVmnwKWqtVu3HGwiqB1dApSnB/coCLB6UmzZ+X
         yAcyaeKeBl5uGchhI8UxK9d+CSse0nRuFibNf26vF/fT5NlCLxgDFy2+PCoX8yAY5iho
         mow0CxuqR7aZci+391upsdmYv0UKTDOgQkThS6TqApRjw9ldT5GXKJm7jaf1YGKdmSOD
         2NFNUmdvLva6DVkFA2sxT8aKy+Rzv+n4FQwJzV41aC8FwSWKztK3jA45SCgZq5iXcnwz
         da/Q==
X-Forwarded-Encrypted: i=1; AL+hErGOad+DuSYJL/A0MaFsPSijmnDoLw6z0Coqp/BTdk4du7iOo4MCgBTwK1Hijr2KtztAHXANJzc=@lists.linux.dev
X-Gm-Message-State: AB4q+uGY3aGhc9iqk60pxhJ+GgH3GX7ZEnw6YQ8CtWFaB4D7F3pJrsma
	c7h8VXx+Oa+EVUkN5xid/QKWDEWTcpcP2TBKWg+sfiDiRbrMKmslqGWA
X-Gm-Gg: AZFdTZfFvYcgwBzC/RvJFuHQanDsppW/37d+39H7n0belmjwdUAAtU32qqkJFyXFPow
	WL49IP7Wx8GU/1iPgGdycrDY5kDcPfrhFwVhsVkhutmxt+TZ/vzYMLNpxltAN+Orjsq+5O0V9YG
	E4ScOjeynIjD5ZxkvOgyuJMpxPJoN3iwLU7VEl6r/+XRFADiFPB4U1bw9Dr9z8AnOuDnzpNhERf
	5akqYNpSztAlkdq54v2r6PLnQdIxPOncK2Vc/3f54lV5kwpoNy9rQVtlJ3Vvr5zIojDo1fq981I
	/uiWtGzc+4vQPILIx7mPHCGCNFoYe5N3iUSOC/U998uhrZCh+KR/CdLwt+PFAmck8tQRzXEuaNG
	WO/pTza6jJRAs1lWbLwHXdG7Qq5cvA2HVLWnDfJKssUnb0pKSKhfbbQy/dyGj5Wu1QXcAt7dIT4
	Qn1lIni0bcU85WgoZZYIvxAPC/p53HMN6nmPq+RAGK0cQ2useDD2A9BMvDVjwJbUh2X5ALA3Uh1
	bCXUA/48nZwhEifOQ3OBnJuIxfiPk5hVviYwkU9PCfeOUdlj5n0N4eiDn+0bd/TbfaeFv1ZT1/d
	KJudtapcatfdjWDprE3BovXAAmcYcWmyVZYKr5ko7iqx1e8Z4ADSEUgCF398cepT2J6oOMfwVug
	Hwg+xlU6QfsWAT5+hV8CIkC5SUYUEUAS7BH2AQVlleHgYQ+2t
X-Received: by 2002:a05:7301:4195:b0:386:b894:f6dc with SMTP id 5a478bee46e88-38b181e771cmr23379307eec.2.1798307665114;
        Sat, 26 Dec 2026 09:54:25 -0800 (PST)
Received: from localhost.localdomain ([2405:201:301c:f8cd:550c:e6fd:8f14:e269])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d20786ef2sm25055411eec.7.2026.12.26.09.54.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 09:54:24 -0800 (PST)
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
Subject: [PATCH RFT 0/2] arm64: KVM support for Apple M4 Pro, M4 Max and M5
Date: Sat, 26 Dec 2026 23:23:57 +0530
Message-ID: <cover.1798307360.git.sinha.aryan03@gmail.com>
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

Hi,

KVM support for M3, base M4, A18 Pro and M5 Pro got merged in 7.4 [1].
That series had only the machines which were available for testing, so M4
Pro, M4 Max and base M5 are still missing, and now their device trees got
merged for 7.5. This series adds them in the same way.

Both patches are touching only the arm64 architecture code. The series is
based on v7.4 and it also applies on current master of Linus.

M5 Max is left out for now as its device tree is not there yet.

[1] https://lore.kernel.org/r/20261021-apple-m3-m4-kvm-v2-0-04905152cc2a@gmail.com

Aryan Sinha (2):
  arm64: Add CPU part numbers for Apple M4 Pro, M4 Max and M5
  arm64: Apply Apple Silicon CPU workarounds to M4 Pro, M4 Max and M5

 arch/arm64/include/asm/cputype.h | 16 ++++++++++++++++
 arch/arm64/kernel/cpu_errata.c   |  6 ++++++
 arch/arm64/kernel/cpufeature.c   |  6 ++++++
 3 files changed, 28 insertions(+)


base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.46.0

