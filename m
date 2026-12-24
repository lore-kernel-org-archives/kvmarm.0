Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798081368;
	b=oKFhkGF5WhepW6gnnS4zo+2W16WVwsYlpyE40pDBxXkTZbH6euMe0pMj7PlO5BktxaEz
	 1e4RwZDxqzaPI0EiE+XZ3vkq+GeJGigBhHgnaCchJrlQAwqI7UbDknRavetxqyouJFUlH
	 8Bb0rIhcAf2rVIovku0ST2zhdyGNCkCmGYDQ71oClYuOIoitC30BDVRd4DZarYQDOqjeu
	 N0uT5XXpML0ROP6qATExthP4pLiKpc4Ryy2TUYfDdf1gpwNdIm68ytyuNjDAobBPdZG/N
	 TI5V8brJ/asZEAH3gie4TRcPxmVpVPaM6viqtuGJ6DMtSC+mVt67aMw8w7OtCNXZc4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798081368;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=y9DtojXxSiGnELXKgSgiaCvbcZw9mV+NiCFdd2TMzEQ=;
	b=e5cvFZFYuLGVZ2Zh6Tdculno3APzzOoQQvmrO7bIja7SO+E79+XR3zBVX4NwAWB5Jv4Y
	 Jy791/KeSSzZQAjRq6/5vnEt6S+EyC2Wk05wyreZjlwAFWjrqO2uiUg87PYltZvNEPs03
	 ChI7ddPYPCOZ7iIO/UVxCJ29DZNCTCbSE/H6RcPIvMlpetFAQI8kskF8Iwz5yIEF9z4dD
	 8md7+IYVQB6GN0QYj0Yx5p6GUDOLzq40JoybCldaNbXtZaI8l72Dk6msm2+Vt6q5WV8zF
	 CCjnxsTuAtWvdyJJxbQcZKFPqfOxrTEvBjoyaflU/tuben4RTnkkhMfTI6OpG7K7QVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iJMuEhAf;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AD5B606A31A
	for <kvmarm@lists.linux.dev>; Thu, 24 Dec 2026 03:02:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AD5B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iJMuEhAf
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f721f49a7eso14799925ad.1
        for <kvmarm@lists.linux.dev>; Wed, 23 Dec 2026 19:02:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798081367; x=1798686167; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y9DtojXxSiGnELXKgSgiaCvbcZw9mV+NiCFdd2TMzEQ=;
        b=iJMuEhAftlZAvRyhU2qX+rOHALjrCNUfWZ8MK7nImotpALhOZoianqZ9pyx7G+gfKw
         Fxxr9FpTNaZVxFtNegnKd7OuZ4J5BUohUpp3FFt0UlB12Bt/EUdV/WgmHGnNsnC/9TWJ
         lyCp2dfQ4Qo0XZ1RqW1YHq0NjgYcOjgy2lNVnqcvFC353XrXDtaCzW01pSPwNGWV3NVY
         EBofIf54eCFipv0x1vJ4XJFRSb3gH3xHAT6JNkdAT/LyRCzZhcC50aa4YwoeMbDspD96
         fAcZpD3TlOYpr8ruAgXgl2R4yx0B7nhdyADpG7xz45d9oIefQeUZCyjH9mJnV8QMp9ap
         BGlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798081367; x=1798686167;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=y9DtojXxSiGnELXKgSgiaCvbcZw9mV+NiCFdd2TMzEQ=;
        b=XsGoM9se/Zcs02BmiLmPDwXDvbBajLWLsbS5uVdZhrtWZCnD5xJ3/tcoNL0g6Eefy1
         tkkXjyzSfeSYnohhDAowp/pxSKSnMO5pQWwpdSv3SD0hskvAYzCn271vRUHsTjE/8I/U
         Y8S9EFSuJPfohBhFw1UAG5eIweQETXMDxj+grm+oSqUoOvMuNZjkkBM2TzdH8GUqvwQQ
         DHGWk0Ihpo/EAAwIVsZUcPIkbtFteIgIdFo6HumSJjF8GSJDGhtYwexyReu+biPEfLbO
         JQrYSk4VfJ4cFGbJsax3y9fPh+yt3QjjvAifrGiOGQ1BWEzdY4MXLZ9J2BNqXSisscTq
         GzmA==
X-Forwarded-Encrypted: i=1; AL+hErFEmtYV7My4Iz/Y5SAI76aIe1weeulejtGxVaIcHcnN6u/SZALmLx/fvGUCR9ZXXklZk+Y6TgM=@lists.linux.dev
X-Gm-Message-State: AB4q+uFJLNn5G8xiqQvtREdC1fP7eRL0HsmwKjzMV6PgpbqINjUKhfqA
	pa6a0KgEhtj650yAXian/1xhKPLHUrt4xf1pF6OEo+ljw9IhOCGES8YQ
X-Gm-Gg: AZFdTZczGlgKWJ/0v/nnCwixamEhI9oStZq3dPZG0LAGedUiG0oaU5DjA6COOYMGzaS
	ydYA4GQeGUOWeF4JmUAeRPekD2ifTRHPuMXgFVerGx784dTwT4Kbioj0KbhSWnY5IiSREbuOaS1
	KvKpQHhfC5zrpXU8gGMOgW12HfxpUp2v3nlY4xxOSRXtDgV9bK07shl4JDgt2v4yAe6au6hjQvo
	EMI7x8p35v+2Ou1sZXg1TxYtU6W2E9eUs4e8bfld+0EpvwG2wClGfN6nGoegRVz5/ZsXRWg7Clq
	NcgaDl2C0A4va4UBzP/1STFetvaBJz6xGqcBtRe0zxPAmDi7qAwxvoVqhsdFZAjrMwA20O8IjW5
	TDY43nJbOg4SK1kwXZJSXmBDyDGw2niVAJtuUnWwfGiHPqmU/fNIAOYYlKMEnAIcjZ6aVKsnszU
	SEDut9BDXaS/lqoSm+kKL7YFf9EkbL8qFqY2svPi/nrnD5ufEGUBwNxTLlWFhVBCK1TETab54qF
	oQCd1KzNUDNuH6b41Ft5Zth3WZqPt401CpJbGvMBRXF3zSLeVvSkXPvk5zxnx1+WPxzIYAt0DNY
	1LjDyWTbjOPffJ1IALspMJAjiOQo+40wV9aSJBrrmFGvMiWmkcHEuy2g6Snx6lv7ZnscRNIghjY
	CHYUOnQCtb3FmbbxyJQ==
X-Received: by 2002:a17:902:f687:b0:2f7:495d:e07d with SMTP id d9443c01a7336-2f77237ae3fmr57008155ad.16.1798081366914;
        Wed, 23 Dec 2026 19:02:46 -0800 (PST)
Received: from FLYINGPENG-MC2.tencent.com ([43.132.141.24])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5963a6ff9sm101485945ad.23.2026.12.23.19.02.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 19:02:46 -0800 (PST)
From: Peng Hao <flyingpenghao@gmail.com>
X-Google-Original-From: Peng Hao <flyingpeng@tencent.com>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>
Cc: Sascha Bischoff <Sascha.Bischoff@arm.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	stable@vger.kernel.org,
	Zenghui Yu <zenghui.yu@linux.dev>
Subject: [PATCH v2] KVM: arm64: vgic-v3: Check VCBPR in VMCR, not in the guest's operand
Date: Thu, 24 Dec 2026 11:00:12 +0800
Message-ID: <20261224030239.65282-1-flyingpeng@tencent.com>
X-Mailer: git-send-email 2.47.0
In-Reply-To: <aywlEY8K6JjbMtHb@kernel.org>
References: <aywlEY8K6JjbMtHb@kernel.org>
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

Commit 4a03431b742b ("KVM: arm64: gic-v3: Switch vGIC-v3 to use
generated ICH_VMCR_EL2") rewrote __vgic_v3_write_bpr1() and in the
process introduced a bug by extracting the CBPR bit from the wrong
variable. Just fix it.

Fixes: 4a03431b742b ("KVM: arm64: gic-v3: Switch vGIC-v3 to use generated ICH_VMCR_EL2")
Cc: stable@vger.kernel.org
Reviewed-by: Marc Zyngier <maz@kernel.org>
Reviewed-by: Zenghui Yu <zenghui.yu@linux.dev>
Signed-off-by: Peng Hao <flyingpeng@tencent.com>
---
v2:
 - Trim the commit message (Marc)
 - Cc the author of the offending commit and the people from get_maintainer.pl
 - Add Reviewed-by

 arch/arm64/kvm/hyp/vgic-v3-sr.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/kvm/hyp/vgic-v3-sr.c b/arch/arm64/kvm/hyp/vgic-v3-sr.c
index 2dfb5ff9db57..227c078c2e99 100644
--- a/arch/arm64/kvm/hyp/vgic-v3-sr.c
+++ b/arch/arm64/kvm/hyp/vgic-v3-sr.c
@@ -903,7 +903,7 @@ static void __vgic_v3_write_bpr1(struct kvm_vcpu *vcpu, u32 vmcr, int rt)
 	u64 val = vcpu_get_reg(vcpu, rt);
 	u8 bpr_min = __vgic_v3_bpr_min();
 
-	if (FIELD_GET(ICH_VMCR_EL2_VCBPR, val))
+	if (FIELD_GET(ICH_VMCR_EL2_VCBPR, vmcr))
 		return;
 
 	/* Enforce BPR limiting */
-- 
2.43.7

