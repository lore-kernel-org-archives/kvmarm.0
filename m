Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797405198;
	b=iEe5bvjQz3wFRp+I6PSo92O9TZTRtVs9ifk51oBxC6eVz66GXbklw+UkjtHbHfuAj9v2
	 s8On0zoyROzqCOjEJXWZXMrtvugbkKHJb08/OCFzPJPK/XI+dvNIIzhcpqphebZza3k1s
	 /x2K+qdBDD/jQ8ptQCPTgK0R9wcJBFIfPLA5AG2Z8TbdGEjw/W+kh0yBgmai5xIQ0fL3n
	 uDkHVE0nC/2HrGxuJNtuw1znsviQsgJ65QBvwSfgw5RsceHL34Iotas5Wf4QnCSP59vgi
	 1H+QXetei4Hm4GwR0BXAzJ7hM6lknsoDhrtUrPyjM2aHyArz74nDs5UldlV85pOY+cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797405198;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=NBSa4LHWyjLQa6UoAFqmYEaiPC5nNGpx7vsrAx5OfHQ=;
	b=EX+YYjHZh2mDNRzEjK2buI+jfxbeUijFMdyN+zzuUHYzsgcBr4gkOrthK82auSGvDfb6
	 E8X9Cgug+YFi4GCiFAAUqIXwi348kEvapXsQ1oQ1wrSor9G37H5Q1y/UQf6la7W4h/73j
	 wqF6BC+F+Bo7rC8TrdP7KmAZWCXzu7c9LV7c7ocLTJPZmdOl/X3e8QODJCV1+HdwGZiPV
	 E9ig3mFpaQKw6DxG07qFsxC4Gs0ihxNbQw31vshNOXY2Pcg3nmvPwVJZ3Op8aAKWjGPUj
	 2zx6fSvhWXIPbndtV0C0+f2e51pYyuq9lkic9WRzvheV8AHIEXk27lzPAwSsLYHqx4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=gnEzsLAZ;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAA33606A31D
	for <kvmarm@lists.linux.dev>; Wed, 16 Dec 2026 07:13:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAA33606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=gnEzsLAZ
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso13898075e9.0
        for <kvmarm@lists.linux.dev>; Tue, 15 Dec 2026 23:13:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797405196; x=1798009996; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NBSa4LHWyjLQa6UoAFqmYEaiPC5nNGpx7vsrAx5OfHQ=;
        b=gnEzsLAZ8hAUXp5pFAJ17d+WlFdWyVvzFfZ8JTgS1OPsDkjmwHfiUo7CHqwIrRRm4o
         YfSWh1KWcEmwAKv7my+bcbo+894DaJEqNBbV4xruLGdzzdpe3W8yX0t4iadLOEQ+Qvb1
         0NKjsyMPd0oyHnXHAyjhgmnIfCWqP7sez+evJnBhhReh0/zg0D1F2TYSazt4octXaFdv
         nCQulTi5sTPzKhdB97EclxJVdIR9TC4DNP9jccd0zHjc0rFSvTA9NZJAHh+gaMT/uuQE
         jarhT8lK2XwZQPbm7IfmJR3eZWKgTc2h0ggJM6g+UpB+tebUiFURqb+4XfMu7SPnYoux
         q7yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797405196; x=1798009996;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NBSa4LHWyjLQa6UoAFqmYEaiPC5nNGpx7vsrAx5OfHQ=;
        b=DYUQQQLajxhy9DFyTUql4pwxqWjnSHeX1imql49Kg7wB7MyRZfORnP/3KO6VTjjyH1
         EkNeuqrYKUfBZ/BEN2R+C/BgrMcfUH0G5Eb6Md0LYGkmvZndzJcin6F4vXR6EGG80OQr
         zqLXx9OnU72sZsKbSsxDsgCTrf6qjMvx4Ealnf9xcARZzxY+F7WOeK/Ys705oOX8Gc5L
         PDt2cE4rnmn1v9KPSpmhrh3Ctd8QT3zR2kp22B1FT4rl18849TJH3yzI8KikO7ooTswm
         LWHFhxI4dpGeIdnvl4fMq2DkEzmkrv76QqKUiz7vQpkzLEcNVFlWMO9hjF/7UV+qGeIj
         I0lQ==
X-Forwarded-Encrypted: i=1; AL+hErH9Qz3baQskW6JweEvu16PEOFMXrmKxW2hRNP1P0xI1FNZQCHUbSfDEEfMNdiVbA8a/7Er2SDk=@lists.linux.dev
X-Gm-Message-State: AB4q+uHVkvis3ts4kHQPY7zOB02gQmAAcsxhWmEPXoFYqyP0BXOfLtxg
	sSbL+RCWKu84AFHMz8P4T1F/NNxPiOTL1Koq8G6QQxZ/+tFFgayW4oMYWBFBhh983+k=
X-Gm-Gg: AZFdTZen0vAu0A9Ex2hD4M60saqKHMSmeAiuXAiXKbwWbmHdzFWNZN/KkplZs5099cS
	7qexOhrX5OwVlGgGCAfKkNK7w41aj39I15d37cGrjSSED0j9glaHyb3oPye6Xp8lKkz9d3TV1J8
	qpYwrDVYJlS+jyE0lMDOjbYcEhhKC+GJ/5Svh1ZCwBCFJx6m0Lhy3Lrto8LfxCx4lop20zrHuv7
	pdAq7OLY9SOgDp8c4RnFw9TqwvP4UdJ2FfrkA2ToamsvYyqRSwqrKQZEYAckPP2DkoRjiUXH/OZ
	8F66HkuV/h1ACpt4qsoAZfWX0N0V0Sov/AyeQ2ayeHe1RVlWoUaXGs/Ivped84Zhwiz1oA/RhCj
	sSjdhqnP6q05QbkPZCcfzj7hU0Y0AjTA/ee/CdQNyBAJy5Hdr+DmC5LKZz+w2aAhhFeqpMHAk4l
	wPHu96c2SsWi0rV7Ilw0rsI3ifzxa4NYXCWnQBtE/3uSL2cJrdW/kM0Tcj6as9bjJSXQWaBJ6Qz
	xcrKqO3g0Vyj5dffxKLcIY+izFbczR1cSt/YdxVtvhMa6kQi1gFtqrU0qTBharARsakfsLobASu
	JXICxLE47bWeWWnQ3Ri5gg3vHum2FT6UFt8WINioUA==
X-Received: by 2002:a05:600c:a10f:b0:4bc:6f51:e8cd with SMTP id 5b1f17b1804b1-4bd938cbd8amr19547705e9.1.1797405195892;
        Tue, 15 Dec 2026 23:13:15 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f2715sm3663385f8f.49.2026.12.15.23.13.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:13:15 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Subject: [PATCH 0/3] KVM: arm64: selftests: Add a couple selftests
Date: Wed, 16 Dec 2026 10:13:09 +0300
Message-Id: <20261216-nv-selftests-v1-0-edf9df930080@pereq.eu>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/1WMywrCMBBFf6XM2gETSAj+irhI0ts2RaJkYhFK/
 91EVy7PfZydBCVB6DLsVLAlSY/cQJ0GiovPMziNjUmftVVaGc4bC+5ThVRhZ020ZnQOBtQuz4I
 pvb+66+3H8gorYu2OvghewKH4HJce/dl6R8fxASddzgCUAAAA
X-Change-ID: 20261215-nv-selftests-865c65d88e5e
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
 linux-kselftest@vger.kernel.org, Dan Carpenter <dan@pereq.eu>
X-Mailer: b4 0.16.0

These are a couple selftests that I had promised earlier.  The
first patch is necessary to make the first selftest pass. Together
both tests take about 6 minutes to run on QEMU but they would
probably be faster on real ARM hardware.

Checkpatch really doesn't like these selftests but I'm willing to
live with that.

Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
Dan Carpenter (3):
      KVM: arm64: nv: Make non-shareable range TLBIs UNDEF if not advertised
      KVM: arm64: selftests: Test the stage-2 TLBIs by IPA of a guest hypervisor
      KVM: arm64: selftests: Test exceptions injected with KVM_SET_VCPU_EVENTS

 arch/arm64/kvm/sys_regs.c                          |   2 +-
 tools/testing/selftests/kvm/Makefile.kvm           |   2 +
 .../testing/selftests/kvm/arm64/nv_s2_tlbi_test.c  | 881 +++++++++++++++++++++
 .../selftests/kvm/arm64/pending_exceptions.c       | 562 +++++++++++++
 4 files changed, 1446 insertions(+), 1 deletion(-)
---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20261215-nv-selftests-865c65d88e5e

Best regards,
--  
Dan Carpenter <dan@pereq.eu>

