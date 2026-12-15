Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336025;
	b=I7otgw+y5Qe5LNntmFXITgbUuF2Pw8G7f/8a3DxZ5qRKvSJNqedi+KlIEyleSKdcHEmy
	 XJsKnWsoAKtNsw1eOxESMOazzPbp7jWbwuIRuZ6U395+jxZlrLTbxuYpUAGA867V6/Lbg
	 P9muFQbhJSWpa52Lvry1rWyBMPlKZcJ/hRtoG8gHONwJ1SCOFS3rzTUp6zXvBoJOxbB6q
	 7PN7tGzmIbrPMhr3qdW4MASrp+shjQyHGAQSi1vwzBb73P/meAxtZDPbCCMu+HZyYWADr
	 ds8iD5zemdqqXtuJavq4rRTl6vaQruwWplEF9dwoOf18eHUumgNTPzRIxQU10ZmOcmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336025;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=X+u87euJWlSCWM04zFig1VN5FJpRiSIprjyXDB2cw6Y=;
	b=evkq33RaNdWAA4+fBl5w+CIQf8RoGlFcl/d9q4KPmS/0Eoz6jL+KbKHtePJDu6qpfUgD
	 WQ4JHwuiBVKo8V3AcsYQZoyrO98aMKQsdtFTysmslp1nb12yE61fwEZAvKVC7rpqrMsAl
	 9ciTUHfpJNT6MaLfgShh6lnugPzXAgP3nGBvoClcekHE/VnlCkvHNhz+oWYVgHuf3hgVm
	 EoYczKEIcyOJiWMVDV5gB9hF+fmYWF4ONx9YkxuYLhw/wJBHE879v3pTHVuqDAURvxruK
	 7MUcbJiQLybBbwWCxmsaQioO+QxyKT2Ha0bk/nA3NF/HAsRirygEA4cSQEIBbzaNDOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=UxA+kAFo;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2037E606A322
	for <kvmarm@lists.linux.dev>; Tue, 15 Dec 2026 12:00:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2037E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=UxA+kAFo
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso6595785e9.3
        for <kvmarm@lists.linux.dev>; Tue, 15 Dec 2026 04:00:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797336022; x=1797940822; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=X+u87euJWlSCWM04zFig1VN5FJpRiSIprjyXDB2cw6Y=;
        b=UxA+kAFouCgVR/7go65TH2cacOBu9ObK/5cGU3BCc93RTccOwhUrlXG+9u3cwZ4NlI
         BOLRz301MW9C2g/z7rQtf705HiqPX0oELlG5Gly4Ofwzuj2Sejahs1au8oo1MBZGJsC3
         EiTZJZE94YEMxxRstF9rCOcwSQ2UPpcJlc3zwviV4SNnfeSMY0/pKMT98/wvcEoW0/zG
         2PNLQ0hCyBtd8XGxyRXYxbMsB0rdlYhp9+VjYD+Dos1d6ut4M1j3kHj3Bccl4MvSqklc
         MJCGvLL7AeO7T7enYifLniOR6T7RkjPr1vpFQSQmy9JDxXHbtO4RaEE71ekRoJhzqE04
         Nayw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797336022; x=1797940822;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=X+u87euJWlSCWM04zFig1VN5FJpRiSIprjyXDB2cw6Y=;
        b=yxAlp9GDyX5qjVNe7hKUiLehEl9gIQQ6XLrEi10txY0FDBWYdBDHw/EI8ohCuh560E
         flWQ79HxE1VyCIAMCuFWb+ltRnKuwtiO2ja3SLNLWniY7qbY9trhao5hOK2SYno8zYsi
         XP4drPVxjB7xujYlFDTHygBYYVbAV9D4nXWwba24Hc1vs+WgRR6px+6ZkUcomZtkciNI
         vQAoEHkjlnNwHZ0nXcINYWTgchBSrEx6x81n50UM5/J9un8aOQRyZiiYo56Y7HJOLYzl
         GQ7Y0ucP21Hgl7fyBLo/8DON4YnF87cPCltR+R6TCZi2xt0TOeGfRgQCIOb3KfNY8Yn3
         VupQ==
X-Forwarded-Encrypted: i=1; AL+hErFopQEbOHm2RZLhEyQSelSLuwl9nEiUsMWBbLO1rnGRAoloVk7649Wdyb+vlQHYkIMCDw5euO8=@lists.linux.dev
X-Gm-Message-State: AB4q+uEUQqqp1wH23ABk14xw/ifG+gXgGV2RTggwXB7NfYvfcAJTJAL1
	jpbUo6yt0swsWRRH33/pK60ryIdP/OOLjkKefBXElTgmDocEzu3hhYmeYOa/s4uLKr4=
X-Gm-Gg: AZFdTZdZZWloSNAlAyumqxMpdv8HoTIF9zQVQWlf1y8lchbmCOEBdP63N1YVbADiVQr
	e/qtXN6PAwLeDdzN7af89Gx4O6QHRbE2xVcAC1jnDqcaHhH4nGQwaR2wScToy+OY+jQwUYDQmYO
	BU2xu8LmD3ucPJ0Tf4snA71OBNcZf0wu7SOLqJHPxIxg5KtDexY3e7EzGV+uD3x7MKjDxUDhPw3
	psSv850qmlspFIVJFfVtKYBNoADhH6cVCaiBhlmY1k3PPtFYP81sxKYJ0pIeZdRowbGaOe+KsbQ
	2CbUfh+jKjekllrukeTCZtmaQFiTPFcDuqJIcuCqE/IxH87gjS3R0TkyfW6HbkE8xM21CNg7sbD
	ELOPT6HFWbnnNo83IPE/Pmm7EMW2mmMt1/QUuLwhK1BrGD+NIxNMNuufe2C36DVAFucEZ5FJQ6Q
	fGxdD7yyMUMHF+CZ/u86ZZYohlnfYU8i5swe0yAnKqbZgMtnEw2vGrSrhG19vyQTINwlgXNwwTf
	biyBLzxwztgsHNdRD9sWDxlROWO2mINCfcHZfew6cBS5sNaWuON5bTFElxQ/w3vKRrSVa8NS9wE
	5e+Lh/qstjOaosIGIvMX3kHBQgTuwvulCMGv2yeSLA==
X-Received: by 2002:a05:600c:c172:b0:4a3:59c9:a756 with SMTP id 5b1f17b1804b1-4bd8c1cf282mr34537525e9.6.1797336021782;
        Tue, 15 Dec 2026 04:00:21 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcaeaasm41227155e9.10.2026.12.15.04.00.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:00:21 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Subject: [PATCH 0/2] KVM: arm64: nv: Fix a race in stage-2 TLBIs
Date: Tue, 15 Dec 2026 15:00:13 +0300
Message-Id: <20261215-s2-fill-race_send_v2-v1-0-0f8d4bef3e4d@pereq.eu>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22MywrCMBBFf6XM2oFmJIr+ikjJY2JHSpRMLULpv
 5vo1uW5nHtWUC7CCuduhcKLqDxyBbPrIIwu3xglVgbq6WCot6iESaYJiws8KOc4LIQhkjN7Ph2
 TtVCvz8JJ3t/s5fpjffk7h7m1muGdMvrichjb9LfaHNi2D4bSw06kAAAA
X-Change-ID: 20261205-s2-fill-race_send_v2-cd2a13e97f55
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Paolo Bonzini <pbonzini@redhat.com>, 
 Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Dan Carpenter <dan@pereq.eu>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0

Pereq found a race in nested virt TLBI.  Fix the race and add a selftest.

Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
Dan Carpenter (2):
      KVM: arm64: nv: Make a shadow stage-2 fault retry after a stage-2 TLBI
      KVM: arm64: selftests: Race a stage-2 TLBI with a shadow stage-2 fault

 arch/arm64/kvm/mmu.c                               |  38 +-
 tools/testing/selftests/kvm/Makefile.kvm           |   1 +
 .../selftests/kvm/arm64/nv_s2_fill_race_test.c     | 567 +++++++++++++++++++++
 3 files changed, 593 insertions(+), 13 deletions(-)
---
base-commit: a9c48428cbd8d96b26f92631d0db6f8519c5fcc5
change-id: 20261205-s2-fill-race_send_v2-cd2a13e97f55

Best regards,
--  
Dan Carpenter <dan@pereq.eu>

