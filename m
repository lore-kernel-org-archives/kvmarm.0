Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260712;
	b=a9YfpsXtqqJ0cUK4DpppJml8vkJUi8mXDYs4SR2QF0++vnXVPz4AipPsRGOdbOnp5Iod
	 HnJv1qF98L5SbNE68ZDv+FKtV+/aHfOrMmNNhz1ygdscI1B428eCP91n2U1qd6xzDT2im
	 wrbxfxxTl0p+DuAYf3y1ojMI2EmNudW+3+FSmR31tP1RA3wfIRc1NR94couX/COwZRQJf
	 FKgqZA69uxC9CNRGvFufGbUTQjejlpKpgYC6gx3Efn0NC/d0pSbvnp4ilfSYDn0QVon9v
	 1GV0gm50Ez5AD2gLAwDnG8lz5g7R0tEkTOnPXNP2w8ftCTnbZa3Az7VfVpafRzlzVzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260712;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=ewa5qO5ePL1nJao0MI4pkhucL+84zAJcZX6VN2nALfw=;
	b=MQ0bwOmLL5uE3k5Kmy+OqzPJmaoef22+cGKgptTzaahS4QFTlxG/HCYPDwhqM3a9xDs1
	 fxtBFV1hV/iQZtkORH2+26lgtzX1dGwbAQehEXkrSrz7JTrniU77+JTIeV6mXNpi0vG+W
	 kAsoahlezkt1fXsej8NMLRgzQlUPXQA4Pa5O1y5m3qyy1qlAq24KaTTNZpVIfv1EOP5Ww
	 E3HEh4Cb27GZhX+iOJdDk7AamF5fDsF5KJEH3Ty7WzOD7dDffas05MTnlsX8H8GpTK8xu
	 A7/t9bD+donnb8gRrkAEhfFkO/GSH/xq0Z4oe2XxXreUz6rhhVNwJCjZwRag9ZnHNog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=ICMSNh3c;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9318B606A31D
	for <kvmarm@lists.linux.dev>; Mon, 14 Dec 2026 15:05:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9318B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=ICMSNh3c
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c559930c761so476210066b.2
        for <kvmarm@lists.linux.dev>; Mon, 14 Dec 2026 07:05:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797260710; x=1797865510; darn=lists.linux.dev;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ewa5qO5ePL1nJao0MI4pkhucL+84zAJcZX6VN2nALfw=;
        b=ICMSNh3cgDVV3/6Uqjlp6B76Y00f5ZfHxJnEOnVGATOjqfvEpa41oSqkkziA9TC3N1
         Ln+ckY80c1WTrO9l2+1+2weEAqj0299xRdVO4VZiL33bFmNt8i96AL7vuw+BkMz85Kvl
         EWVmp4wQauh/PtUct6qajUUexopaZ2MhBnRK87/2hVeTJQ8TY/V0JqGWig1WcZV74pYx
         5/O6YAxDAjbyXcvCmAnssB7SmkYs0SGNfd+8uCaWYOuWEAlp9mpqJgVRa9XGMnRoM9eY
         y3g3BtD1RXAfGh5kvuRjuQ5MC9VWY3yeQVhb58uuYMEHa0YE1cmZ2TLzVVN6lqQxsaGT
         +Xjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260710; x=1797865510;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ewa5qO5ePL1nJao0MI4pkhucL+84zAJcZX6VN2nALfw=;
        b=JKzX1n5m6UpoGsWQtZSNPnTw1inCRe/0e3w/6GIy4fb03ivvztqd7mp+VNsS4YHXsB
         nOj8j6TdWp9EG/+TsZQ2Ni9san5XE2YQKqM+sKCrnybYYXwSm3bI0bTxqV775fkBwX17
         kQeXt83H0bih7DDO1c2Dkk99KNf48ALanVXEcBLMwQ5dz1DHFVyBQkVhnrB7pyKUKXZT
         RdnVQNLngtWeBrpACwcbJhABd8J7Qnyg0pOoBFTzz+z3+p47iwyCAC8BXrtAekERCQsK
         wagY9jzpSzbFXmtZn7CQ4xmNu3Jye3LYHF49uTzlRf3NI7Zndj4wuWISfATmStMjhjY1
         8VsQ==
X-Forwarded-Encrypted: i=1; AL+hErEpAGuSVCtUbUkOBtmXRcS133eI+ZEd5s7/4nXoTzaPZEL1iRaKYFdgPlkCokGgzdZl+5Gk4Xc=@lists.linux.dev
X-Gm-Message-State: AB4q+uGeebzxC++BbNj+DaV9S+tcy0FsAOWNizcQ0j0dVtySrBbWx3vk
	8G4xcOQ1GchslhuGZuhnZo9qQPXj75MRP2lb++VO+Jl3dODApGGdVe5uuneA70zDaNbarSW3cj0
	Iga2EpgKp6Q==
X-Gm-Gg: AZFdTZczHx2XDN+VlyrGjPt1rXeVAwXmEaTGspnC5STlnMPKAK/oO4KI9+wT6O/7NUg
	VwDt6y2ZIGQS49yDX7Y8/3aUSLfEcPTiKN4eTaBAc8p0VgwYZfD1D+0Y2vEOMEjJPBF5WWOLgdx
	elKV9V+TJatOPhlqQHaLN3TIl3wF/7HnSVdArrhuzLqUwU0lqM5jNgkQb0ytHbqP3W6uY3YY4n+
	j9UaZhl02uOK/AZeL7ZAds7XcQDsdaMznnwWPEcygi50RTTP4XeMEBssJSFHlcoAZu4LaLThZ9A
	E/JiN/ml1L7ggqcMj8mfcgxMoFGq3cZgkE+zeK5RCCLm1hdmUeP+WwG1i9P8X5hBE9haXqHiJXk
	mqOMz39K6SJ5JL7arHdTD3t8f66QvcxvNwEcjBNmFzh/cQ9vdekz27oT3cP2iNwM35kCr0N+2lN
	tLpfHde5J+xGXa+cgnR4oTv9oYp1kN+0IQ3HcLSpTwu8KCQT9bZkvY3E1ApOST3r3oRukMPR5SF
	5phLJa4Xf1uYDvcYqOa9XYXtEeeqbXj8Kn0mYoucf79u0UHUUoawjriRWJl6MEHz7bVLTa+g/XY
	sG3iVRyeop98rxuhwNQS
X-Received: by 2002:a17:907:6611:b0:c42:102f:15df with SMTP id a640c23a62f3a-c55f382619emr397054266b.8.1797260709662;
        Mon, 14 Dec 2026 07:05:09 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d2616casm10777277f8f.50.2026.12.14.07.05.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:05:09 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Mon, 14 Dec 2026 18:05:01 +0300
Subject: [PATCH] KVM: arm64: vgic-v2: Don't emulate GICV accesses for a VM
 without a vgic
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
Message-Id: <20261214-vgic-v2-proxy-v1-1-8d79c1ff3305@pereq.eu>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/1WMQQ7CMAwEv1L5jCXiVlTiK4hDkrqtOaSVDVFR1
 b+TwImTNd7d2cFYhQ2uzQ7KWUyWVMCdGoizTxOjDIWBznRx5DrMk0TMhKsu2xuHnlpqY1+ug7J
 ZlUfZvr7b/cf2Cg+OzyqpjeCNMahPca6vf10N4Tg+GafQapYAAAA=
X-Change-ID: 20261214-vgic-v2-proxy-d72323c7d721
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, 
 Christoffer Dall <christoffer.dall@linaro.org>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 stable@vger.kernel.org, Dan Carpenter <dan@pereq.eu>
X-Mailer: b4 0.16.0

The __vgic_v2_perform_cpuif_access() function needs to test for if
guests have a GICv2, just like how __vgic_v3_perform_cpuif_access()
tests for if you have a GICv3.

It's pretty hard to call this function without a GICv2.  You need a
GICv2 host whose GICV region isn't page aligned.  For example, a
64K-page host booted with ACPI.  Then you would have to run QEMU with
kernel-irqchip=off.  A configuration configured this way prints a
warning in dmesg:

GICV region size/alignment is unsafe, using trapping (reduced performance)

In that configuration u32 reads and writes to the first 4k page of
flash go to GICV registers.  Instruction fetches work so the firmware
can still execute from that page, only reads and writes are affected.

Our formal verification flags this as a bug because the vcpu can read
a few things left by the previous VM: the GICV_CTLR, GICV_PMR and
GICV_BPR settings and the active priorities.  It's not a huge deal but
it's easy enough to fix.

Fixes: bf8feb39642b ("arm64: KVM: vgic-v2: Add GICV access from HYP")
Cc: stable@vger.kernel.org
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 arch/arm64/kvm/hyp/vgic-v2-cpuif-proxy.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm64/kvm/hyp/vgic-v2-cpuif-proxy.c b/arch/arm64/kvm/hyp/vgic-v2-cpuif-proxy.c
index f0605836821e..fe931c6b8817 100644
--- a/arch/arm64/kvm/hyp/vgic-v2-cpuif-proxy.c
+++ b/arch/arm64/kvm/hyp/vgic-v2-cpuif-proxy.c
@@ -42,6 +42,9 @@ int __vgic_v2_perform_cpuif_access(struct kvm_vcpu *vcpu)
 	void __iomem *addr;
 	int rd;
 
+	if (vgic->vgic_model != KVM_DEV_TYPE_ARM_VGIC_V2)
+		return 0;
+
 	/* Build the full address */
 	fault_ipa  = kvm_vcpu_get_fault_ipa(vcpu);
 	fault_ipa |= FAR_TO_FIPA_OFFSET(kvm_vcpu_get_hfar(vcpu));

---
base-commit: a9c48428cbd8d96b26f92631d0db6f8519c5fcc5
change-id: 20261214-vgic-v2-proxy-d72323c7d721

Best regards,
--  
Dan Carpenter <dan@pereq.eu>

