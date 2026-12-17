Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797507555;
	b=u44kKbAEZ5DWzH7Vhxatz3tlBOTN3lGb4EvqeMIQlhdEEkX+uR+q29FUAHQP0R9CLxd1
	 uqQ+gRpZpCuchWc5bmu/lP57Caygev5opPhQSHTt2zrKPJgl58diMid2Gg9oi3LjzEfNm
	 lLKimonx1bq7eR9bVVmWCHI74xShZ8bBcZxEAd1YRLx6vKfxxkCyVKKsoOs4ScKZntCj3
	 AzxTAiKwq5W4vcc24xVNzt+pq+xSC5FOeV5NSjDj/ndz7A28caEmAsJeWjAItotpskD1x
	 BrAN0pDjm+g/vM4mWEdduW55wjoneQGKuU9PhkQSYJeviEp93KamQU+scMx1EY+LkIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507555;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=OfRHYpWYPXOabYwzxdmwIOPJJ4AOGUNo6AedSkAUJAo=;
	b=lT/YGmcNv3Qrg3hJlKHnybdxby+Ni0IIWoYXmki8fMBtjqHacVJNS2jALystnVNU2IsO
	 XssR7m9enGHioQhMBumP1kpLAMzujUg4qv0IMe6uk8kri6GLcjvAA+OnpxB8GlwFLtTlh
	 B4vxx5pFnQUx0MFRTXm2ZxB1UpXgc1sch60CnAoczVBl60YbZqBg+e6+1VGq8ysIbJQyi
	 nRGLNLBCOmUKS1Kv8/S6MbiC7XKa94UIPOJ/ewhgQy5ZjRACT5nlBl0znOBLERaV4AqsX
	 ZPymVJ9HkRXkSP/xg3hjZyytHEhv+PCj0RuY4HRdApmP0CTRrd+eBG7S8gCCFqnmp1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=mYlJkuhZ;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BBC96606A32F
	for <kvmarm@lists.linux.dev>; Thu, 17 Dec 2026 11:39:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBC96606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=mYlJkuhZ
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 85C891A25;
	Thu, 17 Dec 2026 03:39:10 -0800 (PST)
Received: from e133894.arm.com (e133894.arm.com [10.2.80.62])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id D2C863F86F;
	Thu, 17 Dec 2026 03:39:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797507553; bh=EQJ2f4ZmnCGKIsQ/oKKxbnZOc1VlFZfd1taWuIEAaLA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=mYlJkuhZzsYgeLRAX4MaQillu9tilWT2zNFwzm0aaye7GltlR5/GefwgY9POESDll
	 QJLNr7Jj6P+Gp9mj/rXn4TytUEVqMaAZGCA+vvt7Zriv6mfgNJQZ9b0zh1EzqhP1NW
	 X+MNcRpiewzkX2BAhMOmUu9rucYe+CQvv42TQECc=
From: Sascha Bischoff <sascha.bischoff@arm.com>
Date: Thu, 17 Dec 2026 11:38:29 +0000
Subject: [PATCH 02/10] KVM: arm64: gic-v5: Derive IRS PA range from KVM's
 address limit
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
Message-Id: <20261217-kvm-vgicv5-fixes-v1-2-4e187e919e8f@arm.com>
References: <20261217-kvm-vgicv5-fixes-v1-0-4e187e919e8f@arm.com>
In-Reply-To: <20261217-kvm-vgicv5-fixes-v1-0-4e187e919e8f@arm.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
Cc: Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, kvmarm@lists.linux.dev, 
 kvm@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Sascha Bischoff <sascha.bischoff@arm.com>
X-Mailer: b4 0.15.2

We initialise IRS_IDR0.PA_RANGE from the sanitised CPU PARange. KVM's
stage-2 address limit can be lower, for example when the host supports
a wider range than KVM can use with its page size. The virtual IRS can
therefore advertise an address range KVM cannot support. Userspace can
also restore a value above that limit.

Use vgic_v5_get_pa_range() for the reset value and reject userspace
writes with a larger PA_RANGE. Both paths then use the same limit,
based on the address width KVM can actually support.

On migration, the saved IRS_IDR0.PA_RANGE can exceed the destination's
KVM limit, for example when the source supports a wider address range.
Restoring such a value now fails with -EINVAL.

Fixes: f116c96e451b6 ("KVM: arm64: gic-v5: Add GICv5 IRS IODEV and MMIO emulation")
Suggested-by: Oliver Upton <oupton@kernel.org>
Signed-off-by: Sascha Bischoff <sascha.bischoff@arm.com>
Link: https://lore.kernel.org/r/auu-lARR4dQk2D3g@kernel.org
---
 arch/arm64/kvm/vgic/vgic-irs-v5.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/kvm/vgic/vgic-irs-v5.c b/arch/arm64/kvm/vgic/vgic-irs-v5.c
index 7a615895d997d..5c4d0a630c44a 100644
--- a/arch/arm64/kvm/vgic/vgic-irs-v5.c
+++ b/arch/arm64/kvm/vgic/vgic-irs-v5.c
@@ -602,6 +602,10 @@ static int vgic_v5_mmio_uaccess_write_irs(struct kvm_vcpu *vcpu, gpa_t addr,
 		    (val & GICV5_IRS_IDR0_SWE))
 			return -EINVAL;
 
+		if (FIELD_GET(GICV5_IRS_IDR0_PA_RANGE, val) >
+		    vgic_v5_get_pa_range(vcpu->kvm))
+			return -EINVAL;
+
 		irs_data->idr0.domain = FIELD_GET(GICV5_IRS_IDR0_INT_DOM, val);
 		irs_data->idr0.pa_range = FIELD_GET(GICV5_IRS_IDR0_PA_RANGE, val);
 		irs_data->idr0.virt = !!(val & GICV5_IRS_IDR0_VIRT);
@@ -993,7 +997,6 @@ int kvm_vgic_v5_irs_init(struct kvm *kvm, unsigned int nr_spis)
 	struct vgic_v5_irs *irs = dist->vgic_v5_irs_data;
 	struct kvm_vcpu *vcpu0 = kvm_get_vcpu(kvm, 0);
 	size_t nr_spi_bits;
-	u64 mmfr0;
 	int ret, i;
 
 	/*
@@ -1046,9 +1049,7 @@ int kvm_vgic_v5_irs_init(struct kvm *kvm, unsigned int nr_spis)
 
 	irs->idr0.domain = GICV5_IRS_IDR0_INT_DOM_NON_SECURE;
 
-	mmfr0 = read_sanitised_ftr_reg(SYS_ID_AA64MMFR0_EL1);
-	irs->idr0.pa_range = cpuid_feature_extract_unsigned_field(mmfr0,
-								  ID_AA64MMFR0_EL1_PARANGE_SHIFT);
+	irs->idr0.pa_range = vgic_v5_get_pa_range(kvm);
 
 	irs->idr0.virt = 0;
 	irs->idr0.setlpi = 0;

-- 
2.34.1

