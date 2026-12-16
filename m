Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415335;
	b=UPFecTqOhld9yon4cjBUWeZ3Gy8LWAOdPaaQ0ZYxvFVky1t7DHFvt9SI7anDtFuSIRfU
	 m7r2m9K3hEVqGKctIGcvVyC04wNg5IARmyzLQqZcu7/6FAR92Qk7+Ls152rFyD78WvVzS
	 DSsfnRHjOK1ef5lRHAoZeOXRx1RqrCvKqD9oFS5ABr7QieOQcgffUcWBLpj6t86X1KiDt
	 holziZ5U2BD1kN53RhWydNRI4L5gOfPI1fpcTWwwc2z10lUlkibqzzPva/SSD+U8ChBDh
	 xh/+K6+/akg6s8g1OlOPSEbKfNjrH1M02C9g2Mf0hP0uWeXUDezocnJmgbIQZw0CVog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415335;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=XIHnDf4OWOJOxSKHxFh19EPS+Od2FaVGqVrsss9POIw=;
	b=B20wLXQjJoYjSVOLXguw/q2mJ1KCV7M0eJsRuBy9Wb0zcIIBXqxUiw8Rafw1Xj3KvV/9
	 2CIVWHRvpjBI9KUv4m3a380xFxSVvVf/jw+wzmb2iffUrQL8KTLOoQ9jjj22OpKpPKJgq
	 VI+CguARD0QE6J4c7M8QnJ/AqV54zHw/6Ob/5j5Nl3lOZKeNnQ3/Ooe2VEjNh0Y1yMDst
	 Dur/gM7Y8ItpEpVD7aEzL/oaHTPRzHFb9eq5ak1lDnvwU/NA9krp6n0y+1XTh2k/RGCs4
	 V5mBNkHi7JrMSlvezkrlH1DDOp6a1SC9Ty+wrk9bhQUOz9yqs874P2lU5dOrxvIRH0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=EAddAEn3;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 656A3606A31F
	for <kvmarm@lists.linux.dev>; Wed, 16 Dec 2026 10:02:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 656A3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=EAddAEn3
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso15638455e9.0
        for <kvmarm@lists.linux.dev>; Wed, 16 Dec 2026 02:02:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797415334; x=1798020134; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XIHnDf4OWOJOxSKHxFh19EPS+Od2FaVGqVrsss9POIw=;
        b=EAddAEn3b1qR07CCdwtOD8gcMOh9HMbJy13uF+Zr1Nf9NT7EFNhFByFPG5kkLdu1qk
         P+O3Kl9+Iw8Z+oBufeWE1i52RUKo+aHYHf3OiNS6wp2FuIhDktGzMyTqCaFp58jWGKLd
         l40Hdm/8GpOnG0eWsAcHCZTTfUzD1WROZnonjwN7jhFDvwXDq1xb75LIKn5Fyapxhvw3
         QR2leDdxXqJcQC6Q2xOdDgJLwAKRYXn7/IkgimMJB+mbGB2hpfXzzLW7yqZQy0/4JrbD
         QiJsIeyJl8CcgnVblj0RT7zJSKVOyNz1GPvfPYGaiy1RGOJJwV1/rSlROpVp5CDRJcVM
         wfdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797415334; x=1798020134;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XIHnDf4OWOJOxSKHxFh19EPS+Od2FaVGqVrsss9POIw=;
        b=I4PfFpW/2e6Fv6AZEGFl1EOQWg6ATbYjd4gHM0RPdtS7NTLG5BwUo/IMpYVaA54+50
         HTm95LO6YwSYbOUwOqT52kDrhu9B9ksJfie+VWMlPRsqw4PJP5Y7o5DQqDvfOMFbx71C
         g7aslOrQ3ctf4z3pamw2Z8Ue+j+FSZ0SYQ3joz1KAwvTBOAoa9CNZ3+P15P/s85Q8exw
         p8M1QtBv5Gb5BkYl690G2qH6UqHxvZuNgNxWoCPqnuPwScCXzIzYz2UQGdnSAG6RhVg+
         G2PG/oV5PBu2g6NaVlkNtZtTQOm/2gB0HZsoeZD4Nv6vMixSP0+bOFyjb8ob/BzZvjWi
         H3Dg==
X-Forwarded-Encrypted: i=1; AL+hErFsgQrKczG54ROCOPqPOIZcElQ67mWMRH/HrLHONC92TgNI101OQxRZAaQT8v9Yem+vuA3foCc=@lists.linux.dev
X-Gm-Message-State: AB4q+uEhTARHZNsk0e2DFBpJPb2Xr0+bLkVdlSW/nywpFHqwbHjrQXs3
	4wJki3bj1CpdoIBzfdtPA9UP10UP4NQ0ud/Pr201BJEHhSxWJtlyb2/LY9nPhrF51fc=
X-Gm-Gg: AZFdTZe5yWRK/2r+PO5iICzA9kFkfRiAHAY0yvF21Ed72PXP/ISGcfxpw2wDR2uOocO
	juEpAasmIO59co1qqb33mJTHlDzsARuzgdew/nPULURoh6FQyPeXH/jzevfJ4AbR+7EH1l2rxZk
	s5K4o1y0s/4iVpJYwd6dn0BKQEmD9/1opK4DvKBlRkUUxobcKkxIiMlm/2f0/SrGTOXCarIHR1S
	eAAMdvCY1FvL+Y47Bii+cQSXJH21U3LhiuS4g4gp+fGLULfujZTvGv4Vpiv3r3BWPUqAHLctAOj
	8xltfxmKHEkPkSwLb1tvFIcWA8dhQInc5JRLU1XuhtzJTRW2GzlxkX7oFNSFxByAIpdWhbvszXy
	DBxgSvrFdIxz8Ve4XYhrV3hr70Cvbq8923MsiIBXSW53+1/8UR4/vnOUsgNihWY6+J5aNJkQ3tR
	t9pld/sxPnL2SMcEOXq3xDgxQsNfb0svY+nLyoA61Zyt/tVExQwbBvL6ATXWhD18XO2T2wYlLZs
	udBekweUL2LXByH7pwbbjC+8ENSGKd7JLXIj1YXe14mDe+aT9zwxO4gmFD3NVb11Bn7Jmjj50wy
	7OzL69GnWCFBqxj1+27wbGgmPu7DJENc4ntX3Y5nEJUXKLPNydRqMmDiTCwvfLA=
X-Received: by 2002:a05:600c:4fc1:b0:4bd:8327:c400 with SMTP id 5b1f17b1804b1-4bd93a12160mr29033785e9.9.1797415333644;
        Wed, 16 Dec 2026 02:02:13 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcacd4sm99583845e9.9.2026.12.16.02.02.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:02:13 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Wed, 16 Dec 2026 13:01:30 +0300
Subject: [PATCH v2 4/4] KVM: arm64: vgic-v2: Sign extend GICV reads done
 with LDRSW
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
Message-Id: <20261216-vgic-v2-proxy-v2-4-2f9b7b54a699@pereq.eu>
References: <20261216-vgic-v2-proxy-v2-0-2f9b7b54a699@pereq.eu>
In-Reply-To: <20261216-vgic-v2-proxy-v2-0-2f9b7b54a699@pereq.eu>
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
 Dan Carpenter <dan@pereq.eu>
X-Mailer: b4 0.16.0

When ESR_EL2.ISS.SSE is set, a load must be sign extended into the
destination register.  kvm_handle_mmio_return() does that for the MMIO
accesses the host emulates, but the GICV proxy at EL2 doesn't.

Sign extend the value in __vgic_v2_perform_cpuif_access() when SSE is set
and the destination is a 64-bit register, after the byte swap, as
kvm_handle_mmio_return() does.

This was found by audit and reproduced, but I don't know any real life
users who are affected.  Only kernels that print this warning during boot
would exercise this path:

    GICV region size/alignment is unsafe, using trapping (reduced performance)

Fixes: bf8feb39642b ("arm64: KVM: vgic-v2: Add GICV access from HYP")
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
v2: new patch
---
 arch/arm64/kvm/hyp/vgic-v2-cpuif-proxy.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/kvm/hyp/vgic-v2-cpuif-proxy.c b/arch/arm64/kvm/hyp/vgic-v2-cpuif-proxy.c
index bfa593174f23..b35992649cb3 100644
--- a/arch/arm64/kvm/hyp/vgic-v2-cpuif-proxy.c
+++ b/arch/arm64/kvm/hyp/vgic-v2-cpuif-proxy.c
@@ -86,11 +86,13 @@ int __vgic_v2_perform_cpuif_access(struct kvm_vcpu *vcpu)
 		}
 		writel_relaxed(data, addr);
 	} else {
-		u32 data = readl_relaxed(addr);
+		u64 data = readl_relaxed(addr);
 		if (__is_be(vcpu)) {
 			/* guest expects swabbed data */
 			data = __kvm_swab32(data);
 		}
+		if (kvm_vcpu_dabt_issext(vcpu) && kvm_vcpu_dabt_issf(vcpu))
+			data = sign_extend64(data, 31);
 		vcpu_set_reg(vcpu, rd, data);
 	}
 

-- 
2.53.0

