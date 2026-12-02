Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206158;
	b=KJeoTzKHfvYVPfHyMu9CgvmWyN2B+8kNjemxln7qCjb+lzW7DJYsvWbbSYz7jswUlPET
	 IlVqehg8Ec5zAV2pJXjzf98Hpt2lrPkZ4WScaSQDyMmXWzOEG4J1lSn/j4H66Nr2nYgFM
	 P7UsWANkRui7f86vMsm4ClAlDRBKVyWIIbODHzZicb1p1bIhyEhnlerF3wy21F6U2g9L1
	 KztNKrwQvXOdwRao/0/LKoRLpX3YoKkEF2UhrHEHrTXSoQ8PzCG0SRy41csoc+HQR0Yo6
	 TdMk6ee+IhdGj70pnplhY/rrGr4MP8YfWkAD3YFbZYy3UvxPmgQhVv+vgr4+8kxnNJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206158;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=pLANg1veOyesqjhIciLZcpBq/2okU5gIO9f/vElXg+E=;
	b=Per1+FfDhd6JTjS2+J6AkXnpVFbg+CrPa2NDAvjiEImmpvy8/LoT2rsFrMs9WAZ1md79
	 JuljQba9IsQzFZ9xMotdzOFdEKT9DjkWpUa+30tyimS+Z3Hb+Y+M8SvKPgPRBxCTqeeM6
	 +fe+goZH1ADVsaWZTjIcZ+OJeGgfrCgFEnUYChBXFzsFxbyJ03w7M7aRPbHqna/2SmfLz
	 OV7FNt2aLycBzKFzNT/CXeZBpwwf9SlsvNSCd2ZQa9+pD8GRNE7ixYIT/3oSU6PZU2wkS
	 nXYnS3WTq3cIzMFETXNhzECPcs509rS6usiQNLOWGWjtEfWl4fcUl3IZWD0eH8HcfjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b="IDf+2P/E";
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08213606A322
	for <kvmarm@lists.linux.dev>; Wed,  2 Dec 2026 10:09:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08213606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=IDf+2P/E
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so66818415e9.2
        for <kvmarm@lists.linux.dev>; Wed, 02 Dec 2026 02:09:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796206156; x=1796810956; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pLANg1veOyesqjhIciLZcpBq/2okU5gIO9f/vElXg+E=;
        b=IDf+2P/EAxGyRmaltQoc1St7GoA5jRQsG7GRbMMKV69XBuzjNS/lxRiQxwF6hGSJ2D
         zX7HD1ZMKck6f+GiT+vpjqUZmjOUsGnCm7lf5Lsm18I7jqvyCSfS3R1W8yIWBROEDm9A
         UpZovHg4LiIa6ezd+MZCAiBVqsQtWTBLqvXjfDZg+K6Jqa+RmWy6wV/sEB03/bhMMXO+
         WtW/LKbnYC09opK98fKcWCIlhgg1KvQKmGO4U5ZmaT3NDaESBJsSVQ6MDxO93ZbJ9/xk
         nZOYSJ029leslqF4wdCIgtH83JAY7mowt+LScrXplGyF4VKqCsB8q+AFXqPqbldfI+VK
         FJLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206156; x=1796810956;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pLANg1veOyesqjhIciLZcpBq/2okU5gIO9f/vElXg+E=;
        b=lSHx7zS0gU/qrFenB4uoNfdAoKsCGIWEC7z8ImhdcPg/dxdNH2l4xLZsLEtGXxMg57
         aSFfcUyCAVKxSPiZfbLGnXfCsysm51qCIaUI7Ju+TGzj174l2pWCF0IAqd/u/Axx4pfz
         HkoUp1EErjnLfvKGtuQsAdLV+HBuvwY4ucv795cs1102kPZQ1RcisjvZXG++VrH29LkR
         QURbv3yw7/NTdyGFaFSK+k4Z9D656PWmkArtnrGrnDyzlMH5zfT+37od/9Zele1JZsiW
         Ohx4Lr20iUlDmMQzV+QXrnzXPnfZT1htDPSsdpKcvOxo5SAbcNrpYZdRtgEllrv3vsvm
         bMKg==
X-Forwarded-Encrypted: i=1; AL+hErHTAr05ec5f3fqkReOBCA7HqsskbMnCZNHD0eWs4PYPtZf8Woll4h/MkqG2EoetzuPgIkpHdcY=@lists.linux.dev
X-Gm-Message-State: APuU4Z+fH9ykJBC6gO9XFpxMUKdIpmjAt/iaizmdG6AtPe0vSdDWrpZ0
	MPt2rRE5kKvjs0LfqDLjCfVqdisJdgSmeYmtq6JZAB/0+TWgXMzZgf89/ayo08gfiPDANlD6qDR
	6TozuQkiQrA==
X-Gm-Gg: AZFdTZcOXVM558CcwyUFwDJGWwOqHkoajpuuECGn58Y/GcfEXpwI+l+k5bbhIwyj1f+
	mEpm5uqx5iMrISl1647eThuhSRcIaFnhKDJeMXXOpnXvXTNZFOdixJHlNBZ90IXjjdRhlkG/vaz
	Ywjd1sOmaKbGV60sc4fWy6r76LYS9GEcDAGTP/4Gp7b7JP7bYAykiyl8z9EOWBo21zUOZI6rD1H
	OnWMZ/8rNu0bzYbHHyH1iE5c2yplTpaGiihTpwSeaNEsBiKIKQD6NNvHSYZxHI+pGTB8G5kqbph
	HqOSORCxw5468u/P1bNEzdDPcFUdhmHD616vpNc7M6yKwi0+bDXzpi3iD0sC+iAYV1kzBWu+aKC
	kz39WRfz96FiZv6zV8LyRYU9khjgYb5jAUY9uXE7s3czIC5HOEIX1ZJCpfFbF7ARr7OQHVrzwEl
	gd+Io8e7D6ILioIH1H1sEtuwSxxSp864QIYcDN4YvHzPGVemNtoF5pWZbyWrsZ2LfawTBI4MuS4
	LMQs/lOQn5NGg2C3wPRmEbjhsSUcqg8PPWAMedzKOdqBY4hzLp4/NbUycHDPQuepBnuss5vmR3n
	dg3VmXuJCKSAFGmIOsU=
X-Received: by 2002:a05:600d:8402:b0:4a3:5a91:5f61 with SMTP id 5b1f17b1804b1-4bb88806287mr643508315e9.14.1796206156401;
        Wed, 02 Dec 2026 02:09:16 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c61f558sm78326265f8f.58.2026.12.02.02.09.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:09:16 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Wed, 02 Dec 2026 13:08:59 +0300
Subject: [PATCH v4 4/5] KVM: arm64: nv: Check ->last_vcpu_ran in
 __kvm_at_s1e01_fast()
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
Message-Id: <20261202-nv-tcr2-v4_send-v4-4-6baf9cfdae8e@pereq.eu>
References: <20261202-nv-tcr2-v4_send-v4-0-6baf9cfdae8e@pereq.eu>
In-Reply-To: <20261202-nv-tcr2-v4_send-v4-0-6baf9cfdae8e@pereq.eu>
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
 Dan Carpenter <dan@pereq.eu>, Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.16.0

If we have a guest hypervisor (L1) and it's running a VM (L2) and the
VM has two vcpus, then when we run AT, KVM has to ensure that no other
vcpu used the same MMU on this physical CPU since this vcpu last ran
there.  Otherwise we could hit the other vcpu's stale TLB entries and
get a wrong answer.

Use the slow path in this case.  The slow path is obviously slower but
this is the simpler solution and this path is very rare.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/sashiko-outbox-237810@kernel.org/
Fixes: 477e89cabb14 ("KVM: arm64: nv: Add basic emulation of AT S1E{0,1}{R,W}")
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 arch/arm64/kvm/at.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm64/kvm/at.c b/arch/arm64/kvm/at.c
index 4a1767704d22..164fee4f0b3e 100644
--- a/arch/arm64/kvm/at.c
+++ b/arch/arm64/kvm/at.c
@@ -1457,6 +1457,9 @@ static u64 __kvm_at_s1e01_fast(struct kvm_vcpu *vcpu, u32 op, u64 vaddr)
 	if (!mmu)
 		return par;
 
+	if (*this_cpu_ptr(mmu->last_vcpu_ran) != vcpu->vcpu_idx)
+		return par;
+
 	__mmu_config_save(&config);
 
 	write_sysreg_el1(vcpu_read_sys_reg(vcpu, TTBR0_EL1),	SYS_TTBR0);

-- 
2.53.0

