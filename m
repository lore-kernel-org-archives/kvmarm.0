Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797592891;
	b=VHraZi6CQFP6DJqCLp/T0FKQ2ro1GrVx9avRG1d3FhQ6Opv2p48LrzKVJXMLilU4Z+7P
	 LHdkEgpwdZanuvB72wqrwGXh6CUa8L/kzlqMvIoPwoPaFZ8ts04fN1PAbM/RUn3rxYaid
	 aJViwr36G2v/Yx+XV2/Bv6i2m/xH0Z0z0p95tAJWWCdPpaiYHKjmlsTIMtm9SIp8ktUU0
	 /NAGmF1CjZufRVGCJ1NUPSXkNQ3g5LzFaWQY9QDoaDFshoO/evYsOXSopVH7G1L6Xvc7f
	 UITaoqi8n9BgfdroKa37brSZGUn1nmZPYooFZiafKSw9S4RNNKmHWN4kKg6gZ1SkDWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797592891;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=PCBmFKnZEWdPWbmA93hjcmTEDQFpdXV+O7QnAJtbpjI=;
	b=5FGaLUMsQSlI8zlJCcOVa9LBWyuUEaYszcJNv79bOJj4fCIm3gECBlPDuqYQSoTXDuDC
	 XKk2ui7XzutM3M5Lt6cyFPT1y1C2g831FITOwducAk0Gxw5oYfA4TOUK/NoDnCxIjKDf6
	 I4riV4JsJD+61sg6uDjZadOkdRdnvsUEt7XTvDDHaz4vLOjNYwGZwmhZ4DLdiJYW+Dx+o
	 b1Ddp0sNvKe0YFqGMJB7NfxGERtQsUE6upUPFACzxNcpk94iWNfde0/2KCLTvAx84yzg9
	 TuzBiqWijFmG6fHRLLBaRqJX0gWI2XrcExeI8B1z+hcH6e4B8/HNo7sMcq+UwEQ07pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b="I/6zpXUr";
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 621D7606A32D
	for <kvmarm@lists.linux.dev>; Fri, 18 Dec 2026 11:21:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 621D7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=I/6zpXUr
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso15645665e9.0
        for <kvmarm@lists.linux.dev>; Fri, 18 Dec 2026 03:21:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797592890; x=1798197690; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PCBmFKnZEWdPWbmA93hjcmTEDQFpdXV+O7QnAJtbpjI=;
        b=I/6zpXUrmIO/hMaqqF9Zxa1r0XiF9/H50E1Bxd67ZAKiUGFdrgfhHQvCZqYeHDBDhw
         az9qgMqKPaMrvqW6XO1C/tZU8L4JXLax3gYGgmbxzTdOh0yOQrpg/aqLloK16ONm0o22
         94b0oP4l37Ky5Ho+v+3BEbhzdUt1wVo8bKaBlgQ0wOntblkwoqNIE+898yM0CUYdmzix
         a5Zp5k/sd3iRIunm7cPo+lWstw9R1VvsRG1DpqALNKEdd8UscluXEr2EvB/7nwhP5SOQ
         pGu76jcprEkf4hakHU/zhxuqvk/6ip3a9vjUQ/LcuNwEVP286l1RYsxYCjQPm0bm652H
         73xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797592890; x=1798197690;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PCBmFKnZEWdPWbmA93hjcmTEDQFpdXV+O7QnAJtbpjI=;
        b=mQAZMUKoFMsYBZJA+E8QfpuwErJAFuFOHWqGcG1YvggpH+qvWCyCUOVqoZo8MDTTi9
         4K3+BMIU/B+AL1dUJXIwOapLfVg+6cQuiQUx3aSgWcyWIdMzIqwdBvZQqEtKr/1KRSew
         uiZblPB9ZwHikfSbF+ulfAk8djZ3rtGoND2dl4fzwoGAw4xxTPMSyo+q4aQqRSQXT+Yu
         C53NVx6FBIa3OmhoO+KcgkTIEDA6o4hk9CidotpuRwf5JBynR6ADnxB0Tuzt5IHG+Oiy
         BpmfrNRzr7JpQm54tKL77ZIuvukHAHdcl+RtLAUi8trx6GKtjwpEibp6IdyBvUcrCOAK
         VebA==
X-Forwarded-Encrypted: i=1; AL+hErGTBsuXnd/IQW+P9xh+71uwhN6zE4pzKP9VA2tddKaEVe7I1CayIHCfOHgGAqhyP9jNN4MPnIw=@lists.linux.dev
X-Gm-Message-State: AB4q+uGE2iMv9MALD7WNYEttNu0Tx08funC7uUTNNMa4/NJp6kaaj+Hz
	5ej2c9+94+eQFq/x+wT6acDAftfrS+50rkZhmbV/xo/sCtiVbi3pq2xUYGelDK6huLQ=
X-Gm-Gg: AZFdTZfGetwF/CMnM4aa5ZtjHX0ROLHVIJn57UpSpW/N6F+bqMPN7QQNHvY/1/81Z6E
	jmUpla8ewqsfvE7c5lL5UJ3wuBOL6w/NJUY6o4I70a2uMdulEj7jvjW3VI5aJR8M7SD/E/Q23nA
	fGgy5xz+ge3NKhNCWKg7JeKSEGhKN48UTk7nHVBUv3VvMYciViFsWDxf1Iw2JV8//Dm23Od4PNy
	A+gPEtE7Z1pMtSTyxbhn0yweNO9FI4UkRGDrZldr6k9G1YwBI/18ckJFi5Iyq5p+SAEj6lQPdXa
	MrJKqUn8am0lfhrMSHej6kZC3PqwpXIfClbfV2HUAXP3ctt8HbqGpHdsglrri/jVRSScWf2DJAy
	pMb07uNru/3HLdNz+OiR4JBJdYNnLzEwC+VmtdxVk6IXgEa8djXXoKGYuRpuGFuwzpIwe3iUCvI
	4htpkfHb0Hb6iaBfNCTQxk/kCICEsJTrySNdW6POX8mzZKZIMpupZlRMh6dVm0S1a4xHaIA9a3x
	mBR9MoH10brzki+d/xfkVAh5qLl27noGdrki2JRDa20KLLdzfClm4eoytZj4hXXynX4qH5/8SdW
	v3iwtoJGkvY4EZcEMzh5fTyMVl8Siue55lohO9pPMQ==
X-Received: by 2002:a05:600d:c:b0:4bb:6687:5386 with SMTP id 5b1f17b1804b1-4bd9e0cea28mr72702445e9.19.1797592889718;
        Fri, 18 Dec 2026 03:21:29 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eba2ea9c6asm12307982f8f.18.2026.12.18.03.21.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:21:29 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Fri, 18 Dec 2026 14:21:03 +0300
Subject: [PATCH 1/5] KVM: arm64: vgic-its: Reset ->vgic_its_base on error
 path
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
Message-Id: <20261218-vgic-setup-v1-1-b4fac7ab895f@pereq.eu>
References: <20261218-vgic-setup-v1-0-b4fac7ab895f@pereq.eu>
In-Reply-To: <20261218-vgic-setup-v1-0-b4fac7ab895f@pereq.eu>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Eric Auger <eric.auger@redhat.com>, 
 Andre Przywara <andre.przywara@arm.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>, 
 Sascha Bischoff <Sascha.Bischoff@arm.com>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 kvm@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 Dan Carpenter <dan@pereq.eu>
X-Mailer: b4 0.16.0

The ->vgic_its_base address is supposed to be VGIC_ADDR_UNDEF until
we have a usable ITS device.  Reset it back to VGIC_ADDR_UNDEF if there
was an error during setup.

Fixes: 30e1b684f0af ("KVM: arm/arm64: Register ITS iodev when setting base address")
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 arch/arm64/kvm/vgic/vgic-its.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/kvm/vgic/vgic-its.c b/arch/arm64/kvm/vgic/vgic-its.c
index fb6be8d74f21..68727c091db5 100644
--- a/arch/arm64/kvm/vgic/vgic-its.c
+++ b/arch/arm64/kvm/vgic/vgic-its.c
@@ -1905,6 +1905,8 @@ static int vgic_register_its_iodev(struct kvm *kvm, struct vgic_its *its,
 	iodev->its = its;
 	ret = kvm_io_bus_register_dev(kvm, KVM_MMIO_BUS, iodev->base_addr,
 				      KVM_VGIC_V3_ITS_SIZE, &iodev->dev);
+	if (ret)
+		its->vgic_its_base = VGIC_ADDR_UNDEF;
 out:
 	mutex_unlock(&kvm->slots_lock);
 

-- 
2.53.0

