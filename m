Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028512;
	b=G+6IMyu+feAvRkB1r4qyP45J0H7tGC6oYhucwV7WvVimTaSg9YTs6xOMYpgbzbS5J1pN
	 dP1jxv3DUD78AZPzV2CCilaTY8m21eUBovqjR4VZkNrU32uZsytteB03dGpDUSxUIsV0W
	 Y7C+8Itf6NdPY2YF2A+zvSNX4d4Em3OElv3NcCcBgLYWP2+ywOPDHdGfAHEGR+aPgV60s
	 aiUiOH75B6XbfNl9q3FMlx0n8ZGiu7eWPPlNcQSVQi1o7UJfrH5FDNcg24jF7W6HVoL31
	 QyX2Q/mpB9Hti1nHI62l2IpA2LyJRR0bGGj1fxFa0xBg7LGKFz3D07NdddFCPMwxS4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028512;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=WMH2o6WHNJQohLi1xycZEhuYENjvNoY0tcGLOiOzuOA=;
	b=DGfMbVvoZQCf/P48uHq5YLPFC2O0LZvzf8X52KbVspKUa97HHPZY3w95Lrb7+pcK/KCI
	 gdu5/19w+7DnZwBzbjQZEeI1PsnoyN0golC9Bbkmiuyp/TL8EKXD6Kas1lKoNnutl073x
	 gQTTmPVTAlIo8w7dUb13gB9pmONpZLR0qT+oiMdVZ6DYyDR+2nZRyYBkzaDoaU7RZqgI2
	 6cF/isMIPXzy2JackYeAUpqTdqQQDLHB4OkN17Quqx+eW/Y8+rLscqbEA3wqyAkiiWAU8
	 z1w956Ud6vR/Q8Wsl7SehAQ2Ae6F3QapW1ezeLjTh9SNc4HtOgVuXnhF95myOJ5D5HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=ByFOSVCG;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F765606A695
	for <kvmarm@lists.linux.dev>; Mon, 30 Nov 2026 08:48:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F765606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=ByFOSVCG
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a35ac4475dso71896705e9.2
        for <kvmarm@lists.linux.dev>; Mon, 30 Nov 2026 00:48:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796028509; x=1796633309; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WMH2o6WHNJQohLi1xycZEhuYENjvNoY0tcGLOiOzuOA=;
        b=ByFOSVCGs+j6zwqdn7sYLA81YWcg26EZFI2TeIbuC0JX0SBSDCao0Mrmt8ERRdWiT7
         aFs2TcM5uG6SBUg1L4ZEWHNBVE50ers1TsEMyQHHO74uRQ2mHpxilCsigDywQLPxVIOl
         DSr/JIKTrRN7ELbldesMKyzWeNvoqCYDZQj+2lBWGbwV/VcWzfW7jZ5duKgqHDQFJZml
         Nmt1onhD2dNbzxxP++aN68ibNzpsGZQwL+blVh3kT9Vn7WKGsQ2eEMHQirIrlR5DmrpX
         pjN1gjM6erNyi5QErNhVV5gh5QlSwlx2CG43RaC7ppep1ZkqFyvHbannEVrTcKqijjmF
         26jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028509; x=1796633309;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WMH2o6WHNJQohLi1xycZEhuYENjvNoY0tcGLOiOzuOA=;
        b=NnXS2ib5Xr+DM07SLMHtPvu058i/GisQRpk6KZU6AUVwezzuLVAiBZCXeLG9SNMqeA
         GRMDrPZZEYsElMC7L1ealYdu8w1833cIcE3UmC8GQLWhKvqmOfxRihNNEmfsA/c+B7Do
         6PZyRpz1hN5ILdR8GyZ8UVMejRmSC5ir/bEZJbnffEirFotZBcAYLqPldfGp5FisYaYW
         7HEVt8bRz3eMk+1roxYh/Lc7aJwKwXRkkGlKk7jIAd5N7hSHt+QVZU/sT3+waNypECP3
         pa6XdD3r5ZzhOcniMO/Mm1NaLGb8yr6akpca1j/mSXaAdYwYELl/BDaexhw8tCkUgaEF
         zztw==
X-Forwarded-Encrypted: i=1; AL+hErHOFLWOTOKmObVzlEuYKu3exNi+fDJWmCdUqRU9+qgXIKORGqH/hQgHZl0ECaYmfSuti9CpT1g=@lists.linux.dev
X-Gm-Message-State: APuU4Z84qbJVQ3R9C9Aed5VdDbdyirpPIfAYIG2uRNFkdgfyyWYr/ICz
	PUB6RoXd/v1iOgLxyzxfYl1lrsDO1001KUVXXe1cfK3iHLB+PbEEq7tV+iIjzGh9JzY=
X-Gm-Gg: AZFdTZcgoHzc9DoUVDir3MO++g61bWMp4Vnu0UGHS+xTifmIGcnhoeiwkmHpWjLR+81
	rrQmfNyJX8/NRXy4/GZEXFHfGz5xeJICILgfozxr/nYzaukSi39OTmdhfzADAIsJHHpJHwRWMWN
	GD4GishC3SZqN3izgL7B7W0m1QQR7qjKc7hFM02UjCr9glM3XVXnFL4SMTKYD5gxqJaEBSL86dU
	g6oI+GBHaaMQPuXWEwJSYXkTGIwhKb/tVXyldcCOY1W/Ix0Mr9qT3tBVG3QtF5HDWAYo+PXf26b
	lSYIL3cngBErToD8H+IQoQpzwctl8BNg5601mDlobAg+amidKQ/hdZw5aF+aW7nw7uWO0Z1nrlt
	ceLq+s7yiVxenXJa2dZ+ztdeM0SEA5tbOkFZHaVxBDaKQZHVto48eu6YR7kSLgE/lriUm6dQ5OU
	MjHGJyr/cJB/2cJIWVfQNR4LZ7tR0ZKXdiLjqsccy0tfVvFcwWcUPHgwaMUqnIwOSAyOiOl9v6j
	OtbxnJkftqwPmCklatE201gBKOrtDbas42aT+F7/bU/FJgHieYJYWuRQFIw307EHqXUp4/UMBXe
	QFo8Vy/xVFqLmAYa4S8=
X-Received: by 2002:a05:600c:c84:b0:4a8:9a2f:d27 with SMTP id 5b1f17b1804b1-4bb8881f47emr677721945e9.25.1796028509513;
        Mon, 30 Nov 2026 00:48:29 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb9065744esm518663165e9.1.2026.11.30.00.48.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:48:29 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Mon, 30 Nov 2026 11:48:14 +0300
Subject: [PATCH v3 2/9] KVM: arm64: Drop an incomplete MMIO access when
 resetting a vcpu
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
Message-Id: <20261130-double_exception_v3-v3-2-864856664b26@pereq.eu>
References: <20261130-double_exception_v3-v3-0-864856664b26@pereq.eu>
In-Reply-To: <20261130-double_exception_v3-v3-0-864856664b26@pereq.eu>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Rusty Russell <rusty@rustcorp.com.au>, 
 Marcelo Tosatti <mtosatti@redhat.com>, James Morse <james.morse@arm.com>, 
 Sebastian Ott <sebott@redhat.com>, Eric Auger <eric.auger@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>
Cc: Dan Carpenter <dan@pereq.eu>, Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, stable@vger.kernel.org
X-Mailer: b4 0.16.0

When a vcpu exits to userspace for an MMIO access, the next KVM_RUN
completes it.  So for a read, the next run increments the PC counter
and copies data from userspace to the destination vcpu register.

A reset should cancel the MMIO read/write access.  Otherwise the next
run will copy memory from userspace to the vcpu and increment the PC
which skips the first instruction.

Clear vcpu->mmio_needed in kvm_reset_vcpu().

Fixes: 45e96ea6b369 ("KVM: ARM: Handle I/O aborts")
Cc: stable@vger.kernel.org
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
v3: no change
v2: new patch
---
 arch/arm64/kvm/reset.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/kvm/reset.c b/arch/arm64/kvm/reset.c
index 10eb7249aa9e..26081d273408 100644
--- a/arch/arm64/kvm/reset.c
+++ b/arch/arm64/kvm/reset.c
@@ -199,6 +199,7 @@ void kvm_reset_vcpu(struct kvm_vcpu *vcpu)
 
 	/* Reset core registers */
 	kvm_reset_vcpu_core(vcpu);
+	vcpu->mmio_needed = false;
 
 	/* Reset system registers */
 	kvm_reset_sys_regs(vcpu);

-- 
2.53.0

