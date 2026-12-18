Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608256;
	b=0OUhJcNCQXBRAeToi+qbbesiysdeDahxY6OH6EPEi2DoOd28Ix9eAIDwfysk6o4Xz364
	 AGLje2wFX7krY48wgVe+TOpBnm2zSJTSzzBzQvbqANMhQWJgk3+GCyL8mcto7emKI8R4M
	 sItZqPKqvjhIVaFIWuiVsQxEazeU5AT2VX+QjuCbKpy2CKntW4SBqg5CEhUUJ2MIMVBMX
	 xJw4vYi7bpaFvaVwnFkdFYxIMM/mWuTPsxSJTAoQU5ixlfVfZb0zkW5j4FkDNj8sTECz3
	 O0qjN6yF7OquwnqvZDk2/vdCHGubHogVR63+CCxwZcyub8EiCADERJJ9uxEyL/OM6iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608256;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=OfRHYpWYPXOabYwzxdmwIOPJJ4AOGUNo6AedSkAUJAo=;
	b=ZBsu7ifUKhtRRdDfamfhNd+t0Vl8X8AjoMJ5pc8VjbJLloQ7DxScUBQ+a83L6Vf2k4JU
	 E9SGmL82Be8tNuq5rLCAhLZAMMR9gGKH/9GaWTzaWKgRN470KXv+g1nBX40L9JXQa6k2m
	 LMJcrTPvdDBgZZ/ABnh7l/YqX5NaOONmgvVIGhinp3x84DOXSnsxZo6I/5LM1qMa41ywO
	 vjMIY/HFZQkaWP0sQLFIaIketa8KG15GU17ocaF2RLswgj83PC11IIL9uQWmmFB5IDyCG
	 T9nZIp9fVorUgW1KYv4jT4XTHAU/IrJqwXa3l2Dvu7Nnv5gJnrdkAdNP2cYOks8MXNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=K8fW3iGh;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2AD31606A32E
	for <kvmarm@lists.linux.dev>; Fri, 18 Dec 2026 15:37:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AD31606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=K8fW3iGh
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id F38321A00;
	Fri, 18 Dec 2026 07:37:31 -0800 (PST)
Received: from e133894.arm.com (e133894.arm.com [10.2.80.62])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 206993F86F;
	Fri, 18 Dec 2026 07:37:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797608254; bh=EQJ2f4ZmnCGKIsQ/oKKxbnZOc1VlFZfd1taWuIEAaLA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=K8fW3iGhsK96bwg69FhJDQHw+/Uq3wVsJgNwyopvKC+iZsNNs3X3ItgcvyCLZHTkb
	 T31rnRokvcd2boFpqOETipYRoshKl9FGfyaF+7Gx2LFZUv6qFNpF6QMjXUbDHQ8FwH
	 hWUQ9VWs9qYZcvwYTapz3EjBfJuq7wIHa1ITrxmA=
From: Sascha Bischoff <sascha.bischoff@arm.com>
Date: Fri, 18 Dec 2026 15:36:52 +0000
Subject: [PATCH v2 02/10] KVM: arm64: gic-v5: Derive IRS PA range from
 KVM's address limit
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
Message-Id: <20261218-kvm-vgicv5-fixes-v2-2-99358ca7fa6b@arm.com>
References: <20261218-kvm-vgicv5-fixes-v2-0-99358ca7fa6b@arm.com>
In-Reply-To: <20261218-kvm-vgicv5-fixes-v2-0-99358ca7fa6b@arm.com>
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

