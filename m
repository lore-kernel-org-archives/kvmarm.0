Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415324;
	b=rJHh/a4VVvkl3Nt4ild9tpj4D4D9QGpZkULQrX3nNLeDfZaq4YFrWUlEi4bMgnoyTXMq
	 YxrsOISmcQHphtdRCpv0n3Oy8D6jNPJD8JXkJ436axLWzMO+6oQ20/BWepL/t4AU+MhaD
	 CbYAKNoDCEEsj+I/ViUvTEwYcdXmg1d3G0YBnoSe/7InD4fixUfzSZF22USm729V1AYpf
	 6et9QwzjDxIUfDSVofwL8yuTYJDTr/Dd9lFUMUcBHvKCmk2qP7FdzB9rDQONgW+8C+sd/
	 uc6KbqnmKws53FOodwqwdirwaCUKqs27kn3LXcF+t4M+F8YuElZQwJ5E4QQPXQaPcHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415324;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=629TDcVckIeDDzZbSWnG190huwP/WfvnchOjgJRRLNk=;
	b=T3Eyemep6k8ZVPdsod4C9/OHCN4GOf4u71yyXQKrEM4Boc9H8nfek/anBvBiulbp+G/+
	 HjkrK+PAxzJO4XvOIRWUz1vJeNshBnBoa5GnapCYPWraDLeXYXt7NV3iCrBjVXHdUWrMi
	 hL6RwCStv+qslBOVsjjifrJsf7WEL83euY046XldNxiente4/0cnFh9Z3D34j2bn5VgbU
	 qm929cWuAPqcgFgmbrNq3/rTGy4AsTrflYQ807o3K5ISdwC2ei6CRVEPUJ/AHT6n1EZzx
	 dVzXdxBpBx5PgbsS0vBaTlM7nCLLG+0P8jo0TltQcqL6RtnpoOOQ70NpJ0yA2jVGMdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=XEcy8o6Y;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F530606A320
	for <kvmarm@lists.linux.dev>; Wed, 16 Dec 2026 10:02:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F530606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=XEcy8o6Y
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so10214155e9.3
        for <kvmarm@lists.linux.dev>; Wed, 16 Dec 2026 02:02:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797415322; x=1798020122; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=629TDcVckIeDDzZbSWnG190huwP/WfvnchOjgJRRLNk=;
        b=XEcy8o6Ypc029kkUjIrHsZQbNhCHD2dGit/Ma3Wxf0gh+6f3WPw5PSZKZGoNJ9XfQ8
         +8IYrPgKuXisJlqTZ/d00e3oVB1u9FEf1O8xsE1STQJN8ILdsWqRHy2HKdH4m9jqLLux
         /SkA676ahpIPKgLM3tELzvDubs7A7dz3yMrcYuiYAOPFAGUgIMvmI04f8HaenkDbHaBC
         I7kJnRd8r6AM2uUnDC3YrvaLM1XG2WfVMvz7QyGLzobRNr1KaLlrSMFuOTJLInZSCgmA
         p+X4FsPukU4GkaV79rSX7u5+k32MMb3seMvYEmVB+oqD/TQj+XQQCg1nVQ2YBE11cWrF
         AK/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797415322; x=1798020122;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=629TDcVckIeDDzZbSWnG190huwP/WfvnchOjgJRRLNk=;
        b=CJJ6GuSS7RQ2QZYddIWdS6qcdGNeu3InQaGkZjiZHgan2vFx2lfYjNEjHOxvXWjlme
         ClEZHvF4a6ijxzBSQsaWpHjNEdcZu7vGsXY+OdD9hw9oiswvt8aeL1Cwvg/igLdoTkcY
         Sp9+IEklybaVz4Czt34ek9hkBdlsUvXXg1j5+SBziFDqBu3B1YTTa8fNP7gUrkuNo5Cf
         eeHk+hhcB7gviOPYaf57ewrkwKbIpULlt2LmonW5ofN4jmUUdSMQlFqRPLJbDZngX3kU
         paSpqw7KP/ug2FYBGeAnkqUFYHRgQT5ND6kRG31EQKG61+zxie/7ZscdEAeYxJDfMxf/
         UZnw==
X-Forwarded-Encrypted: i=1; AL+hErHvpsfLLVHOM1LqPgz2Kg8do8N+u4gwg4eIKBE7CFkVMT2ebTlvT715DdcQkHWeipAXpwGYU64=@lists.linux.dev
X-Gm-Message-State: AB4q+uFZGqn6/IK4FDd2E0SjzEj8Qv0heqkvpHYb/BgrycMeiogLfwEk
	pKGomiad8NOqjkHCpeEZiW5ahWHWIk7+KiHjOhEbKO/lErtoYSnJOJ5K/4/vnFPmS4y6aLZ8d0S
	dl6QXlHg=
X-Gm-Gg: AZFdTZcPJ0Gc16Y59EYvgbKdJIc6GszNEoyE+X7TBKqRyN0oza3kAVNNOVGlThv09aF
	rvM74KAqgrCT6TPYudibesWCCkpRtE1vCOxnB6hBSNaINubfsUwO4VOtO7hljDpURwZsAF+OKLi
	aT8o5rZ6xxFfXQPvkpdzVNuNJ8CicFULQ3GJQiYCbDBGOKyex+F5eQuO/zX0+bhawwy3oYoEk2k
	OUaNd3WBKIqKt7pLRdoL/zW0qc1DAMHzXUKtd9hyBbxmhrcrz90eG8fdlihw2k/vw+dcHsKYvca
	rp25uknYPXx6uslZG/ty3zXWXZHS+XfnrllvZuyrcwni6Ov7rJo3q5GJ9+Pq4XnE0mbigzRk2A9
	vbxi16EdoVVikS/w9MYXTWfmotPnof+RXzlPrA1IIzgcXOwAqFbl6cR/ij2olcdd9M4nXdBRK5D
	ZHYTFId07S0B5M515YqJ63dw1AlrbVpjpjVMAm4T5Mycf35T81kK5cadcJBaBcwRegp/zC/OSei
	yXSAxKFJ/tTVLOKZW5dEeEOtiqEPgcCTdCcZ7XyaYW1vHa4LiqQ16GCTqzH8itLAzatpqFdvCv8
	D8HPy/ES/2ySpLvGkdh6pFWtDgzz39ELF2IbBSlCBdWwhZmBc0Gr8PeJICBp8bI=
X-Received: by 2002:a05:600d:6504:20b0:4bd:84dc:6b3c with SMTP id 5b1f17b1804b1-4bd92d42d53mr27060465e9.27.1797415320527;
        Wed, 16 Dec 2026 02:02:00 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5bf52882sm4597694f8f.32.2026.12.16.02.01.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:02:00 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Subject: [PATCH v2 0/4] KVM: arm64: vgic-v2: Don't emulate GICV accesses
 for a VM without a vgic
Date: Wed, 16 Dec 2026 13:01:26 +0300
Message-Id: <20261216-vgic-v2-proxy-v2-0-2f9b7b54a699@pereq.eu>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WOwQ6CMAyGX4X0bA3rVNST72E4wChQD4AbLBDCu
 7vhyYOn5mv/fvlXcGyFHdyTFSx7cdJ3AeiQgGmLrmGUKjBQShdF6oS+EYOecLD9vGCVkSZtsjA
 VhJ/Bci3z7nvmX3ZT+WIzRklMlIVjLG3RmTaufnXxGEOtuLG3y97Kqyj7V8ArVHitsptRda11e
 n4MbPl95Anybds+47qdNeAAAAA=
X-Change-ID: 20261214-vgic-v2-proxy-d72323c7d721
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 Dan Carpenter <dan@pereq.eu>, stable@vger.kernel.org
X-Mailer: b4 0.16.0

The vgic-v2-cpuif-proxy code was emulating a VGIC that didn't exist.

In my first version, I fixed this by checking that the gicv_model was v2.
However, the more complete fix is to set the gicv base addresses to
VGIC_UNDEF_ADDR earlier (instead of leaving them as zero).  That way
they aren't a valid address when we don't have a GICV.

I'm still sending the original patch as patch 2, because it's the right
thing to do, but the real fix is in patch 1.

I also added two bonus fixes (patches 2 and 3) for the vgic-v2 proxy.  I
was planning to send them later, but I realized that if I didn't send
them now then Sashiko was going to find the bugs and complain at me.

---
Changes in v2:
- Add new patches 1, 3 and 4.
- Link to v1: https://patch.msgid.link/20261214-vgic-v2-proxy-v1-1-8d79c1ff3305@pereq.eu

To: Marc Zyngier <maz@kernel.org>
To: Oliver Upton <oupton@kernel.org>
To: Fuad Tabba <fuad.tabba@linux.dev>
To: Joey Gouly <joey.gouly@arm.com>
To: Steffen Eiden <seiden@linux.ibm.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>
To: Zenghui Yu <yuzenghui@huawei.com>
To: Catalin Marinas <catalin.marinas@arm.com>
To: Will Deacon <will@kernel.org>
To: Mark Rutland <mark.rutland@arm.com>
Cc: Karthik Bhargavan <karthik@pereq.eu>
Cc: Clément Blaudeau <clement@cryspen.com>
Cc: linux-arm-kernel@lists.infradead.org
Cc: kvmarm@lists.linux.dev
Signed-off-by: Dan Carpenter <dan@pereq.eu>

---
Dan Carpenter (4):
      KVM: arm64: vgic: Set the GIC addresses to VGIC_ADDR_UNDEF at VM creation
      KVM: arm64: vgic-v2: Check VGIC model in __vgic_v2_perform_cpuif_access()
      KVM: arm64: vgic-v2: Fix __is_be() for EL0 accesses
      KVM: arm64: vgic-v2: Sign extend GICV reads done with LDRSW

 arch/arm64/kvm/hyp/vgic-v2-cpuif-proxy.c | 13 +++++++++++--
 arch/arm64/kvm/vgic/vgic-init.c          |  2 ++
 2 files changed, 13 insertions(+), 2 deletions(-)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261214-vgic-v2-proxy-d72323c7d721

Best regards,
--  
Dan Carpenter <dan@pereq.eu>

